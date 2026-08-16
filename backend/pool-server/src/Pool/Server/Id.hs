-- | Minting identities.
--
-- A player is a secret token plus a public three-word name. Three words from
-- the EFF long list give 7776^3, about 4.7e11 — enough that collisions are a
-- formality rather than a concern, and every word is unambiguous when read
-- aloud, which is the whole point of choosing words over a code.
module Pool.Server.Id
  ( Wordlist
  , loadWordlist
  , mintPlayerId
  , mintToken
  , mintMatchId
  , normalisePlayerId
  ) where

import Data.ByteString qualified as BS
import Data.Char (isAlpha, toLower)
import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.IO qualified as TIO
import Data.Vector qualified as V
import Data.Word (Word8)
import Numeric (showHex)
import Pool.Server.Domain (MatchId (..), PlayerId (..), Token (..))

newtype Wordlist = Wordlist (V.Vector Text)

loadWordlist :: FilePath -> IO Wordlist
loadWordlist path = do
  contents <- TIO.readFile path
  let ws = filter (not . T.null) (T.lines contents)
  pure (Wordlist (V.fromList ws))

-- | Three words drawn from the supplied entropy.
--
-- Takes two bytes per word and reduces modulo the list length. The resulting
-- bias is under one part in eight thousand and is irrelevant here: this
-- picks a display name, not a key.
mintPlayerId :: Wordlist -> BS.ByteString -> PlayerId
mintPlayerId (Wordlist ws) entropy =
  PlayerId (T.intercalate "-" (map pick [0, 1, 2]))
  where
    n = V.length ws
    byteAt i = if i < BS.length entropy then fromIntegral (BS.index entropy i) else 0 :: Int
    pick k =
      let hi = byteAt (k * 2)
          lo = byteAt (k * 2 + 1)
       in ws V.! ((hi * 256 + lo) `mod` max 1 n)

-- | The credential. Thirty-two random bytes, hex encoded.
mintToken :: BS.ByteString -> Token
mintToken = Token . hex

mintMatchId :: BS.ByteString -> MatchId
mintMatchId = MatchId . hex

hex :: BS.ByteString -> Text
hex = T.pack . concatMap byte . BS.unpack
  where
    byte :: Word8 -> String
    byte w =
      let s = showHex w ""
       in if length s == 1 then '0' : s else s

-- | Accept whatever the player typed. Case and separators carry no meaning,
-- so a name copied out of a chat message with stray capitals or spaces still
-- resolves.
normalisePlayerId :: Text -> PlayerId
normalisePlayerId raw =
  PlayerId
    . T.intercalate "-"
    . filter (not . T.null)
    . T.split (not . isAlpha)
    . T.pack
    . map toLower
    . T.unpack
    $ raw
