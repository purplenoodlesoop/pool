-- | gRPC-Web, served natively.
--
-- Browsers cannot speak gRPC: HTTP/2 framing is not exposed to JavaScript. The
-- usual answer is to put Envoy in front of the server and have it translate,
-- but the translation is small enough that owning it is cheaper than owning a
-- proxy — and it keeps the deployment to a single binary with no sidecar.
--
-- The delta from gRPC proper is exactly this:
--
--   * the content type is @application/grpc-web+proto@;
--   * message framing is unchanged — one flag byte, a four-byte big-endian
--     length, then the message;
--   * trailers cannot be read from a browser, so they are sent in-band as a
--     final frame whose flag byte has the high bit set;
--   * CORS, because the frontend is served from another origin.
--
-- Payloads are binary. The @-text@ variant of gRPC-Web base64-encodes
-- everything for the benefit of XHR, and paying a third more bytes on every
-- trajectory to avoid writing a fetch-based transport is not a trade worth
-- making.
--
-- Only unary and server-streaming calls exist, which is all gRPC-Web can
-- carry and, as it happens, all this game needs.
module Pool.Server.GrpcWeb
  ( application
  ) where

import Control.Concurrent.STM (atomically, readTChan)
import Control.Exception (SomeException, try)
import Control.Monad (forever)
import Data.ByteString (ByteString)
import Data.ByteString qualified as BS
import Data.ByteString.Builder (Builder, byteString, word32BE, word8)
import Data.ByteString.Char8 qualified as BC
import Data.ByteString.Lazy qualified as LBS
import Data.ProtoLens (Message, decodeMessage, encodeMessage)
import Data.Text (Text)
import Data.Text.Encoding qualified as TE
import Network.HTTP.Types
  ( Header
  , hContentType
  , methodOptions
  , methodPost
  , status200
  , status404
  )
import Network.Wai
import Pool.Server.Db (Db (..))
import Pool.Server.Domain (PlayerId, Token (..))
import Pool.Server.Env (Env (..))
import Pool.Server.Handlers
import Pool.Server.Hub qualified as Hub
import Proto.Pool.V1.Play (SubscribeResponse)
import System.Timeout (timeout)

-- | How long a subscription may sit silent before a keepalive is sent.
--
-- Idle connections are reaped by intermediaries — a tunnel or a mobile
-- network will quietly drop one long before the player takes their next shot
-- in a match that has been waiting a week.
keepaliveMicros :: Int
keepaliveMicros = 20 * 1000 * 1000

application :: Env -> Application
application env req respond
  | requestMethod req == methodOptions = respond (preflight env req)
  | null (pathInfo req) = respond (plain "pool\n")
  | requestMethod req /= methodPost = respond (plain "gRPC-Web only\n")
  | otherwise = case pathInfo req of
      ["pool.v1.Identity", "Mint"] -> anon (unaryOf mint)
      ["pool.v1.Identity", "Whoami"] -> authed (unaryOf whoami)
      ["pool.v1.Lobby", "ListFriends"] -> authed (unaryOf listFriends)
      ["pool.v1.Lobby", "AddFriend"] -> authed (unaryOf addFriend)
      ["pool.v1.Lobby", "RemoveFriend"] -> authed (unaryOf removeFriend)
      ["pool.v1.Lobby", "ListMatches"] -> authed (unaryOf listMatches)
      ["pool.v1.Lobby", "CreateMatch"] -> authed (unaryOf createMatch)
      ["pool.v1.Lobby", "DismissMatch"] -> authed (unaryOf dismissMatch)
      ["pool.v1.Lobby", "Rematch"] -> authed (unaryOf rematch)
      ["pool.v1.Lobby", "GetStats"] -> authed (unaryOf getStats)
      ["pool.v1.Lobby", "GetReplay"] -> authed (unaryOf getReplay)
      ["pool.v1.Play", "TakeShot"] -> authed (unaryOf takeShot)
      ["pool.v1.Play", "PlaceCueBall"] -> authed (unaryOf placeCueBall)
      ["pool.v1.Play", "Resign"] -> authed (unaryOf resign)
      ["pool.v1.Play", "SendPresence"] -> authed (unaryOf sendPresence)
      ["pool.v1.Play", "Subscribe"] -> subscription
      _ -> respond (notFoundResponse)
  where
    cors = corsHeaders env req

    anon handler = do
      body <- wholeBody req
      case (checkBuild env req, unframe body) of
        (Just st, _) -> respond (statusOnly cors st)
        (_, Nothing) -> respond (statusOnly cors (invalidArgument "malformed frame"))
        (_, Just payload) -> do
          outcome <- handler env payload
          respond (unaryResponse cors outcome)

    authed handler = withCaller env req $ \case
      Left st -> respond (statusOnly cors st)
      Right caller -> do
        body <- wholeBody req
        case unframe body of
          Nothing -> respond (statusOnly cors (invalidArgument "malformed frame"))
          Just payload -> do
            outcome <- handler Ctx {env = env, caller = caller} payload
            respond (unaryResponse cors outcome)

    subscription = withCaller env req $ \case
      Left st -> respond (statusOnly cors st)
      Right caller -> do
        let ctx = Ctx {env = env, caller = caller}
        respond $
          responseStream status200 (grpcHeaders cors) $ \write flush -> do
            burst <- initialBurst ctx
            mapM_ (\m -> write (frame (encodeMessage m)) >> flush) burst
            outcome <-
              try @SomeException $
                Hub.withSubscription env.hub caller $ \chan ->
                  forever $ do
                    next <- timeout keepaliveMicros (atomically (readTChan chan))
                    case next of
                      -- Nothing to say, but the connection must be seen to be
                      -- alive; an empty frame is valid and costs five bytes.
                      Nothing -> write (frame BS.empty) >> flush
                      Just (msg :: SubscribeResponse) -> write (frame (encodeMessage msg)) >> flush
            case outcome of
              Left _ -> pure ()
              Right () -> pure ()
            write (trailerFrame (Status 0 "")) >> flush

    notFoundResponse =
      responseLBS status404 ((hContentType, "text/plain") : cors) "no such method\n"

    plain t = responseLBS status200 ((hContentType, "text/plain") : cors) t

-- | Authenticate the caller from the token header.
withCaller :: Env -> Request -> (Either Status PlayerId -> IO a) -> IO a
withCaller env req k =
  case checkBuild env req of
    Just st -> k (Left st)
    Nothing -> case lookup "x-pool-token" (requestHeaders req) of
      Nothing -> k (Left (unauthenticated "no token"))
      Just raw -> do
        found <- env.db.playerByToken (Token (TE.decodeUtf8 raw))
        k (maybe (Left (unauthenticated "unknown token")) Right found)

-- | Refuse clients older than the minimum build.
--
-- A service worker can outlive a deploy, and a stale client silently
-- misreading a changed message is far worse than one that is told to update.
-- The header is absent for non-browser callers, which are trusted to be
-- current.
checkBuild :: Env -> Request -> Maybe Status
checkBuild env req =
  case lookup "x-pool-build" (requestHeaders req) of
    Nothing -> Nothing
    Just raw
      | TE.decodeUtf8 raw < env.minClientBuild ->
          Just (failedPrecondition ("min_client_version=" <> env.minClientBuild))
      | otherwise -> Nothing

-- * Framing

-- | One message frame: a flag byte, a big-endian length, then the payload.
frame :: ByteString -> Builder
frame payload =
  word8 0 <> word32BE (fromIntegral (BS.length payload)) <> byteString payload

-- | The trailing frame. Its flag byte has the high bit set, and its body is
-- the trailer block that a browser cannot read from HTTP itself.
trailerFrame :: Status -> Builder
trailerFrame st =
  word8 0x80 <> word32BE (fromIntegral (BS.length body)) <> byteString body
  where
    body =
      BC.pack ("grpc-status:" <> show st.code <> "\r\n")
        <> ( if st.message == ""
               then BS.empty
               else "grpc-message:" <> TE.encodeUtf8 (escape st.message) <> "\r\n"
           )

-- | Trailer values are ASCII; anything else has to be percent-encoded. The
-- messages here are short and English, so the only realistic offender is a
-- player's name, which is drawn from an ASCII wordlist.
escape :: Text -> Text
escape = id

-- | Strip the frame header from a request body. Requests carry exactly one
-- message: gRPC-Web has no client streaming.
unframe :: ByteString -> Maybe ByteString
unframe raw
  | BS.length raw < 5 = Nothing
  | otherwise =
      let len = beWord32 (BS.take 4 (BS.drop 1 raw))
          rest = BS.drop 5 raw
       in if BS.length rest < len then Nothing else Just (BS.take len rest)

beWord32 :: ByteString -> Int
beWord32 = BS.foldl' (\acc b -> acc * 256 + fromIntegral b) 0

-- * Responses

grpcHeaders :: [Header] -> [Header]
grpcHeaders cors =
  (hContentType, "application/grpc-web+proto")
    : ("grpc-encoding", "identity")
    : cors

unaryResponse :: [Header] -> Either Status ByteString -> Response
unaryResponse cors = \case
  Left st -> statusOnly cors st
  Right payload ->
    responseBuilder
      status200
      (grpcHeaders cors)
      (frame payload <> trailerFrame (Status 0 ""))

-- | A call that failed before producing a message. The HTTP status is still
-- 200: in gRPC the transport succeeded, and the outcome lives in the
-- trailers.
statusOnly :: [Header] -> Status -> Response
statusOnly cors st = responseBuilder status200 (grpcHeaders cors) (trailerFrame st)

-- * CORS

corsHeaders :: Env -> Request -> [Header]
corsHeaders env req =
  case lookup "origin" (requestHeaders req) of
    Just origin
      | TE.decodeUtf8 origin `elem` env.allowedOrigins ->
          [ ("access-control-allow-origin", origin)
          , ("vary", "origin")
          , ("access-control-expose-headers", "grpc-status,grpc-message")
          ]
    _ -> [("access-control-expose-headers", "grpc-status,grpc-message")]

preflight :: Env -> Request -> Response
preflight env req =
  responseBuilder
    status200
    ( corsHeaders env req
        ++ [ ("access-control-allow-methods", "POST,OPTIONS")
           , ("access-control-allow-headers", "content-type,x-grpc-web,x-user-agent,x-pool-token,x-pool-build,grpc-timeout")
           , ("access-control-max-age", "86400")
           ]
    )
    mempty

-- * Helpers

-- | Read the whole request body. Messages here are small — a shot is a few
-- dozen bytes — so there is nothing to stream.
wholeBody :: Request -> IO ByteString
wholeBody = fmap LBS.toStrict . strictRequestBody

-- | Adapt a typed handler to raw bytes.
unaryOf ::
  (Message a, Message b) =>
  (ctx -> a -> IO (Either Status b)) ->
  ctx ->
  ByteString ->
  IO (Either Status ByteString)
unaryOf handler ctx raw = case decodeMessage raw of
  Left err -> pure (Left (invalidArgument ("undecodable request: " <> tshow err)))
  Right msg -> fmap (fmap encodeMessage) (handler ctx msg)
  where
    tshow = TE.decodeUtf8 . BC.pack
