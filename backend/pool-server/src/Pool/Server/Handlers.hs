-- | The RPC handlers.
--
-- Everything the server actually decides happens here, and all of it is
-- expressed against the capability record rather than against @IO@ directly.
-- The simulator and the rules engine are pure and total; this module is the
-- seam where their results meet storage and the wire.
module Pool.Server.Handlers
  ( Ctx (..)
  , Status (..)
  , invalidArgument
  , notFound
  , permissionDenied
  , failedPrecondition
  , unauthenticated
  , unimplemented
  , mint
  , whoami
  , chooseNickname
  , listFriends
  , addFriend
  , removeFriend
  , listMatches
  , createMatch
  , dismissMatch
  , rematch
  , getStats
  , getReplay
  , takeShot
  , placeCueBall
  , resign
  , sendPresence
  , initialBurst
  ) where

import Control.Monad (forM_)
import Data.Maybe (isJust)
import System.IO (hPutStrLn, stderr)
import Data.ByteString qualified as BS
import Data.IntMap.Strict qualified as IM
import Data.Map.Strict qualified as Map
import Data.ProtoLens (defMessage)
import Data.Text (Text)
import Data.Text qualified as T
import Lens.Family2 ((&), (.~), (^.))
import Pool.Geometry
import Pool.Physics.Simulate (simulate)
import Pool.Physics.Types qualified as Phys
import Pool.Rack (breakPosition)
import Pool.Rules qualified as Rules
import Pool.Server.Db (Db (..), Stats (..))
import Pool.Server.Domain
import Pool.Server.Env (Aiming (..), Clock (..), Env (..), Rng (..))
import Pool.Server.Hub (Hub (..))
import Pool.Server.Id (mintMatchId, mintPlayerId, mintToken, normalisePlayerId)
import Pool.Server.Proto qualified as Conv
import Pool.Table qualified as Table
import Proto.Pool.V1.Common qualified as PC
import Proto.Pool.V1.Identity qualified as PI
import Proto.Pool.V1.Identity_Fields qualified as IF
import Proto.Pool.V1.Lobby qualified as PL
import Proto.Pool.V1.Lobby_Fields qualified as LF
import Proto.Pool.V1.Play qualified as PP
import Proto.Pool.V1.Play_Fields qualified as PF

-- | A gRPC status. Domain failures are reported with the code that fits;
-- only genuinely unexpected conditions become @UNKNOWN@.
data Status = Status
  { code :: Int
  , message :: Text
  }
  deriving stock (Show)

invalidArgument, notFound, permissionDenied, failedPrecondition, unauthenticated, unimplemented :: Text -> Status
invalidArgument = Status 3
notFound = Status 5
permissionDenied = Status 7
failedPrecondition = Status 9
unauthenticated = Status 16
unimplemented = Status 12

-- | What a handler runs against: the environment, plus who is calling.
data Ctx = Ctx
  { env :: Env
  , caller :: PlayerId
  }

type Result a = IO (Either Status a)

ok :: a -> Result a
ok = pure . Right

bad :: Status -> Result a
bad = pure . Left

-- * Identity

-- | Mint a fresh identity. Retried until the three words are unused; with
-- 7776^3 names the loop effectively never runs twice.
mint :: Env -> PI.MintRequest -> Result PI.MintResponse
mint e _ = go (0 :: Int)
  where
    go attempt
      | attempt > 8 = bad (failedPrecondition "could not mint a free name")
      | otherwise = do
          entropy <- e.rng.randomBytes 6
          let pid = mintPlayerId e.wordlist entropy
          taken <- e.db.playerExists pid
          if taken
            then go (attempt + 1)
            else do
              tokenBytes <- e.rng.randomBytes 32
              let tok = mintToken tokenBytes
              t <- e.clock.now
              e.db.createPlayer pid tok t
              ok (defMessage & IF.token .~ unToken tok & IF.publicId .~ unPlayerId pid)

whoami :: Ctx -> PI.WhoamiRequest -> Result PI.WhoamiResponse
whoami ctx _ = do
  nick <- nicknameOf ctx.env ctx.caller
  ok (defMessage & IF.publicId .~ unPlayerId ctx.caller & IF.nickname .~ nick)

-- | Choose what everybody else calls you.
--
-- Display only: it is not unique, it authenticates nothing, and nobody is ever
-- found by it — starting a match still takes the three words. Which is also
-- why it is safe for it to be free text.
chooseNickname :: Ctx -> PI.SetNicknameRequest -> Result PI.SetNicknameResponse
chooseNickname ctx req = do
  let cleaned = tidyNickname (req ^. IF.nickname)
  ctx.env.db.setNickname ctx.caller cleaned
  -- Everyone who can see the name has it denormalised into their view of the
  -- match, so they are told rather than left to discover it on next launch.
  matches <- ctx.env.db.matchesFor ctx.caller
  mapM_ (broadcastMatch ctx.env) matches
  ok (defMessage & IF.nickname .~ cleaned)

-- | One line, no leading or trailing space, and short enough to sit in a list.
-- Empty means the player has none and their three words are shown instead.
tidyNickname :: Text -> Text
tidyNickname =
  T.strip
    . T.take 24
    . T.map (\c -> if c == '\n' || c == '\r' || c == '\t' then ' ' else c)
    . T.filter (not . isControlish)
  where
    isControlish c = c < ' ' && c /= '\n' && c /= '\r' && c /= '\t'

nicknameOf :: Env -> PlayerId -> IO Text
nicknameOf e p = do
  names <- e.db.nicknamesOf [p]
  pure (Map.findWithDefault "" p names)

-- | A match as somebody sees it, display name included. The only place a
-- player's name and a match are put together.
viewAs :: Env -> Match -> PlayerId -> IO PC.MatchView
viewAs e m viewer = do
  let other = opponentOf m viewer
  names <- e.db.nicknamesOf [other]
  pure (Conv.withOpponentName (Map.findWithDefault "" other names) (Conv.toMatchView m viewer))

viewFor :: Ctx -> Match -> IO PC.MatchView
viewFor ctx m = viewAs ctx.env m ctx.caller

-- * Lobby

-- | Who this player knows, and what to call them.
--
-- How many of their matches are waiting on this player is deliberately not
-- here. It is a count over the match list, which the client already has in
-- full; sending a second answer to a question that is already answered means
-- the two can disagree, and they do — nothing re-fetches a friend list, so the
-- count sat there claiming a game was waiting for hours after it had been won.
listFriends :: Ctx -> PL.ListFriendsRequest -> Result PL.ListFriendsResponse
listFriends ctx _ = do
  friends <- ctx.env.db.friendsOf ctx.caller
  names <- ctx.env.db.nicknamesOf friends
  ok $
    defMessage
      & LF.friends
        .~ [ defMessage
               & LF.publicId .~ unPlayerId f
               & LF.nickname .~ Map.findWithDefault "" f names
           | f <- friends
           ]

addFriend :: Ctx -> PL.AddFriendRequest -> Result PL.AddFriendResponse
addFriend ctx req = do
  let target = normalisePlayerId (req ^. LF.publicId)
  exists <- ctx.env.db.playerExists target
  if
    | target == ctx.caller -> bad (invalidArgument "that is you")
    | not exists -> bad (notFound "no player with that name")
    | otherwise -> do
        ctx.env.db.linkFriend ctx.caller target
        ok (defMessage & LF.friend .~ (defMessage & LF.publicId .~ unPlayerId target))

removeFriend :: Ctx -> PL.RemoveFriendRequest -> Result PL.RemoveFriendResponse
removeFriend ctx req = do
  ctx.env.db.unlinkFriend ctx.caller (normalisePlayerId (req ^. LF.publicId))
  ok defMessage

listMatches :: Ctx -> PL.ListMatchesRequest -> Result PL.ListMatchesResponse
listMatches ctx req = do
  matches <- ctx.env.db.matchesFor ctx.caller
  let visible = [m | m <- matches, not m.dismissed, req ^. LF.includeFinished || not (finished m)]
  views <- mapM (viewFor ctx) visible
  ok (defMessage & LF.matches .~ views)

-- | Start a match. There is no invitation to accept: it simply appears in the
-- opponent's list, and they may dismiss it until the first shot is taken.
createMatch :: Ctx -> PL.CreateMatchRequest -> Result PL.CreateMatchResponse
createMatch ctx req = do
  let target = normalisePlayerId (req ^. LF.opponentPublicId)
      key = idemKeyFor ctx.caller (req ^. LF.idempotencyKey)
  cached <- ctx.env.db.recallKey key
  case cached of
    Just mid ->
      ctx.env.db.loadMatch (MatchId mid) >>= \case
        Just m -> viewFor ctx m >>= \v -> ok (defMessage & LF.match .~ v)
        Nothing -> bad (notFound "match vanished")
    Nothing -> do
      exists <- ctx.env.db.playerExists target
      if
        | target == ctx.caller -> bad (invalidArgument "you cannot play yourself")
        | not exists -> bad (notFound "no player with that name")
        | otherwise -> do
            m <- freshMatch ctx.env ctx.caller target
            ctx.env.db.insertMatch m
            ctx.env.db.rememberKey key (unMatchId m.matchId)
            -- Playing someone is what makes them a person you know, and it
            -- is symmetric: the opponent did not ask for this match, so if
            -- only one side were recorded they would have no way to start
            -- the next one.
            ctx.env.db.linkFriend ctx.caller target
            ctx.env.db.linkFriend target ctx.caller
            broadcastMatch ctx.env m
            viewFor ctx m >>= \v -> ok (defMessage & LF.match .~ v)

-- | Withdraw a match nobody has shot in yet.
dismissMatch :: Ctx -> PL.DismissMatchRequest -> Result PL.DismissMatchResponse
dismissMatch ctx req =
  withMatch ctx (MatchId (req ^. LF.matchId)) $ \m ->
    if m.shotCount > 0
      then bad (failedPrecondition "the match has started; resign instead")
      else do
        t <- ctx.env.clock.now
        let m' = m {dismissed = True, updatedAt = t}
        ctx.env.db.saveMatch m'
        broadcastMatch ctx.env m'
        ok defMessage

-- | A rematch is a new match with the break alternated.
rematch :: Ctx -> PL.RematchRequest -> Result PL.RematchResponse
rematch ctx req = do
  let key = idemKeyFor ctx.caller (req ^. LF.idempotencyKey)
  cached <- ctx.env.db.recallKey key
  case cached of
    Just mid ->
      ctx.env.db.loadMatch (MatchId mid) >>= \case
        Just m -> viewFor ctx m >>= \v -> ok (defMessage & LF.match .~ v)
        Nothing -> bad (notFound "match vanished")
    Nothing -> withMatch ctx (MatchId (req ^. LF.matchId)) $ \old -> do
      m <- freshMatch ctx.env old.opponent old.breaker
      ctx.env.db.insertMatch m
      ctx.env.db.rememberKey key (unMatchId m.matchId)
      broadcastMatch ctx.env m
      viewFor ctx m >>= \v -> ok (defMessage & LF.match .~ v)

getStats :: Ctx -> PL.GetStatsRequest -> Result PL.GetStatsResponse
getStats ctx req = do
  let who =
        if T.null (req ^. LF.publicId)
          then ctx.caller
          else normalisePlayerId (req ^. LF.publicId)
  counters <- ctx.env.db.readStats who
  matches <- ctx.env.db.matchesFor who
  let played = [m | m <- matches, finished m]
      wonBy m = case m.state.msPhase of
        Rules.Finished p -> Just (playerOnSide m p)
        _ -> Nothing
      won = length [m | m <- played, wonBy m == Just who]
      lost = length played - won
      headToHead =
        [ defMessage
            & LF.opponentPublicId .~ unPlayerId o
            & LF.won .~ fromIntegral (length [m | m <- ms, wonBy m == Just who])
            & LF.lost .~ fromIntegral (length [m | m <- ms, wonBy m /= Just who])
        | o <- distinct [opponentOf m who | m <- played]
        , let ms = [m | m <- played, opponentOf m who == o]
        ]
  ok $
    defMessage
      & LF.stats
        .~ ( defMessage
               & LF.publicId .~ unPlayerId who
               & LF.matchesPlayed .~ fromIntegral (length played)
               & LF.matchesWon .~ fromIntegral won
               & LF.matchesLost .~ fromIntegral lost
               & LF.potPercentage
                 .~ ( if counters.shots == 0
                        then 0
                        else realToFrac (fromIntegral counters.pots / fromIntegral counters.shots :: Double)
                    )
               & LF.breakAndRuns .~ fromIntegral counters.breakAndRuns
               & LF.longestRun .~ fromIntegral counters.longestRun
               & LF.fouls .~ fromIntegral counters.fouls
               & LF.averagePower
                 .~ ( if counters.shots == 0
                        then 0
                        else realToFrac (counters.powerSum / fromIntegral counters.shots)
                    )
               & LF.cueBallDistance .~ realToFrac counters.cueDistance
           )
      & LF.headToHead .~ headToHead

-- | The full shot log, sufficient to replay the match frame for frame.
getReplay :: Ctx -> PL.GetReplayRequest -> Result PL.GetReplayResponse
getReplay ctx req =
  withMatch ctx (MatchId (req ^. LF.matchId)) $ \m -> do
    shots <- ctx.env.db.shotsFor m.matchId
    final <- viewFor ctx m
    ok $
      defMessage
        & LF.matchId .~ unMatchId m.matchId
        & LF.rackSeed .~ m.seed
        & LF.breaker .~ unPlayerId m.breaker
        & LF.finalState .~ final
        & LF.shots
          .~ [ defMessage
                 & LF.index .~ fromIntegral s.index
                 & LF.by .~ unPlayerId s.by
                 & LF.cueBall .~ Conv.toVec2 (V2 s.cueBallX s.cueBallY)
                 & LF.shot
                   .~ Conv.toShot
                     Phys.Shot
                       { Phys.shotAngle = s.angle
                       , Phys.shotPower = s.power
                       , Phys.shotSpin = V2 s.spinX s.spinY
                       , Phys.shotCalledPocket = s.calledPocket
                       }
             | s <- shots
             ]

-- * Play

-- | Take a shot: simulate it, adjudicate it, record it, and tell both players.
takeShot :: Ctx -> PP.TakeShotRequest -> Result PP.TakeShotResponse
takeShot ctx req = do
  let key = idemKeyFor ctx.caller (req ^. PF.idempotencyKey)
  seen <- ctx.env.db.recallKey key
  logShot ctx req (isJust seen)
  case seen of
    Just _ ->
      -- A retry after a flaky connection. The shot already happened; hand
      -- back current state rather than firing it twice.
      withMatch ctx (MatchId (req ^. PF.matchId)) $ \m ->
        viewFor ctx m >>= \v -> ok (defMessage & PF.after .~ v)
    Nothing -> withMatch ctx (MatchId (req ^. PF.matchId)) $ \m ->
      withTurn ctx m $ do
        let shot = Conv.fromShot (req ^. PF.shot)
            prepared = readyCueBall m.state
            cuePos = cueBallPosition prepared
            (v, w) = Phys.cueStrike shot
            struck =
              IM.adjust
                (\b -> b {Phys.ballVel = v, Phys.ballSpin = w, Phys.ballState = Phys.Sliding})
                Table.cueBall
                prepared.msBalls
            result = simulate struck
            verdict = Rules.applyShot prepared shot result
        t <- ctx.env.clock.now
        let m' =
              m
                { state = verdict.vState
                , updatedAt = t
                , shotCount = m.shotCount + 1
                }
        ctx.env.db.appendShot
          m.matchId
          StoredShot
            { index = m.shotCount
            , by = ctx.caller
            , angle = shot.shotAngle
            , power = shot.shotPower
            , spinX = v2x shot.shotSpin
            , spinY = v2y shot.shotSpin
            , calledPocket = shot.shotCalledPocket
            , cueBallX = v2x cuePos
            , cueBallY = v2y cuePos
            }
        ctx.env.db.saveMatch m'
        ctx.env.db.rememberKey key (unMatchId m.matchId)
        recordStats ctx.env ctx.caller m shot verdict result
        broadcastShot ctx.env m' ctx.caller shot cuePos result
        after <- viewFor ctx m'
        ok $
          defMessage
            & PF.result .~ Conv.toShotResult result
            & PF.after .~ after

-- | Place the cue ball after a foul, or behind the head string before the
-- break.
placeCueBall :: Ctx -> PP.PlaceCueBallRequest -> Result PP.PlaceCueBallResponse
placeCueBall ctx req =
  withMatch ctx (MatchId (req ^. PF.matchId)) $ \m ->
    withTurn ctx m $ do
      let pos = Conv.fromVec2 (req ^. PF.pos)
          st = m.state
      if
        | not st.msBallInHand -> bad (failedPrecondition "you do not have ball in hand")
        | not (Table.inBounds (v2x pos, v2y pos)) -> bad (invalidArgument "off the table")
        | st.msBehindHeadString && not (Table.behindHeadString (v2x pos, v2y pos)) ->
            bad (invalidArgument "the break must be from behind the head string")
        | overlapsAny pos st.msBalls -> bad (invalidArgument "that overlaps a ball")
        | otherwise -> do
            t <- ctx.env.clock.now
            let placed =
                  IM.insert
                    Table.cueBall
                    (Phys.stationaryAt pos)
                    st.msBalls
                m' = m {state = st {Rules.msBalls = placed}, updatedAt = t}
            ctx.env.db.saveMatch m'
            broadcastMatch ctx.env m'
            viewFor ctx m' >>= \v -> ok (defMessage & PF.after .~ v)

resign :: Ctx -> PP.ResignRequest -> Result PP.ResignResponse
resign ctx req =
  withMatch ctx (MatchId (req ^. PF.matchId)) $ \m ->
    if finished m
      then bad (failedPrecondition "the match is already over")
      else do
        t <- ctx.env.clock.now
        let mySide = if ctx.caller == m.breaker then Rules.Breaker else Rules.Opponent
            m' =
              m
                { state = m.state {Rules.msPhase = Rules.Finished (Rules.other mySide)}
                , updatedAt = t
                }
        ctx.env.db.saveMatch m'
        broadcastMatch ctx.env m'
        viewFor ctx m' >>= \v -> ok (defMessage & PF.after .~ v)

-- | Aim telemetry. Never persisted and never able to affect a verdict, which
-- is exactly why it can be dropped freely.
sendPresence :: Ctx -> PP.SendPresenceRequest -> Result PP.SendPresenceResponse
sendPresence ctx req =
  withMatch ctx (MatchId (req ^. PF.matchId)) $ \m -> do
    -- Cosmetic on the wire, but kept here as the only record of what the
    -- shooter could actually see. A shot is logged beside it.
    ctx.env.aiming.note ctx.caller (req ^. PF.angle) (req ^. PF.power)
    ctx.env.hub.publish
      (opponentOf m ctx.caller)
      (Conv.presence m.matchId ctx.caller req)
    ok defMessage

-- | What a client is sent the moment it subscribes: a marker saying the
-- connection is up, then every match still being played. Re-subscribing is
-- therefore all the recovery a dropped connection needs.
--
-- The marker comes first because it means /connected/, and a connection is
-- established before anything is said over it. Behind it the burst is only the
-- unfinished matches: a subscription exists to carry play, and a player who
-- has finished a hundred games should not pay for them on every reconnect.
-- Finished games are history, and history is fetched.
initialBurst :: Ctx -> IO [PP.SubscribeResponse]
initialBurst ctx = do
  matches <- ctx.env.db.matchesFor ctx.caller
  let ongoing = [m | m <- matches, not m.dismissed, not (finished m)]
  views <- mapM (viewFor ctx) ongoing
  pure (Conv.ready : map Conv.matchUpdated views)

-- * Shared

withMatch :: Ctx -> MatchId -> (Match -> Result a) -> Result a
withMatch ctx mid act =
  ctx.env.db.loadMatch mid >>= \case
    Nothing -> bad (notFound "no such match")
    Just m -> case sideOf m ctx.caller of
      Nothing -> bad (permissionDenied "not your match")
      Just _ -> act m

withTurn :: Ctx -> Match -> Result a -> Result a
withTurn ctx m act
  | m.dismissed = bad (failedPrecondition "that match was dismissed")
  | finished m = bad (failedPrecondition "the match is over")
  | playerOnSide m m.state.msTurn /= ctx.caller = bad (failedPrecondition "not your turn")
  | otherwise = act

finished :: Match -> Bool
finished m = case m.state.msPhase of
  Rules.Finished _ -> True
  _ -> False

freshMatch :: Env -> PlayerId -> PlayerId -> IO Match
freshMatch e breakerId opponentId = do
  idBytes <- e.rng.randomBytes 16
  seedBytes <- e.rng.randomBytes 8
  t <- e.clock.now
  let s = seedFrom seedBytes
  pure
    Match
      { matchId = mintMatchId idBytes
      , breaker = breakerId
      , opponent = opponentId
      , seed = s
      , state = Rules.newMatch s
      , createdAt = t
      , updatedAt = t
      , shotCount = 0
      , dismissed = False
      }
  where
    -- Eight bytes of kernel entropy folded into the rack seed, so a rack is
    -- unguessable as well as reproducible.
    seedFrom = BS.foldl' (\acc b -> acc * 256 + fromIntegral b) 0

-- | The cue ball must be on the table to be struck. After a scratch it is
-- not, and a player who shoots without placing it first gets the sensible
-- default rather than an error.
readyCueBall :: Rules.MatchState -> Rules.MatchState
readyCueBall st
  | onTable = st
  | otherwise = st {Rules.msBalls = IM.insert Table.cueBall (Phys.stationaryAt spot) st.msBalls}
  where
    onTable = case IM.lookup Table.cueBall st.msBalls of
      Just b -> b.ballState /= Phys.Pocketed
      Nothing -> False
    spot =
      if st.msBehindHeadString
        then breakPosition
        else V2 (Table.tableWidth / 2) (Table.tableLength / 4)

cueBallPosition :: Rules.MatchState -> V2
cueBallPosition st = case IM.lookup Table.cueBall st.msBalls of
  Just b -> b.ballPos
  Nothing -> breakPosition

overlapsAny :: V2 -> Phys.Balls -> Bool
overlapsAny p balls =
  or
    [ norm2 (sub2 p b.ballPos) < 2 * Table.ballRadius
    | (i, b) <- IM.toList balls
    , i /= Table.cueBall
    , b.ballState /= Phys.Pocketed
    ]

distinct :: (Eq a) => [a] -> [a]
distinct = foldl' (\acc x -> if x `elem` acc then acc else acc ++ [x]) []

-- | One line per shot, carrying everything needed to tell the two failures
-- apart without asking anybody what they saw.
--
-- A shot whose angle matches the last aim its client published was aimed
-- where it went, so anything wrong is in front of the cue. A shot whose angle
-- does not match it was replaced somewhere between the cue and the wire — as
-- happened when a second, undrawn copy of the table sent its own untouched
-- default alongside the real one, and whichever landed first won.
logShot :: Ctx -> PP.TakeShotRequest -> Bool -> IO ()
logShot ctx req replay = do
  shown <- ctx.env.aiming.recall ctx.caller
  let angle = req ^. PF.shot . PF.angle
      power = req ^. PF.shot . PF.power
      showing = case shown of
        Nothing -> "none"
        Just (a, p) -> T.pack (show a) <> "/" <> T.pack (show p)
      agrees = case shown of
        Just (a, _) -> abs (a - angle) < 0.001
        Nothing -> False
  hPutStrLn stderr $
    T.unpack $
      T.intercalate
        " "
        [ "shot"
        , "player=" <> unPlayerId ctx.caller
        , "match=" <> T.take 8 (req ^. PF.matchId)
        , "angle=" <> T.pack (show angle)
        , "power=" <> T.pack (show power)
        , "aimShown=" <> showing
        , "agrees=" <> (if agrees then "yes" else "NO")
        , "replay=" <> (if replay then "yes" else "no")
        , "key=" <> (req ^. PF.idempotencyKey)
        ]

idemKeyFor :: PlayerId -> Text -> Text
idemKeyFor (PlayerId p) k = p <> ":" <> k

broadcastMatch :: Env -> Match -> IO ()
broadcastMatch e m = do
  forM_ [m.breaker, m.opponent] $ \who -> do
    v <- viewAs e m who
    e.hub.publish who (Conv.matchUpdated v)

broadcastShot :: Env -> Match -> PlayerId -> Phys.Shot -> V2 -> Phys.ShotResult -> IO ()
broadcastShot e m by shot cuePos result = do
  forM_ [m.breaker, m.opponent] $ \who -> do
    v <- viewAs e m who
    e.hub.publish who (Conv.shotPlayed m.matchId by shot cuePos result v)

-- | Fold a shot into the shooter's lifetime counters.
recordStats :: Env -> PlayerId -> Match -> Phys.Shot -> Rules.Verdict -> Phys.ShotResult -> IO ()
recordStats e who before shot verdict result = do
  st <- e.db.readStats who
  let potted = length verdict.vPotted
      fouled = not (null verdict.vFouls)
      run = if potted > 0 && not fouled then st.currentRun + potted else 0
      wasBreak = before.state.msPhase == Rules.AwaitingBreak
      wonNow = case verdict.vOutcome of
        Rules.Won w -> playerOnSide before w == who
        _ -> False
  e.db.writeStats
    who
    st
      { shots = st.shots + 1
      , pots = st.pots + potted
      , fouls = st.fouls + (if fouled then 1 else 0)
      , powerSum = st.powerSum + shot.shotPower
      , cueDistance = st.cueDistance + cueTravel result
      , currentRun = run
      , longestRun = max st.longestRun run
      , breakAndRuns = st.breakAndRuns + (if wasBreak && wonNow then 1 else 0)
      }

-- | Path length of the cue ball over a shot.
--
-- Summed as straight lines between each segment's endpoints. Segments end at
-- every event and every change of regime, so they are short and very nearly
-- straight; the error against the true arc length is far below the
-- millimetre this is reported in.
cueTravel :: Phys.ShotResult -> Double
cueTravel r =
  sum
    [ norm2 (sub2 (endOf s) s.segP0)
    | s <- r.resultSegments
    , s.segBall == Table.cueBall
    ]
  where
    endOf s =
      let dt = s.segTEnd - s.segTStart
       in add2 (add2 s.segP0 (scale2 dt s.segV0)) (scale2 (0.5 * dt * dt) s.segA)
