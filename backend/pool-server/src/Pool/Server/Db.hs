-- | Persistence.
--
-- The schema is derived from these Haskell types by @beam-migrate@ and the
-- queries are checked at compile time by @beam@; there is no hand-written SQL
-- in this project.
--
-- What is stored is the shot log, and that is the source of truth: the
-- simulator is deterministic, so a rack seed and a list of shots reproduce a
-- match frame for frame. Resting ball positions are also kept on the match
-- row, purely so that opening a match does not mean replaying it; if the two
-- ever disagreed, the shot log is right.
module Pool.Server.Db
  ( Db (..)
  , Stats (..)
  , emptyStats
  , PoolDb
  , openDb
  , withDb
  ) where

import Control.Concurrent.MVar (MVar, newMVar, withMVar)
import Control.Monad (when)
import Data.Int (Int32, Int64)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Text (Text)
import Data.Text qualified as T
import Database.Beam
import Database.Beam.Migrate (CheckedDatabaseSettings, defaultMigratableDbSettings, unCheckDatabase)
import Database.Beam.Migrate.Simple (VerificationResult (..), createSchema, verifySchema)
import Database.Beam.Sqlite (Sqlite, SqliteM, runBeamSqlite)
import Database.Beam.Sqlite.Migrate (migrationBackend)
import Data.String (fromString)
import Database.SQLite.Simple (Connection, Only (..), Query, execute_, open, query_)
import Pool.Rules qualified as Rules
import Pool.Server.Domain

-- * Schema

data PlayerT f = PlayerRow
  { playerPublicId :: C f Text
  , playerToken :: C f Text
  , playerCreated :: C f Int64
  , -- | What other players see. Display only: not unique, authenticates
    -- nothing, and never how somebody is found. Empty means "use the words".
    playerNickname :: C f Text
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

instance Table PlayerT where
  data PrimaryKey PlayerT f = PlayerKey (C f Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey = PlayerKey . playerPublicId

data FriendT f = FriendRow
  { friendOwner :: C f Text
  , friendOther :: C f Text
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

instance Table FriendT where
  data PrimaryKey FriendT f = FriendKey (C f Text) (C f Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey r = FriendKey (friendOwner r) (friendOther r)

data MatchT f = MatchRow
  { matchRowId :: C f Text
  , matchBreaker :: C f Text
  , matchOpponent :: C f Text
  , matchSeed :: C f Int64
  , matchPhase :: C f Text
  , matchGroupSide :: C f Text
  , matchGroupKind :: C f Text
  , matchTurn :: C f Text
  , matchBallInHand :: C f Bool
  , matchBehindHead :: C f Bool
  , matchWinner :: C f Text
  , matchBalls :: C f Text
  , matchCreated :: C f Int64
  , matchUpdated :: C f Int64
  , matchShotCount :: C f Int32
  , matchDismissed :: C f Bool
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

instance Table MatchT where
  data PrimaryKey MatchT f = MatchKey (C f Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey = MatchKey . matchRowId

data ShotT f = ShotRow
  { shotMatch :: C f Text
  , shotIndex :: C f Int32
  , shotBy :: C f Text
  , shotAngle :: C f Double
  , shotPower :: C f Double
  , shotSpinX :: C f Double
  , shotSpinY :: C f Double
  , shotCalled :: C f Int32
  , shotCueX :: C f Double
  , shotCueY :: C f Double
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

instance Table ShotT where
  data PrimaryKey ShotT f = ShotKey (C f Text) (C f Int32)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey r = ShotKey (shotMatch r) (shotIndex r)

-- | Records that a client-generated key has already been honoured, so that a
-- retry after a dropped mobile connection returns the original outcome rather
-- than acting twice.
data IdemT f = IdemRow
  { idemKey :: C f Text
  , idemResult :: C f Text
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

instance Table IdemT where
  data PrimaryKey IdemT f = IdemKey (C f Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey = IdemKey . idemKey

-- | Lifetime counters, updated as each shot is adjudicated.
--
-- Kept as running totals rather than derived on demand. Everything here is
-- reproducible by replaying a player's matches, but a player with a hundred
-- matches behind them should not pay for a hundred simulations to look at
-- their pot percentage.
data StatsT f = StatsRow
  { statsPlayer :: C f Text
  , statsShots :: C f Int32
  , statsPots :: C f Int32
  , statsFouls :: C f Int32
  , statsPowerSum :: C f Double
  , statsCueDistance :: C f Double
  , statsLongestRun :: C f Int32
  , statsCurrentRun :: C f Int32
  , statsBreakAndRuns :: C f Int32
  }
  deriving stock (Generic)
  deriving anyclass (Beamable)

instance Table StatsT where
  data PrimaryKey StatsT f = StatsKey (C f Text)
    deriving stock (Generic)
    deriving anyclass (Beamable)
  primaryKey = StatsKey . statsPlayer

data PoolDb f = PoolDb
  { dbPlayers :: f (TableEntity PlayerT)
  , dbFriends :: f (TableEntity FriendT)
  , dbMatches :: f (TableEntity MatchT)
  , dbShots :: f (TableEntity ShotT)
  , dbIdems :: f (TableEntity IdemT)
  , dbStats :: f (TableEntity StatsT)
  }
  deriving stock (Generic)
  deriving anyclass (Database Sqlite)

checkedPoolDb :: CheckedDatabaseSettings Sqlite PoolDb
checkedPoolDb = defaultMigratableDbSettings

poolDb :: DatabaseSettings Sqlite PoolDb
poolDb = unCheckDatabase checkedPoolDb

-- * The capability

-- | Everything the handlers may do to storage, as a record of functions.
--
-- The handlers take this rather than a connection, so the rules and
-- simulation layers stay free of @IO@ and the whole surface that touches disk
-- is visible in one place.
data Db = Db
  { createPlayer :: PlayerId -> Token -> Millis -> IO ()
  , playerByToken :: Token -> IO (Maybe PlayerId)
  , playerExists :: PlayerId -> IO Bool
  , linkFriend :: PlayerId -> PlayerId -> IO ()
  , unlinkFriend :: PlayerId -> PlayerId -> IO ()
  , friendsOf :: PlayerId -> IO [PlayerId]
  , insertMatch :: Match -> IO ()
  , saveMatch :: Match -> IO ()
  , loadMatch :: MatchId -> IO (Maybe Match)
  , matchesFor :: PlayerId -> IO [Match]
  , appendShot :: MatchId -> StoredShot -> IO ()
  , shotsFor :: MatchId -> IO [StoredShot]
  , rememberKey :: Text -> Text -> IO ()
  , recallKey :: Text -> IO (Maybe Text)
  , readStats :: PlayerId -> IO Stats
  , writeStats :: PlayerId -> Stats -> IO ()
  , setNickname :: PlayerId -> Text -> IO ()
  , nicknamesOf :: [PlayerId] -> IO (Map PlayerId Text)
  }

-- | The counter set, kept outside the beam row type so that handlers never
-- touch the schema directly.
data Stats = Stats
  { shots :: Int
  , pots :: Int
  , fouls :: Int
  , powerSum :: Double
  , cueDistance :: Double
  , longestRun :: Int
  , currentRun :: Int
  , breakAndRuns :: Int
  }
  deriving stock (Show)

emptyStats :: Stats
emptyStats =
  Stats
    { shots = 0
    , pots = 0
    , fouls = 0
    , powerSum = 0
    , cueDistance = 0
    , longestRun = 0
    , currentRun = 0
    , breakAndRuns = 0
    }

-- | Schema changes to an existing database, in order.
--
-- The derived schema says what the tables should look like; it cannot say how
-- to get an existing file there without losing what is in it. So each change
-- is written once here and the file records how far it has been brought
-- forward in SQLite's own @user_version@. A fresh database is created from the
-- derived schema and simply starts at the end of this list.
migrations :: [Query]
migrations =
  [ -- VARCHAR rather than TEXT: the two are the same to SQLite, but the
    -- derived schema is written in terms of VARCHAR and verification compares
    -- the declared type rather than the affinity.
    "ALTER TABLE players ADD COLUMN nickname VARCHAR NOT NULL DEFAULT \'\'"
  ]

-- | Open the database, creating the schema if this is a fresh file and
-- bringing an existing one forward otherwise.
openDb :: FilePath -> IO (Connection, Db)
openDb path = do
  conn <- open path
  -- Write-ahead logging keeps a reader from blocking the writer, which
  -- matters because every subscriber holds the connection briefly on each
  -- published event.
  execute_ conn "PRAGMA journal_mode=WAL"
  execute_ conn "PRAGMA foreign_keys=ON"
  fresh <- isFreshDatabase conn
  if fresh
    then do
      runBeamSqlite conn (createSchema migrationBackend checkedPoolDb)
      -- Created from the derived schema, so every change above is already in
      -- it; recording that is what stops them being applied on the next start.
      execute_ conn (stampVersion (length migrations))
    else do
      applied <- schemaVersion conn
      mapM_ (execute_ conn) (drop applied migrations)
      execute_ conn (stampVersion (length migrations))
  runBeamSqlite conn $ do
    verified <- verifySchema migrationBackend checkedPoolDb
    case verified of
      VerificationSucceeded -> pure ()
      VerificationFailed reasons ->
        error ("database schema does not match after migration: " <> show reasons)
  lock <- newMVar conn
  pure (conn, mkDb lock)

-- | A database with no tables in it yet.
isFreshDatabase :: Connection -> IO Bool
isFreshDatabase conn = do
  rows <-
    query_
      conn
      "SELECT count(*) FROM sqlite_master WHERE type = \'table\' AND name NOT LIKE \'sqlite_%\'"
  pure (case rows of [Only (n :: Int)] -> n == 0; _ -> True)

schemaVersion :: Connection -> IO Int
schemaVersion conn = do
  rows <- query_ conn "PRAGMA user_version"
  pure (case rows of [Only n] -> n; _ -> 0)

-- | @user_version@ takes no parameters, hence the splice.
stampVersion :: Int -> Query
stampVersion n = fromString ("PRAGMA user_version = " <> show n)

withDb :: FilePath -> (Db -> IO a) -> IO a
withDb path act = do
  (_, db) <- openDb path
  act db

mkDb :: MVar Connection -> Db
mkDb lock =
  Db
    { createPlayer = \(PlayerId pid) (Token tok) (Millis t) ->
        run $
          runInsert $
            insert (dbPlayers poolDb) $
              insertValues [PlayerRow pid tok t ""]
    , playerByToken = \(Token tok) ->
        fmap (fmap (PlayerId . playerPublicId)) . run . runSelectReturningOne $
          select $
            filter_ (\p -> playerToken p ==. val_ tok) $
              all_ (dbPlayers poolDb)
    , playerExists = \(PlayerId pid) ->
        fmap (not . null) . run . runSelectReturningList $
          select $
            filter_ (\p -> playerPublicId p ==. val_ pid) $
              all_ (dbPlayers poolDb)
    , linkFriend = \(PlayerId owner) (PlayerId other) ->
        run $ do
          existing <-
            runSelectReturningList $
              select $
                filter_ (\f -> friendOwner f ==. val_ owner &&. friendOther f ==. val_ other) $
                  all_ (dbFriends poolDb)
          when (null existing) $
            runInsert $
              insert (dbFriends poolDb) $
                insertValues [FriendRow owner other]
    , unlinkFriend = \(PlayerId owner) (PlayerId other) ->
        run $
          runDelete $
            delete (dbFriends poolDb) $
              \f -> friendOwner f ==. val_ owner &&. friendOther f ==. val_ other
    , friendsOf = \(PlayerId owner) ->
        fmap (map (PlayerId . friendOther)) . run . runSelectReturningList $
          select $
            filter_ (\f -> friendOwner f ==. val_ owner) $
              all_ (dbFriends poolDb)
    , insertMatch = \m ->
        run $ runInsert $ insert (dbMatches poolDb) $ insertValues [toRow m]
    , saveMatch = \m ->
        run $ runUpdate $ save (dbMatches poolDb) (toRow m)
    , loadMatch = \(MatchId mid) ->
        fmap (>>= fromRow) . run . runSelectReturningOne $
          select $
            filter_ (\m -> matchRowId m ==. val_ mid) $
              all_ (dbMatches poolDb)
    , matchesFor = \(PlayerId pid) ->
        fmap (concatMap (maybe [] pure . fromRow)) . run . runSelectReturningList $
          select $
            orderBy_ (desc_ . matchUpdated) $
              filter_ (\m -> matchBreaker m ==. val_ pid ||. matchOpponent m ==. val_ pid) $
                all_ (dbMatches poolDb)
    , appendShot = \(MatchId mid) s ->
        run $
          runInsert $
            insert (dbShots poolDb) $
              insertValues
                [ ShotRow
                    { shotMatch = mid
                    , shotIndex = fromIntegral s.index
                    , shotBy = unPlayerId s.by
                    , shotAngle = s.angle
                    , shotPower = s.power
                    , shotSpinX = s.spinX
                    , shotSpinY = s.spinY
                    , shotCalled = maybe (-1) fromIntegral s.calledPocket
                    , shotCueX = s.cueBallX
                    , shotCueY = s.cueBallY
                    }
                ]
    , shotsFor = \(MatchId mid) ->
        fmap (map fromShotRow) . run . runSelectReturningList $
          select $
            orderBy_ (asc_ . shotIndex) $
              filter_ (\s -> shotMatch s ==. val_ mid) $
                all_ (dbShots poolDb)
    , rememberKey = \k v ->
        run $ do
          existing <-
            runSelectReturningList $
              select $ filter_ (\i -> idemKey i ==. val_ k) $ all_ (dbIdems poolDb)
          when (null existing) $
            runInsert $
              insert (dbIdems poolDb) $
                insertValues [IdemRow k v]
    , recallKey = \k ->
        fmap (fmap idemResult) . run . runSelectReturningOne $
          select $ filter_ (\i -> idemKey i ==. val_ k) $ all_ (dbIdems poolDb)
    , readStats = \(PlayerId pid) ->
        fmap (maybe emptyStats fromStatsRow) . run . runSelectReturningOne $
          select $ filter_ (\r -> statsPlayer r ==. val_ pid) $ all_ (dbStats poolDb)
    , setNickname = \(PlayerId pid) nick ->
        run $
          runUpdate $
            update
              (dbPlayers poolDb)
              (\p -> playerNickname p <-. val_ nick)
              (\p -> playerPublicId p ==. val_ pid)
    , nicknamesOf = \ids ->
        let wanted = map unPlayerId ids
         in fmap
              ( Map.fromList
                  . map (\p -> (PlayerId (playerPublicId p), playerNickname p))
                  . filter (not . T.null . playerNickname)
              )
              . run
              . runSelectReturningList
              $ select
              $ filter_ (\p -> playerPublicId p `in_` map val_ wanted)
              $ all_ (dbPlayers poolDb)
    , writeStats = \(PlayerId pid) st ->
        run $ do
          existing <-
            runSelectReturningList $
              select $ filter_ (\r -> statsPlayer r ==. val_ pid) $ all_ (dbStats poolDb)
          let row = toStatsRow pid st
          if null existing
            then runInsert $ insert (dbStats poolDb) $ insertValues [row]
            else runUpdate $ save (dbStats poolDb) row
    }
  where
    -- SQLite tolerates one writer at a time; serialising here is simpler and
    -- more predictable than discovering it under load.
    run :: SqliteM a -> IO a
    run act = withMVar lock (\conn -> runBeamSqlite conn act)

-- * Row conversions

toRow :: Match -> MatchT Identity
toRow m =
  MatchRow
    { matchRowId = unMatchId m.matchId
    , matchBreaker = unPlayerId m.breaker
    , matchOpponent = unPlayerId m.opponent
    , matchSeed = fromIntegral m.seed
    , matchPhase = phaseName m.state.msPhase
    , matchGroupSide = groupSide m.state.msPhase
    , matchGroupKind = groupKind m.state.msPhase
    , matchTurn = sideName m.state.msTurn
    , matchBallInHand = m.state.msBallInHand
    , matchBehindHead = m.state.msBehindHeadString
    , matchWinner = winnerName m
    , matchBalls = encodeBalls m.state.msBalls
    , matchCreated = unMillis m.createdAt
    , matchUpdated = unMillis m.updatedAt
    , matchShotCount = fromIntegral m.shotCount
    , matchDismissed = m.dismissed
    }

fromRow :: MatchT Identity -> Maybe Match
fromRow r = do
  balls <- decodeBalls (matchBalls r)
  phase <- readPhase (matchPhase r) (matchGroupSide r) (matchGroupKind r) (matchWinner r) (matchBreaker r)
  turn <- readSide (matchTurn r)
  pure
    Match
      { matchId = MatchId (matchRowId r)
      , breaker = PlayerId (matchBreaker r)
      , opponent = PlayerId (matchOpponent r)
      , seed = fromIntegral (matchSeed r)
      , state =
          Rules.MatchState
            { Rules.msPhase = phase
            , Rules.msTurn = turn
            , Rules.msBalls = balls
            , Rules.msBallInHand = matchBallInHand r
            , Rules.msBehindHeadString = matchBehindHead r
            , Rules.msSeed = fromIntegral (matchSeed r)
            }
      , createdAt = Millis (matchCreated r)
      , updatedAt = Millis (matchUpdated r)
      , shotCount = fromIntegral (matchShotCount r)
      , dismissed = matchDismissed r
      }

fromShotRow :: ShotT Identity -> StoredShot
fromShotRow r =
  StoredShot
    { index = fromIntegral (shotIndex r)
    , by = PlayerId (shotBy r)
    , angle = shotAngle r
    , power = shotPower r
    , spinX = shotSpinX r
    , spinY = shotSpinY r
    , calledPocket = if shotCalled r < 0 then Nothing else Just (fromIntegral (shotCalled r))
    , cueBallX = shotCueX r
    , cueBallY = shotCueY r
    }

toStatsRow :: Text -> Stats -> StatsT Identity
toStatsRow pid st =
  StatsRow
    { statsPlayer = pid
    , statsShots = fromIntegral st.shots
    , statsPots = fromIntegral st.pots
    , statsFouls = fromIntegral st.fouls
    , statsPowerSum = st.powerSum
    , statsCueDistance = st.cueDistance
    , statsLongestRun = fromIntegral st.longestRun
    , statsCurrentRun = fromIntegral st.currentRun
    , statsBreakAndRuns = fromIntegral st.breakAndRuns
    }

fromStatsRow :: StatsT Identity -> Stats
fromStatsRow r =
  Stats
    { shots = fromIntegral (statsShots r)
    , pots = fromIntegral (statsPots r)
    , fouls = fromIntegral (statsFouls r)
    , powerSum = statsPowerSum r
    , cueDistance = statsCueDistance r
    , longestRun = fromIntegral (statsLongestRun r)
    , currentRun = fromIntegral (statsCurrentRun r)
    , breakAndRuns = fromIntegral (statsBreakAndRuns r)
    }

phaseName :: Rules.Phase -> Text
phaseName = \case
  Rules.AwaitingBreak -> "break"
  Rules.OpenTable -> "open"
  Rules.Assigned _ _ -> "assigned"
  Rules.Finished _ -> "finished"

groupSide :: Rules.Phase -> Text
groupSide = \case
  Rules.Assigned p _ -> sideName p
  _ -> ""

groupKind :: Rules.Phase -> Text
groupKind = \case
  Rules.Assigned _ Rules.Solids -> "solids"
  Rules.Assigned _ Rules.Stripes -> "stripes"
  _ -> ""

sideName :: Rules.Player -> Text
sideName = \case
  Rules.Breaker -> "breaker"
  Rules.Opponent -> "opponent"

readSide :: Text -> Maybe Rules.Player
readSide = \case
  "breaker" -> Just Rules.Breaker
  "opponent" -> Just Rules.Opponent
  _ -> Nothing

winnerName :: Match -> Text
winnerName m = case m.state.msPhase of
  Rules.Finished p -> unPlayerId (playerOnSide m p)
  _ -> ""

readPhase :: Text -> Text -> Text -> Text -> Text -> Maybe Rules.Phase
readPhase phase side kind winner breakerId = case phase of
  "break" -> Just Rules.AwaitingBreak
  "open" -> Just Rules.OpenTable
  "assigned" -> do
    p <- readSide side
    g <- case kind of
      "solids" -> Just Rules.Solids
      "stripes" -> Just Rules.Stripes
      _ -> Nothing
    pure (Rules.Assigned p g)
  "finished" ->
    Just (Rules.Finished (if winner == breakerId then Rules.Breaker else Rules.Opponent))
  _ -> Nothing
