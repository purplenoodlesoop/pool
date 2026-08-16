-- | Eight-ball, adjudicated from the event list.
--
-- The rules engine never re-derives what happened from the trajectory: the
-- simulator already produced an ordered list of contacts, pots and scratches,
-- and this module reads that list and nothing else. Keeping it that way means
-- a verdict is explainable — every ruling traces to a specific event — and
-- that the engine is a total pure function over a small algebra, which is
-- what makes it exhaustively testable.
--
-- The ruleset is the one fixed in SPEC.md section 5: open table until the
-- first legal pot after the break, any foul gives ball in hand anywhere,
-- call-shot applies only to the eight, no push-out, no three-foul rule.
module Pool.Rules
  ( Player (..)
  , other
  , Group (..)
  , groupOf
  , Phase (..)
  , MatchState (..)
  , Foul (..)
  , Outcome (..)
  , Verdict (..)
  , newMatch
  , legalTargets
  , applyShot
  ) where

import Data.IntMap.Strict qualified as IM
import Data.List (find, nub)
import Data.Maybe (isJust, isNothing, mapMaybe)
import Pool.Geometry (V2)
import Pool.Physics.Types
import Pool.Rack (Seed, rack)
import Pool.Table

data Player = Breaker | Opponent
  deriving stock (Eq, Show, Enum, Bounded)

other :: Player -> Player
other Breaker = Opponent
other Opponent = Breaker

data Group = Solids | Stripes
  deriving stock (Eq, Show, Enum, Bounded)

groupOf :: BallId -> Maybe Group
groupOf b
  | isSolid b = Just Solids
  | isStripe b = Just Stripes
  | otherwise = Nothing

data Phase
  = -- | Nobody has broken yet.
    AwaitingBreak
  | -- | Broken, groups not yet assigned.
    OpenTable
  | -- | The named player has the named group.
    Assigned !Player !Group
  | Finished !Player
  deriving stock (Eq, Show)

data MatchState = MatchState
  { msPhase :: !Phase
  , msTurn :: !Player
  , msBalls :: !Balls
  , msBallInHand :: !Bool
  , -- | Placement restricted to behind the head string. True only before the
    -- break.
    msBehindHeadString :: !Bool
  , msSeed :: !Seed
  }
  deriving stock (Eq, Show)

data Foul
  = -- | The cue ball touched nothing.
    NoContact
  | -- | First contact was not a legal target.
    WrongBallFirst !BallId
  | -- | After contact, no ball reached a cushion and nothing was potted.
    NoRailAfterContact
  | -- | The cue ball was potted.
    ScratchFoul
  | -- | A ball left the playing surface.
    BallOffTable !BallId
  | -- | The eight was shot at without naming a pocket.
    EightNotCalled
  deriving stock (Eq, Show)

data Outcome
  = -- | Legal pot; the same player shoots again.
    ShootAgain
  | -- | Legal shot, nothing potted.
    TurnPasses
  | -- | Foul; the opponent shoots with ball in hand.
    FoulAgainst !Player
  | -- | The break failed to drive four balls to cushions.
    Rerack
  | Won !Player
  deriving stock (Eq, Show)

data Verdict = Verdict
  { vOutcome :: !Outcome
  , vFouls :: ![Foul]
  , vPotted :: ![BallId]
  , vState :: !MatchState
  }
  deriving stock (Eq, Show)

newMatch :: Seed -> MatchState
newMatch seed =
  MatchState
    { msPhase = AwaitingBreak
    , msTurn = Breaker
    , msBalls = rack seed
    , msBallInHand = True
    , msBehindHeadString = True
    , msSeed = seed
    }

-- | Which balls the player to shoot may legally strike first.
--
-- On an open table that is everything but the eight. Once groups are
-- assigned it is the shooter's group, or the eight alone once their group is
-- cleared.
legalTargets :: MatchState -> [BallId]
legalTargets st = case msPhase st of
  Finished _ -> []
  AwaitingBreak -> onTable (filter (/= eightBall) objectBalls)
  OpenTable -> onTable (filter (/= eightBall) objectBalls)
  Assigned p g ->
    let mine = if msTurn st == p then g else otherGroup g
        remaining = onTable (ballsOf mine)
     in if null remaining then onTable [eightBall] else remaining
  where
    onTable = filter (`notElem` pottedIds (msBalls st))
    otherGroup Solids = Stripes
    otherGroup Stripes = Solids
    ballsOf Solids = filter isSolid objectBalls
    ballsOf Stripes = filter isStripe objectBalls

pottedIds :: Balls -> [BallId]
pottedIds bs = [i | (i, b) <- IM.toList bs, ballState b == Pocketed]

-- | Adjudicate a completed shot.
applyShot :: MatchState -> Shot -> ShotResult -> Verdict
applyShot st shot result
  | Finished _ <- msPhase st = Verdict (vOutcomeFinished (msPhase st)) [] [] st
  | otherwise = verdict
  where
    events = resultEvents result
    finalBalls = resultFinal result
    before = msBalls st

    newlyPotted =
      [ i
      | i <- pottedIds finalBalls
      , i `notElem` pottedIds before
      ]
    pottedObjects = filter (/= cueBall) newlyPotted
    scratched = any isScratch events
    offTable = mapMaybe offTableBall events

    firstContact = firstStruck events

    -- A cushion contact or a pot occurring after the cue ball first touched
    -- an object ball satisfies the rail requirement.
    railSatisfied = case contactTime events of
      Nothing -> False
      Just tc ->
        any (\e -> evTime e > tc && isRailish e) events
          || not (null pottedObjects)

    isRailish e = case evKind e of
      BallCushion _ -> True
      Potted _ _ -> True
      _ -> False

    shooter = msTurn st
    targets = legalTargets st
    eightIsTarget = targets == [eightBall]

    fouls =
      concat
        [ [NoContact | isNothing firstContact]
        , [WrongBallFirst b | Just b <- [firstContact], b `notElem` targets]
        , [NoRailAfterContact | isJust firstContact && not railSatisfied]
        , [ScratchFoul | scratched]
        , map BallOffTable offTable
        , [EightNotCalled | eightIsTarget && isNothing (shotCalledPocket shot)]
        ]

    eightPotted = eightBall `elem` pottedObjects
    calledPocketMatched =
      case (shotCalledPocket shot, find (isEightPot . evKind) events) of
        (Just called, Just e) -> case evKind e of
          Potted _ p -> p == called
          _ -> False
        _ -> False

    isEightPot k = case k of
      Potted b _ -> b == eightBall
      _ -> False

    -- Breaking is special: four balls to cushions or a pot, otherwise the
    -- rack comes back and the same player breaks again.
    breakLegal =
      let railed = nub [b | e <- events, BallCushion b <- [evKind e]]
       in length railed >= 4 || not (null pottedObjects)

    isBreak = msPhase st == AwaitingBreak

    verdict
      | isBreak && not breakLegal =
          Verdict Rerack [] [] st {msBalls = rack (msSeed st), msBallInHand = True, msBehindHeadString = True}
      | eightPotted =
          -- Any way of ending the eight decides the match immediately.
          let legalWin =
                null fouls
                  && eightIsTarget
                  && calledPocketMatched
              winner = if legalWin then shooter else other shooter
           in Verdict
                (Won winner)
                fouls
                pottedObjects
                st {msPhase = Finished winner, msBalls = finalBalls}
      | not (null fouls) =
          Verdict
            (FoulAgainst shooter)
            fouls
            pottedObjects
            st
              { msTurn = other shooter
              , msBalls = finalBalls
              , msBallInHand = True
              , msBehindHeadString = False
              , msPhase = assignPhase
              }
      | null pottedObjects =
          Verdict
            TurnPasses
            []
            []
            st
              { msTurn = other shooter
              , msBalls = finalBalls
              , msBallInHand = False
              , msBehindHeadString = False
              , msPhase = assignPhase
              }
      | otherwise =
          Verdict
            ShootAgain
            []
            pottedObjects
            st
              { msBalls = finalBalls
              , msBallInHand = False
              , msBehindHeadString = False
              , msPhase = assignPhase
              }

    -- Groups are assigned by the first ball legally potted after the break.
    -- Potting on the break leaves the table open, per the specification.
    assignPhase = case msPhase st of
      AwaitingBreak -> OpenTable
      OpenTable
        | null fouls
        , Just g <- firstPottedGroup ->
            Assigned shooter g
      p -> p

    firstPottedGroup =
      case mapMaybe (groupOf . fst) (orderedPots events) of
        (g : _) -> Just g
        [] -> Nothing

    vOutcomeFinished (Finished w) = Won w
    vOutcomeFinished _ = TurnPasses

-- | Pots in the order they happened.
orderedPots :: [Event] -> [(BallId, Int)]
orderedPots events = [(b, p) | e <- events, Potted b p <- [evKind e]]

-- | The first object ball the cue ball touched.
firstStruck :: [Event] -> Maybe BallId
firstStruck events =
  case [pair | e <- events, BallBall a b <- [evKind e], Just pair <- [involvesCue a b]] of
    (b : _) -> Just b
    [] -> Nothing
  where
    involvesCue a b
      | a == cueBall = Just b
      | b == cueBall = Just a
      | otherwise = Nothing

contactTime :: [Event] -> Maybe Double
contactTime events =
  case [evTime e | e <- events, BallBall a b <- [evKind e], a == cueBall || b == cueBall] of
    (t : _) -> Just t
    [] -> Nothing

isScratch :: Event -> Bool
isScratch e = case evKind e of
  Scratch _ -> True
  _ -> False

offTableBall :: Event -> Maybe BallId
offTableBall e = case evKind e of
  OffTable b -> Just b
  _ -> Nothing

-- | Kept so that callers can position a ball in hand without importing the
-- geometry module directly.
_unusedV2 :: V2 -> V2
_unusedV2 = id
