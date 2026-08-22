-- | Wiring.
--
-- Everything the server can do to the outside world is constructed here and
-- injected as one record, so the rest of the program never reaches for a
-- global and the pure layers never see @IO@ at all.
module Main (main) where

import Data.Text (Text)
import Data.Text qualified as T
import Network.Wai.Handler.Warp qualified as Warp
import Options.Applicative
import Paths_pool_server (getDataFileName)
import Pool.Server.Db (openDb)
import Pool.Server.Env (Env (..), newAiming, realClock, urandom)
import Pool.Server.GrpcWeb (application)
import Pool.Server.Hub (newHub)
import Pool.Server.Id (loadWordlist)
import System.IO (BufferMode (LineBuffering), hSetBuffering, stdout)

data Options = Options
  { webPort :: Int
  , database :: FilePath
  , origins :: [Text]
  , buildId :: Text
  , minClientBuild :: Text
  }

options :: Parser Options
options =
  Options
    <$> option
      auto
      ( long "web-port"
          <> metavar "PORT"
          <> value 8080
          <> showDefault
          <> help "Port serving gRPC-Web to browsers"
      )
    <*> strOption
      ( long "database"
          <> metavar "PATH"
          <> value "pool.sqlite"
          <> showDefault
          <> help "SQLite database file"
      )
    <*> many
      ( T.pack
          <$> strOption
            ( long "allow-origin"
                <> metavar "ORIGIN"
                <> help "Origin permitted by CORS; repeatable"
            )
      )
    <*> ( T.pack
            <$> strOption
              ( long "build-id"
                  <> metavar "ID"
                  <> value "1"
                  <> showDefault
                  <> help "This server's build identifier"
              )
        )
    <*> ( T.pack
            <$> strOption
              ( long "min-client-build"
                  <> metavar "ID"
                  <> value "1"
                  <> showDefault
                  <> help "Oldest client build accepted; older ones are told to update"
              )
        )

main :: IO ()
main = do
  hSetBuffering stdout LineBuffering
  opts <- execParser (info (options <**> helper) (fullDesc <> progDesc "Multiplayer 8-ball server"))
  wordlistPath <- getDataFileName "data/wordlist.txt"
  wordlist <- loadWordlist wordlistPath
  (_, db) <- openDb opts.database
  hub <- newHub
  aiming <- newAiming
  rng <- urandom
  let env =
        Env
          { db = db
          , clock = realClock
          , rng = rng
          , hub = hub
          , aiming = aiming
          , wordlist = wordlist
          , allowedOrigins = opts.origins
          , buildId = opts.buildId
          , minClientBuild = opts.minClientBuild
          }
  putStrLn ("pool-server: gRPC-Web on :" <> show opts.webPort <> ", database " <> opts.database)
  Warp.run opts.webPort (application env)
