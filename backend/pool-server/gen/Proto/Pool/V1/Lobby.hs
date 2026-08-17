{- This file was auto-generated from pool/v1/lobby.proto by the proto-lens-protoc program. -}
{-# LANGUAGE ScopedTypeVariables, DataKinds, TypeFamilies, UndecidableInstances, GeneralizedNewtypeDeriving, MultiParamTypeClasses, FlexibleContexts, FlexibleInstances, PatternSynonyms, MagicHash, NoImplicitPrelude, DataKinds, BangPatterns, TypeApplications, OverloadedStrings, DerivingStrategies#-}
{-# OPTIONS_GHC -Wno-unused-imports#-}
{-# OPTIONS_GHC -Wno-duplicate-exports#-}
{-# OPTIONS_GHC -Wno-dodgy-exports#-}
module Proto.Pool.V1.Lobby (
        Lobby(..), AddFriendRequest(), AddFriendResponse(),
        CreateMatchRequest(), CreateMatchResponse(), DismissMatchRequest(),
        DismissMatchResponse(), Friend(), GetReplayRequest(),
        GetReplayResponse(), GetStatsRequest(), GetStatsResponse(),
        HeadToHead(), ListFriendsRequest(), ListFriendsResponse(),
        ListMatchesRequest(), ListMatchesResponse(), PlayerStats(),
        RematchRequest(), RematchResponse(), RemoveFriendRequest(),
        RemoveFriendResponse(), ReplayShot()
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
import qualified Proto.Pool.V1.Common
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.publicId' @:: Lens' AddFriendRequest Data.Text.Text@ -}
data AddFriendRequest
  = AddFriendRequest'_constructor {_AddFriendRequest'publicId :: !Data.Text.Text,
                                   _AddFriendRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show AddFriendRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField AddFriendRequest "publicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _AddFriendRequest'publicId
           (\ x__ y__ -> x__ {_AddFriendRequest'publicId = y__}))
        Prelude.id
instance Data.ProtoLens.Message AddFriendRequest where
  messageName _ = Data.Text.pack "pool.v1.AddFriendRequest"
  packedMessageDescriptor _
    = "\n\
      \\DLEAddFriendRequest\DC2\ESC\n\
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
              Data.ProtoLens.FieldDescriptor AddFriendRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, publicId__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _AddFriendRequest'_unknownFields
        (\ x__ y__ -> x__ {_AddFriendRequest'_unknownFields = y__})
  defMessage
    = AddFriendRequest'_constructor
        {_AddFriendRequest'publicId = Data.ProtoLens.fieldDefault,
         _AddFriendRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          AddFriendRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser AddFriendRequest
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
          (do loop Data.ProtoLens.defMessage) "AddFriendRequest"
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
instance Control.DeepSeq.NFData AddFriendRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_AddFriendRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq (_AddFriendRequest'publicId x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.friend' @:: Lens' AddFriendResponse Friend@
         * 'Proto.Pool.V1.Lobby_Fields.maybe'friend' @:: Lens' AddFriendResponse (Prelude.Maybe Friend)@ -}
data AddFriendResponse
  = AddFriendResponse'_constructor {_AddFriendResponse'friend :: !(Prelude.Maybe Friend),
                                    _AddFriendResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show AddFriendResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField AddFriendResponse "friend" Friend where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _AddFriendResponse'friend
           (\ x__ y__ -> x__ {_AddFriendResponse'friend = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField AddFriendResponse "maybe'friend" (Prelude.Maybe Friend) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _AddFriendResponse'friend
           (\ x__ y__ -> x__ {_AddFriendResponse'friend = y__}))
        Prelude.id
instance Data.ProtoLens.Message AddFriendResponse where
  messageName _ = Data.Text.pack "pool.v1.AddFriendResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC1AddFriendResponse\DC2'\n\
      \\ACKfriend\CAN\SOH \SOH(\v2\SI.pool.v1.FriendR\ACKfriend"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        friend__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "friend"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Friend)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'friend")) ::
              Data.ProtoLens.FieldDescriptor AddFriendResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, friend__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _AddFriendResponse'_unknownFields
        (\ x__ y__ -> x__ {_AddFriendResponse'_unknownFields = y__})
  defMessage
    = AddFriendResponse'_constructor
        {_AddFriendResponse'friend = Prelude.Nothing,
         _AddFriendResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          AddFriendResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser AddFriendResponse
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
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "friend"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"friend") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "AddFriendResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (case
                  Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'friend") _x
              of
                Prelude.Nothing -> Data.Monoid.mempty
                (Prelude.Just _v)
                  -> (Data.Monoid.<>)
                       (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                       ((Prelude..)
                          (\ bs
                             -> (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt
                                     (Prelude.fromIntegral (Data.ByteString.length bs)))
                                  (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                          Data.ProtoLens.encodeMessage _v))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData AddFriendResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_AddFriendResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_AddFriendResponse'friend x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.opponentPublicId' @:: Lens' CreateMatchRequest Data.Text.Text@
         * 'Proto.Pool.V1.Lobby_Fields.idempotencyKey' @:: Lens' CreateMatchRequest Data.Text.Text@ -}
data CreateMatchRequest
  = CreateMatchRequest'_constructor {_CreateMatchRequest'opponentPublicId :: !Data.Text.Text,
                                     _CreateMatchRequest'idempotencyKey :: !Data.Text.Text,
                                     _CreateMatchRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show CreateMatchRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField CreateMatchRequest "opponentPublicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _CreateMatchRequest'opponentPublicId
           (\ x__ y__ -> x__ {_CreateMatchRequest'opponentPublicId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField CreateMatchRequest "idempotencyKey" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _CreateMatchRequest'idempotencyKey
           (\ x__ y__ -> x__ {_CreateMatchRequest'idempotencyKey = y__}))
        Prelude.id
instance Data.ProtoLens.Message CreateMatchRequest where
  messageName _ = Data.Text.pack "pool.v1.CreateMatchRequest"
  packedMessageDescriptor _
    = "\n\
      \\DC2CreateMatchRequest\DC2,\n\
      \\DC2opponent_public_id\CAN\SOH \SOH(\tR\DLEopponentPublicId\DC2'\n\
      \\SIidempotency_key\CAN\STX \SOH(\tR\SOidempotencyKey"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        opponentPublicId__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "opponent_public_id"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"opponentPublicId")) ::
              Data.ProtoLens.FieldDescriptor CreateMatchRequest
        idempotencyKey__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "idempotency_key"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"idempotencyKey")) ::
              Data.ProtoLens.FieldDescriptor CreateMatchRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, opponentPublicId__field_descriptor),
           (Data.ProtoLens.Tag 2, idempotencyKey__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _CreateMatchRequest'_unknownFields
        (\ x__ y__ -> x__ {_CreateMatchRequest'_unknownFields = y__})
  defMessage
    = CreateMatchRequest'_constructor
        {_CreateMatchRequest'opponentPublicId = Data.ProtoLens.fieldDefault,
         _CreateMatchRequest'idempotencyKey = Data.ProtoLens.fieldDefault,
         _CreateMatchRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          CreateMatchRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser CreateMatchRequest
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
                                       "opponent_public_id"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"opponentPublicId") y x)
                        18
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "idempotency_key"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"idempotencyKey") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "CreateMatchRequest"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v
                  = Lens.Family2.view
                      (Data.ProtoLens.Field.field @"opponentPublicId") _x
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
                   _v
                     = Lens.Family2.view
                         (Data.ProtoLens.Field.field @"idempotencyKey") _x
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
instance Control.DeepSeq.NFData CreateMatchRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_CreateMatchRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_CreateMatchRequest'opponentPublicId x__)
                (Control.DeepSeq.deepseq
                   (_CreateMatchRequest'idempotencyKey x__) ()))
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.match' @:: Lens' CreateMatchResponse Proto.Pool.V1.Common.MatchView@
         * 'Proto.Pool.V1.Lobby_Fields.maybe'match' @:: Lens' CreateMatchResponse (Prelude.Maybe Proto.Pool.V1.Common.MatchView)@ -}
data CreateMatchResponse
  = CreateMatchResponse'_constructor {_CreateMatchResponse'match :: !(Prelude.Maybe Proto.Pool.V1.Common.MatchView),
                                      _CreateMatchResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show CreateMatchResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField CreateMatchResponse "match" Proto.Pool.V1.Common.MatchView where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _CreateMatchResponse'match
           (\ x__ y__ -> x__ {_CreateMatchResponse'match = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField CreateMatchResponse "maybe'match" (Prelude.Maybe Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _CreateMatchResponse'match
           (\ x__ y__ -> x__ {_CreateMatchResponse'match = y__}))
        Prelude.id
instance Data.ProtoLens.Message CreateMatchResponse where
  messageName _ = Data.Text.pack "pool.v1.CreateMatchResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC3CreateMatchResponse\DC2(\n\
      \\ENQmatch\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewR\ENQmatch"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        match__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "match"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'match")) ::
              Data.ProtoLens.FieldDescriptor CreateMatchResponse
      in
        Data.Map.fromList [(Data.ProtoLens.Tag 1, match__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _CreateMatchResponse'_unknownFields
        (\ x__ y__ -> x__ {_CreateMatchResponse'_unknownFields = y__})
  defMessage
    = CreateMatchResponse'_constructor
        {_CreateMatchResponse'match = Prelude.Nothing,
         _CreateMatchResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          CreateMatchResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser CreateMatchResponse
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
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "match"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"match") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "CreateMatchResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (case
                  Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'match") _x
              of
                Prelude.Nothing -> Data.Monoid.mempty
                (Prelude.Just _v)
                  -> (Data.Monoid.<>)
                       (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                       ((Prelude..)
                          (\ bs
                             -> (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt
                                     (Prelude.fromIntegral (Data.ByteString.length bs)))
                                  (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                          Data.ProtoLens.encodeMessage _v))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData CreateMatchResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_CreateMatchResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_CreateMatchResponse'match x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.matchId' @:: Lens' DismissMatchRequest Data.Text.Text@ -}
data DismissMatchRequest
  = DismissMatchRequest'_constructor {_DismissMatchRequest'matchId :: !Data.Text.Text,
                                      _DismissMatchRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show DismissMatchRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField DismissMatchRequest "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _DismissMatchRequest'matchId
           (\ x__ y__ -> x__ {_DismissMatchRequest'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Message DismissMatchRequest where
  messageName _ = Data.Text.pack "pool.v1.DismissMatchRequest"
  packedMessageDescriptor _
    = "\n\
      \\DC3DismissMatchRequest\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        matchId__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "match_id"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"matchId")) ::
              Data.ProtoLens.FieldDescriptor DismissMatchRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _DismissMatchRequest'_unknownFields
        (\ x__ y__ -> x__ {_DismissMatchRequest'_unknownFields = y__})
  defMessage
    = DismissMatchRequest'_constructor
        {_DismissMatchRequest'matchId = Data.ProtoLens.fieldDefault,
         _DismissMatchRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          DismissMatchRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser DismissMatchRequest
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
                                       "match_id"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"matchId") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "DismissMatchRequest"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v = Lens.Family2.view (Data.ProtoLens.Field.field @"matchId") _x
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
instance Control.DeepSeq.NFData DismissMatchRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_DismissMatchRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq (_DismissMatchRequest'matchId x__) ())
{- | Fields :
      -}
data DismissMatchResponse
  = DismissMatchResponse'_constructor {_DismissMatchResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show DismissMatchResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Message DismissMatchResponse where
  messageName _ = Data.Text.pack "pool.v1.DismissMatchResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC4DismissMatchResponse"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag = let in Data.Map.fromList []
  unknownFields
    = Lens.Family2.Unchecked.lens
        _DismissMatchResponse'_unknownFields
        (\ x__ y__ -> x__ {_DismissMatchResponse'_unknownFields = y__})
  defMessage
    = DismissMatchResponse'_constructor
        {_DismissMatchResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          DismissMatchResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser DismissMatchResponse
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
          (do loop Data.ProtoLens.defMessage) "DismissMatchResponse"
  buildMessage
    = \ _x
        -> Data.ProtoLens.Encoding.Wire.buildFieldSet
             (Lens.Family2.view Data.ProtoLens.unknownFields _x)
instance Control.DeepSeq.NFData DismissMatchResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_DismissMatchResponse'_unknownFields x__) ()
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.publicId' @:: Lens' Friend Data.Text.Text@
         * 'Proto.Pool.V1.Lobby_Fields.matchesAwaitingYou' @:: Lens' Friend Data.Word.Word32@ -}
data Friend
  = Friend'_constructor {_Friend'publicId :: !Data.Text.Text,
                         _Friend'matchesAwaitingYou :: !Data.Word.Word32,
                         _Friend'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show Friend where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField Friend "publicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Friend'publicId (\ x__ y__ -> x__ {_Friend'publicId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Friend "matchesAwaitingYou" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Friend'matchesAwaitingYou
           (\ x__ y__ -> x__ {_Friend'matchesAwaitingYou = y__}))
        Prelude.id
instance Data.ProtoLens.Message Friend where
  messageName _ = Data.Text.pack "pool.v1.Friend"
  packedMessageDescriptor _
    = "\n\
      \\ACKFriend\DC2\ESC\n\
      \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId\DC20\n\
      \\DC4matches_awaiting_you\CAN\STX \SOH(\rR\DC2matchesAwaitingYou"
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
              Data.ProtoLens.FieldDescriptor Friend
        matchesAwaitingYou__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "matches_awaiting_you"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"matchesAwaitingYou")) ::
              Data.ProtoLens.FieldDescriptor Friend
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, publicId__field_descriptor),
           (Data.ProtoLens.Tag 2, matchesAwaitingYou__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _Friend'_unknownFields
        (\ x__ y__ -> x__ {_Friend'_unknownFields = y__})
  defMessage
    = Friend'_constructor
        {_Friend'publicId = Data.ProtoLens.fieldDefault,
         _Friend'matchesAwaitingYou = Data.ProtoLens.fieldDefault,
         _Friend'_unknownFields = []}
  parseMessage
    = let
        loop :: Friend -> Data.ProtoLens.Encoding.Bytes.Parser Friend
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
                        16
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "matches_awaiting_you"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"matchesAwaitingYou") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "Friend"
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
             ((Data.Monoid.<>)
                (let
                   _v
                     = Lens.Family2.view
                         (Data.ProtoLens.Field.field @"matchesAwaitingYou") _x
                 in
                   if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                       Data.Monoid.mempty
                   else
                       (Data.Monoid.<>)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 16)
                         ((Prelude..)
                            Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
                (Data.ProtoLens.Encoding.Wire.buildFieldSet
                   (Lens.Family2.view Data.ProtoLens.unknownFields _x)))
instance Control.DeepSeq.NFData Friend where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_Friend'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_Friend'publicId x__)
                (Control.DeepSeq.deepseq (_Friend'matchesAwaitingYou x__) ()))
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.matchId' @:: Lens' GetReplayRequest Data.Text.Text@ -}
data GetReplayRequest
  = GetReplayRequest'_constructor {_GetReplayRequest'matchId :: !Data.Text.Text,
                                   _GetReplayRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show GetReplayRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField GetReplayRequest "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetReplayRequest'matchId
           (\ x__ y__ -> x__ {_GetReplayRequest'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Message GetReplayRequest where
  messageName _ = Data.Text.pack "pool.v1.GetReplayRequest"
  packedMessageDescriptor _
    = "\n\
      \\DLEGetReplayRequest\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        matchId__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "match_id"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"matchId")) ::
              Data.ProtoLens.FieldDescriptor GetReplayRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _GetReplayRequest'_unknownFields
        (\ x__ y__ -> x__ {_GetReplayRequest'_unknownFields = y__})
  defMessage
    = GetReplayRequest'_constructor
        {_GetReplayRequest'matchId = Data.ProtoLens.fieldDefault,
         _GetReplayRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          GetReplayRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser GetReplayRequest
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
                                       "match_id"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"matchId") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "GetReplayRequest"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v = Lens.Family2.view (Data.ProtoLens.Field.field @"matchId") _x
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
instance Control.DeepSeq.NFData GetReplayRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_GetReplayRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq (_GetReplayRequest'matchId x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.matchId' @:: Lens' GetReplayResponse Data.Text.Text@
         * 'Proto.Pool.V1.Lobby_Fields.rackSeed' @:: Lens' GetReplayResponse Data.Word.Word64@
         * 'Proto.Pool.V1.Lobby_Fields.breaker' @:: Lens' GetReplayResponse Data.Text.Text@
         * 'Proto.Pool.V1.Lobby_Fields.shots' @:: Lens' GetReplayResponse [ReplayShot]@
         * 'Proto.Pool.V1.Lobby_Fields.vec'shots' @:: Lens' GetReplayResponse (Data.Vector.Vector ReplayShot)@
         * 'Proto.Pool.V1.Lobby_Fields.finalState' @:: Lens' GetReplayResponse Proto.Pool.V1.Common.MatchView@
         * 'Proto.Pool.V1.Lobby_Fields.maybe'finalState' @:: Lens' GetReplayResponse (Prelude.Maybe Proto.Pool.V1.Common.MatchView)@ -}
data GetReplayResponse
  = GetReplayResponse'_constructor {_GetReplayResponse'matchId :: !Data.Text.Text,
                                    _GetReplayResponse'rackSeed :: !Data.Word.Word64,
                                    _GetReplayResponse'breaker :: !Data.Text.Text,
                                    _GetReplayResponse'shots :: !(Data.Vector.Vector ReplayShot),
                                    _GetReplayResponse'finalState :: !(Prelude.Maybe Proto.Pool.V1.Common.MatchView),
                                    _GetReplayResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show GetReplayResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField GetReplayResponse "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetReplayResponse'matchId
           (\ x__ y__ -> x__ {_GetReplayResponse'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField GetReplayResponse "rackSeed" Data.Word.Word64 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetReplayResponse'rackSeed
           (\ x__ y__ -> x__ {_GetReplayResponse'rackSeed = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField GetReplayResponse "breaker" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetReplayResponse'breaker
           (\ x__ y__ -> x__ {_GetReplayResponse'breaker = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField GetReplayResponse "shots" [ReplayShot] where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetReplayResponse'shots
           (\ x__ y__ -> x__ {_GetReplayResponse'shots = y__}))
        (Lens.Family2.Unchecked.lens
           Data.Vector.Generic.toList
           (\ _ y__ -> Data.Vector.Generic.fromList y__))
instance Data.ProtoLens.Field.HasField GetReplayResponse "vec'shots" (Data.Vector.Vector ReplayShot) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetReplayResponse'shots
           (\ x__ y__ -> x__ {_GetReplayResponse'shots = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField GetReplayResponse "finalState" Proto.Pool.V1.Common.MatchView where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetReplayResponse'finalState
           (\ x__ y__ -> x__ {_GetReplayResponse'finalState = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField GetReplayResponse "maybe'finalState" (Prelude.Maybe Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetReplayResponse'finalState
           (\ x__ y__ -> x__ {_GetReplayResponse'finalState = y__}))
        Prelude.id
instance Data.ProtoLens.Message GetReplayResponse where
  messageName _ = Data.Text.pack "pool.v1.GetReplayResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC1GetReplayResponse\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\ESC\n\
      \\track_seed\CAN\STX \SOH(\EOTR\brackSeed\DC2\CAN\n\
      \\abreaker\CAN\ETX \SOH(\tR\abreaker\DC2)\n\
      \\ENQshots\CAN\EOT \ETX(\v2\DC3.pool.v1.ReplayShotR\ENQshots\DC23\n\
      \\vfinal_state\CAN\ENQ \SOH(\v2\DC2.pool.v1.MatchViewR\n\
      \finalState"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        matchId__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "match_id"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"matchId")) ::
              Data.ProtoLens.FieldDescriptor GetReplayResponse
        rackSeed__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "rack_seed"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt64Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word64)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"rackSeed")) ::
              Data.ProtoLens.FieldDescriptor GetReplayResponse
        breaker__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "breaker"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"breaker")) ::
              Data.ProtoLens.FieldDescriptor GetReplayResponse
        shots__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "shots"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor ReplayShot)
              (Data.ProtoLens.RepeatedField
                 Data.ProtoLens.Unpacked (Data.ProtoLens.Field.field @"shots")) ::
              Data.ProtoLens.FieldDescriptor GetReplayResponse
        finalState__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "final_state"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'finalState")) ::
              Data.ProtoLens.FieldDescriptor GetReplayResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor),
           (Data.ProtoLens.Tag 2, rackSeed__field_descriptor),
           (Data.ProtoLens.Tag 3, breaker__field_descriptor),
           (Data.ProtoLens.Tag 4, shots__field_descriptor),
           (Data.ProtoLens.Tag 5, finalState__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _GetReplayResponse'_unknownFields
        (\ x__ y__ -> x__ {_GetReplayResponse'_unknownFields = y__})
  defMessage
    = GetReplayResponse'_constructor
        {_GetReplayResponse'matchId = Data.ProtoLens.fieldDefault,
         _GetReplayResponse'rackSeed = Data.ProtoLens.fieldDefault,
         _GetReplayResponse'breaker = Data.ProtoLens.fieldDefault,
         _GetReplayResponse'shots = Data.Vector.Generic.empty,
         _GetReplayResponse'finalState = Prelude.Nothing,
         _GetReplayResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          GetReplayResponse
          -> Data.ProtoLens.Encoding.Growing.Growing Data.Vector.Vector Data.ProtoLens.Encoding.Growing.RealWorld ReplayShot
             -> Data.ProtoLens.Encoding.Bytes.Parser GetReplayResponse
        loop x mutable'shots
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do frozen'shots <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                        (Data.ProtoLens.Encoding.Growing.unsafeFreeze mutable'shots)
                      (let missing = []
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
                           Data.ProtoLens.unknownFields (\ !t -> Prelude.reverse t)
                           (Lens.Family2.set
                              (Data.ProtoLens.Field.field @"vec'shots") frozen'shots x))
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        10
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "match_id"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"matchId") y x)
                                  mutable'shots
                        16
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       Data.ProtoLens.Encoding.Bytes.getVarInt "rack_seed"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"rackSeed") y x)
                                  mutable'shots
                        26
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "breaker"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"breaker") y x)
                                  mutable'shots
                        34
                          -> do !y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                        (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                            Data.ProtoLens.Encoding.Bytes.isolate
                                              (Prelude.fromIntegral len)
                                              Data.ProtoLens.parseMessage)
                                        "shots"
                                v <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                       (Data.ProtoLens.Encoding.Growing.append mutable'shots y)
                                loop x v
                        42
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "final_state"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"finalState") y x)
                                  mutable'shots
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
                                  mutable'shots
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do mutable'shots <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                 Data.ProtoLens.Encoding.Growing.new
              loop Data.ProtoLens.defMessage mutable'shots)
          "GetReplayResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v = Lens.Family2.view (Data.ProtoLens.Field.field @"matchId") _x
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
                   _v = Lens.Family2.view (Data.ProtoLens.Field.field @"rackSeed") _x
                 in
                   if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                       Data.Monoid.mempty
                   else
                       (Data.Monoid.<>)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 16)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt _v))
                ((Data.Monoid.<>)
                   (let
                      _v = Lens.Family2.view (Data.ProtoLens.Field.field @"breaker") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 26)
                            ((Prelude..)
                               (\ bs
                                  -> (Data.Monoid.<>)
                                       (Data.ProtoLens.Encoding.Bytes.putVarInt
                                          (Prelude.fromIntegral (Data.ByteString.length bs)))
                                       (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                               Data.Text.Encoding.encodeUtf8 _v))
                   ((Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.foldMapBuilder
                         (\ _v
                            -> (Data.Monoid.<>)
                                 (Data.ProtoLens.Encoding.Bytes.putVarInt 34)
                                 ((Prelude..)
                                    (\ bs
                                       -> (Data.Monoid.<>)
                                            (Data.ProtoLens.Encoding.Bytes.putVarInt
                                               (Prelude.fromIntegral (Data.ByteString.length bs)))
                                            (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                    Data.ProtoLens.encodeMessage _v))
                         (Lens.Family2.view (Data.ProtoLens.Field.field @"vec'shots") _x))
                      ((Data.Monoid.<>)
                         (case
                              Lens.Family2.view
                                (Data.ProtoLens.Field.field @"maybe'finalState") _x
                          of
                            Prelude.Nothing -> Data.Monoid.mempty
                            (Prelude.Just _v)
                              -> (Data.Monoid.<>)
                                   (Data.ProtoLens.Encoding.Bytes.putVarInt 42)
                                   ((Prelude..)
                                      (\ bs
                                         -> (Data.Monoid.<>)
                                              (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                 (Prelude.fromIntegral (Data.ByteString.length bs)))
                                              (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                      Data.ProtoLens.encodeMessage _v))
                         (Data.ProtoLens.Encoding.Wire.buildFieldSet
                            (Lens.Family2.view Data.ProtoLens.unknownFields _x))))))
instance Control.DeepSeq.NFData GetReplayResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_GetReplayResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_GetReplayResponse'matchId x__)
                (Control.DeepSeq.deepseq
                   (_GetReplayResponse'rackSeed x__)
                   (Control.DeepSeq.deepseq
                      (_GetReplayResponse'breaker x__)
                      (Control.DeepSeq.deepseq
                         (_GetReplayResponse'shots x__)
                         (Control.DeepSeq.deepseq
                            (_GetReplayResponse'finalState x__) ())))))
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.publicId' @:: Lens' GetStatsRequest Data.Text.Text@ -}
data GetStatsRequest
  = GetStatsRequest'_constructor {_GetStatsRequest'publicId :: !Data.Text.Text,
                                  _GetStatsRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show GetStatsRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField GetStatsRequest "publicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetStatsRequest'publicId
           (\ x__ y__ -> x__ {_GetStatsRequest'publicId = y__}))
        Prelude.id
instance Data.ProtoLens.Message GetStatsRequest where
  messageName _ = Data.Text.pack "pool.v1.GetStatsRequest"
  packedMessageDescriptor _
    = "\n\
      \\SIGetStatsRequest\DC2\ESC\n\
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
              Data.ProtoLens.FieldDescriptor GetStatsRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, publicId__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _GetStatsRequest'_unknownFields
        (\ x__ y__ -> x__ {_GetStatsRequest'_unknownFields = y__})
  defMessage
    = GetStatsRequest'_constructor
        {_GetStatsRequest'publicId = Data.ProtoLens.fieldDefault,
         _GetStatsRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          GetStatsRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser GetStatsRequest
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
          (do loop Data.ProtoLens.defMessage) "GetStatsRequest"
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
instance Control.DeepSeq.NFData GetStatsRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_GetStatsRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq (_GetStatsRequest'publicId x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.stats' @:: Lens' GetStatsResponse PlayerStats@
         * 'Proto.Pool.V1.Lobby_Fields.maybe'stats' @:: Lens' GetStatsResponse (Prelude.Maybe PlayerStats)@
         * 'Proto.Pool.V1.Lobby_Fields.headToHead' @:: Lens' GetStatsResponse [HeadToHead]@
         * 'Proto.Pool.V1.Lobby_Fields.vec'headToHead' @:: Lens' GetStatsResponse (Data.Vector.Vector HeadToHead)@ -}
data GetStatsResponse
  = GetStatsResponse'_constructor {_GetStatsResponse'stats :: !(Prelude.Maybe PlayerStats),
                                   _GetStatsResponse'headToHead :: !(Data.Vector.Vector HeadToHead),
                                   _GetStatsResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show GetStatsResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField GetStatsResponse "stats" PlayerStats where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetStatsResponse'stats
           (\ x__ y__ -> x__ {_GetStatsResponse'stats = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField GetStatsResponse "maybe'stats" (Prelude.Maybe PlayerStats) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetStatsResponse'stats
           (\ x__ y__ -> x__ {_GetStatsResponse'stats = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField GetStatsResponse "headToHead" [HeadToHead] where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetStatsResponse'headToHead
           (\ x__ y__ -> x__ {_GetStatsResponse'headToHead = y__}))
        (Lens.Family2.Unchecked.lens
           Data.Vector.Generic.toList
           (\ _ y__ -> Data.Vector.Generic.fromList y__))
instance Data.ProtoLens.Field.HasField GetStatsResponse "vec'headToHead" (Data.Vector.Vector HeadToHead) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _GetStatsResponse'headToHead
           (\ x__ y__ -> x__ {_GetStatsResponse'headToHead = y__}))
        Prelude.id
instance Data.ProtoLens.Message GetStatsResponse where
  messageName _ = Data.Text.pack "pool.v1.GetStatsResponse"
  packedMessageDescriptor _
    = "\n\
      \\DLEGetStatsResponse\DC2*\n\
      \\ENQstats\CAN\SOH \SOH(\v2\DC4.pool.v1.PlayerStatsR\ENQstats\DC25\n\
      \\fhead_to_head\CAN\STX \ETX(\v2\DC3.pool.v1.HeadToHeadR\n\
      \headToHead"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        stats__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "stats"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor PlayerStats)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'stats")) ::
              Data.ProtoLens.FieldDescriptor GetStatsResponse
        headToHead__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "head_to_head"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor HeadToHead)
              (Data.ProtoLens.RepeatedField
                 Data.ProtoLens.Unpacked
                 (Data.ProtoLens.Field.field @"headToHead")) ::
              Data.ProtoLens.FieldDescriptor GetStatsResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, stats__field_descriptor),
           (Data.ProtoLens.Tag 2, headToHead__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _GetStatsResponse'_unknownFields
        (\ x__ y__ -> x__ {_GetStatsResponse'_unknownFields = y__})
  defMessage
    = GetStatsResponse'_constructor
        {_GetStatsResponse'stats = Prelude.Nothing,
         _GetStatsResponse'headToHead = Data.Vector.Generic.empty,
         _GetStatsResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          GetStatsResponse
          -> Data.ProtoLens.Encoding.Growing.Growing Data.Vector.Vector Data.ProtoLens.Encoding.Growing.RealWorld HeadToHead
             -> Data.ProtoLens.Encoding.Bytes.Parser GetStatsResponse
        loop x mutable'headToHead
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do frozen'headToHead <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                             (Data.ProtoLens.Encoding.Growing.unsafeFreeze
                                                mutable'headToHead)
                      (let missing = []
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
                           Data.ProtoLens.unknownFields (\ !t -> Prelude.reverse t)
                           (Lens.Family2.set
                              (Data.ProtoLens.Field.field @"vec'headToHead") frozen'headToHead
                              x))
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        10
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "stats"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"stats") y x)
                                  mutable'headToHead
                        18
                          -> do !y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                        (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                            Data.ProtoLens.Encoding.Bytes.isolate
                                              (Prelude.fromIntegral len)
                                              Data.ProtoLens.parseMessage)
                                        "head_to_head"
                                v <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                       (Data.ProtoLens.Encoding.Growing.append mutable'headToHead y)
                                loop x v
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
                                  mutable'headToHead
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do mutable'headToHead <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                      Data.ProtoLens.Encoding.Growing.new
              loop Data.ProtoLens.defMessage mutable'headToHead)
          "GetStatsResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (case
                  Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'stats") _x
              of
                Prelude.Nothing -> Data.Monoid.mempty
                (Prelude.Just _v)
                  -> (Data.Monoid.<>)
                       (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                       ((Prelude..)
                          (\ bs
                             -> (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt
                                     (Prelude.fromIntegral (Data.ByteString.length bs)))
                                  (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                          Data.ProtoLens.encodeMessage _v))
             ((Data.Monoid.<>)
                (Data.ProtoLens.Encoding.Bytes.foldMapBuilder
                   (\ _v
                      -> (Data.Monoid.<>)
                           (Data.ProtoLens.Encoding.Bytes.putVarInt 18)
                           ((Prelude..)
                              (\ bs
                                 -> (Data.Monoid.<>)
                                      (Data.ProtoLens.Encoding.Bytes.putVarInt
                                         (Prelude.fromIntegral (Data.ByteString.length bs)))
                                      (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                              Data.ProtoLens.encodeMessage _v))
                   (Lens.Family2.view
                      (Data.ProtoLens.Field.field @"vec'headToHead") _x))
                (Data.ProtoLens.Encoding.Wire.buildFieldSet
                   (Lens.Family2.view Data.ProtoLens.unknownFields _x)))
instance Control.DeepSeq.NFData GetStatsResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_GetStatsResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_GetStatsResponse'stats x__)
                (Control.DeepSeq.deepseq (_GetStatsResponse'headToHead x__) ()))
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.opponentPublicId' @:: Lens' HeadToHead Data.Text.Text@
         * 'Proto.Pool.V1.Lobby_Fields.won' @:: Lens' HeadToHead Data.Word.Word32@
         * 'Proto.Pool.V1.Lobby_Fields.lost' @:: Lens' HeadToHead Data.Word.Word32@ -}
data HeadToHead
  = HeadToHead'_constructor {_HeadToHead'opponentPublicId :: !Data.Text.Text,
                             _HeadToHead'won :: !Data.Word.Word32,
                             _HeadToHead'lost :: !Data.Word.Word32,
                             _HeadToHead'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show HeadToHead where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField HeadToHead "opponentPublicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _HeadToHead'opponentPublicId
           (\ x__ y__ -> x__ {_HeadToHead'opponentPublicId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField HeadToHead "won" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _HeadToHead'won (\ x__ y__ -> x__ {_HeadToHead'won = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField HeadToHead "lost" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _HeadToHead'lost (\ x__ y__ -> x__ {_HeadToHead'lost = y__}))
        Prelude.id
instance Data.ProtoLens.Message HeadToHead where
  messageName _ = Data.Text.pack "pool.v1.HeadToHead"
  packedMessageDescriptor _
    = "\n\
      \\n\
      \HeadToHead\DC2,\n\
      \\DC2opponent_public_id\CAN\SOH \SOH(\tR\DLEopponentPublicId\DC2\DLE\n\
      \\ETXwon\CAN\STX \SOH(\rR\ETXwon\DC2\DC2\n\
      \\EOTlost\CAN\ETX \SOH(\rR\EOTlost"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        opponentPublicId__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "opponent_public_id"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"opponentPublicId")) ::
              Data.ProtoLens.FieldDescriptor HeadToHead
        won__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "won"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"won")) ::
              Data.ProtoLens.FieldDescriptor HeadToHead
        lost__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "lost"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"lost")) ::
              Data.ProtoLens.FieldDescriptor HeadToHead
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, opponentPublicId__field_descriptor),
           (Data.ProtoLens.Tag 2, won__field_descriptor),
           (Data.ProtoLens.Tag 3, lost__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _HeadToHead'_unknownFields
        (\ x__ y__ -> x__ {_HeadToHead'_unknownFields = y__})
  defMessage
    = HeadToHead'_constructor
        {_HeadToHead'opponentPublicId = Data.ProtoLens.fieldDefault,
         _HeadToHead'won = Data.ProtoLens.fieldDefault,
         _HeadToHead'lost = Data.ProtoLens.fieldDefault,
         _HeadToHead'_unknownFields = []}
  parseMessage
    = let
        loop ::
          HeadToHead -> Data.ProtoLens.Encoding.Bytes.Parser HeadToHead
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
                                       "opponent_public_id"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"opponentPublicId") y x)
                        16
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "won"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"won") y x)
                        24
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "lost"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"lost") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "HeadToHead"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v
                  = Lens.Family2.view
                      (Data.ProtoLens.Field.field @"opponentPublicId") _x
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
                (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"won") _x
                 in
                   if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                       Data.Monoid.mempty
                   else
                       (Data.Monoid.<>)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 16)
                         ((Prelude..)
                            Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
                ((Data.Monoid.<>)
                   (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"lost") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 24)
                            ((Prelude..)
                               Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
                   (Data.ProtoLens.Encoding.Wire.buildFieldSet
                      (Lens.Family2.view Data.ProtoLens.unknownFields _x))))
instance Control.DeepSeq.NFData HeadToHead where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_HeadToHead'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_HeadToHead'opponentPublicId x__)
                (Control.DeepSeq.deepseq
                   (_HeadToHead'won x__)
                   (Control.DeepSeq.deepseq (_HeadToHead'lost x__) ())))
{- | Fields :
      -}
data ListFriendsRequest
  = ListFriendsRequest'_constructor {_ListFriendsRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ListFriendsRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Message ListFriendsRequest where
  messageName _ = Data.Text.pack "pool.v1.ListFriendsRequest"
  packedMessageDescriptor _
    = "\n\
      \\DC2ListFriendsRequest"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag = let in Data.Map.fromList []
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ListFriendsRequest'_unknownFields
        (\ x__ y__ -> x__ {_ListFriendsRequest'_unknownFields = y__})
  defMessage
    = ListFriendsRequest'_constructor
        {_ListFriendsRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ListFriendsRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser ListFriendsRequest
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
          (do loop Data.ProtoLens.defMessage) "ListFriendsRequest"
  buildMessage
    = \ _x
        -> Data.ProtoLens.Encoding.Wire.buildFieldSet
             (Lens.Family2.view Data.ProtoLens.unknownFields _x)
instance Control.DeepSeq.NFData ListFriendsRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ListFriendsRequest'_unknownFields x__) ()
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.friends' @:: Lens' ListFriendsResponse [Friend]@
         * 'Proto.Pool.V1.Lobby_Fields.vec'friends' @:: Lens' ListFriendsResponse (Data.Vector.Vector Friend)@ -}
data ListFriendsResponse
  = ListFriendsResponse'_constructor {_ListFriendsResponse'friends :: !(Data.Vector.Vector Friend),
                                      _ListFriendsResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ListFriendsResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField ListFriendsResponse "friends" [Friend] where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ListFriendsResponse'friends
           (\ x__ y__ -> x__ {_ListFriendsResponse'friends = y__}))
        (Lens.Family2.Unchecked.lens
           Data.Vector.Generic.toList
           (\ _ y__ -> Data.Vector.Generic.fromList y__))
instance Data.ProtoLens.Field.HasField ListFriendsResponse "vec'friends" (Data.Vector.Vector Friend) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ListFriendsResponse'friends
           (\ x__ y__ -> x__ {_ListFriendsResponse'friends = y__}))
        Prelude.id
instance Data.ProtoLens.Message ListFriendsResponse where
  messageName _ = Data.Text.pack "pool.v1.ListFriendsResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC3ListFriendsResponse\DC2)\n\
      \\afriends\CAN\SOH \ETX(\v2\SI.pool.v1.FriendR\afriends"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        friends__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "friends"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Friend)
              (Data.ProtoLens.RepeatedField
                 Data.ProtoLens.Unpacked (Data.ProtoLens.Field.field @"friends")) ::
              Data.ProtoLens.FieldDescriptor ListFriendsResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, friends__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ListFriendsResponse'_unknownFields
        (\ x__ y__ -> x__ {_ListFriendsResponse'_unknownFields = y__})
  defMessage
    = ListFriendsResponse'_constructor
        {_ListFriendsResponse'friends = Data.Vector.Generic.empty,
         _ListFriendsResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ListFriendsResponse
          -> Data.ProtoLens.Encoding.Growing.Growing Data.Vector.Vector Data.ProtoLens.Encoding.Growing.RealWorld Friend
             -> Data.ProtoLens.Encoding.Bytes.Parser ListFriendsResponse
        loop x mutable'friends
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do frozen'friends <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                          (Data.ProtoLens.Encoding.Growing.unsafeFreeze
                                             mutable'friends)
                      (let missing = []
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
                           Data.ProtoLens.unknownFields (\ !t -> Prelude.reverse t)
                           (Lens.Family2.set
                              (Data.ProtoLens.Field.field @"vec'friends") frozen'friends x))
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        10
                          -> do !y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                        (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                            Data.ProtoLens.Encoding.Bytes.isolate
                                              (Prelude.fromIntegral len)
                                              Data.ProtoLens.parseMessage)
                                        "friends"
                                v <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                       (Data.ProtoLens.Encoding.Growing.append mutable'friends y)
                                loop x v
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
                                  mutable'friends
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do mutable'friends <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                   Data.ProtoLens.Encoding.Growing.new
              loop Data.ProtoLens.defMessage mutable'friends)
          "ListFriendsResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (Data.ProtoLens.Encoding.Bytes.foldMapBuilder
                (\ _v
                   -> (Data.Monoid.<>)
                        (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                        ((Prelude..)
                           (\ bs
                              -> (Data.Monoid.<>)
                                   (Data.ProtoLens.Encoding.Bytes.putVarInt
                                      (Prelude.fromIntegral (Data.ByteString.length bs)))
                                   (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                           Data.ProtoLens.encodeMessage _v))
                (Lens.Family2.view (Data.ProtoLens.Field.field @"vec'friends") _x))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData ListFriendsResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ListFriendsResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_ListFriendsResponse'friends x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.includeFinished' @:: Lens' ListMatchesRequest Prelude.Bool@ -}
data ListMatchesRequest
  = ListMatchesRequest'_constructor {_ListMatchesRequest'includeFinished :: !Prelude.Bool,
                                     _ListMatchesRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ListMatchesRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField ListMatchesRequest "includeFinished" Prelude.Bool where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ListMatchesRequest'includeFinished
           (\ x__ y__ -> x__ {_ListMatchesRequest'includeFinished = y__}))
        Prelude.id
instance Data.ProtoLens.Message ListMatchesRequest where
  messageName _ = Data.Text.pack "pool.v1.ListMatchesRequest"
  packedMessageDescriptor _
    = "\n\
      \\DC2ListMatchesRequest\DC2)\n\
      \\DLEinclude_finished\CAN\SOH \SOH(\bR\SIincludeFinished"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        includeFinished__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "include_finished"
              (Data.ProtoLens.ScalarField Data.ProtoLens.BoolField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Bool)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"includeFinished")) ::
              Data.ProtoLens.FieldDescriptor ListMatchesRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, includeFinished__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ListMatchesRequest'_unknownFields
        (\ x__ y__ -> x__ {_ListMatchesRequest'_unknownFields = y__})
  defMessage
    = ListMatchesRequest'_constructor
        {_ListMatchesRequest'includeFinished = Data.ProtoLens.fieldDefault,
         _ListMatchesRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ListMatchesRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser ListMatchesRequest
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
                        8 -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          ((Prelude./=) 0) Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "include_finished"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"includeFinished") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "ListMatchesRequest"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v
                  = Lens.Family2.view
                      (Data.ProtoLens.Field.field @"includeFinished") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 8)
                      ((Prelude..)
                         Data.ProtoLens.Encoding.Bytes.putVarInt (\ b -> if b then 1 else 0)
                         _v))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData ListMatchesRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ListMatchesRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_ListMatchesRequest'includeFinished x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.matches' @:: Lens' ListMatchesResponse [Proto.Pool.V1.Common.MatchView]@
         * 'Proto.Pool.V1.Lobby_Fields.vec'matches' @:: Lens' ListMatchesResponse (Data.Vector.Vector Proto.Pool.V1.Common.MatchView)@ -}
data ListMatchesResponse
  = ListMatchesResponse'_constructor {_ListMatchesResponse'matches :: !(Data.Vector.Vector Proto.Pool.V1.Common.MatchView),
                                      _ListMatchesResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ListMatchesResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField ListMatchesResponse "matches" [Proto.Pool.V1.Common.MatchView] where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ListMatchesResponse'matches
           (\ x__ y__ -> x__ {_ListMatchesResponse'matches = y__}))
        (Lens.Family2.Unchecked.lens
           Data.Vector.Generic.toList
           (\ _ y__ -> Data.Vector.Generic.fromList y__))
instance Data.ProtoLens.Field.HasField ListMatchesResponse "vec'matches" (Data.Vector.Vector Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ListMatchesResponse'matches
           (\ x__ y__ -> x__ {_ListMatchesResponse'matches = y__}))
        Prelude.id
instance Data.ProtoLens.Message ListMatchesResponse where
  messageName _ = Data.Text.pack "pool.v1.ListMatchesResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC3ListMatchesResponse\DC2,\n\
      \\amatches\CAN\SOH \ETX(\v2\DC2.pool.v1.MatchViewR\amatches"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        matches__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "matches"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.RepeatedField
                 Data.ProtoLens.Unpacked (Data.ProtoLens.Field.field @"matches")) ::
              Data.ProtoLens.FieldDescriptor ListMatchesResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matches__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ListMatchesResponse'_unknownFields
        (\ x__ y__ -> x__ {_ListMatchesResponse'_unknownFields = y__})
  defMessage
    = ListMatchesResponse'_constructor
        {_ListMatchesResponse'matches = Data.Vector.Generic.empty,
         _ListMatchesResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ListMatchesResponse
          -> Data.ProtoLens.Encoding.Growing.Growing Data.Vector.Vector Data.ProtoLens.Encoding.Growing.RealWorld Proto.Pool.V1.Common.MatchView
             -> Data.ProtoLens.Encoding.Bytes.Parser ListMatchesResponse
        loop x mutable'matches
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do frozen'matches <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                          (Data.ProtoLens.Encoding.Growing.unsafeFreeze
                                             mutable'matches)
                      (let missing = []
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
                           Data.ProtoLens.unknownFields (\ !t -> Prelude.reverse t)
                           (Lens.Family2.set
                              (Data.ProtoLens.Field.field @"vec'matches") frozen'matches x))
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        10
                          -> do !y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                        (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                            Data.ProtoLens.Encoding.Bytes.isolate
                                              (Prelude.fromIntegral len)
                                              Data.ProtoLens.parseMessage)
                                        "matches"
                                v <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                       (Data.ProtoLens.Encoding.Growing.append mutable'matches y)
                                loop x v
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
                                  mutable'matches
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do mutable'matches <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                   Data.ProtoLens.Encoding.Growing.new
              loop Data.ProtoLens.defMessage mutable'matches)
          "ListMatchesResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (Data.ProtoLens.Encoding.Bytes.foldMapBuilder
                (\ _v
                   -> (Data.Monoid.<>)
                        (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                        ((Prelude..)
                           (\ bs
                              -> (Data.Monoid.<>)
                                   (Data.ProtoLens.Encoding.Bytes.putVarInt
                                      (Prelude.fromIntegral (Data.ByteString.length bs)))
                                   (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                           Data.ProtoLens.encodeMessage _v))
                (Lens.Family2.view (Data.ProtoLens.Field.field @"vec'matches") _x))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData ListMatchesResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ListMatchesResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_ListMatchesResponse'matches x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.publicId' @:: Lens' PlayerStats Data.Text.Text@
         * 'Proto.Pool.V1.Lobby_Fields.matchesPlayed' @:: Lens' PlayerStats Data.Word.Word32@
         * 'Proto.Pool.V1.Lobby_Fields.matchesWon' @:: Lens' PlayerStats Data.Word.Word32@
         * 'Proto.Pool.V1.Lobby_Fields.matchesLost' @:: Lens' PlayerStats Data.Word.Word32@
         * 'Proto.Pool.V1.Lobby_Fields.potPercentage' @:: Lens' PlayerStats Prelude.Float@
         * 'Proto.Pool.V1.Lobby_Fields.breakAndRuns' @:: Lens' PlayerStats Data.Word.Word32@
         * 'Proto.Pool.V1.Lobby_Fields.longestRun' @:: Lens' PlayerStats Data.Word.Word32@
         * 'Proto.Pool.V1.Lobby_Fields.fouls' @:: Lens' PlayerStats Data.Word.Word32@
         * 'Proto.Pool.V1.Lobby_Fields.averagePower' @:: Lens' PlayerStats Prelude.Float@
         * 'Proto.Pool.V1.Lobby_Fields.cueBallDistance' @:: Lens' PlayerStats Prelude.Float@ -}
data PlayerStats
  = PlayerStats'_constructor {_PlayerStats'publicId :: !Data.Text.Text,
                              _PlayerStats'matchesPlayed :: !Data.Word.Word32,
                              _PlayerStats'matchesWon :: !Data.Word.Word32,
                              _PlayerStats'matchesLost :: !Data.Word.Word32,
                              _PlayerStats'potPercentage :: !Prelude.Float,
                              _PlayerStats'breakAndRuns :: !Data.Word.Word32,
                              _PlayerStats'longestRun :: !Data.Word.Word32,
                              _PlayerStats'fouls :: !Data.Word.Word32,
                              _PlayerStats'averagePower :: !Prelude.Float,
                              _PlayerStats'cueBallDistance :: !Prelude.Float,
                              _PlayerStats'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show PlayerStats where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField PlayerStats "publicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'publicId
           (\ x__ y__ -> x__ {_PlayerStats'publicId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "matchesPlayed" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'matchesPlayed
           (\ x__ y__ -> x__ {_PlayerStats'matchesPlayed = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "matchesWon" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'matchesWon
           (\ x__ y__ -> x__ {_PlayerStats'matchesWon = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "matchesLost" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'matchesLost
           (\ x__ y__ -> x__ {_PlayerStats'matchesLost = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "potPercentage" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'potPercentage
           (\ x__ y__ -> x__ {_PlayerStats'potPercentage = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "breakAndRuns" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'breakAndRuns
           (\ x__ y__ -> x__ {_PlayerStats'breakAndRuns = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "longestRun" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'longestRun
           (\ x__ y__ -> x__ {_PlayerStats'longestRun = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "fouls" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'fouls (\ x__ y__ -> x__ {_PlayerStats'fouls = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "averagePower" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'averagePower
           (\ x__ y__ -> x__ {_PlayerStats'averagePower = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlayerStats "cueBallDistance" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlayerStats'cueBallDistance
           (\ x__ y__ -> x__ {_PlayerStats'cueBallDistance = y__}))
        Prelude.id
instance Data.ProtoLens.Message PlayerStats where
  messageName _ = Data.Text.pack "pool.v1.PlayerStats"
  packedMessageDescriptor _
    = "\n\
      \\vPlayerStats\DC2\ESC\n\
      \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId\DC2%\n\
      \\SOmatches_played\CAN\STX \SOH(\rR\rmatchesPlayed\DC2\US\n\
      \\vmatches_won\CAN\ETX \SOH(\rR\n\
      \matchesWon\DC2!\n\
      \\fmatches_lost\CAN\EOT \SOH(\rR\vmatchesLost\DC2%\n\
      \\SOpot_percentage\CAN\ENQ \SOH(\STXR\rpotPercentage\DC2$\n\
      \\SObreak_and_runs\CAN\ACK \SOH(\rR\fbreakAndRuns\DC2\US\n\
      \\vlongest_run\CAN\a \SOH(\rR\n\
      \longestRun\DC2\DC4\n\
      \\ENQfouls\CAN\b \SOH(\rR\ENQfouls\DC2#\n\
      \\raverage_power\CAN\t \SOH(\STXR\faveragePower\DC2*\n\
      \\DC1cue_ball_distance\CAN\n\
      \ \SOH(\STXR\SIcueBallDistance"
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
              Data.ProtoLens.FieldDescriptor PlayerStats
        matchesPlayed__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "matches_played"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"matchesPlayed")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
        matchesWon__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "matches_won"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"matchesWon")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
        matchesLost__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "matches_lost"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"matchesLost")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
        potPercentage__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "pot_percentage"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"potPercentage")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
        breakAndRuns__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "break_and_runs"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"breakAndRuns")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
        longestRun__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "longest_run"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"longestRun")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
        fouls__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "fouls"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"fouls")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
        averagePower__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "average_power"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"averagePower")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
        cueBallDistance__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "cue_ball_distance"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"cueBallDistance")) ::
              Data.ProtoLens.FieldDescriptor PlayerStats
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, publicId__field_descriptor),
           (Data.ProtoLens.Tag 2, matchesPlayed__field_descriptor),
           (Data.ProtoLens.Tag 3, matchesWon__field_descriptor),
           (Data.ProtoLens.Tag 4, matchesLost__field_descriptor),
           (Data.ProtoLens.Tag 5, potPercentage__field_descriptor),
           (Data.ProtoLens.Tag 6, breakAndRuns__field_descriptor),
           (Data.ProtoLens.Tag 7, longestRun__field_descriptor),
           (Data.ProtoLens.Tag 8, fouls__field_descriptor),
           (Data.ProtoLens.Tag 9, averagePower__field_descriptor),
           (Data.ProtoLens.Tag 10, cueBallDistance__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _PlayerStats'_unknownFields
        (\ x__ y__ -> x__ {_PlayerStats'_unknownFields = y__})
  defMessage
    = PlayerStats'_constructor
        {_PlayerStats'publicId = Data.ProtoLens.fieldDefault,
         _PlayerStats'matchesPlayed = Data.ProtoLens.fieldDefault,
         _PlayerStats'matchesWon = Data.ProtoLens.fieldDefault,
         _PlayerStats'matchesLost = Data.ProtoLens.fieldDefault,
         _PlayerStats'potPercentage = Data.ProtoLens.fieldDefault,
         _PlayerStats'breakAndRuns = Data.ProtoLens.fieldDefault,
         _PlayerStats'longestRun = Data.ProtoLens.fieldDefault,
         _PlayerStats'fouls = Data.ProtoLens.fieldDefault,
         _PlayerStats'averagePower = Data.ProtoLens.fieldDefault,
         _PlayerStats'cueBallDistance = Data.ProtoLens.fieldDefault,
         _PlayerStats'_unknownFields = []}
  parseMessage
    = let
        loop ::
          PlayerStats -> Data.ProtoLens.Encoding.Bytes.Parser PlayerStats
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
                        16
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "matches_played"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"matchesPlayed") y x)
                        24
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "matches_won"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"matchesWon") y x)
                        32
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "matches_lost"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"matchesLost") y x)
                        45
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "pot_percentage"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"potPercentage") y x)
                        48
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "break_and_runs"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"breakAndRuns") y x)
                        56
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "longest_run"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"longestRun") y x)
                        64
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "fouls"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"fouls") y x)
                        77
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "average_power"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"averagePower") y x)
                        85
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "cue_ball_distance"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"cueBallDistance") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "PlayerStats"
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
             ((Data.Monoid.<>)
                (let
                   _v
                     = Lens.Family2.view
                         (Data.ProtoLens.Field.field @"matchesPlayed") _x
                 in
                   if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                       Data.Monoid.mempty
                   else
                       (Data.Monoid.<>)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 16)
                         ((Prelude..)
                            Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
                ((Data.Monoid.<>)
                   (let
                      _v
                        = Lens.Family2.view (Data.ProtoLens.Field.field @"matchesWon") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 24)
                            ((Prelude..)
                               Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
                   ((Data.Monoid.<>)
                      (let
                         _v
                           = Lens.Family2.view (Data.ProtoLens.Field.field @"matchesLost") _x
                       in
                         if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                             Data.Monoid.mempty
                         else
                             (Data.Monoid.<>)
                               (Data.ProtoLens.Encoding.Bytes.putVarInt 32)
                               ((Prelude..)
                                  Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
                      ((Data.Monoid.<>)
                         (let
                            _v
                              = Lens.Family2.view
                                  (Data.ProtoLens.Field.field @"potPercentage") _x
                          in
                            if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                Data.Monoid.mempty
                            else
                                (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt 45)
                                  ((Prelude..)
                                     Data.ProtoLens.Encoding.Bytes.putFixed32
                                     Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                         ((Data.Monoid.<>)
                            (let
                               _v
                                 = Lens.Family2.view (Data.ProtoLens.Field.field @"breakAndRuns") _x
                             in
                               if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                   Data.Monoid.mempty
                               else
                                   (Data.Monoid.<>)
                                     (Data.ProtoLens.Encoding.Bytes.putVarInt 48)
                                     ((Prelude..)
                                        Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral
                                        _v))
                            ((Data.Monoid.<>)
                               (let
                                  _v
                                    = Lens.Family2.view
                                        (Data.ProtoLens.Field.field @"longestRun") _x
                                in
                                  if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                      Data.Monoid.mempty
                                  else
                                      (Data.Monoid.<>)
                                        (Data.ProtoLens.Encoding.Bytes.putVarInt 56)
                                        ((Prelude..)
                                           Data.ProtoLens.Encoding.Bytes.putVarInt
                                           Prelude.fromIntegral _v))
                               ((Data.Monoid.<>)
                                  (let
                                     _v = Lens.Family2.view (Data.ProtoLens.Field.field @"fouls") _x
                                   in
                                     if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                         Data.Monoid.mempty
                                     else
                                         (Data.Monoid.<>)
                                           (Data.ProtoLens.Encoding.Bytes.putVarInt 64)
                                           ((Prelude..)
                                              Data.ProtoLens.Encoding.Bytes.putVarInt
                                              Prelude.fromIntegral _v))
                                  ((Data.Monoid.<>)
                                     (let
                                        _v
                                          = Lens.Family2.view
                                              (Data.ProtoLens.Field.field @"averagePower") _x
                                      in
                                        if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                            Data.Monoid.mempty
                                        else
                                            (Data.Monoid.<>)
                                              (Data.ProtoLens.Encoding.Bytes.putVarInt 77)
                                              ((Prelude..)
                                                 Data.ProtoLens.Encoding.Bytes.putFixed32
                                                 Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                                     ((Data.Monoid.<>)
                                        (let
                                           _v
                                             = Lens.Family2.view
                                                 (Data.ProtoLens.Field.field @"cueBallDistance") _x
                                         in
                                           if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                               Data.Monoid.mempty
                                           else
                                               (Data.Monoid.<>)
                                                 (Data.ProtoLens.Encoding.Bytes.putVarInt 85)
                                                 ((Prelude..)
                                                    Data.ProtoLens.Encoding.Bytes.putFixed32
                                                    Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                                        (Data.ProtoLens.Encoding.Wire.buildFieldSet
                                           (Lens.Family2.view
                                              Data.ProtoLens.unknownFields _x)))))))))))
instance Control.DeepSeq.NFData PlayerStats where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_PlayerStats'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_PlayerStats'publicId x__)
                (Control.DeepSeq.deepseq
                   (_PlayerStats'matchesPlayed x__)
                   (Control.DeepSeq.deepseq
                      (_PlayerStats'matchesWon x__)
                      (Control.DeepSeq.deepseq
                         (_PlayerStats'matchesLost x__)
                         (Control.DeepSeq.deepseq
                            (_PlayerStats'potPercentage x__)
                            (Control.DeepSeq.deepseq
                               (_PlayerStats'breakAndRuns x__)
                               (Control.DeepSeq.deepseq
                                  (_PlayerStats'longestRun x__)
                                  (Control.DeepSeq.deepseq
                                     (_PlayerStats'fouls x__)
                                     (Control.DeepSeq.deepseq
                                        (_PlayerStats'averagePower x__)
                                        (Control.DeepSeq.deepseq
                                           (_PlayerStats'cueBallDistance x__) ()))))))))))
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.matchId' @:: Lens' RematchRequest Data.Text.Text@
         * 'Proto.Pool.V1.Lobby_Fields.idempotencyKey' @:: Lens' RematchRequest Data.Text.Text@ -}
data RematchRequest
  = RematchRequest'_constructor {_RematchRequest'matchId :: !Data.Text.Text,
                                 _RematchRequest'idempotencyKey :: !Data.Text.Text,
                                 _RematchRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show RematchRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField RematchRequest "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _RematchRequest'matchId
           (\ x__ y__ -> x__ {_RematchRequest'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField RematchRequest "idempotencyKey" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _RematchRequest'idempotencyKey
           (\ x__ y__ -> x__ {_RematchRequest'idempotencyKey = y__}))
        Prelude.id
instance Data.ProtoLens.Message RematchRequest where
  messageName _ = Data.Text.pack "pool.v1.RematchRequest"
  packedMessageDescriptor _
    = "\n\
      \\SORematchRequest\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2'\n\
      \\SIidempotency_key\CAN\STX \SOH(\tR\SOidempotencyKey"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        matchId__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "match_id"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"matchId")) ::
              Data.ProtoLens.FieldDescriptor RematchRequest
        idempotencyKey__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "idempotency_key"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"idempotencyKey")) ::
              Data.ProtoLens.FieldDescriptor RematchRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor),
           (Data.ProtoLens.Tag 2, idempotencyKey__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _RematchRequest'_unknownFields
        (\ x__ y__ -> x__ {_RematchRequest'_unknownFields = y__})
  defMessage
    = RematchRequest'_constructor
        {_RematchRequest'matchId = Data.ProtoLens.fieldDefault,
         _RematchRequest'idempotencyKey = Data.ProtoLens.fieldDefault,
         _RematchRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          RematchRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser RematchRequest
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
                                       "match_id"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"matchId") y x)
                        18
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "idempotency_key"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"idempotencyKey") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "RematchRequest"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v = Lens.Family2.view (Data.ProtoLens.Field.field @"matchId") _x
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
                   _v
                     = Lens.Family2.view
                         (Data.ProtoLens.Field.field @"idempotencyKey") _x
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
instance Control.DeepSeq.NFData RematchRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_RematchRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_RematchRequest'matchId x__)
                (Control.DeepSeq.deepseq (_RematchRequest'idempotencyKey x__) ()))
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.match' @:: Lens' RematchResponse Proto.Pool.V1.Common.MatchView@
         * 'Proto.Pool.V1.Lobby_Fields.maybe'match' @:: Lens' RematchResponse (Prelude.Maybe Proto.Pool.V1.Common.MatchView)@ -}
data RematchResponse
  = RematchResponse'_constructor {_RematchResponse'match :: !(Prelude.Maybe Proto.Pool.V1.Common.MatchView),
                                  _RematchResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show RematchResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField RematchResponse "match" Proto.Pool.V1.Common.MatchView where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _RematchResponse'match
           (\ x__ y__ -> x__ {_RematchResponse'match = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField RematchResponse "maybe'match" (Prelude.Maybe Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _RematchResponse'match
           (\ x__ y__ -> x__ {_RematchResponse'match = y__}))
        Prelude.id
instance Data.ProtoLens.Message RematchResponse where
  messageName _ = Data.Text.pack "pool.v1.RematchResponse"
  packedMessageDescriptor _
    = "\n\
      \\SIRematchResponse\DC2(\n\
      \\ENQmatch\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewR\ENQmatch"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        match__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "match"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'match")) ::
              Data.ProtoLens.FieldDescriptor RematchResponse
      in
        Data.Map.fromList [(Data.ProtoLens.Tag 1, match__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _RematchResponse'_unknownFields
        (\ x__ y__ -> x__ {_RematchResponse'_unknownFields = y__})
  defMessage
    = RematchResponse'_constructor
        {_RematchResponse'match = Prelude.Nothing,
         _RematchResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          RematchResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser RematchResponse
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
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "match"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"match") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "RematchResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (case
                  Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'match") _x
              of
                Prelude.Nothing -> Data.Monoid.mempty
                (Prelude.Just _v)
                  -> (Data.Monoid.<>)
                       (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                       ((Prelude..)
                          (\ bs
                             -> (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt
                                     (Prelude.fromIntegral (Data.ByteString.length bs)))
                                  (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                          Data.ProtoLens.encodeMessage _v))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData RematchResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_RematchResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_RematchResponse'match x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.publicId' @:: Lens' RemoveFriendRequest Data.Text.Text@ -}
data RemoveFriendRequest
  = RemoveFriendRequest'_constructor {_RemoveFriendRequest'publicId :: !Data.Text.Text,
                                      _RemoveFriendRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show RemoveFriendRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField RemoveFriendRequest "publicId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _RemoveFriendRequest'publicId
           (\ x__ y__ -> x__ {_RemoveFriendRequest'publicId = y__}))
        Prelude.id
instance Data.ProtoLens.Message RemoveFriendRequest where
  messageName _ = Data.Text.pack "pool.v1.RemoveFriendRequest"
  packedMessageDescriptor _
    = "\n\
      \\DC3RemoveFriendRequest\DC2\ESC\n\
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
              Data.ProtoLens.FieldDescriptor RemoveFriendRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, publicId__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _RemoveFriendRequest'_unknownFields
        (\ x__ y__ -> x__ {_RemoveFriendRequest'_unknownFields = y__})
  defMessage
    = RemoveFriendRequest'_constructor
        {_RemoveFriendRequest'publicId = Data.ProtoLens.fieldDefault,
         _RemoveFriendRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          RemoveFriendRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser RemoveFriendRequest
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
          (do loop Data.ProtoLens.defMessage) "RemoveFriendRequest"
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
instance Control.DeepSeq.NFData RemoveFriendRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_RemoveFriendRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq (_RemoveFriendRequest'publicId x__) ())
{- | Fields :
      -}
data RemoveFriendResponse
  = RemoveFriendResponse'_constructor {_RemoveFriendResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show RemoveFriendResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Message RemoveFriendResponse where
  messageName _ = Data.Text.pack "pool.v1.RemoveFriendResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC4RemoveFriendResponse"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag = let in Data.Map.fromList []
  unknownFields
    = Lens.Family2.Unchecked.lens
        _RemoveFriendResponse'_unknownFields
        (\ x__ y__ -> x__ {_RemoveFriendResponse'_unknownFields = y__})
  defMessage
    = RemoveFriendResponse'_constructor
        {_RemoveFriendResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          RemoveFriendResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser RemoveFriendResponse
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
          (do loop Data.ProtoLens.defMessage) "RemoveFriendResponse"
  buildMessage
    = \ _x
        -> Data.ProtoLens.Encoding.Wire.buildFieldSet
             (Lens.Family2.view Data.ProtoLens.unknownFields _x)
instance Control.DeepSeq.NFData RemoveFriendResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_RemoveFriendResponse'_unknownFields x__) ()
{- | Fields :
     
         * 'Proto.Pool.V1.Lobby_Fields.index' @:: Lens' ReplayShot Data.Word.Word32@
         * 'Proto.Pool.V1.Lobby_Fields.by' @:: Lens' ReplayShot Data.Text.Text@
         * 'Proto.Pool.V1.Lobby_Fields.shot' @:: Lens' ReplayShot Proto.Pool.V1.Common.Shot@
         * 'Proto.Pool.V1.Lobby_Fields.maybe'shot' @:: Lens' ReplayShot (Prelude.Maybe Proto.Pool.V1.Common.Shot)@
         * 'Proto.Pool.V1.Lobby_Fields.cueBall' @:: Lens' ReplayShot Proto.Pool.V1.Common.Vec2@
         * 'Proto.Pool.V1.Lobby_Fields.maybe'cueBall' @:: Lens' ReplayShot (Prelude.Maybe Proto.Pool.V1.Common.Vec2)@ -}
data ReplayShot
  = ReplayShot'_constructor {_ReplayShot'index :: !Data.Word.Word32,
                             _ReplayShot'by :: !Data.Text.Text,
                             _ReplayShot'shot :: !(Prelude.Maybe Proto.Pool.V1.Common.Shot),
                             _ReplayShot'cueBall :: !(Prelude.Maybe Proto.Pool.V1.Common.Vec2),
                             _ReplayShot'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ReplayShot where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField ReplayShot "index" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ReplayShot'index (\ x__ y__ -> x__ {_ReplayShot'index = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ReplayShot "by" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ReplayShot'by (\ x__ y__ -> x__ {_ReplayShot'by = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ReplayShot "shot" Proto.Pool.V1.Common.Shot where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ReplayShot'shot (\ x__ y__ -> x__ {_ReplayShot'shot = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField ReplayShot "maybe'shot" (Prelude.Maybe Proto.Pool.V1.Common.Shot) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ReplayShot'shot (\ x__ y__ -> x__ {_ReplayShot'shot = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ReplayShot "cueBall" Proto.Pool.V1.Common.Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ReplayShot'cueBall (\ x__ y__ -> x__ {_ReplayShot'cueBall = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField ReplayShot "maybe'cueBall" (Prelude.Maybe Proto.Pool.V1.Common.Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ReplayShot'cueBall (\ x__ y__ -> x__ {_ReplayShot'cueBall = y__}))
        Prelude.id
instance Data.ProtoLens.Message ReplayShot where
  messageName _ = Data.Text.pack "pool.v1.ReplayShot"
  packedMessageDescriptor _
    = "\n\
      \\n\
      \ReplayShot\DC2\DC4\n\
      \\ENQindex\CAN\SOH \SOH(\rR\ENQindex\DC2\SO\n\
      \\STXby\CAN\STX \SOH(\tR\STXby\DC2!\n\
      \\EOTshot\CAN\ETX \SOH(\v2\r.pool.v1.ShotR\EOTshot\DC2(\n\
      \\bcue_ball\CAN\EOT \SOH(\v2\r.pool.v1.Vec2R\acueBall"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        index__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "index"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"index")) ::
              Data.ProtoLens.FieldDescriptor ReplayShot
        by__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "by"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"by")) ::
              Data.ProtoLens.FieldDescriptor ReplayShot
        shot__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "shot"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Shot)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'shot")) ::
              Data.ProtoLens.FieldDescriptor ReplayShot
        cueBall__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "cue_ball"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'cueBall")) ::
              Data.ProtoLens.FieldDescriptor ReplayShot
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, index__field_descriptor),
           (Data.ProtoLens.Tag 2, by__field_descriptor),
           (Data.ProtoLens.Tag 3, shot__field_descriptor),
           (Data.ProtoLens.Tag 4, cueBall__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ReplayShot'_unknownFields
        (\ x__ y__ -> x__ {_ReplayShot'_unknownFields = y__})
  defMessage
    = ReplayShot'_constructor
        {_ReplayShot'index = Data.ProtoLens.fieldDefault,
         _ReplayShot'by = Data.ProtoLens.fieldDefault,
         _ReplayShot'shot = Prelude.Nothing,
         _ReplayShot'cueBall = Prelude.Nothing,
         _ReplayShot'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ReplayShot -> Data.ProtoLens.Encoding.Bytes.Parser ReplayShot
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
                        8 -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "index"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"index") y x)
                        18
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "by"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"by") y x)
                        26
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "shot"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"shot") y x)
                        34
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "cue_ball"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"cueBall") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "ReplayShot"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v = Lens.Family2.view (Data.ProtoLens.Field.field @"index") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 8)
                      ((Prelude..)
                         Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
             ((Data.Monoid.<>)
                (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"by") _x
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
                ((Data.Monoid.<>)
                   (case
                        Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'shot") _x
                    of
                      Prelude.Nothing -> Data.Monoid.mempty
                      (Prelude.Just _v)
                        -> (Data.Monoid.<>)
                             (Data.ProtoLens.Encoding.Bytes.putVarInt 26)
                             ((Prelude..)
                                (\ bs
                                   -> (Data.Monoid.<>)
                                        (Data.ProtoLens.Encoding.Bytes.putVarInt
                                           (Prelude.fromIntegral (Data.ByteString.length bs)))
                                        (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                Data.ProtoLens.encodeMessage _v))
                   ((Data.Monoid.<>)
                      (case
                           Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'cueBall") _x
                       of
                         Prelude.Nothing -> Data.Monoid.mempty
                         (Prelude.Just _v)
                           -> (Data.Monoid.<>)
                                (Data.ProtoLens.Encoding.Bytes.putVarInt 34)
                                ((Prelude..)
                                   (\ bs
                                      -> (Data.Monoid.<>)
                                           (Data.ProtoLens.Encoding.Bytes.putVarInt
                                              (Prelude.fromIntegral (Data.ByteString.length bs)))
                                           (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                   Data.ProtoLens.encodeMessage _v))
                      (Data.ProtoLens.Encoding.Wire.buildFieldSet
                         (Lens.Family2.view Data.ProtoLens.unknownFields _x)))))
instance Control.DeepSeq.NFData ReplayShot where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ReplayShot'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_ReplayShot'index x__)
                (Control.DeepSeq.deepseq
                   (_ReplayShot'by x__)
                   (Control.DeepSeq.deepseq
                      (_ReplayShot'shot x__)
                      (Control.DeepSeq.deepseq (_ReplayShot'cueBall x__) ()))))
data Lobby = Lobby {}
instance Data.ProtoLens.Service.Types.Service Lobby where
  type ServiceName Lobby = "Lobby"
  type ServicePackage Lobby = "pool.v1"
  type ServiceMethods Lobby = '["addFriend",
                                "createMatch",
                                "dismissMatch",
                                "getReplay",
                                "getStats",
                                "listFriends",
                                "listMatches",
                                "rematch",
                                "removeFriend"]
  packedServiceDescriptor _
    = "\n\
      \\ENQLobby\DC2H\n\
      \\vListFriends\DC2\ESC.pool.v1.ListFriendsRequest\SUB\FS.pool.v1.ListFriendsResponse\DC2B\n\
      \\tAddFriend\DC2\EM.pool.v1.AddFriendRequest\SUB\SUB.pool.v1.AddFriendResponse\DC2K\n\
      \\fRemoveFriend\DC2\FS.pool.v1.RemoveFriendRequest\SUB\GS.pool.v1.RemoveFriendResponse\DC2H\n\
      \\vListMatches\DC2\ESC.pool.v1.ListMatchesRequest\SUB\FS.pool.v1.ListMatchesResponse\DC2H\n\
      \\vCreateMatch\DC2\ESC.pool.v1.CreateMatchRequest\SUB\FS.pool.v1.CreateMatchResponse\DC2K\n\
      \\fDismissMatch\DC2\FS.pool.v1.DismissMatchRequest\SUB\GS.pool.v1.DismissMatchResponse\DC2<\n\
      \\aRematch\DC2\ETB.pool.v1.RematchRequest\SUB\CAN.pool.v1.RematchResponse\DC2?\n\
      \\bGetStats\DC2\CAN.pool.v1.GetStatsRequest\SUB\EM.pool.v1.GetStatsResponse\DC2B\n\
      \\tGetReplay\DC2\EM.pool.v1.GetReplayRequest\SUB\SUB.pool.v1.GetReplayResponse"
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "listFriends" where
  type MethodName Lobby "listFriends" = "ListFriends"
  type MethodInput Lobby "listFriends" = ListFriendsRequest
  type MethodOutput Lobby "listFriends" = ListFriendsResponse
  type MethodStreamingType Lobby "listFriends" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "addFriend" where
  type MethodName Lobby "addFriend" = "AddFriend"
  type MethodInput Lobby "addFriend" = AddFriendRequest
  type MethodOutput Lobby "addFriend" = AddFriendResponse
  type MethodStreamingType Lobby "addFriend" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "removeFriend" where
  type MethodName Lobby "removeFriend" = "RemoveFriend"
  type MethodInput Lobby "removeFriend" = RemoveFriendRequest
  type MethodOutput Lobby "removeFriend" = RemoveFriendResponse
  type MethodStreamingType Lobby "removeFriend" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "listMatches" where
  type MethodName Lobby "listMatches" = "ListMatches"
  type MethodInput Lobby "listMatches" = ListMatchesRequest
  type MethodOutput Lobby "listMatches" = ListMatchesResponse
  type MethodStreamingType Lobby "listMatches" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "createMatch" where
  type MethodName Lobby "createMatch" = "CreateMatch"
  type MethodInput Lobby "createMatch" = CreateMatchRequest
  type MethodOutput Lobby "createMatch" = CreateMatchResponse
  type MethodStreamingType Lobby "createMatch" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "dismissMatch" where
  type MethodName Lobby "dismissMatch" = "DismissMatch"
  type MethodInput Lobby "dismissMatch" = DismissMatchRequest
  type MethodOutput Lobby "dismissMatch" = DismissMatchResponse
  type MethodStreamingType Lobby "dismissMatch" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "rematch" where
  type MethodName Lobby "rematch" = "Rematch"
  type MethodInput Lobby "rematch" = RematchRequest
  type MethodOutput Lobby "rematch" = RematchResponse
  type MethodStreamingType Lobby "rematch" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "getStats" where
  type MethodName Lobby "getStats" = "GetStats"
  type MethodInput Lobby "getStats" = GetStatsRequest
  type MethodOutput Lobby "getStats" = GetStatsResponse
  type MethodStreamingType Lobby "getStats" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Lobby "getReplay" where
  type MethodName Lobby "getReplay" = "GetReplay"
  type MethodInput Lobby "getReplay" = GetReplayRequest
  type MethodOutput Lobby "getReplay" = GetReplayResponse
  type MethodStreamingType Lobby "getReplay" = 'Data.ProtoLens.Service.Types.NonStreaming
packedFileDescriptor :: Data.ByteString.ByteString
packedFileDescriptor
  = "\n\
    \\DC3pool/v1/lobby.proto\DC2\apool.v1\SUB\DC4pool/v1/common.proto\"W\n\
    \\ACKFriend\DC2\ESC\n\
    \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId\DC20\n\
    \\DC4matches_awaiting_you\CAN\STX \SOH(\rR\DC2matchesAwaitingYou\"\DC4\n\
    \\DC2ListFriendsRequest\"@\n\
    \\DC3ListFriendsResponse\DC2)\n\
    \\afriends\CAN\SOH \ETX(\v2\SI.pool.v1.FriendR\afriends\"/\n\
    \\DLEAddFriendRequest\DC2\ESC\n\
    \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId\"<\n\
    \\DC1AddFriendResponse\DC2'\n\
    \\ACKfriend\CAN\SOH \SOH(\v2\SI.pool.v1.FriendR\ACKfriend\"2\n\
    \\DC3RemoveFriendRequest\DC2\ESC\n\
    \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId\"\SYN\n\
    \\DC4RemoveFriendResponse\"?\n\
    \\DC2ListMatchesRequest\DC2)\n\
    \\DLEinclude_finished\CAN\SOH \SOH(\bR\SIincludeFinished\"C\n\
    \\DC3ListMatchesResponse\DC2,\n\
    \\amatches\CAN\SOH \ETX(\v2\DC2.pool.v1.MatchViewR\amatches\"k\n\
    \\DC2CreateMatchRequest\DC2,\n\
    \\DC2opponent_public_id\CAN\SOH \SOH(\tR\DLEopponentPublicId\DC2'\n\
    \\SIidempotency_key\CAN\STX \SOH(\tR\SOidempotencyKey\"?\n\
    \\DC3CreateMatchResponse\DC2(\n\
    \\ENQmatch\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewR\ENQmatch\"0\n\
    \\DC3DismissMatchRequest\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\"\SYN\n\
    \\DC4DismissMatchResponse\"T\n\
    \\SORematchRequest\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2'\n\
    \\SIidempotency_key\CAN\STX \SOH(\tR\SOidempotencyKey\";\n\
    \\SIRematchResponse\DC2(\n\
    \\ENQmatch\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewR\ENQmatch\".\n\
    \\SIGetStatsRequest\DC2\ESC\n\
    \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId\"\234\STX\n\
    \\vPlayerStats\DC2\ESC\n\
    \\tpublic_id\CAN\SOH \SOH(\tR\bpublicId\DC2%\n\
    \\SOmatches_played\CAN\STX \SOH(\rR\rmatchesPlayed\DC2\US\n\
    \\vmatches_won\CAN\ETX \SOH(\rR\n\
    \matchesWon\DC2!\n\
    \\fmatches_lost\CAN\EOT \SOH(\rR\vmatchesLost\DC2%\n\
    \\SOpot_percentage\CAN\ENQ \SOH(\STXR\rpotPercentage\DC2$\n\
    \\SObreak_and_runs\CAN\ACK \SOH(\rR\fbreakAndRuns\DC2\US\n\
    \\vlongest_run\CAN\a \SOH(\rR\n\
    \longestRun\DC2\DC4\n\
    \\ENQfouls\CAN\b \SOH(\rR\ENQfouls\DC2#\n\
    \\raverage_power\CAN\t \SOH(\STXR\faveragePower\DC2*\n\
    \\DC1cue_ball_distance\CAN\n\
    \ \SOH(\STXR\SIcueBallDistance\"`\n\
    \\n\
    \HeadToHead\DC2,\n\
    \\DC2opponent_public_id\CAN\SOH \SOH(\tR\DLEopponentPublicId\DC2\DLE\n\
    \\ETXwon\CAN\STX \SOH(\rR\ETXwon\DC2\DC2\n\
    \\EOTlost\CAN\ETX \SOH(\rR\EOTlost\"u\n\
    \\DLEGetStatsResponse\DC2*\n\
    \\ENQstats\CAN\SOH \SOH(\v2\DC4.pool.v1.PlayerStatsR\ENQstats\DC25\n\
    \\fhead_to_head\CAN\STX \ETX(\v2\DC3.pool.v1.HeadToHeadR\n\
    \headToHead\"-\n\
    \\DLEGetReplayRequest\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\"\DEL\n\
    \\n\
    \ReplayShot\DC2\DC4\n\
    \\ENQindex\CAN\SOH \SOH(\rR\ENQindex\DC2\SO\n\
    \\STXby\CAN\STX \SOH(\tR\STXby\DC2!\n\
    \\EOTshot\CAN\ETX \SOH(\v2\r.pool.v1.ShotR\EOTshot\DC2(\n\
    \\bcue_ball\CAN\EOT \SOH(\v2\r.pool.v1.Vec2R\acueBall\"\197\SOH\n\
    \\DC1GetReplayResponse\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\ESC\n\
    \\track_seed\CAN\STX \SOH(\EOTR\brackSeed\DC2\CAN\n\
    \\abreaker\CAN\ETX \SOH(\tR\abreaker\DC2)\n\
    \\ENQshots\CAN\EOT \ETX(\v2\DC3.pool.v1.ReplayShotR\ENQshots\DC23\n\
    \\vfinal_state\CAN\ENQ \SOH(\v2\DC2.pool.v1.MatchViewR\n\
    \finalState2\134\ENQ\n\
    \\ENQLobby\DC2H\n\
    \\vListFriends\DC2\ESC.pool.v1.ListFriendsRequest\SUB\FS.pool.v1.ListFriendsResponse\DC2B\n\
    \\tAddFriend\DC2\EM.pool.v1.AddFriendRequest\SUB\SUB.pool.v1.AddFriendResponse\DC2K\n\
    \\fRemoveFriend\DC2\FS.pool.v1.RemoveFriendRequest\SUB\GS.pool.v1.RemoveFriendResponse\DC2H\n\
    \\vListMatches\DC2\ESC.pool.v1.ListMatchesRequest\SUB\FS.pool.v1.ListMatchesResponse\DC2H\n\
    \\vCreateMatch\DC2\ESC.pool.v1.CreateMatchRequest\SUB\FS.pool.v1.CreateMatchResponse\DC2K\n\
    \\fDismissMatch\DC2\FS.pool.v1.DismissMatchRequest\SUB\GS.pool.v1.DismissMatchResponse\DC2<\n\
    \\aRematch\DC2\ETB.pool.v1.RematchRequest\SUB\CAN.pool.v1.RematchResponse\DC2?\n\
    \\bGetStats\DC2\CAN.pool.v1.GetStatsRequest\SUB\EM.pool.v1.GetStatsResponse\DC2B\n\
    \\tGetReplay\DC2\EM.pool.v1.GetReplayRequest\SUB\SUB.pool.v1.GetReplayResponseJ\237#\n\
    \\a\DC2\ENQ\NUL\NUL\143\SOH\SOH\n\
    \\b\n\
    \\SOH\f\DC2\ETX\NUL\NUL\DC2\n\
    \\b\n\
    \\SOH\STX\DC2\ETX\STX\NUL\DLE\n\
    \\t\n\
    \\STX\ETX\NUL\DC2\ETX\EOT\NUL\RS\n\
    \\134\SOH\n\
    \\STX\ACK\NUL\DC2\EOT\b\NUL\CAN\SOH\SUBz Friends, match creation and history. Creating a match requires no\n\
    \ acceptance: it simply appears in the opponent's list.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\ACK\NUL\SOH\DC2\ETX\b\b\r\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\NUL\DC2\ETX\t\STXD\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\SOH\DC2\ETX\t\ACK\DC1\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\STX\DC2\ETX\t\DC2$\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\ETX\DC2\ETX\t/B\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\SOH\DC2\ETX\n\
    \\STX>\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\SOH\DC2\ETX\n\
    \\ACK\SI\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\STX\DC2\ETX\n\
    \\DLE \n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\ETX\DC2\ETX\n\
    \+<\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\STX\DC2\ETX\v\STXG\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\STX\SOH\DC2\ETX\v\ACK\DC2\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\STX\STX\DC2\ETX\v\DC3&\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\STX\ETX\DC2\ETX\v1E\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\ETX\DC2\ETX\r\STXD\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ETX\SOH\DC2\ETX\r\ACK\DC1\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ETX\STX\DC2\ETX\r\DC2$\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ETX\ETX\DC2\ETX\r/B\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\EOT\DC2\ETX\SO\STXD\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\EOT\SOH\DC2\ETX\SO\ACK\DC1\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\EOT\STX\DC2\ETX\SO\DC2$\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\EOT\ETX\DC2\ETX\SO/B\n\
    \z\n\
    \\EOT\ACK\NUL\STX\ENQ\DC2\ETX\DC1\STXG\SUBm Withdraws a match before either player has shot. Once a shot has been\n\
    \ taken, Play.Resign is the only exit.\n\
    \\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ENQ\SOH\DC2\ETX\DC1\ACK\DC2\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ENQ\STX\DC2\ETX\DC1\DC3&\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ENQ\ETX\DC2\ETX\DC11E\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\ACK\DC2\ETX\DC2\STX8\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ACK\SOH\DC2\ETX\DC2\ACK\r\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ACK\STX\DC2\ETX\DC2\SO\FS\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ACK\ETX\DC2\ETX\DC2'6\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\a\DC2\ETX\DC4\STX;\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\a\SOH\DC2\ETX\DC4\ACK\SO\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\a\STX\DC2\ETX\DC4\SI\RS\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\a\ETX\DC2\ETX\DC4)9\n\
    \j\n\
    \\EOT\ACK\NUL\STX\b\DC2\ETX\ETB\STX>\SUB] The full shot log of a finished or in-progress match, sufficient to\n\
    \ replay it frame-exact.\n\
    \\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\b\SOH\DC2\ETX\ETB\ACK\SI\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\b\STX\DC2\ETX\ETB\DLE \n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\b\ETX\DC2\ETX\ETB+<\n\
    \\n\
    \\n\
    \\STX\EOT\NUL\DC2\EOT\SUB\NUL\US\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\NUL\SOH\DC2\ETX\SUB\b\SO\n\
    \\v\n\
    \\EOT\EOT\NUL\STX\NUL\DC2\ETX\ESC\STX\ETB\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\NUL\ENQ\DC2\ETX\ESC\STX\b\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\NUL\SOH\DC2\ETX\ESC\t\DC2\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\NUL\ETX\DC2\ETX\ESC\NAK\SYN\n\
    \e\n\
    \\EOT\EOT\NUL\STX\SOH\DC2\ETX\RS\STX\"\SUBX Convenience for the friend list: whether a match with them is waiting on\n\
    \ this player.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\SOH\ENQ\DC2\ETX\RS\STX\b\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\SOH\SOH\DC2\ETX\RS\t\GS\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\SOH\ETX\DC2\ETX\RS !\n\
    \\t\n\
    \\STX\EOT\SOH\DC2\ETX!\NUL\GS\n\
    \\n\
    \\n\
    \\ETX\EOT\SOH\SOH\DC2\ETX!\b\SUB\n\
    \\n\
    \\n\
    \\STX\EOT\STX\DC2\EOT#\NUL%\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\STX\SOH\DC2\ETX#\b\ESC\n\
    \\v\n\
    \\EOT\EOT\STX\STX\NUL\DC2\ETX$\STX\RS\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\EOT\DC2\ETX$\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\ACK\DC2\ETX$\v\DC1\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\SOH\DC2\ETX$\DC2\EM\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\ETX\DC2\ETX$\FS\GS\n\
    \\n\
    \\n\
    \\STX\EOT\ETX\DC2\EOT'\NUL)\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\ETX\SOH\DC2\ETX'\b\CAN\n\
    \\v\n\
    \\EOT\EOT\ETX\STX\NUL\DC2\ETX(\STX\ETB\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\ENQ\DC2\ETX(\STX\b\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\SOH\DC2\ETX(\t\DC2\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\ETX\DC2\ETX(\NAK\SYN\n\
    \\n\
    \\n\
    \\STX\EOT\EOT\DC2\EOT+\NUL-\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\EOT\SOH\DC2\ETX+\b\EM\n\
    \\v\n\
    \\EOT\EOT\EOT\STX\NUL\DC2\ETX,\STX\DC4\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\NUL\ACK\DC2\ETX,\STX\b\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\NUL\SOH\DC2\ETX,\t\SI\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\NUL\ETX\DC2\ETX,\DC2\DC3\n\
    \\n\
    \\n\
    \\STX\EOT\ENQ\DC2\EOT/\NUL1\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\ENQ\SOH\DC2\ETX/\b\ESC\n\
    \\v\n\
    \\EOT\EOT\ENQ\STX\NUL\DC2\ETX0\STX\ETB\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\ENQ\DC2\ETX0\STX\b\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\SOH\DC2\ETX0\t\DC2\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\ETX\DC2\ETX0\NAK\SYN\n\
    \\t\n\
    \\STX\EOT\ACK\DC2\ETX3\NUL\US\n\
    \\n\
    \\n\
    \\ETX\EOT\ACK\SOH\DC2\ETX3\b\FS\n\
    \\n\
    \\n\
    \\STX\EOT\a\DC2\EOT5\NUL8\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\a\SOH\DC2\ETX5\b\SUB\n\
    \@\n\
    \\EOT\EOT\a\STX\NUL\DC2\ETX7\STX\FS\SUB3 When false, only unfinished matches are returned.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\ENQ\DC2\ETX7\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\SOH\DC2\ETX7\a\ETB\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\ETX\DC2\ETX7\SUB\ESC\n\
    \\n\
    \\n\
    \\STX\EOT\b\DC2\EOT:\NUL<\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\b\SOH\DC2\ETX:\b\ESC\n\
    \\v\n\
    \\EOT\EOT\b\STX\NUL\DC2\ETX;\STX!\n\
    \\f\n\
    \\ENQ\EOT\b\STX\NUL\EOT\DC2\ETX;\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\b\STX\NUL\ACK\DC2\ETX;\v\DC4\n\
    \\f\n\
    \\ENQ\EOT\b\STX\NUL\SOH\DC2\ETX;\NAK\FS\n\
    \\f\n\
    \\ENQ\EOT\b\STX\NUL\ETX\DC2\ETX;\US \n\
    \\n\
    \\n\
    \\STX\EOT\t\DC2\EOT>\NULC\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\t\SOH\DC2\ETX>\b\SUB\n\
    \\v\n\
    \\EOT\EOT\t\STX\NUL\DC2\ETX?\STX \n\
    \\f\n\
    \\ENQ\EOT\t\STX\NUL\ENQ\DC2\ETX?\STX\b\n\
    \\f\n\
    \\ENQ\EOT\t\STX\NUL\SOH\DC2\ETX?\t\ESC\n\
    \\f\n\
    \\ENQ\EOT\t\STX\NUL\ETX\DC2\ETX?\RS\US\n\
    \\140\SOH\n\
    \\EOT\EOT\t\STX\SOH\DC2\ETXB\STX\GS\SUB\DEL Client-generated UUID. Retrying a create with the same id returns the\n\
    \ match already created rather than making a second one.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\t\STX\SOH\ENQ\DC2\ETXB\STX\b\n\
    \\f\n\
    \\ENQ\EOT\t\STX\SOH\SOH\DC2\ETXB\t\CAN\n\
    \\f\n\
    \\ENQ\EOT\t\STX\SOH\ETX\DC2\ETXB\ESC\FS\n\
    \\n\
    \\n\
    \\STX\EOT\n\
    \\DC2\EOTE\NULG\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\n\
    \\SOH\DC2\ETXE\b\ESC\n\
    \\v\n\
    \\EOT\EOT\n\
    \\STX\NUL\DC2\ETXF\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\n\
    \\STX\NUL\ACK\DC2\ETXF\STX\v\n\
    \\f\n\
    \\ENQ\EOT\n\
    \\STX\NUL\SOH\DC2\ETXF\f\DC1\n\
    \\f\n\
    \\ENQ\EOT\n\
    \\STX\NUL\ETX\DC2\ETXF\DC4\NAK\n\
    \\n\
    \\n\
    \\STX\EOT\v\DC2\EOTI\NULK\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\v\SOH\DC2\ETXI\b\ESC\n\
    \\v\n\
    \\EOT\EOT\v\STX\NUL\DC2\ETXJ\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\v\STX\NUL\ENQ\DC2\ETXJ\STX\b\n\
    \\f\n\
    \\ENQ\EOT\v\STX\NUL\SOH\DC2\ETXJ\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\v\STX\NUL\ETX\DC2\ETXJ\DC4\NAK\n\
    \\t\n\
    \\STX\EOT\f\DC2\ETXM\NUL\US\n\
    \\n\
    \\n\
    \\ETX\EOT\f\SOH\DC2\ETXM\b\FS\n\
    \\n\
    \\n\
    \\STX\EOT\r\DC2\EOTO\NULR\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\r\SOH\DC2\ETXO\b\SYN\n\
    \\v\n\
    \\EOT\EOT\r\STX\NUL\DC2\ETXP\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\r\STX\NUL\ENQ\DC2\ETXP\STX\b\n\
    \\f\n\
    \\ENQ\EOT\r\STX\NUL\SOH\DC2\ETXP\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\r\STX\NUL\ETX\DC2\ETXP\DC4\NAK\n\
    \\v\n\
    \\EOT\EOT\r\STX\SOH\DC2\ETXQ\STX\GS\n\
    \\f\n\
    \\ENQ\EOT\r\STX\SOH\ENQ\DC2\ETXQ\STX\b\n\
    \\f\n\
    \\ENQ\EOT\r\STX\SOH\SOH\DC2\ETXQ\t\CAN\n\
    \\f\n\
    \\ENQ\EOT\r\STX\SOH\ETX\DC2\ETXQ\ESC\FS\n\
    \\n\
    \\n\
    \\STX\EOT\SO\DC2\EOTT\NULV\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\SO\SOH\DC2\ETXT\b\ETB\n\
    \\v\n\
    \\EOT\EOT\SO\STX\NUL\DC2\ETXU\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\SO\STX\NUL\ACK\DC2\ETXU\STX\v\n\
    \\f\n\
    \\ENQ\EOT\SO\STX\NUL\SOH\DC2\ETXU\f\DC1\n\
    \\f\n\
    \\ENQ\EOT\SO\STX\NUL\ETX\DC2\ETXU\DC4\NAK\n\
    \\n\
    \\n\
    \\STX\EOT\SI\DC2\EOTX\NUL[\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\SI\SOH\DC2\ETXX\b\ETB\n\
    \.\n\
    \\EOT\EOT\SI\STX\NUL\DC2\ETXZ\STX\ETB\SUB! Empty means the calling player.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\SI\STX\NUL\ENQ\DC2\ETXZ\STX\b\n\
    \\f\n\
    \\ENQ\EOT\SI\STX\NUL\SOH\DC2\ETXZ\t\DC2\n\
    \\f\n\
    \\ENQ\EOT\SI\STX\NUL\ETX\DC2\ETXZ\NAK\SYN\n\
    \L\n\
    \\STX\EOT\DLE\DC2\EOT^\NULl\SOH\SUB@ Everything is retained forever, so these are lifetime figures.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\EOT\DLE\SOH\DC2\ETX^\b\DC3\n\
    \\v\n\
    \\EOT\EOT\DLE\STX\NUL\DC2\ETX_\STX\ETB\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\NUL\ENQ\DC2\ETX_\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\NUL\SOH\DC2\ETX_\t\DC2\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\NUL\ETX\DC2\ETX_\NAK\SYN\n\
    \\v\n\
    \\EOT\EOT\DLE\STX\SOH\DC2\ETX`\STX\FS\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\SOH\ENQ\DC2\ETX`\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\SOH\SOH\DC2\ETX`\t\ETB\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\SOH\ETX\DC2\ETX`\SUB\ESC\n\
    \\v\n\
    \\EOT\EOT\DLE\STX\STX\DC2\ETXa\STX\EM\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\STX\ENQ\DC2\ETXa\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\STX\SOH\DC2\ETXa\t\DC4\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\STX\ETX\DC2\ETXa\ETB\CAN\n\
    \\v\n\
    \\EOT\EOT\DLE\STX\ETX\DC2\ETXb\STX\SUB\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ETX\ENQ\DC2\ETXb\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ETX\SOH\DC2\ETXb\t\NAK\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ETX\ETX\DC2\ETXb\CAN\EM\n\
    \1\n\
    \\EOT\EOT\DLE\STX\EOT\DC2\ETXd\STX\ESC\SUB$ Legal pots divided by shots taken.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\EOT\ENQ\DC2\ETXd\STX\a\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\EOT\SOH\DC2\ETXd\b\SYN\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\EOT\ETX\DC2\ETXd\EM\SUB\n\
    \\v\n\
    \\EOT\EOT\DLE\STX\ENQ\DC2\ETXe\STX\FS\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ENQ\ENQ\DC2\ETXe\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ENQ\SOH\DC2\ETXe\t\ETB\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ENQ\ETX\DC2\ETXe\SUB\ESC\n\
    \J\n\
    \\EOT\EOT\DLE\STX\ACK\DC2\ETXg\STX\EM\SUB= Longest run of consecutive legal pots within a single rack.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ACK\ENQ\DC2\ETXg\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ACK\SOH\DC2\ETXg\t\DC4\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\ACK\ETX\DC2\ETXg\ETB\CAN\n\
    \\v\n\
    \\EOT\EOT\DLE\STX\a\DC2\ETXh\STX\DC3\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\a\ENQ\DC2\ETXh\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\a\SOH\DC2\ETXh\t\SO\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\a\ETX\DC2\ETXh\DC1\DC2\n\
    \\v\n\
    \\EOT\EOT\DLE\STX\b\DC2\ETXi\STX\SUB\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\b\ENQ\DC2\ETXi\STX\a\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\b\SOH\DC2\ETXi\b\NAK\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\b\ETX\DC2\ETXi\CAN\EM\n\
    \M\n\
    \\EOT\EOT\DLE\STX\t\DC2\ETXk\STX\US\SUB@ Metres travelled by the cue ball across every shot ever taken.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\t\ENQ\DC2\ETXk\STX\a\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\t\SOH\DC2\ETXk\b\EM\n\
    \\f\n\
    \\ENQ\EOT\DLE\STX\t\ETX\DC2\ETXk\FS\RS\n\
    \\n\
    \\n\
    \\STX\EOT\DC1\DC2\EOTn\NULr\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\DC1\SOH\DC2\ETXn\b\DC2\n\
    \\v\n\
    \\EOT\EOT\DC1\STX\NUL\DC2\ETXo\STX \n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\NUL\ENQ\DC2\ETXo\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\NUL\SOH\DC2\ETXo\t\ESC\n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\NUL\ETX\DC2\ETXo\RS\US\n\
    \\v\n\
    \\EOT\EOT\DC1\STX\SOH\DC2\ETXp\STX\DC1\n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\SOH\ENQ\DC2\ETXp\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\SOH\SOH\DC2\ETXp\t\f\n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\SOH\ETX\DC2\ETXp\SI\DLE\n\
    \\v\n\
    \\EOT\EOT\DC1\STX\STX\DC2\ETXq\STX\DC2\n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\STX\ENQ\DC2\ETXq\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\STX\SOH\DC2\ETXq\t\r\n\
    \\f\n\
    \\ENQ\EOT\DC1\STX\STX\ETX\DC2\ETXq\DLE\DC1\n\
    \\n\
    \\n\
    \\STX\EOT\DC2\DC2\EOTt\NULw\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\DC2\SOH\DC2\ETXt\b\CAN\n\
    \\v\n\
    \\EOT\EOT\DC2\STX\NUL\DC2\ETXu\STX\CAN\n\
    \\f\n\
    \\ENQ\EOT\DC2\STX\NUL\ACK\DC2\ETXu\STX\r\n\
    \\f\n\
    \\ENQ\EOT\DC2\STX\NUL\SOH\DC2\ETXu\SO\DC3\n\
    \\f\n\
    \\ENQ\EOT\DC2\STX\NUL\ETX\DC2\ETXu\SYN\ETB\n\
    \\v\n\
    \\EOT\EOT\DC2\STX\SOH\DC2\ETXv\STX'\n\
    \\f\n\
    \\ENQ\EOT\DC2\STX\SOH\EOT\DC2\ETXv\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\DC2\STX\SOH\ACK\DC2\ETXv\v\NAK\n\
    \\f\n\
    \\ENQ\EOT\DC2\STX\SOH\SOH\DC2\ETXv\SYN\"\n\
    \\f\n\
    \\ENQ\EOT\DC2\STX\SOH\ETX\DC2\ETXv%&\n\
    \\n\
    \\n\
    \\STX\EOT\DC3\DC2\EOTy\NUL{\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\DC3\SOH\DC2\ETXy\b\CAN\n\
    \\v\n\
    \\EOT\EOT\DC3\STX\NUL\DC2\ETXz\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\DC3\STX\NUL\ENQ\DC2\ETXz\STX\b\n\
    \\f\n\
    \\ENQ\EOT\DC3\STX\NUL\SOH\DC2\ETXz\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\DC3\STX\NUL\ETX\DC2\ETXz\DC4\NAK\n\
    \\177\SOH\n\
    \\STX\EOT\DC4\DC2\ACK\128\SOH\NUL\135\SOH\SOH\SUB\162\SOH A shot exactly as it was taken. Replaying it through the simulator\n\
    \ reproduces the original trajectory bit-for-bit, which is why trajectories\n\
    \ are never stored.\n\
    \\n\
    \\v\n\
    \\ETX\EOT\DC4\SOH\DC2\EOT\128\SOH\b\DC2\n\
    \\f\n\
    \\EOT\EOT\DC4\STX\NUL\DC2\EOT\129\SOH\STX\DC3\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\NUL\ENQ\DC2\EOT\129\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\NUL\SOH\DC2\EOT\129\SOH\t\SO\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\NUL\ETX\DC2\EOT\129\SOH\DC1\DC2\n\
    \\f\n\
    \\EOT\EOT\DC4\STX\SOH\DC2\EOT\130\SOH\STX\DLE\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\SOH\ENQ\DC2\EOT\130\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\SOH\SOH\DC2\EOT\130\SOH\t\v\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\SOH\ETX\DC2\EOT\130\SOH\SO\SI\n\
    \\f\n\
    \\EOT\EOT\DC4\STX\STX\DC2\EOT\131\SOH\STX\DLE\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\STX\ACK\DC2\EOT\131\SOH\STX\ACK\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\STX\SOH\DC2\EOT\131\SOH\a\v\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\STX\ETX\DC2\EOT\131\SOH\SO\SI\n\
    \}\n\
    \\EOT\EOT\DC4\STX\ETX\DC2\EOT\134\SOH\STX\DC4\SUBo Cue ball position at address, which differs from the resting position\n\
    \ whenever the shooter had ball in hand.\n\
    \\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\ETX\ACK\DC2\EOT\134\SOH\STX\ACK\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\ETX\SOH\DC2\EOT\134\SOH\a\SI\n\
    \\r\n\
    \\ENQ\EOT\DC4\STX\ETX\ETX\DC2\EOT\134\SOH\DC2\DC3\n\
    \\f\n\
    \\STX\EOT\NAK\DC2\ACK\137\SOH\NUL\143\SOH\SOH\n\
    \\v\n\
    \\ETX\EOT\NAK\SOH\DC2\EOT\137\SOH\b\EM\n\
    \\f\n\
    \\EOT\EOT\NAK\STX\NUL\DC2\EOT\138\SOH\STX\SYN\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\NUL\ENQ\DC2\EOT\138\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\NUL\SOH\DC2\EOT\138\SOH\t\DC1\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\NUL\ETX\DC2\EOT\138\SOH\DC4\NAK\n\
    \\f\n\
    \\EOT\EOT\NAK\STX\SOH\DC2\EOT\139\SOH\STX\ETB\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\SOH\ENQ\DC2\EOT\139\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\SOH\SOH\DC2\EOT\139\SOH\t\DC2\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\SOH\ETX\DC2\EOT\139\SOH\NAK\SYN\n\
    \\f\n\
    \\EOT\EOT\NAK\STX\STX\DC2\EOT\140\SOH\STX\NAK\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\STX\ENQ\DC2\EOT\140\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\STX\SOH\DC2\EOT\140\SOH\t\DLE\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\STX\ETX\DC2\EOT\140\SOH\DC3\DC4\n\
    \\f\n\
    \\EOT\EOT\NAK\STX\ETX\DC2\EOT\141\SOH\STX \n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\ETX\EOT\DC2\EOT\141\SOH\STX\n\
    \\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\ETX\ACK\DC2\EOT\141\SOH\v\NAK\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\ETX\SOH\DC2\EOT\141\SOH\SYN\ESC\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\ETX\ETX\DC2\EOT\141\SOH\RS\US\n\
    \\f\n\
    \\EOT\EOT\NAK\STX\EOT\DC2\EOT\142\SOH\STX\FS\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\EOT\ACK\DC2\EOT\142\SOH\STX\v\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\EOT\SOH\DC2\EOT\142\SOH\f\ETB\n\
    \\r\n\
    \\ENQ\EOT\NAK\STX\EOT\ETX\DC2\EOT\142\SOH\SUB\ESCb\ACKproto3"