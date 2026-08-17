{- This file was auto-generated from pool/v1/identity.proto by the proto-lens-protoc program. -}
{-# LANGUAGE ScopedTypeVariables, DataKinds, TypeFamilies, UndecidableInstances, GeneralizedNewtypeDeriving, MultiParamTypeClasses, FlexibleContexts, FlexibleInstances, PatternSynonyms, MagicHash, NoImplicitPrelude, DataKinds, BangPatterns, TypeApplications, OverloadedStrings, DerivingStrategies#-}
{-# OPTIONS_GHC -Wno-unused-imports#-}
{-# OPTIONS_GHC -Wno-duplicate-exports#-}
{-# OPTIONS_GHC -Wno-dodgy-exports#-}
module Proto.Pool.V1.Identity (
        Identity(..), MintRequest(), MintResponse(), WhoamiRequest(),
        WhoamiResponse()
    ) where
import qualified Data.ProtoLens.Runtime.Control.DeepSeq as Control.DeepSeq
import qualified Data.ProtoLens.Runtime.Data.ProtoLens.Prism as Data.ProtoLens.Prism
import qualified Data.ProtoLens.Runtime.Prelude as Prelude
import qualified Data.ProtoLens.Runtime.Data.Int as Data.Int
import qualified Data.ProtoLens.Runtime.Data.Monoid as Data.Monoid
import qualified Data.ProtoLens.Runtime.Data.Word as Data.Word
import qualified Data.ProtoLens.Runtime.Data.ProtoLens as Data.ProtoLens
import qualified Data.ProtoLens.Runtime.Data.ProtoLens.Encoding.Bytes as Data.ProtoLens.Encoding.Bytes
import qualified Data.ProtoLens.Runtime.Data.ProtoLens.Encoding.Growing as Data.ProtoLens.Encoding.Growing
import qualified Data.ProtoLens.Runtime.Data.ProtoLens.Encoding.Parser.Unsafe as Data.ProtoLens.Encoding.Parser.Unsafe
import qualified Data.ProtoLens.Runtime.Data.ProtoLens.Encoding.Wire as Data.ProtoLens.Encoding.Wire
import qualified Data.ProtoLens.Runtime.Data.ProtoLens.Field as Data.ProtoLens.Field
import qualified Data.ProtoLens.Runtime.Data.ProtoLens.Message.Enum as Data.ProtoLens.Message.Enum
import qualified Data.ProtoLens.Runtime.Data.ProtoLens.Service.Types as Data.ProtoLens.Service.Types
import qualified Data.ProtoLens.Runtime.Lens.Family2 as Lens.Family2
import qualified Data.ProtoLens.Runtime.Lens.Family2.Unchecked as Lens.Family2.Unchecked
import qualified Data.ProtoLens.Runtime.Data.Text as Data.Text
import qualified Data.ProtoLens.Runtime.Data.Map as Data.Map
import qualified Data.ProtoLens.Runtime.Data.ByteString as Data.ByteString
import qualified Data.ProtoLens.Runtime.Data.ByteString.Char8 as Data.ByteString.Char8
import qualified Data.ProtoLens.Runtime.Data.Text.Encoding as Data.Text.Encoding
import qualified Data.ProtoLens.Runtime.Data.Vector as Data.Vector
import qualified Data.ProtoLens.Runtime.Data.Vector.Generic as Data.Vector.Generic
import qualified Data.ProtoLens.Runtime.Data.Vector.Unboxed as Data.Vector.Unboxed
import qualified Data.ProtoLens.Runtime.Text.Read as Text.Read
{- | Fields :
      -}
data MintRequest
  = MintRequest'_constructor {_MintRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show MintRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Message MintRequest where
  messageName _ = Data.Text.pack "pool.v1.MintRequest"
  packedMessageDescriptor _
    = "\n\
      \\vMintRequest"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag = let in Data.Map.fromList []
  unknownFields
    = Lens.Family2.Unchecked.lens
        _MintRequest'_unknownFields
        (\ x__ y__ -> x__ {_MintRequest'_unknownFields = y__})
  defMessage
    = MintRequest'_constructor {_MintRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          MintRequest -> Data.ProtoLens.Encoding.Bytes.Parser MintRequest
        loop x
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do (let missing = []
                       in
                         if Prelude.null missing then
                             Prelude.return ()
                         else
                             Prelude.fail
                               ((Prelude.++)
                                  "Missing required fields: "
                                  (Prelude.show (missing :: [Prelude.String]))))
                      Prelude.return
                        (Lens.Family2.over
                           Data.ProtoLens.unknownFields (\ !t -> Prelude.reverse t) x)
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "MintRequest"
  buildMessage
    = \ _x
        -> Data.ProtoLens.Encoding.Wire.buildFieldSet
             (Lens.Family2.view Data.ProtoLens.unknownFields _x)
instance Control.DeepSeq.NFData MintRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq (_MintRequest'_unknownFields x__) ()
{- | Fields :
     
         * 'Proto.Pool.V1.Identity_Fields.token' @:: Lens' MintResponse Data.Text.Text@
         * 'Proto.Pool.V1.Identity_Fields.publicId' @:: Lens' MintResponse Data.Text.Text@ -}
data MintResponse
  = MintResponse'_constructor {_MintResponse'token :: !Data.Text.Text,
                               _MintResponse'publicId :: !Data.Text.Text,
                               _MintResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show MintResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField MintResponse "token" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MintResponse'token (\ x__ y__ -> x__ {_MintResponse'token = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MintResponse "publicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MintResponse'publicId
           (\ x__ y__ -> x__ {_MintResponse'publicId = y__}))
        Prelude.id
instance Data.ProtoLens.Message MintResponse where
  messageName _ = Data.Text.pack "pool.v1.MintResponse"
  packedMessageDescriptor _
    = "\n\
      \\fMintResponse\DC2\DC4\n\
      \\ENQtoken\CAN\SOH \SOH(\tR\ENQtoken\DC2\ESC\n\
      \\tpublic_id\CAN\STX \SOH(\tR\bpublicId"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        token__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "token"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"token")) ::
              Data.ProtoLens.FieldDescriptor MintResponse
        publicId__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "public_id"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"publicId")) ::
              Data.ProtoLens.FieldDescriptor MintResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, token__field_descriptor),
           (Data.ProtoLens.Tag 2, publicId__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _MintResponse'_unknownFields
        (\ x__ y__ -> x__ {_MintResponse'_unknownFields = y__})
  defMessage
    = MintResponse'_constructor
        {_MintResponse'token = Data.ProtoLens.fieldDefault,
         _MintResponse'publicId = Data.ProtoLens.fieldDefault,
         _MintResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          MintResponse -> Data.ProtoLens.Encoding.Bytes.Parser MintResponse
        loop x
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do (let missing = []
                       in
                         if Prelude.null missing then
                             Prelude.return ()
                         else
                             Prelude.fail
                               ((Prelude.++)
                                  "Missing required fields: "
                                  (Prelude.show (missing :: [Prelude.String]))))
                      Prelude.return
                        (Lens.Family2.over
                           Data.ProtoLens.unknownFields (\ !t -> Prelude.reverse t) x)
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        10
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "token"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"token") y x)
                        18
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "public_id"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"publicId") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "MintResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v = Lens.Family2.view (Data.ProtoLens.Field.field @"token") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                      ((Prelude..)
                         (\ bs
                            -> (Data.Monoid.<>)
                                 (Data.ProtoLens.Encoding.Bytes.putVarInt
                                    (Prelude.fromIntegral (Data.ByteString.length bs)))
                                 (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                         Data.Text.Encoding.encodeUtf8 _v))
             ((Data.Monoid.<>)
                (let
                   _v = Lens.Family2.view (Data.ProtoLens.Field.field @"publicId") _x
                 in
                   if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                       Data.Monoid.mempty
                   else
                       (Data.Monoid.<>)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 18)
                         ((Prelude..)
                            (\ bs
                               -> (Data.Monoid.<>)
                                    (Data.ProtoLens.Encoding.Bytes.putVarInt
                                       (Prelude.fromIntegral (Data.ByteString.length bs)))
                                    (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                            Data.Text.Encoding.encodeUtf8 _v))
                (Data.ProtoLens.Encoding.Wire.buildFieldSet
                   (Lens.Family2.view Data.ProtoLens.unknownFields _x)))
instance Control.DeepSeq.NFData MintResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_MintResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_MintResponse'token x__)
                (Control.DeepSeq.deepseq (_MintResponse'publicId x__) ()))
{- | Fields :
      -}
data WhoamiRequest
  = WhoamiRequest'_constructor {_WhoamiRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show WhoamiRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Message WhoamiRequest where
  messageName _ = Data.Text.pack "pool.v1.WhoamiRequest"
  packedMessageDescriptor _
    = "\n\
      \\rWhoamiRequest"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag = let in Data.Map.fromList []
  unknownFields
    = Lens.Family2.Unchecked.lens
        _WhoamiRequest'_unknownFields
        (\ x__ y__ -> x__ {_WhoamiRequest'_unknownFields = y__})
  defMessage
    = WhoamiRequest'_constructor {_WhoamiRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          WhoamiRequest -> Data.ProtoLens.Encoding.Bytes.Parser WhoamiRequest
        loop x
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do (let missing = []
                       in
                         if Prelude.null missing then
                             Prelude.return ()
                         else
                             Prelude.fail
                               ((Prelude.++)
                                  "Missing required fields: "
                                  (Prelude.show (missing :: [Prelude.String]))))
                      Prelude.return
                        (Lens.Family2.over
                           Data.ProtoLens.unknownFields (\ !t -> Prelude.reverse t) x)
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "WhoamiRequest"
  buildMessage
    = \ _x
        -> Data.ProtoLens.Encoding.Wire.buildFieldSet
             (Lens.Family2.view Data.ProtoLens.unknownFields _x)
instance Control.DeepSeq.NFData WhoamiRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq (_WhoamiRequest'_unknownFields x__) ()
{- | Fields :
     
         * 'Proto.Pool.V1.Identity_Fields.publicId' @:: Lens' WhoamiResponse Data.Text.Text@ -}
data WhoamiResponse
  = WhoamiResponse'_constructor {_WhoamiResponse'publicId :: !Data.Text.Text,
                                 _WhoamiResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show WhoamiResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField WhoamiResponse "publicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _WhoamiResponse'publicId
           (\ x__ y__ -> x__ {_WhoamiResponse'publicId = y__}))
        Prelude.id
instance Data.ProtoLens.Message WhoamiResponse where
  messageName _ = Data.Text.pack "pool.v1.WhoamiResponse"
  packedMessageDescriptor _
    = "\n\
      \\SOWhoamiResponse\DC2\ESC\n\
      \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        publicId__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "public_id"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"publicId")) ::
              Data.ProtoLens.FieldDescriptor WhoamiResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, publicId__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _WhoamiResponse'_unknownFields
        (\ x__ y__ -> x__ {_WhoamiResponse'_unknownFields = y__})
  defMessage
    = WhoamiResponse'_constructor
        {_WhoamiResponse'publicId = Data.ProtoLens.fieldDefault,
         _WhoamiResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          WhoamiResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser WhoamiResponse
        loop x
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do (let missing = []
                       in
                         if Prelude.null missing then
                             Prelude.return ()
                         else
                             Prelude.fail
                               ((Prelude.++)
                                  "Missing required fields: "
                                  (Prelude.show (missing :: [Prelude.String]))))
                      Prelude.return
                        (Lens.Family2.over
                           Data.ProtoLens.unknownFields (\ !t -> Prelude.reverse t) x)
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        10
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "public_id"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"publicId") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "WhoamiResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v = Lens.Family2.view (Data.ProtoLens.Field.field @"publicId") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                      ((Prelude..)
                         (\ bs
                            -> (Data.Monoid.<>)
                                 (Data.ProtoLens.Encoding.Bytes.putVarInt
                                    (Prelude.fromIntegral (Data.ByteString.length bs)))
                                 (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                         Data.Text.Encoding.encodeUtf8 _v))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData WhoamiResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_WhoamiResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_WhoamiResponse'publicId x__) ())
data Identity = Identity {}
instance Data.ProtoLens.Service.Types.Service Identity where
  type ServiceName Identity = "Identity"
  type ServicePackage Identity = "pool.v1"
  type ServiceMethods Identity = '["mint", "whoami"]
  packedServiceDescriptor _
    = "\n\
      \\bIdentity\DC23\n\
      \\EOTMint\DC2\DC4.pool.v1.MintRequest\SUB\NAK.pool.v1.MintResponse\DC29\n\
      \\ACKWhoami\DC2\SYN.pool.v1.WhoamiRequest\SUB\ETB.pool.v1.WhoamiResponse"
instance Data.ProtoLens.Service.Types.HasMethodImpl Identity "mint" where
  type MethodName Identity "mint" = "Mint"
  type MethodInput Identity "mint" = MintRequest
  type MethodOutput Identity "mint" = MintResponse
  type MethodStreamingType Identity "mint" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Identity "whoami" where
  type MethodName Identity "whoami" = "Whoami"
  type MethodInput Identity "whoami" = WhoamiRequest
  type MethodOutput Identity "whoami" = WhoamiResponse
  type MethodStreamingType Identity "whoami" = 'Data.ProtoLens.Service.Types.NonStreaming
packedFileDescriptor :: Data.ByteString.ByteString
packedFileDescriptor
  = "\n\
    \\SYNpool/v1/identity.proto\DC2\apool.v1\"\r\n\
    \\vMintRequest\"A\n\
    \\fMintResponse\DC2\DC4\n\
    \\ENQtoken\CAN\SOH \SOH(\tR\ENQtoken\DC2\ESC\n\
    \\tpublic_id\CAN\STX \SOH(\tR\bpublicId\"\SI\n\
    \\rWhoamiRequest\"-\n\
    \\SOWhoamiResponse\DC2\ESC\n\
    \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId2z\n\
    \\bIdentity\DC23\n\
    \\EOTMint\DC2\DC4.pool.v1.MintRequest\SUB\NAK.pool.v1.MintResponse\DC29\n\
    \\ACKWhoami\DC2\SYN.pool.v1.WhoamiRequest\SUB\ETB.pool.v1.WhoamiResponseJ\253\b\n\
    \\ACK\DC2\EOT\NUL\NUL \SOH\n\
    \\b\n\
    \\SOH\f\DC2\ETX\NUL\NUL\DC2\n\
    \\b\n\
    \\SOH\STX\DC2\ETX\STX\NUL\DLE\n\
    \\246\STX\n\
    \\STX\ACK\NUL\DC2\EOT\n\
    \\NUL\DLE\SOH\SUB\233\STX Identity is anonymous and device-bound. A player is a server-minted secret\n\
    \ token held in localStorage, plus a public id of three words from the EFF\n\
    \ long wordlist. The token authenticates; the public id is safe to share.\n\
    \\n\
    \ Every other RPC authenticates with the token in the `x-pool-token` metadata\n\
    \ header, and carries the client build id in `x-pool-build`.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\ACK\NUL\SOH\DC2\ETX\n\
    \\b\DLE\n\
    \L\n\
    \\EOT\ACK\NUL\STX\NUL\DC2\ETX\f\STX/\SUB? Called once, on first launch, when the device holds no token.\n\
    \\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\SOH\DC2\ETX\f\ACK\n\
    \\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\STX\DC2\ETX\f\v\SYN\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\ETX\DC2\ETX\f!-\n\
    \\140\SOH\n\
    \\EOT\ACK\NUL\STX\SOH\DC2\ETX\SI\STX5\SUB\DEL Resolves the caller's token to their public id. Also the liveness probe\n\
    \ a client uses to discover that its build is too old.\n\
    \\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\SOH\DC2\ETX\SI\ACK\f\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\STX\DC2\ETX\SI\r\SUB\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\ETX\DC2\ETX\SI%3\n\
    \\t\n\
    \\STX\EOT\NUL\DC2\ETX\DC2\NUL\SYN\n\
    \\n\
    \\n\
    \\ETX\EOT\NUL\SOH\DC2\ETX\DC2\b\DC3\n\
    \\n\
    \\n\
    \\STX\EOT\SOH\DC2\EOT\DC4\NUL\SUB\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\SOH\SOH\DC2\ETX\DC4\b\DC4\n\
    \|\n\
    \\EOT\EOT\SOH\STX\NUL\DC2\ETX\ETB\STX\DC3\SUBo Opaque, 256-bit, base64url. The only credential; never displayed except\n\
    \ through the device-transfer QR code.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\ENQ\DC2\ETX\ETB\STX\b\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\SOH\DC2\ETX\ETB\t\SO\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\ETX\DC2\ETX\ETB\DC1\DC2\n\
    \B\n\
    \\EOT\EOT\SOH\STX\SOH\DC2\ETX\EM\STX\ETB\SUB5 Three words, hyphenated, e.g. \"tulip-badger-anvil\".\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\ENQ\DC2\ETX\EM\STX\b\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\SOH\DC2\ETX\EM\t\DC2\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\ETX\DC2\ETX\EM\NAK\SYN\n\
    \\t\n\
    \\STX\EOT\STX\DC2\ETX\FS\NUL\CAN\n\
    \\n\
    \\n\
    \\ETX\EOT\STX\SOH\DC2\ETX\FS\b\NAK\n\
    \\n\
    \\n\
    \\STX\EOT\ETX\DC2\EOT\RS\NUL \SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\ETX\SOH\DC2\ETX\RS\b\SYN\n\
    \\v\n\
    \\EOT\EOT\ETX\STX\NUL\DC2\ETX\US\STX\ETB\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\ENQ\DC2\ETX\US\STX\b\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\SOH\DC2\ETX\US\t\DC2\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\ETX\DC2\ETX\US\NAK\SYNb\ACKproto3"