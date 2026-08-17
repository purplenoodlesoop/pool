-- | Isomorphisms between the domain and the generated protobuf types.
--
-- Kept in one place on purpose. Proto3 has no sum types worth the name, every
-- scalar carries a zero-valued default, and messages are records of
-- @Maybe@-shaped optionality; letting any of that reach the rules engine or
-- the simulator would mean re-checking invariants that the domain types
-- already guarantee. Everything crosses here and nowhere else.
--
-- Narrowing to @float@ happens here too. The simulator works in @Double@
-- throughout; 32 bits resolve to well under a micrometre over a 2.54 m table,
-- which is far finer than anything renderable, and halves the trajectory
-- payload.
module Pool.Server.Proto
  ( toVec2
  , fromVec2
  , toShotResult
  , toTableState
  , toMatchView
  , withOpponentName
  , fromShot
  , toShot
  , matchUpdated
  , shotPlayed
  , presence
  , ready
  ) where

import Data.IntMap.Strict qualified as IM
import Data.Text (Text)
import Data.ProtoLens (defMessage)
import Lens.Family2 ((&), (.~), (^.))
import Pool.Geometry (V2 (..), V3 (..))
import Pool.Physics.Types qualified as Phys
import Pool.Rules qualified as Rules
import Pool.Server.Domain
import Pool.Table qualified as Table
import Proto.Pool.V1.Common qualified as P
import Proto.Pool.V1.Common_Fields qualified as F
import Proto.Pool.V1.Play qualified as PP
import Proto.Pool.V1.Play_Fields qualified as PF

f :: Double -> Float
f = realToFrac

d :: Float -> Double
d = realToFrac

toVec2 :: V2 -> P.Vec2
toVec2 (V2 x y) = defMessage & F.x .~ f x & F.y .~ f y

fromVec2 :: P.Vec2 -> V2
fromVec2 v = V2 (d (v ^. F.x)) (d (v ^. F.y))

toVec3 :: V3 -> P.Vec3
toVec3 (V3 x y z) = defMessage & F.x .~ f x & F.y .~ f y & F.z .~ f z

toMotionState :: Phys.MotionState -> P.MotionState
toMotionState = \case
  Phys.Stationary -> P.MOTION_STATE_STATIONARY
  Phys.Sliding -> P.MOTION_STATE_SLIDING
  Phys.Rolling -> P.MOTION_STATE_ROLLING
  Phys.Spinning -> P.MOTION_STATE_SPINNING
  Phys.Pocketed -> P.MOTION_STATE_POCKETED

toSegment :: Phys.Segment -> P.Segment
toSegment s =
  defMessage
    & F.ball .~ fromIntegral s.segBall
    & F.tStart .~ f s.segTStart
    & F.tEnd .~ f s.segTEnd
    & F.state .~ toMotionState s.segState
    & F.p0 .~ toVec2 s.segP0
    & F.v0 .~ toVec2 s.segV0
    & F.a .~ toVec2 s.segA
    & F.w0 .~ toVec3 s.segW0
    & F.alpha .~ toVec3 s.segAlpha

toEvent :: Phys.Event -> P.Event
toEvent e =
  base & F.t .~ f e.evTime & F.energy .~ f e.evEnergy
  where
    base = case e.evKind of
      Phys.BallBall a b ->
        defMessage
          & F.kind .~ P.EVENT_KIND_BALL_BALL
          & F.balls .~ map fromIntegral [a, b]
      Phys.BallCushion a ->
        defMessage
          & F.kind .~ P.EVENT_KIND_BALL_CUSHION
          & F.balls .~ [fromIntegral a]
      Phys.Potted a p ->
        defMessage
          & F.kind .~ P.EVENT_KIND_POCKETED
          & F.balls .~ [fromIntegral a]
          & F.maybe'pocket .~ Just (fromIntegral p)
      Phys.Scratch p ->
        defMessage
          & F.kind .~ P.EVENT_KIND_SCRATCH
          & F.balls .~ [fromIntegral Table.cueBall]
          & F.maybe'pocket .~ Just (fromIntegral p)
      Phys.OffTable a ->
        defMessage
          & F.kind .~ P.EVENT_KIND_OFF_TABLE
          & F.balls .~ [fromIntegral a]
      Phys.Rest ->
        defMessage & F.kind .~ P.EVENT_KIND_REST

toShotResult :: Phys.ShotResult -> P.ShotResult
toShotResult r =
  defMessage
    & F.segments .~ map toSegment r.resultSegments
    & F.events .~ map toEvent r.resultEvents
    & F.duration .~ f r.resultDuration

toTableState :: Phys.Balls -> P.TableState
toTableState balls =
  defMessage & F.balls .~ [one i b | (i, b) <- IM.toList balls]
  where
    one i b =
      defMessage
        & F.ball .~ fromIntegral i
        & F.pos .~ toVec2 b.ballPos
        & F.pocketed .~ (b.ballState == Phys.Pocketed)

-- | A shot as the client described it. Power and spin are clamped by the
-- simulator itself, so nothing here needs to validate them; the angle is
-- taken as given because every angle is legal.
fromShot :: P.Shot -> Phys.Shot
fromShot s =
  Phys.Shot
    { Phys.shotAngle = d (s ^. F.angle)
    , Phys.shotPower = d (s ^. F.power)
    , Phys.shotSpin = fromVec2 (s ^. F.spin)
    , Phys.shotCalledPocket = fromIntegral <$> (s ^. F.maybe'calledPocket)
    }

toShot :: Phys.Shot -> P.Shot
toShot s =
  defMessage
    & F.angle .~ f s.shotAngle
    & F.power .~ f s.shotPower
    & F.spin .~ toVec2 s.shotSpin
    & F.maybe'calledPocket .~ (fromIntegral <$> s.shotCalledPocket)

-- | The whole of a match as one particular player sees it.
--
-- Sent complete on every change rather than as a delta: it is a few hundred
-- bytes, and it removes an entire class of bug in which two clients disagree
-- about whose turn it is.
-- | A match as one player sees it.
--
-- The opponent's display name is filled in separately by 'withOpponentName':
-- a name belongs to a player, not to a match, and this function is pure.
toMatchView :: Match -> PlayerId -> P.MatchView
toMatchView m viewer =
  defMessage
    & F.matchId .~ unMatchId m.matchId
    & F.opponent .~ unPlayerId (opponentOf m viewer)
    & F.phase .~ phase
    & F.turn .~ unPlayerId (playerOnSide m m.state.msTurn)
    & F.myGroup .~ groupFor
    & F.ballInHand .~ m.state.msBallInHand
    & F.behindHeadString .~ m.state.msBehindHeadString
    & F.table .~ toTableState m.state.msBalls
    & F.winner .~ winner
    & F.rackSeed .~ m.seed
    & F.createdAtMs .~ unMillis m.createdAt
    & F.updatedAtMs .~ unMillis m.updatedAt
    & F.shotCount .~ fromIntegral m.shotCount
    & F.dismissable .~ (m.shotCount == 0 && not finished)
  where
    finished = case m.state.msPhase of
      Rules.Finished _ -> True
      _ -> False

    phase
      | m.dismissed = P.MATCH_PHASE_DISMISSED
      | otherwise = case m.state.msPhase of
          Rules.AwaitingBreak -> P.MATCH_PHASE_BREAK
          Rules.OpenTable -> P.MATCH_PHASE_OPEN
          Rules.Assigned _ _ -> P.MATCH_PHASE_ASSIGNED
          Rules.Finished _ -> P.MATCH_PHASE_FINISHED

    winner = case m.state.msPhase of
      Rules.Finished p -> unPlayerId (playerOnSide m p)
      _ -> ""

    -- Groups are recorded against a seat; the viewer gets whichever half is
    -- theirs.
    groupFor = case m.state.msPhase of
      Rules.Assigned side g ->
        let mine = playerOnSide m side == viewer
         in case (mine, g) of
              (True, Rules.Solids) -> P.BALL_GROUP_SOLIDS
              (True, Rules.Stripes) -> P.BALL_GROUP_STRIPES
              (False, Rules.Solids) -> P.BALL_GROUP_STRIPES
              (False, Rules.Stripes) -> P.BALL_GROUP_SOLIDS
      _ -> P.BALL_GROUP_UNSPECIFIED

-- * Subscription events

matchUpdated :: P.MatchView -> PP.SubscribeResponse
matchUpdated v = defMessage & PF.matchUpdated .~ v

shotPlayed ::
  MatchId ->
  PlayerId ->
  Phys.Shot ->
  V2 ->
  Phys.ShotResult ->
  P.MatchView ->
  PP.SubscribeResponse
shotPlayed mid by shot cueBall result after =
  defMessage
    & PF.shotPlayed
      .~ ( defMessage
             & PF.matchId .~ unMatchId mid
             & PF.by .~ unPlayerId by
             & PF.shot .~ toShot shot
             & PF.cueBall .~ toVec2 cueBall
             & PF.result .~ toShotResult result
             & PF.after .~ after
         )

presence :: MatchId -> PlayerId -> PP.SendPresenceRequest -> PP.SubscribeResponse
presence mid by req =
  defMessage
    & PF.presence
      .~ ( defMessage
             & PF.matchId .~ unMatchId mid
             & PF.by .~ unPlayerId by
             & PF.angle .~ (req ^. PF.angle)
             & PF.power .~ (req ^. PF.power)
             & PF.spin .~ (req ^. PF.spin)
             & PF.maybe'cueBall .~ (req ^. PF.maybe'cueBall)
         )

ready :: PP.SubscribeResponse
ready = defMessage & PF.ready .~ defMessage

-- | Put a display name on a view. Empty leaves the three words to speak for
-- themselves, which is what the client falls back to.
withOpponentName :: Text -> P.MatchView -> P.MatchView
withOpponentName nick v = v & F.opponentNickname .~ nick
