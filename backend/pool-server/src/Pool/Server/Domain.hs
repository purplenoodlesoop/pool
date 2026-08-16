-- | Server-side domain types.
--
-- Deliberately separate from the generated protobuf types. Proto3 makes
-- every field optional and every message a record of defaults; letting that
-- into the model would mean every handler re-checking invariants the type
-- system should be enforcing. The conversion lives in "Pool.Server.Proto".
module Pool.Server.Domain
  ( PlayerId (..)
  , Token (..)
  , MatchId (..)
  , Millis (..)
  , Match (..)
  , Side (..)
  , sideOf
  , playerOnSide
  , opponentOf
  , StoredShot (..)
  , encodeBalls
  , decodeBalls
  ) where

import Data.IntMap.Strict (IntMap)
import Data.IntMap.Strict qualified as IM
import Data.Int (Int64)
import Data.Text (Text)
import Data.Text qualified as T
import Data.Word (Word64)
import Pool.Geometry (V2 (..), zero2, zero3)
import Pool.Physics.Types (Ball (..), Balls, MotionState (..))
import Pool.Rules qualified as Rules

-- | A player's public identity: three words from the EFF long list, joined by
-- hyphens. Safe to share; it is what you give someone so they can play you.
newtype PlayerId = PlayerId {unPlayerId :: Text}
  deriving stock (Eq, Ord, Show)

-- | The secret that authenticates a player. Never displayed except through
-- the device-transfer QR code, and never accepted from a URL.
newtype Token = Token {unToken :: Text}
  deriving stock (Eq, Ord, Show)

newtype MatchId = MatchId {unMatchId :: Text}
  deriving stock (Eq, Ord, Show)

newtype Millis = Millis {unMillis :: Int64}
  deriving stock (Eq, Ord, Show)

-- | Which seat a player occupies. The rules engine speaks in seats
-- ('Rules.Breaker' and 'Rules.Opponent'); the server maps them to identities.
data Side = SideBreaker | SideOpponent
  deriving stock (Eq, Show)

data Match = Match
  { matchId :: MatchId
  , breaker :: PlayerId
  , opponent :: PlayerId
  , seed :: Word64
  , state :: Rules.MatchState
  , createdAt :: Millis
  , updatedAt :: Millis
  , shotCount :: Int
  , dismissed :: Bool
  }
  deriving stock (Show)

sideOf :: Match -> PlayerId -> Maybe Side
sideOf m p
  | p == m.breaker = Just SideBreaker
  | p == m.opponent = Just SideOpponent
  | otherwise = Nothing

playerOnSide :: Match -> Rules.Player -> PlayerId
playerOnSide m = \case
  Rules.Breaker -> m.breaker
  Rules.Opponent -> m.opponent

opponentOf :: Match -> PlayerId -> PlayerId
opponentOf m p = if p == m.breaker then m.opponent else m.breaker

-- | A shot exactly as it was taken. This and the rack seed are the whole
-- persisted record of play: the simulator is deterministic, so the trajectory
-- is reproducible and is never stored.
data StoredShot = StoredShot
  { index :: Int
  , by :: PlayerId
  , angle :: Double
  , power :: Double
  , spinX :: Double
  , spinY :: Double
  , calledPocket :: Maybe Int
  , cueBallX :: Double
  , cueBallY :: Double
  }
  deriving stock (Show)

-- | Resting ball positions, encoded for a single column.
--
-- Positions at rest are not a trajectory, and caching them saves replaying a
-- whole match on every request. The shot log remains the source of truth: if
-- these two ever disagreed, the shot log is right.
--
-- Format is one ball per @;@ as @id,x,y,pocketed@.
encodeBalls :: Balls -> Text
encodeBalls balls =
  T.intercalate ";" [encodeOne i b | (i, b) <- IM.toList balls]
  where
    encodeOne i b =
      T.intercalate
        ","
        [ T.pack (show i)
        , T.pack (show (v2x b.ballPos))
        , T.pack (show (v2y b.ballPos))
        , if b.ballState == Pocketed then "1" else "0"
        ]

decodeBalls :: Text -> Maybe Balls
decodeBalls txt
  | T.null txt = Just IM.empty
  | otherwise = IM.fromList <$> traverse decodeOne (T.splitOn ";" txt)
  where
    decodeOne piece = case T.splitOn "," piece of
      [i, x, y, p] -> do
        i' <- readMaybeText i
        x' <- readMaybeText x
        y' <- readMaybeText y
        let pocketed = p == "1"
        pure
          ( i'
          , Ball
              { ballPos = V2 x' y'
              , ballVel = zero2
              , ballSpin = zero3
              , ballState = if pocketed then Pocketed else Stationary
              }
          )
      _ -> Nothing

readMaybeText :: (Read a) => Text -> Maybe a
readMaybeText t = case reads (T.unpack t) of
  [(v, "")] -> Just v
  _ -> Nothing
