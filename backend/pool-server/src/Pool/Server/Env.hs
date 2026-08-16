-- | The capability record the handlers run against.
--
-- No effect system, and no @IO@ reaching into the rules or the simulator.
-- Everything the server can do to the outside world is a function held in
-- this record and injected at the edge, so a handler's dependencies are
-- exactly what it reads out of here, and the pure layers stay pure.
module Pool.Server.Env
  ( Clock (..)
  , Rng (..)
  , Env (..)
  , realClock
  , urandom
  ) where

import Control.Concurrent.MVar (newMVar, withMVar)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.Text (Text)
import Data.Time.Clock.POSIX (getPOSIXTime)
import System.IO (IOMode (ReadMode), openBinaryFile)
import Pool.Server.Db (Db)
import Pool.Server.Domain (Millis (..))
import Pool.Server.Hub (Hub)
import Pool.Server.Id (Wordlist)
import Proto.Pool.V1.Play (SubscribeResponse)

newtype Clock = Clock {now :: IO Millis}

newtype Rng = Rng {randomBytes :: Int -> IO ByteString}

data Env = Env
  { db :: Db
  , clock :: Clock
  , rng :: Rng
  , hub :: Hub SubscribeResponse
  , wordlist :: Wordlist
  , allowedOrigins :: [Text]
  -- ^ The frontend is served from a different origin than the API, so this
  -- must name it explicitly; browsers will not take a wildcard for a request
  -- that carries credentials headers.
  , buildId :: Text
  , minClientBuild :: Text
  -- ^ Clients older than this are refused, which is how a service worker
  -- cached across a deploy gets told to update itself.
  }

realClock :: Clock
realClock = Clock (Millis . round . (* 1000) <$> getPOSIXTime)

-- | Entropy straight from the kernel. Tokens are the only credential in the
-- system, so they are not drawn from a userspace PRNG.
--
-- The handle is opened once and kept: @/dev/urandom@ never ends, so it must
-- be read a fixed number of bytes at a time rather than slurped.
urandom :: IO Rng
urandom = do
  h <- openBinaryFile "/dev/urandom" ReadMode
  lock <- newMVar h
  pure (Rng (\n -> withMVar lock (`BS.hGet` n)))
