-- | Live delivery to subscribed players.
--
-- One stream per player carries events for every match they are in, so a
-- client holds a single connection however many games it has running. The hub
-- is purely in memory and deliberately holds nothing worth keeping: a
-- reconnecting client re-subscribes and is sent current state, so there is no
-- recovery protocol and no replay buffer to get wrong.
--
-- Parameterised over the message type so that this module needs to know
-- nothing about protobuf.
module Pool.Server.Hub
  ( Hub (..)
  , newHub
  , withSubscription
  ) where

import Control.Concurrent.STM
import Control.Exception (bracket)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as M
import Pool.Server.Domain (PlayerId)

data Hub msg = Hub
  { subscribe :: PlayerId -> IO (TChan msg, IO ())
  -- ^ A channel of events for this player, paired with the action that
  -- unsubscribes it. Prefer 'withSubscription', which cannot leak.
  , publish :: PlayerId -> msg -> IO ()
  }

newHub :: IO (Hub msg)
newHub = do
  registry <- newTVarIO (M.empty :: Map PlayerId [TChan msg])
  pure
    Hub
      { subscribe = \pid -> atomically $ do
          chan <- newTChan
          modifyTVar' registry (M.insertWith (++) pid [chan])
          let unsubscribe =
                atomically $
                  modifyTVar' registry (M.adjust (filter (/= chan)) pid)
          pure (chan, unsubscribe)
      , publish = \pid msg -> atomically $ do
          registered <- readTVar registry
          mapM_ (`writeTChan` msg) (M.findWithDefault [] pid registered)
      }

-- | Subscribe for the duration of an action, unsubscribing even if it throws.
-- A leaked subscription would grow the registry forever and, worse, keep an
-- unread channel accumulating every event that player is ever sent.
withSubscription :: Hub msg -> PlayerId -> (TChan msg -> IO a) -> IO a
withSubscription hub pid =
  bracket (hub.subscribe pid) snd . (. fst)
