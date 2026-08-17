{- This file was auto-generated from pool/v1/play.proto by the proto-lens-protoc program. -}
{-# LANGUAGE ScopedTypeVariables, DataKinds, TypeFamilies, UndecidableInstances, GeneralizedNewtypeDeriving, MultiParamTypeClasses, FlexibleContexts, FlexibleInstances, PatternSynonyms, MagicHash, NoImplicitPrelude, DataKinds, BangPatterns, TypeApplications, OverloadedStrings, DerivingStrategies#-}
{-# OPTIONS_GHC -Wno-unused-imports#-}
{-# OPTIONS_GHC -Wno-duplicate-exports#-}
{-# OPTIONS_GHC -Wno-dodgy-exports#-}
module Proto.Pool.V1.Play (
        Play(..), PlaceCueBallRequest(), PlaceCueBallResponse(),
        Presence(), Ready(), ResignRequest(), ResignResponse(),
        SendPresenceRequest(), SendPresenceResponse(), ShotPlayed(),
        SubscribeRequest(), SubscribeResponse(),
        SubscribeResponse'Event(..), _SubscribeResponse'MatchUpdated,
        _SubscribeResponse'ShotPlayed, _SubscribeResponse'Presence,
        _SubscribeResponse'Ready, TakeShotRequest(), TakeShotResponse()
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
     
         * 'Proto.Pool.V1.Play_Fields.matchId' @:: Lens' PlaceCueBallRequest Data.Text.Text@
         * 'Proto.Pool.V1.Play_Fields.pos' @:: Lens' PlaceCueBallRequest Proto.Pool.V1.Common.Vec2@
         * 'Proto.Pool.V1.Play_Fields.maybe'pos' @:: Lens' PlaceCueBallRequest (Prelude.Maybe Proto.Pool.V1.Common.Vec2)@
         * 'Proto.Pool.V1.Play_Fields.idempotencyKey' @:: Lens' PlaceCueBallRequest Data.Text.Text@ -}
data PlaceCueBallRequest
  = PlaceCueBallRequest'_constructor {_PlaceCueBallRequest'matchId :: !Data.Text.Text,
                                      _PlaceCueBallRequest'pos :: !(Prelude.Maybe Proto.Pool.V1.Common.Vec2),
                                      _PlaceCueBallRequest'idempotencyKey :: !Data.Text.Text,
                                      _PlaceCueBallRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show PlaceCueBallRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField PlaceCueBallRequest "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlaceCueBallRequest'matchId
           (\ x__ y__ -> x__ {_PlaceCueBallRequest'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlaceCueBallRequest "pos" Proto.Pool.V1.Common.Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlaceCueBallRequest'pos
           (\ x__ y__ -> x__ {_PlaceCueBallRequest'pos = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField PlaceCueBallRequest "maybe'pos" (Prelude.Maybe Proto.Pool.V1.Common.Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlaceCueBallRequest'pos
           (\ x__ y__ -> x__ {_PlaceCueBallRequest'pos = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField PlaceCueBallRequest "idempotencyKey" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlaceCueBallRequest'idempotencyKey
           (\ x__ y__ -> x__ {_PlaceCueBallRequest'idempotencyKey = y__}))
        Prelude.id
instance Data.ProtoLens.Message PlaceCueBallRequest where
  messageName _ = Data.Text.pack "pool.v1.PlaceCueBallRequest"
  packedMessageDescriptor _
    = "\n\
      \\DC3PlaceCueBallRequest\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\US\n\
      \\ETXpos\CAN\STX \SOH(\v2\r.pool.v1.Vec2R\ETXpos\DC2'\n\
      \\SIidempotency_key\CAN\ETX \SOH(\tR\SOidempotencyKey"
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
              Data.ProtoLens.FieldDescriptor PlaceCueBallRequest
        pos__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "pos"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'pos")) ::
              Data.ProtoLens.FieldDescriptor PlaceCueBallRequest
        idempotencyKey__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "idempotency_key"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"idempotencyKey")) ::
              Data.ProtoLens.FieldDescriptor PlaceCueBallRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor),
           (Data.ProtoLens.Tag 2, pos__field_descriptor),
           (Data.ProtoLens.Tag 3, idempotencyKey__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _PlaceCueBallRequest'_unknownFields
        (\ x__ y__ -> x__ {_PlaceCueBallRequest'_unknownFields = y__})
  defMessage
    = PlaceCueBallRequest'_constructor
        {_PlaceCueBallRequest'matchId = Data.ProtoLens.fieldDefault,
         _PlaceCueBallRequest'pos = Prelude.Nothing,
         _PlaceCueBallRequest'idempotencyKey = Data.ProtoLens.fieldDefault,
         _PlaceCueBallRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          PlaceCueBallRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser PlaceCueBallRequest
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
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "pos"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"pos") y x)
                        26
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
          (do loop Data.ProtoLens.defMessage) "PlaceCueBallRequest"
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
                (case
                     Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'pos") _x
                 of
                   Prelude.Nothing -> Data.Monoid.mempty
                   (Prelude.Just _v)
                     -> (Data.Monoid.<>)
                          (Data.ProtoLens.Encoding.Bytes.putVarInt 18)
                          ((Prelude..)
                             (\ bs
                                -> (Data.Monoid.<>)
                                     (Data.ProtoLens.Encoding.Bytes.putVarInt
                                        (Prelude.fromIntegral (Data.ByteString.length bs)))
                                     (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                             Data.ProtoLens.encodeMessage _v))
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
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 26)
                            ((Prelude..)
                               (\ bs
                                  -> (Data.Monoid.<>)
                                       (Data.ProtoLens.Encoding.Bytes.putVarInt
                                          (Prelude.fromIntegral (Data.ByteString.length bs)))
                                       (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                               Data.Text.Encoding.encodeUtf8 _v))
                   (Data.ProtoLens.Encoding.Wire.buildFieldSet
                      (Lens.Family2.view Data.ProtoLens.unknownFields _x))))
instance Control.DeepSeq.NFData PlaceCueBallRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_PlaceCueBallRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_PlaceCueBallRequest'matchId x__)
                (Control.DeepSeq.deepseq
                   (_PlaceCueBallRequest'pos x__)
                   (Control.DeepSeq.deepseq
                      (_PlaceCueBallRequest'idempotencyKey x__) ())))
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.after' @:: Lens' PlaceCueBallResponse Proto.Pool.V1.Common.MatchView@
         * 'Proto.Pool.V1.Play_Fields.maybe'after' @:: Lens' PlaceCueBallResponse (Prelude.Maybe Proto.Pool.V1.Common.MatchView)@ -}
data PlaceCueBallResponse
  = PlaceCueBallResponse'_constructor {_PlaceCueBallResponse'after :: !(Prelude.Maybe Proto.Pool.V1.Common.MatchView),
                                       _PlaceCueBallResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show PlaceCueBallResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField PlaceCueBallResponse "after" Proto.Pool.V1.Common.MatchView where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlaceCueBallResponse'after
           (\ x__ y__ -> x__ {_PlaceCueBallResponse'after = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField PlaceCueBallResponse "maybe'after" (Prelude.Maybe Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _PlaceCueBallResponse'after
           (\ x__ y__ -> x__ {_PlaceCueBallResponse'after = y__}))
        Prelude.id
instance Data.ProtoLens.Message PlaceCueBallResponse where
  messageName _ = Data.Text.pack "pool.v1.PlaceCueBallResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC4PlaceCueBallResponse\DC2(\n\
      \\ENQafter\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewR\ENQafter"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        after__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "after"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'after")) ::
              Data.ProtoLens.FieldDescriptor PlaceCueBallResponse
      in
        Data.Map.fromList [(Data.ProtoLens.Tag 1, after__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _PlaceCueBallResponse'_unknownFields
        (\ x__ y__ -> x__ {_PlaceCueBallResponse'_unknownFields = y__})
  defMessage
    = PlaceCueBallResponse'_constructor
        {_PlaceCueBallResponse'after = Prelude.Nothing,
         _PlaceCueBallResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          PlaceCueBallResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser PlaceCueBallResponse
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
                                       "after"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"after") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "PlaceCueBallResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (case
                  Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'after") _x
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
instance Control.DeepSeq.NFData PlaceCueBallResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_PlaceCueBallResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_PlaceCueBallResponse'after x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.matchId' @:: Lens' Presence Data.Text.Text@
         * 'Proto.Pool.V1.Play_Fields.by' @:: Lens' Presence Data.Text.Text@
         * 'Proto.Pool.V1.Play_Fields.angle' @:: Lens' Presence Prelude.Float@
         * 'Proto.Pool.V1.Play_Fields.power' @:: Lens' Presence Prelude.Float@
         * 'Proto.Pool.V1.Play_Fields.spin' @:: Lens' Presence Proto.Pool.V1.Common.Vec2@
         * 'Proto.Pool.V1.Play_Fields.maybe'spin' @:: Lens' Presence (Prelude.Maybe Proto.Pool.V1.Common.Vec2)@
         * 'Proto.Pool.V1.Play_Fields.cueBall' @:: Lens' Presence Proto.Pool.V1.Common.Vec2@
         * 'Proto.Pool.V1.Play_Fields.maybe'cueBall' @:: Lens' Presence (Prelude.Maybe Proto.Pool.V1.Common.Vec2)@ -}
data Presence
  = Presence'_constructor {_Presence'matchId :: !Data.Text.Text,
                           _Presence'by :: !Data.Text.Text,
                           _Presence'angle :: !Prelude.Float,
                           _Presence'power :: !Prelude.Float,
                           _Presence'spin :: !(Prelude.Maybe Proto.Pool.V1.Common.Vec2),
                           _Presence'cueBall :: !(Prelude.Maybe Proto.Pool.V1.Common.Vec2),
                           _Presence'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show Presence where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField Presence "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Presence'matchId (\ x__ y__ -> x__ {_Presence'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Presence "by" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Presence'by (\ x__ y__ -> x__ {_Presence'by = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Presence "angle" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Presence'angle (\ x__ y__ -> x__ {_Presence'angle = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Presence "power" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Presence'power (\ x__ y__ -> x__ {_Presence'power = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Presence "spin" Proto.Pool.V1.Common.Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Presence'spin (\ x__ y__ -> x__ {_Presence'spin = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField Presence "maybe'spin" (Prelude.Maybe Proto.Pool.V1.Common.Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Presence'spin (\ x__ y__ -> x__ {_Presence'spin = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Presence "cueBall" Proto.Pool.V1.Common.Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Presence'cueBall (\ x__ y__ -> x__ {_Presence'cueBall = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField Presence "maybe'cueBall" (Prelude.Maybe Proto.Pool.V1.Common.Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Presence'cueBall (\ x__ y__ -> x__ {_Presence'cueBall = y__}))
        Prelude.id
instance Data.ProtoLens.Message Presence where
  messageName _ = Data.Text.pack "pool.v1.Presence"
  packedMessageDescriptor _
    = "\n\
      \\bPresence\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\SO\n\
      \\STXby\CAN\STX \SOH(\tR\STXby\DC2\DC4\n\
      \\ENQangle\CAN\ETX \SOH(\STXR\ENQangle\DC2\DC4\n\
      \\ENQpower\CAN\EOT \SOH(\STXR\ENQpower\DC2!\n\
      \\EOTspin\CAN\ENQ \SOH(\v2\r.pool.v1.Vec2R\EOTspin\DC2-\n\
      \\bcue_ball\CAN\ACK \SOH(\v2\r.pool.v1.Vec2H\NULR\acueBall\136\SOH\SOHB\v\n\
      \\t_cue_ball"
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
              Data.ProtoLens.FieldDescriptor Presence
        by__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "by"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"by")) ::
              Data.ProtoLens.FieldDescriptor Presence
        angle__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "angle"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"angle")) ::
              Data.ProtoLens.FieldDescriptor Presence
        power__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "power"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"power")) ::
              Data.ProtoLens.FieldDescriptor Presence
        spin__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "spin"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'spin")) ::
              Data.ProtoLens.FieldDescriptor Presence
        cueBall__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "cue_ball"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'cueBall")) ::
              Data.ProtoLens.FieldDescriptor Presence
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor),
           (Data.ProtoLens.Tag 2, by__field_descriptor),
           (Data.ProtoLens.Tag 3, angle__field_descriptor),
           (Data.ProtoLens.Tag 4, power__field_descriptor),
           (Data.ProtoLens.Tag 5, spin__field_descriptor),
           (Data.ProtoLens.Tag 6, cueBall__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _Presence'_unknownFields
        (\ x__ y__ -> x__ {_Presence'_unknownFields = y__})
  defMessage
    = Presence'_constructor
        {_Presence'matchId = Data.ProtoLens.fieldDefault,
         _Presence'by = Data.ProtoLens.fieldDefault,
         _Presence'angle = Data.ProtoLens.fieldDefault,
         _Presence'power = Data.ProtoLens.fieldDefault,
         _Presence'spin = Prelude.Nothing,
         _Presence'cueBall = Prelude.Nothing, _Presence'_unknownFields = []}
  parseMessage
    = let
        loop :: Presence -> Data.ProtoLens.Encoding.Bytes.Parser Presence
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
                                       "by"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"by") y x)
                        29
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "angle"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"angle") y x)
                        37
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "power"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"power") y x)
                        42
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "spin"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"spin") y x)
                        50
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
          (do loop Data.ProtoLens.defMessage) "Presence"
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
                   (let
                      _v = Lens.Family2.view (Data.ProtoLens.Field.field @"angle") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 29)
                            ((Prelude..)
                               Data.ProtoLens.Encoding.Bytes.putFixed32
                               Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                   ((Data.Monoid.<>)
                      (let
                         _v = Lens.Family2.view (Data.ProtoLens.Field.field @"power") _x
                       in
                         if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                             Data.Monoid.mempty
                         else
                             (Data.Monoid.<>)
                               (Data.ProtoLens.Encoding.Bytes.putVarInt 37)
                               ((Prelude..)
                                  Data.ProtoLens.Encoding.Bytes.putFixed32
                                  Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                      ((Data.Monoid.<>)
                         (case
                              Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'spin") _x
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
                         ((Data.Monoid.<>)
                            (case
                                 Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'cueBall") _x
                             of
                               Prelude.Nothing -> Data.Monoid.mempty
                               (Prelude.Just _v)
                                 -> (Data.Monoid.<>)
                                      (Data.ProtoLens.Encoding.Bytes.putVarInt 50)
                                      ((Prelude..)
                                         (\ bs
                                            -> (Data.Monoid.<>)
                                                 (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                    (Prelude.fromIntegral
                                                       (Data.ByteString.length bs)))
                                                 (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                         Data.ProtoLens.encodeMessage _v))
                            (Data.ProtoLens.Encoding.Wire.buildFieldSet
                               (Lens.Family2.view Data.ProtoLens.unknownFields _x)))))))
instance Control.DeepSeq.NFData Presence where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_Presence'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_Presence'matchId x__)
                (Control.DeepSeq.deepseq
                   (_Presence'by x__)
                   (Control.DeepSeq.deepseq
                      (_Presence'angle x__)
                      (Control.DeepSeq.deepseq
                         (_Presence'power x__)
                         (Control.DeepSeq.deepseq
                            (_Presence'spin x__)
                            (Control.DeepSeq.deepseq (_Presence'cueBall x__) ()))))))
{- | Fields :
      -}
data Ready
  = Ready'_constructor {_Ready'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show Ready where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Message Ready where
  messageName _ = Data.Text.pack "pool.v1.Ready"
  packedMessageDescriptor _
    = "\n\
      \\ENQReady"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag = let in Data.Map.fromList []
  unknownFields
    = Lens.Family2.Unchecked.lens
        _Ready'_unknownFields
        (\ x__ y__ -> x__ {_Ready'_unknownFields = y__})
  defMessage = Ready'_constructor {_Ready'_unknownFields = []}
  parseMessage
    = let
        loop :: Ready -> Data.ProtoLens.Encoding.Bytes.Parser Ready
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
          (do loop Data.ProtoLens.defMessage) "Ready"
  buildMessage
    = \ _x
        -> Data.ProtoLens.Encoding.Wire.buildFieldSet
             (Lens.Family2.view Data.ProtoLens.unknownFields _x)
instance Control.DeepSeq.NFData Ready where
  rnf
    = \ x__ -> Control.DeepSeq.deepseq (_Ready'_unknownFields x__) ()
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.matchId' @:: Lens' ResignRequest Data.Text.Text@ -}
data ResignRequest
  = ResignRequest'_constructor {_ResignRequest'matchId :: !Data.Text.Text,
                                _ResignRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ResignRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField ResignRequest "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ResignRequest'matchId
           (\ x__ y__ -> x__ {_ResignRequest'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Message ResignRequest where
  messageName _ = Data.Text.pack "pool.v1.ResignRequest"
  packedMessageDescriptor _
    = "\n\
      \\rResignRequest\DC2\EM\n\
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
              Data.ProtoLens.FieldDescriptor ResignRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ResignRequest'_unknownFields
        (\ x__ y__ -> x__ {_ResignRequest'_unknownFields = y__})
  defMessage
    = ResignRequest'_constructor
        {_ResignRequest'matchId = Data.ProtoLens.fieldDefault,
         _ResignRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ResignRequest -> Data.ProtoLens.Encoding.Bytes.Parser ResignRequest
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
          (do loop Data.ProtoLens.defMessage) "ResignRequest"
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
instance Control.DeepSeq.NFData ResignRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ResignRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq (_ResignRequest'matchId x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.after' @:: Lens' ResignResponse Proto.Pool.V1.Common.MatchView@
         * 'Proto.Pool.V1.Play_Fields.maybe'after' @:: Lens' ResignResponse (Prelude.Maybe Proto.Pool.V1.Common.MatchView)@ -}
data ResignResponse
  = ResignResponse'_constructor {_ResignResponse'after :: !(Prelude.Maybe Proto.Pool.V1.Common.MatchView),
                                 _ResignResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ResignResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField ResignResponse "after" Proto.Pool.V1.Common.MatchView where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ResignResponse'after
           (\ x__ y__ -> x__ {_ResignResponse'after = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField ResignResponse "maybe'after" (Prelude.Maybe Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ResignResponse'after
           (\ x__ y__ -> x__ {_ResignResponse'after = y__}))
        Prelude.id
instance Data.ProtoLens.Message ResignResponse where
  messageName _ = Data.Text.pack "pool.v1.ResignResponse"
  packedMessageDescriptor _
    = "\n\
      \\SOResignResponse\DC2(\n\
      \\ENQafter\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewR\ENQafter"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        after__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "after"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'after")) ::
              Data.ProtoLens.FieldDescriptor ResignResponse
      in
        Data.Map.fromList [(Data.ProtoLens.Tag 1, after__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ResignResponse'_unknownFields
        (\ x__ y__ -> x__ {_ResignResponse'_unknownFields = y__})
  defMessage
    = ResignResponse'_constructor
        {_ResignResponse'after = Prelude.Nothing,
         _ResignResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ResignResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser ResignResponse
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
                                       "after"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"after") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "ResignResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (case
                  Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'after") _x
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
instance Control.DeepSeq.NFData ResignResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ResignResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_ResignResponse'after x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.matchId' @:: Lens' SendPresenceRequest Data.Text.Text@
         * 'Proto.Pool.V1.Play_Fields.angle' @:: Lens' SendPresenceRequest Prelude.Float@
         * 'Proto.Pool.V1.Play_Fields.power' @:: Lens' SendPresenceRequest Prelude.Float@
         * 'Proto.Pool.V1.Play_Fields.spin' @:: Lens' SendPresenceRequest Proto.Pool.V1.Common.Vec2@
         * 'Proto.Pool.V1.Play_Fields.maybe'spin' @:: Lens' SendPresenceRequest (Prelude.Maybe Proto.Pool.V1.Common.Vec2)@
         * 'Proto.Pool.V1.Play_Fields.cueBall' @:: Lens' SendPresenceRequest Proto.Pool.V1.Common.Vec2@
         * 'Proto.Pool.V1.Play_Fields.maybe'cueBall' @:: Lens' SendPresenceRequest (Prelude.Maybe Proto.Pool.V1.Common.Vec2)@ -}
data SendPresenceRequest
  = SendPresenceRequest'_constructor {_SendPresenceRequest'matchId :: !Data.Text.Text,
                                      _SendPresenceRequest'angle :: !Prelude.Float,
                                      _SendPresenceRequest'power :: !Prelude.Float,
                                      _SendPresenceRequest'spin :: !(Prelude.Maybe Proto.Pool.V1.Common.Vec2),
                                      _SendPresenceRequest'cueBall :: !(Prelude.Maybe Proto.Pool.V1.Common.Vec2),
                                      _SendPresenceRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show SendPresenceRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField SendPresenceRequest "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SendPresenceRequest'matchId
           (\ x__ y__ -> x__ {_SendPresenceRequest'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField SendPresenceRequest "angle" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SendPresenceRequest'angle
           (\ x__ y__ -> x__ {_SendPresenceRequest'angle = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField SendPresenceRequest "power" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SendPresenceRequest'power
           (\ x__ y__ -> x__ {_SendPresenceRequest'power = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField SendPresenceRequest "spin" Proto.Pool.V1.Common.Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SendPresenceRequest'spin
           (\ x__ y__ -> x__ {_SendPresenceRequest'spin = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField SendPresenceRequest "maybe'spin" (Prelude.Maybe Proto.Pool.V1.Common.Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SendPresenceRequest'spin
           (\ x__ y__ -> x__ {_SendPresenceRequest'spin = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField SendPresenceRequest "cueBall" Proto.Pool.V1.Common.Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SendPresenceRequest'cueBall
           (\ x__ y__ -> x__ {_SendPresenceRequest'cueBall = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField SendPresenceRequest "maybe'cueBall" (Prelude.Maybe Proto.Pool.V1.Common.Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SendPresenceRequest'cueBall
           (\ x__ y__ -> x__ {_SendPresenceRequest'cueBall = y__}))
        Prelude.id
instance Data.ProtoLens.Message SendPresenceRequest where
  messageName _ = Data.Text.pack "pool.v1.SendPresenceRequest"
  packedMessageDescriptor _
    = "\n\
      \\DC3SendPresenceRequest\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\DC4\n\
      \\ENQangle\CAN\STX \SOH(\STXR\ENQangle\DC2\DC4\n\
      \\ENQpower\CAN\ETX \SOH(\STXR\ENQpower\DC2!\n\
      \\EOTspin\CAN\EOT \SOH(\v2\r.pool.v1.Vec2R\EOTspin\DC2-\n\
      \\bcue_ball\CAN\ENQ \SOH(\v2\r.pool.v1.Vec2H\NULR\acueBall\136\SOH\SOHB\v\n\
      \\t_cue_ball"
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
              Data.ProtoLens.FieldDescriptor SendPresenceRequest
        angle__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "angle"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"angle")) ::
              Data.ProtoLens.FieldDescriptor SendPresenceRequest
        power__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "power"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"power")) ::
              Data.ProtoLens.FieldDescriptor SendPresenceRequest
        spin__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "spin"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'spin")) ::
              Data.ProtoLens.FieldDescriptor SendPresenceRequest
        cueBall__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "cue_ball"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'cueBall")) ::
              Data.ProtoLens.FieldDescriptor SendPresenceRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor),
           (Data.ProtoLens.Tag 2, angle__field_descriptor),
           (Data.ProtoLens.Tag 3, power__field_descriptor),
           (Data.ProtoLens.Tag 4, spin__field_descriptor),
           (Data.ProtoLens.Tag 5, cueBall__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _SendPresenceRequest'_unknownFields
        (\ x__ y__ -> x__ {_SendPresenceRequest'_unknownFields = y__})
  defMessage
    = SendPresenceRequest'_constructor
        {_SendPresenceRequest'matchId = Data.ProtoLens.fieldDefault,
         _SendPresenceRequest'angle = Data.ProtoLens.fieldDefault,
         _SendPresenceRequest'power = Data.ProtoLens.fieldDefault,
         _SendPresenceRequest'spin = Prelude.Nothing,
         _SendPresenceRequest'cueBall = Prelude.Nothing,
         _SendPresenceRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          SendPresenceRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser SendPresenceRequest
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
                        21
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "angle"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"angle") y x)
                        29
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "power"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"power") y x)
                        34
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "spin"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"spin") y x)
                        42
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
          (do loop Data.ProtoLens.defMessage) "SendPresenceRequest"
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
                   _v = Lens.Family2.view (Data.ProtoLens.Field.field @"angle") _x
                 in
                   if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                       Data.Monoid.mempty
                   else
                       (Data.Monoid.<>)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 21)
                         ((Prelude..)
                            Data.ProtoLens.Encoding.Bytes.putFixed32
                            Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                ((Data.Monoid.<>)
                   (let
                      _v = Lens.Family2.view (Data.ProtoLens.Field.field @"power") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 29)
                            ((Prelude..)
                               Data.ProtoLens.Encoding.Bytes.putFixed32
                               Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                   ((Data.Monoid.<>)
                      (case
                           Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'spin") _x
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
                      ((Data.Monoid.<>)
                         (case
                              Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'cueBall") _x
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
instance Control.DeepSeq.NFData SendPresenceRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_SendPresenceRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_SendPresenceRequest'matchId x__)
                (Control.DeepSeq.deepseq
                   (_SendPresenceRequest'angle x__)
                   (Control.DeepSeq.deepseq
                      (_SendPresenceRequest'power x__)
                      (Control.DeepSeq.deepseq
                         (_SendPresenceRequest'spin x__)
                         (Control.DeepSeq.deepseq (_SendPresenceRequest'cueBall x__) ())))))
{- | Fields :
      -}
data SendPresenceResponse
  = SendPresenceResponse'_constructor {_SendPresenceResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show SendPresenceResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Message SendPresenceResponse where
  messageName _ = Data.Text.pack "pool.v1.SendPresenceResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC4SendPresenceResponse"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag = let in Data.Map.fromList []
  unknownFields
    = Lens.Family2.Unchecked.lens
        _SendPresenceResponse'_unknownFields
        (\ x__ y__ -> x__ {_SendPresenceResponse'_unknownFields = y__})
  defMessage
    = SendPresenceResponse'_constructor
        {_SendPresenceResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          SendPresenceResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser SendPresenceResponse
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
          (do loop Data.ProtoLens.defMessage) "SendPresenceResponse"
  buildMessage
    = \ _x
        -> Data.ProtoLens.Encoding.Wire.buildFieldSet
             (Lens.Family2.view Data.ProtoLens.unknownFields _x)
instance Control.DeepSeq.NFData SendPresenceResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_SendPresenceResponse'_unknownFields x__) ()
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.matchId' @:: Lens' ShotPlayed Data.Text.Text@
         * 'Proto.Pool.V1.Play_Fields.by' @:: Lens' ShotPlayed Data.Text.Text@
         * 'Proto.Pool.V1.Play_Fields.shot' @:: Lens' ShotPlayed Proto.Pool.V1.Common.Shot@
         * 'Proto.Pool.V1.Play_Fields.maybe'shot' @:: Lens' ShotPlayed (Prelude.Maybe Proto.Pool.V1.Common.Shot)@
         * 'Proto.Pool.V1.Play_Fields.cueBall' @:: Lens' ShotPlayed Proto.Pool.V1.Common.Vec2@
         * 'Proto.Pool.V1.Play_Fields.maybe'cueBall' @:: Lens' ShotPlayed (Prelude.Maybe Proto.Pool.V1.Common.Vec2)@
         * 'Proto.Pool.V1.Play_Fields.result' @:: Lens' ShotPlayed Proto.Pool.V1.Common.ShotResult@
         * 'Proto.Pool.V1.Play_Fields.maybe'result' @:: Lens' ShotPlayed (Prelude.Maybe Proto.Pool.V1.Common.ShotResult)@
         * 'Proto.Pool.V1.Play_Fields.after' @:: Lens' ShotPlayed Proto.Pool.V1.Common.MatchView@
         * 'Proto.Pool.V1.Play_Fields.maybe'after' @:: Lens' ShotPlayed (Prelude.Maybe Proto.Pool.V1.Common.MatchView)@ -}
data ShotPlayed
  = ShotPlayed'_constructor {_ShotPlayed'matchId :: !Data.Text.Text,
                             _ShotPlayed'by :: !Data.Text.Text,
                             _ShotPlayed'shot :: !(Prelude.Maybe Proto.Pool.V1.Common.Shot),
                             _ShotPlayed'cueBall :: !(Prelude.Maybe Proto.Pool.V1.Common.Vec2),
                             _ShotPlayed'result :: !(Prelude.Maybe Proto.Pool.V1.Common.ShotResult),
                             _ShotPlayed'after :: !(Prelude.Maybe Proto.Pool.V1.Common.MatchView),
                             _ShotPlayed'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ShotPlayed where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField ShotPlayed "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'matchId (\ x__ y__ -> x__ {_ShotPlayed'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ShotPlayed "by" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'by (\ x__ y__ -> x__ {_ShotPlayed'by = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ShotPlayed "shot" Proto.Pool.V1.Common.Shot where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'shot (\ x__ y__ -> x__ {_ShotPlayed'shot = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField ShotPlayed "maybe'shot" (Prelude.Maybe Proto.Pool.V1.Common.Shot) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'shot (\ x__ y__ -> x__ {_ShotPlayed'shot = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ShotPlayed "cueBall" Proto.Pool.V1.Common.Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'cueBall (\ x__ y__ -> x__ {_ShotPlayed'cueBall = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField ShotPlayed "maybe'cueBall" (Prelude.Maybe Proto.Pool.V1.Common.Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'cueBall (\ x__ y__ -> x__ {_ShotPlayed'cueBall = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ShotPlayed "result" Proto.Pool.V1.Common.ShotResult where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'result (\ x__ y__ -> x__ {_ShotPlayed'result = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField ShotPlayed "maybe'result" (Prelude.Maybe Proto.Pool.V1.Common.ShotResult) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'result (\ x__ y__ -> x__ {_ShotPlayed'result = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ShotPlayed "after" Proto.Pool.V1.Common.MatchView where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'after (\ x__ y__ -> x__ {_ShotPlayed'after = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField ShotPlayed "maybe'after" (Prelude.Maybe Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotPlayed'after (\ x__ y__ -> x__ {_ShotPlayed'after = y__}))
        Prelude.id
instance Data.ProtoLens.Message ShotPlayed where
  messageName _ = Data.Text.pack "pool.v1.ShotPlayed"
  packedMessageDescriptor _
    = "\n\
      \\n\
      \ShotPlayed\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\SO\n\
      \\STXby\CAN\STX \SOH(\tR\STXby\DC2!\n\
      \\EOTshot\CAN\ETX \SOH(\v2\r.pool.v1.ShotR\EOTshot\DC2(\n\
      \\bcue_ball\CAN\EOT \SOH(\v2\r.pool.v1.Vec2R\acueBall\DC2+\n\
      \\ACKresult\CAN\ENQ \SOH(\v2\DC3.pool.v1.ShotResultR\ACKresult\DC2(\n\
      \\ENQafter\CAN\ACK \SOH(\v2\DC2.pool.v1.MatchViewR\ENQafter"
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
              Data.ProtoLens.FieldDescriptor ShotPlayed
        by__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "by"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"by")) ::
              Data.ProtoLens.FieldDescriptor ShotPlayed
        shot__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "shot"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Shot)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'shot")) ::
              Data.ProtoLens.FieldDescriptor ShotPlayed
        cueBall__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "cue_ball"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'cueBall")) ::
              Data.ProtoLens.FieldDescriptor ShotPlayed
        result__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "result"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.ShotResult)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'result")) ::
              Data.ProtoLens.FieldDescriptor ShotPlayed
        after__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "after"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'after")) ::
              Data.ProtoLens.FieldDescriptor ShotPlayed
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor),
           (Data.ProtoLens.Tag 2, by__field_descriptor),
           (Data.ProtoLens.Tag 3, shot__field_descriptor),
           (Data.ProtoLens.Tag 4, cueBall__field_descriptor),
           (Data.ProtoLens.Tag 5, result__field_descriptor),
           (Data.ProtoLens.Tag 6, after__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ShotPlayed'_unknownFields
        (\ x__ y__ -> x__ {_ShotPlayed'_unknownFields = y__})
  defMessage
    = ShotPlayed'_constructor
        {_ShotPlayed'matchId = Data.ProtoLens.fieldDefault,
         _ShotPlayed'by = Data.ProtoLens.fieldDefault,
         _ShotPlayed'shot = Prelude.Nothing,
         _ShotPlayed'cueBall = Prelude.Nothing,
         _ShotPlayed'result = Prelude.Nothing,
         _ShotPlayed'after = Prelude.Nothing,
         _ShotPlayed'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ShotPlayed -> Data.ProtoLens.Encoding.Bytes.Parser ShotPlayed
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
                        42
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "result"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"result") y x)
                        50
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "after"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"after") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "ShotPlayed"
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
                      ((Data.Monoid.<>)
                         (case
                              Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'result") _x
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
                         ((Data.Monoid.<>)
                            (case
                                 Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'after") _x
                             of
                               Prelude.Nothing -> Data.Monoid.mempty
                               (Prelude.Just _v)
                                 -> (Data.Monoid.<>)
                                      (Data.ProtoLens.Encoding.Bytes.putVarInt 50)
                                      ((Prelude..)
                                         (\ bs
                                            -> (Data.Monoid.<>)
                                                 (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                    (Prelude.fromIntegral
                                                       (Data.ByteString.length bs)))
                                                 (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                         Data.ProtoLens.encodeMessage _v))
                            (Data.ProtoLens.Encoding.Wire.buildFieldSet
                               (Lens.Family2.view Data.ProtoLens.unknownFields _x)))))))
instance Control.DeepSeq.NFData ShotPlayed where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ShotPlayed'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_ShotPlayed'matchId x__)
                (Control.DeepSeq.deepseq
                   (_ShotPlayed'by x__)
                   (Control.DeepSeq.deepseq
                      (_ShotPlayed'shot x__)
                      (Control.DeepSeq.deepseq
                         (_ShotPlayed'cueBall x__)
                         (Control.DeepSeq.deepseq
                            (_ShotPlayed'result x__)
                            (Control.DeepSeq.deepseq (_ShotPlayed'after x__) ()))))))
{- | Fields :
      -}
data SubscribeRequest
  = SubscribeRequest'_constructor {_SubscribeRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show SubscribeRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Message SubscribeRequest where
  messageName _ = Data.Text.pack "pool.v1.SubscribeRequest"
  packedMessageDescriptor _
    = "\n\
      \\DLESubscribeRequest"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag = let in Data.Map.fromList []
  unknownFields
    = Lens.Family2.Unchecked.lens
        _SubscribeRequest'_unknownFields
        (\ x__ y__ -> x__ {_SubscribeRequest'_unknownFields = y__})
  defMessage
    = SubscribeRequest'_constructor
        {_SubscribeRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          SubscribeRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser SubscribeRequest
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
          (do loop Data.ProtoLens.defMessage) "SubscribeRequest"
  buildMessage
    = \ _x
        -> Data.ProtoLens.Encoding.Wire.buildFieldSet
             (Lens.Family2.view Data.ProtoLens.unknownFields _x)
instance Control.DeepSeq.NFData SubscribeRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_SubscribeRequest'_unknownFields x__) ()
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.maybe'event' @:: Lens' SubscribeResponse (Prelude.Maybe SubscribeResponse'Event)@
         * 'Proto.Pool.V1.Play_Fields.maybe'matchUpdated' @:: Lens' SubscribeResponse (Prelude.Maybe Proto.Pool.V1.Common.MatchView)@
         * 'Proto.Pool.V1.Play_Fields.matchUpdated' @:: Lens' SubscribeResponse Proto.Pool.V1.Common.MatchView@
         * 'Proto.Pool.V1.Play_Fields.maybe'shotPlayed' @:: Lens' SubscribeResponse (Prelude.Maybe ShotPlayed)@
         * 'Proto.Pool.V1.Play_Fields.shotPlayed' @:: Lens' SubscribeResponse ShotPlayed@
         * 'Proto.Pool.V1.Play_Fields.maybe'presence' @:: Lens' SubscribeResponse (Prelude.Maybe Presence)@
         * 'Proto.Pool.V1.Play_Fields.presence' @:: Lens' SubscribeResponse Presence@
         * 'Proto.Pool.V1.Play_Fields.maybe'ready' @:: Lens' SubscribeResponse (Prelude.Maybe Ready)@
         * 'Proto.Pool.V1.Play_Fields.ready' @:: Lens' SubscribeResponse Ready@ -}
data SubscribeResponse
  = SubscribeResponse'_constructor {_SubscribeResponse'event :: !(Prelude.Maybe SubscribeResponse'Event),
                                    _SubscribeResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show SubscribeResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
data SubscribeResponse'Event
  = SubscribeResponse'MatchUpdated !Proto.Pool.V1.Common.MatchView |
    SubscribeResponse'ShotPlayed !ShotPlayed |
    SubscribeResponse'Presence !Presence |
    SubscribeResponse'Ready !Ready
  deriving stock (Prelude.Show, Prelude.Eq, Prelude.Ord)
instance Data.ProtoLens.Field.HasField SubscribeResponse "maybe'event" (Prelude.Maybe SubscribeResponse'Event) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField SubscribeResponse "maybe'matchUpdated" (Prelude.Maybe Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        (Lens.Family2.Unchecked.lens
           (\ x__
              -> case x__ of
                   (Prelude.Just (SubscribeResponse'MatchUpdated x__val))
                     -> Prelude.Just x__val
                   _otherwise -> Prelude.Nothing)
           (\ _ y__ -> Prelude.fmap SubscribeResponse'MatchUpdated y__))
instance Data.ProtoLens.Field.HasField SubscribeResponse "matchUpdated" Proto.Pool.V1.Common.MatchView where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        ((Prelude..)
           (Lens.Family2.Unchecked.lens
              (\ x__
                 -> case x__ of
                      (Prelude.Just (SubscribeResponse'MatchUpdated x__val))
                        -> Prelude.Just x__val
                      _otherwise -> Prelude.Nothing)
              (\ _ y__ -> Prelude.fmap SubscribeResponse'MatchUpdated y__))
           (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage))
instance Data.ProtoLens.Field.HasField SubscribeResponse "maybe'shotPlayed" (Prelude.Maybe ShotPlayed) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        (Lens.Family2.Unchecked.lens
           (\ x__
              -> case x__ of
                   (Prelude.Just (SubscribeResponse'ShotPlayed x__val))
                     -> Prelude.Just x__val
                   _otherwise -> Prelude.Nothing)
           (\ _ y__ -> Prelude.fmap SubscribeResponse'ShotPlayed y__))
instance Data.ProtoLens.Field.HasField SubscribeResponse "shotPlayed" ShotPlayed where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        ((Prelude..)
           (Lens.Family2.Unchecked.lens
              (\ x__
                 -> case x__ of
                      (Prelude.Just (SubscribeResponse'ShotPlayed x__val))
                        -> Prelude.Just x__val
                      _otherwise -> Prelude.Nothing)
              (\ _ y__ -> Prelude.fmap SubscribeResponse'ShotPlayed y__))
           (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage))
instance Data.ProtoLens.Field.HasField SubscribeResponse "maybe'presence" (Prelude.Maybe Presence) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        (Lens.Family2.Unchecked.lens
           (\ x__
              -> case x__ of
                   (Prelude.Just (SubscribeResponse'Presence x__val))
                     -> Prelude.Just x__val
                   _otherwise -> Prelude.Nothing)
           (\ _ y__ -> Prelude.fmap SubscribeResponse'Presence y__))
instance Data.ProtoLens.Field.HasField SubscribeResponse "presence" Presence where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        ((Prelude..)
           (Lens.Family2.Unchecked.lens
              (\ x__
                 -> case x__ of
                      (Prelude.Just (SubscribeResponse'Presence x__val))
                        -> Prelude.Just x__val
                      _otherwise -> Prelude.Nothing)
              (\ _ y__ -> Prelude.fmap SubscribeResponse'Presence y__))
           (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage))
instance Data.ProtoLens.Field.HasField SubscribeResponse "maybe'ready" (Prelude.Maybe Ready) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        (Lens.Family2.Unchecked.lens
           (\ x__
              -> case x__ of
                   (Prelude.Just (SubscribeResponse'Ready x__val))
                     -> Prelude.Just x__val
                   _otherwise -> Prelude.Nothing)
           (\ _ y__ -> Prelude.fmap SubscribeResponse'Ready y__))
instance Data.ProtoLens.Field.HasField SubscribeResponse "ready" Ready where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _SubscribeResponse'event
           (\ x__ y__ -> x__ {_SubscribeResponse'event = y__}))
        ((Prelude..)
           (Lens.Family2.Unchecked.lens
              (\ x__
                 -> case x__ of
                      (Prelude.Just (SubscribeResponse'Ready x__val))
                        -> Prelude.Just x__val
                      _otherwise -> Prelude.Nothing)
              (\ _ y__ -> Prelude.fmap SubscribeResponse'Ready y__))
           (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage))
instance Data.ProtoLens.Message SubscribeResponse where
  messageName _ = Data.Text.pack "pool.v1.SubscribeResponse"
  packedMessageDescriptor _
    = "\n\
      \\DC1SubscribeResponse\DC29\n\
      \\rmatch_updated\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewH\NULR\fmatchUpdated\DC26\n\
      \\vshot_played\CAN\STX \SOH(\v2\DC3.pool.v1.ShotPlayedH\NULR\n\
      \shotPlayed\DC2/\n\
      \\bpresence\CAN\ETX \SOH(\v2\DC1.pool.v1.PresenceH\NULR\bpresence\DC2&\n\
      \\ENQready\CAN\EOT \SOH(\v2\SO.pool.v1.ReadyH\NULR\ENQreadyB\a\n\
      \\ENQevent"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        matchUpdated__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "match_updated"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'matchUpdated")) ::
              Data.ProtoLens.FieldDescriptor SubscribeResponse
        shotPlayed__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "shot_played"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor ShotPlayed)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'shotPlayed")) ::
              Data.ProtoLens.FieldDescriptor SubscribeResponse
        presence__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "presence"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Presence)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'presence")) ::
              Data.ProtoLens.FieldDescriptor SubscribeResponse
        ready__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "ready"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Ready)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'ready")) ::
              Data.ProtoLens.FieldDescriptor SubscribeResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchUpdated__field_descriptor),
           (Data.ProtoLens.Tag 2, shotPlayed__field_descriptor),
           (Data.ProtoLens.Tag 3, presence__field_descriptor),
           (Data.ProtoLens.Tag 4, ready__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _SubscribeResponse'_unknownFields
        (\ x__ y__ -> x__ {_SubscribeResponse'_unknownFields = y__})
  defMessage
    = SubscribeResponse'_constructor
        {_SubscribeResponse'event = Prelude.Nothing,
         _SubscribeResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          SubscribeResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser SubscribeResponse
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
                                       "match_updated"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"matchUpdated") y x)
                        18
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "shot_played"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"shotPlayed") y x)
                        26
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "presence"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"presence") y x)
                        34
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "ready"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"ready") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "SubscribeResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (case
                  Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'event") _x
              of
                Prelude.Nothing -> Data.Monoid.mempty
                (Prelude.Just (SubscribeResponse'MatchUpdated v))
                  -> (Data.Monoid.<>)
                       (Data.ProtoLens.Encoding.Bytes.putVarInt 10)
                       ((Prelude..)
                          (\ bs
                             -> (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt
                                     (Prelude.fromIntegral (Data.ByteString.length bs)))
                                  (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                          Data.ProtoLens.encodeMessage v)
                (Prelude.Just (SubscribeResponse'ShotPlayed v))
                  -> (Data.Monoid.<>)
                       (Data.ProtoLens.Encoding.Bytes.putVarInt 18)
                       ((Prelude..)
                          (\ bs
                             -> (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt
                                     (Prelude.fromIntegral (Data.ByteString.length bs)))
                                  (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                          Data.ProtoLens.encodeMessage v)
                (Prelude.Just (SubscribeResponse'Presence v))
                  -> (Data.Monoid.<>)
                       (Data.ProtoLens.Encoding.Bytes.putVarInt 26)
                       ((Prelude..)
                          (\ bs
                             -> (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt
                                     (Prelude.fromIntegral (Data.ByteString.length bs)))
                                  (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                          Data.ProtoLens.encodeMessage v)
                (Prelude.Just (SubscribeResponse'Ready v))
                  -> (Data.Monoid.<>)
                       (Data.ProtoLens.Encoding.Bytes.putVarInt 34)
                       ((Prelude..)
                          (\ bs
                             -> (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt
                                     (Prelude.fromIntegral (Data.ByteString.length bs)))
                                  (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                          Data.ProtoLens.encodeMessage v))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData SubscribeResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_SubscribeResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq (_SubscribeResponse'event x__) ())
instance Control.DeepSeq.NFData SubscribeResponse'Event where
  rnf (SubscribeResponse'MatchUpdated x__) = Control.DeepSeq.rnf x__
  rnf (SubscribeResponse'ShotPlayed x__) = Control.DeepSeq.rnf x__
  rnf (SubscribeResponse'Presence x__) = Control.DeepSeq.rnf x__
  rnf (SubscribeResponse'Ready x__) = Control.DeepSeq.rnf x__
_SubscribeResponse'MatchUpdated ::
  Data.ProtoLens.Prism.Prism' SubscribeResponse'Event Proto.Pool.V1.Common.MatchView
_SubscribeResponse'MatchUpdated
  = Data.ProtoLens.Prism.prism'
      SubscribeResponse'MatchUpdated
      (\ p__
         -> case p__ of
              (SubscribeResponse'MatchUpdated p__val) -> Prelude.Just p__val
              _otherwise -> Prelude.Nothing)
_SubscribeResponse'ShotPlayed ::
  Data.ProtoLens.Prism.Prism' SubscribeResponse'Event ShotPlayed
_SubscribeResponse'ShotPlayed
  = Data.ProtoLens.Prism.prism'
      SubscribeResponse'ShotPlayed
      (\ p__
         -> case p__ of
              (SubscribeResponse'ShotPlayed p__val) -> Prelude.Just p__val
              _otherwise -> Prelude.Nothing)
_SubscribeResponse'Presence ::
  Data.ProtoLens.Prism.Prism' SubscribeResponse'Event Presence
_SubscribeResponse'Presence
  = Data.ProtoLens.Prism.prism'
      SubscribeResponse'Presence
      (\ p__
         -> case p__ of
              (SubscribeResponse'Presence p__val) -> Prelude.Just p__val
              _otherwise -> Prelude.Nothing)
_SubscribeResponse'Ready ::
  Data.ProtoLens.Prism.Prism' SubscribeResponse'Event Ready
_SubscribeResponse'Ready
  = Data.ProtoLens.Prism.prism'
      SubscribeResponse'Ready
      (\ p__
         -> case p__ of
              (SubscribeResponse'Ready p__val) -> Prelude.Just p__val
              _otherwise -> Prelude.Nothing)
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.matchId' @:: Lens' TakeShotRequest Data.Text.Text@
         * 'Proto.Pool.V1.Play_Fields.shot' @:: Lens' TakeShotRequest Proto.Pool.V1.Common.Shot@
         * 'Proto.Pool.V1.Play_Fields.maybe'shot' @:: Lens' TakeShotRequest (Prelude.Maybe Proto.Pool.V1.Common.Shot)@
         * 'Proto.Pool.V1.Play_Fields.idempotencyKey' @:: Lens' TakeShotRequest Data.Text.Text@ -}
data TakeShotRequest
  = TakeShotRequest'_constructor {_TakeShotRequest'matchId :: !Data.Text.Text,
                                  _TakeShotRequest'shot :: !(Prelude.Maybe Proto.Pool.V1.Common.Shot),
                                  _TakeShotRequest'idempotencyKey :: !Data.Text.Text,
                                  _TakeShotRequest'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show TakeShotRequest where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField TakeShotRequest "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TakeShotRequest'matchId
           (\ x__ y__ -> x__ {_TakeShotRequest'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField TakeShotRequest "shot" Proto.Pool.V1.Common.Shot where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TakeShotRequest'shot
           (\ x__ y__ -> x__ {_TakeShotRequest'shot = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField TakeShotRequest "maybe'shot" (Prelude.Maybe Proto.Pool.V1.Common.Shot) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TakeShotRequest'shot
           (\ x__ y__ -> x__ {_TakeShotRequest'shot = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField TakeShotRequest "idempotencyKey" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TakeShotRequest'idempotencyKey
           (\ x__ y__ -> x__ {_TakeShotRequest'idempotencyKey = y__}))
        Prelude.id
instance Data.ProtoLens.Message TakeShotRequest where
  messageName _ = Data.Text.pack "pool.v1.TakeShotRequest"
  packedMessageDescriptor _
    = "\n\
      \\SITakeShotRequest\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2!\n\
      \\EOTshot\CAN\STX \SOH(\v2\r.pool.v1.ShotR\EOTshot\DC2'\n\
      \\SIidempotency_key\CAN\ETX \SOH(\tR\SOidempotencyKey"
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
              Data.ProtoLens.FieldDescriptor TakeShotRequest
        shot__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "shot"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.Shot)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'shot")) ::
              Data.ProtoLens.FieldDescriptor TakeShotRequest
        idempotencyKey__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "idempotency_key"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"idempotencyKey")) ::
              Data.ProtoLens.FieldDescriptor TakeShotRequest
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor),
           (Data.ProtoLens.Tag 2, shot__field_descriptor),
           (Data.ProtoLens.Tag 3, idempotencyKey__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _TakeShotRequest'_unknownFields
        (\ x__ y__ -> x__ {_TakeShotRequest'_unknownFields = y__})
  defMessage
    = TakeShotRequest'_constructor
        {_TakeShotRequest'matchId = Data.ProtoLens.fieldDefault,
         _TakeShotRequest'shot = Prelude.Nothing,
         _TakeShotRequest'idempotencyKey = Data.ProtoLens.fieldDefault,
         _TakeShotRequest'_unknownFields = []}
  parseMessage
    = let
        loop ::
          TakeShotRequest
          -> Data.ProtoLens.Encoding.Bytes.Parser TakeShotRequest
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
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "shot"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"shot") y x)
                        26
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
          (do loop Data.ProtoLens.defMessage) "TakeShotRequest"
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
                (case
                     Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'shot") _x
                 of
                   Prelude.Nothing -> Data.Monoid.mempty
                   (Prelude.Just _v)
                     -> (Data.Monoid.<>)
                          (Data.ProtoLens.Encoding.Bytes.putVarInt 18)
                          ((Prelude..)
                             (\ bs
                                -> (Data.Monoid.<>)
                                     (Data.ProtoLens.Encoding.Bytes.putVarInt
                                        (Prelude.fromIntegral (Data.ByteString.length bs)))
                                     (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                             Data.ProtoLens.encodeMessage _v))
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
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 26)
                            ((Prelude..)
                               (\ bs
                                  -> (Data.Monoid.<>)
                                       (Data.ProtoLens.Encoding.Bytes.putVarInt
                                          (Prelude.fromIntegral (Data.ByteString.length bs)))
                                       (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                               Data.Text.Encoding.encodeUtf8 _v))
                   (Data.ProtoLens.Encoding.Wire.buildFieldSet
                      (Lens.Family2.view Data.ProtoLens.unknownFields _x))))
instance Control.DeepSeq.NFData TakeShotRequest where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_TakeShotRequest'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_TakeShotRequest'matchId x__)
                (Control.DeepSeq.deepseq
                   (_TakeShotRequest'shot x__)
                   (Control.DeepSeq.deepseq
                      (_TakeShotRequest'idempotencyKey x__) ())))
{- | Fields :
     
         * 'Proto.Pool.V1.Play_Fields.result' @:: Lens' TakeShotResponse Proto.Pool.V1.Common.ShotResult@
         * 'Proto.Pool.V1.Play_Fields.maybe'result' @:: Lens' TakeShotResponse (Prelude.Maybe Proto.Pool.V1.Common.ShotResult)@
         * 'Proto.Pool.V1.Play_Fields.after' @:: Lens' TakeShotResponse Proto.Pool.V1.Common.MatchView@
         * 'Proto.Pool.V1.Play_Fields.maybe'after' @:: Lens' TakeShotResponse (Prelude.Maybe Proto.Pool.V1.Common.MatchView)@ -}
data TakeShotResponse
  = TakeShotResponse'_constructor {_TakeShotResponse'result :: !(Prelude.Maybe Proto.Pool.V1.Common.ShotResult),
                                   _TakeShotResponse'after :: !(Prelude.Maybe Proto.Pool.V1.Common.MatchView),
                                   _TakeShotResponse'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show TakeShotResponse where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField TakeShotResponse "result" Proto.Pool.V1.Common.ShotResult where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TakeShotResponse'result
           (\ x__ y__ -> x__ {_TakeShotResponse'result = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField TakeShotResponse "maybe'result" (Prelude.Maybe Proto.Pool.V1.Common.ShotResult) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TakeShotResponse'result
           (\ x__ y__ -> x__ {_TakeShotResponse'result = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField TakeShotResponse "after" Proto.Pool.V1.Common.MatchView where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TakeShotResponse'after
           (\ x__ y__ -> x__ {_TakeShotResponse'after = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField TakeShotResponse "maybe'after" (Prelude.Maybe Proto.Pool.V1.Common.MatchView) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TakeShotResponse'after
           (\ x__ y__ -> x__ {_TakeShotResponse'after = y__}))
        Prelude.id
instance Data.ProtoLens.Message TakeShotResponse where
  messageName _ = Data.Text.pack "pool.v1.TakeShotResponse"
  packedMessageDescriptor _
    = "\n\
      \\DLETakeShotResponse\DC2+\n\
      \\ACKresult\CAN\SOH \SOH(\v2\DC3.pool.v1.ShotResultR\ACKresult\DC2(\n\
      \\ENQafter\CAN\STX \SOH(\v2\DC2.pool.v1.MatchViewR\ENQafter"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        result__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "result"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.ShotResult)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'result")) ::
              Data.ProtoLens.FieldDescriptor TakeShotResponse
        after__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "after"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Proto.Pool.V1.Common.MatchView)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'after")) ::
              Data.ProtoLens.FieldDescriptor TakeShotResponse
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, result__field_descriptor),
           (Data.ProtoLens.Tag 2, after__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _TakeShotResponse'_unknownFields
        (\ x__ y__ -> x__ {_TakeShotResponse'_unknownFields = y__})
  defMessage
    = TakeShotResponse'_constructor
        {_TakeShotResponse'result = Prelude.Nothing,
         _TakeShotResponse'after = Prelude.Nothing,
         _TakeShotResponse'_unknownFields = []}
  parseMessage
    = let
        loop ::
          TakeShotResponse
          -> Data.ProtoLens.Encoding.Bytes.Parser TakeShotResponse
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
                                       "result"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"result") y x)
                        18
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "after"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"after") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "TakeShotResponse"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (case
                  Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'result") _x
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
                (case
                     Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'after") _x
                 of
                   Prelude.Nothing -> Data.Monoid.mempty
                   (Prelude.Just _v)
                     -> (Data.Monoid.<>)
                          (Data.ProtoLens.Encoding.Bytes.putVarInt 18)
                          ((Prelude..)
                             (\ bs
                                -> (Data.Monoid.<>)
                                     (Data.ProtoLens.Encoding.Bytes.putVarInt
                                        (Prelude.fromIntegral (Data.ByteString.length bs)))
                                     (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                             Data.ProtoLens.encodeMessage _v))
                (Data.ProtoLens.Encoding.Wire.buildFieldSet
                   (Lens.Family2.view Data.ProtoLens.unknownFields _x)))
instance Control.DeepSeq.NFData TakeShotResponse where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_TakeShotResponse'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_TakeShotResponse'result x__)
                (Control.DeepSeq.deepseq (_TakeShotResponse'after x__) ()))
data Play = Play {}
instance Data.ProtoLens.Service.Types.Service Play where
  type ServiceName Play = "Play"
  type ServicePackage Play = "pool.v1"
  type ServiceMethods Play = '["placeCueBall",
                               "resign",
                               "sendPresence",
                               "subscribe",
                               "takeShot"]
  packedServiceDescriptor _
    = "\n\
      \\EOTPlay\DC2D\n\
      \\tSubscribe\DC2\EM.pool.v1.SubscribeRequest\SUB\SUB.pool.v1.SubscribeResponse0\SOH\DC2?\n\
      \\bTakeShot\DC2\CAN.pool.v1.TakeShotRequest\SUB\EM.pool.v1.TakeShotResponse\DC2K\n\
      \\fPlaceCueBall\DC2\FS.pool.v1.PlaceCueBallRequest\SUB\GS.pool.v1.PlaceCueBallResponse\DC29\n\
      \\ACKResign\DC2\SYN.pool.v1.ResignRequest\SUB\ETB.pool.v1.ResignResponse\DC2K\n\
      \\fSendPresence\DC2\FS.pool.v1.SendPresenceRequest\SUB\GS.pool.v1.SendPresenceResponse"
instance Data.ProtoLens.Service.Types.HasMethodImpl Play "subscribe" where
  type MethodName Play "subscribe" = "Subscribe"
  type MethodInput Play "subscribe" = SubscribeRequest
  type MethodOutput Play "subscribe" = SubscribeResponse
  type MethodStreamingType Play "subscribe" = 'Data.ProtoLens.Service.Types.ServerStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Play "takeShot" where
  type MethodName Play "takeShot" = "TakeShot"
  type MethodInput Play "takeShot" = TakeShotRequest
  type MethodOutput Play "takeShot" = TakeShotResponse
  type MethodStreamingType Play "takeShot" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Play "placeCueBall" where
  type MethodName Play "placeCueBall" = "PlaceCueBall"
  type MethodInput Play "placeCueBall" = PlaceCueBallRequest
  type MethodOutput Play "placeCueBall" = PlaceCueBallResponse
  type MethodStreamingType Play "placeCueBall" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Play "resign" where
  type MethodName Play "resign" = "Resign"
  type MethodInput Play "resign" = ResignRequest
  type MethodOutput Play "resign" = ResignResponse
  type MethodStreamingType Play "resign" = 'Data.ProtoLens.Service.Types.NonStreaming
instance Data.ProtoLens.Service.Types.HasMethodImpl Play "sendPresence" where
  type MethodName Play "sendPresence" = "SendPresence"
  type MethodInput Play "sendPresence" = SendPresenceRequest
  type MethodOutput Play "sendPresence" = SendPresenceResponse
  type MethodStreamingType Play "sendPresence" = 'Data.ProtoLens.Service.Types.NonStreaming
packedFileDescriptor :: Data.ByteString.ByteString
packedFileDescriptor
  = "\n\
    \\DC2pool/v1/play.proto\DC2\apool.v1\SUB\DC4pool/v1/common.proto\"\DC2\n\
    \\DLESubscribeRequest\"\219\SOH\n\
    \\n\
    \ShotPlayed\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\SO\n\
    \\STXby\CAN\STX \SOH(\tR\STXby\DC2!\n\
    \\EOTshot\CAN\ETX \SOH(\v2\r.pool.v1.ShotR\EOTshot\DC2(\n\
    \\bcue_ball\CAN\EOT \SOH(\v2\r.pool.v1.Vec2R\acueBall\DC2+\n\
    \\ACKresult\CAN\ENQ \SOH(\v2\DC3.pool.v1.ShotResultR\ACKresult\DC2(\n\
    \\ENQafter\CAN\ACK \SOH(\v2\DC2.pool.v1.MatchViewR\ENQafter\"\192\SOH\n\
    \\bPresence\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\SO\n\
    \\STXby\CAN\STX \SOH(\tR\STXby\DC2\DC4\n\
    \\ENQangle\CAN\ETX \SOH(\STXR\ENQangle\DC2\DC4\n\
    \\ENQpower\CAN\EOT \SOH(\STXR\ENQpower\DC2!\n\
    \\EOTspin\CAN\ENQ \SOH(\v2\r.pool.v1.Vec2R\EOTspin\DC2-\n\
    \\bcue_ball\CAN\ACK \SOH(\v2\r.pool.v1.Vec2H\NULR\acueBall\136\SOH\SOHB\v\n\
    \\t_cue_ball\"\232\SOH\n\
    \\DC1SubscribeResponse\DC29\n\
    \\rmatch_updated\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewH\NULR\fmatchUpdated\DC26\n\
    \\vshot_played\CAN\STX \SOH(\v2\DC3.pool.v1.ShotPlayedH\NULR\n\
    \shotPlayed\DC2/\n\
    \\bpresence\CAN\ETX \SOH(\v2\DC1.pool.v1.PresenceH\NULR\bpresence\DC2&\n\
    \\ENQready\CAN\EOT \SOH(\v2\SO.pool.v1.ReadyH\NULR\ENQreadyB\a\n\
    \\ENQevent\"\a\n\
    \\ENQReady\"x\n\
    \\SITakeShotRequest\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2!\n\
    \\EOTshot\CAN\STX \SOH(\v2\r.pool.v1.ShotR\EOTshot\DC2'\n\
    \\SIidempotency_key\CAN\ETX \SOH(\tR\SOidempotencyKey\"i\n\
    \\DLETakeShotResponse\DC2+\n\
    \\ACKresult\CAN\SOH \SOH(\v2\DC3.pool.v1.ShotResultR\ACKresult\DC2(\n\
    \\ENQafter\CAN\STX \SOH(\v2\DC2.pool.v1.MatchViewR\ENQafter\"z\n\
    \\DC3PlaceCueBallRequest\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\US\n\
    \\ETXpos\CAN\STX \SOH(\v2\r.pool.v1.Vec2R\ETXpos\DC2'\n\
    \\SIidempotency_key\CAN\ETX \SOH(\tR\SOidempotencyKey\"@\n\
    \\DC4PlaceCueBallResponse\DC2(\n\
    \\ENQafter\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewR\ENQafter\"*\n\
    \\rResignRequest\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\":\n\
    \\SOResignResponse\DC2(\n\
    \\ENQafter\CAN\SOH \SOH(\v2\DC2.pool.v1.MatchViewR\ENQafter\"\187\SOH\n\
    \\DC3SendPresenceRequest\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\DC4\n\
    \\ENQangle\CAN\STX \SOH(\STXR\ENQangle\DC2\DC4\n\
    \\ENQpower\CAN\ETX \SOH(\STXR\ENQpower\DC2!\n\
    \\EOTspin\CAN\EOT \SOH(\v2\r.pool.v1.Vec2R\EOTspin\DC2-\n\
    \\bcue_ball\CAN\ENQ \SOH(\v2\r.pool.v1.Vec2H\NULR\acueBall\136\SOH\SOHB\v\n\
    \\t_cue_ball\"\SYN\n\
    \\DC4SendPresenceResponse2\226\STX\n\
    \\EOTPlay\DC2D\n\
    \\tSubscribe\DC2\EM.pool.v1.SubscribeRequest\SUB\SUB.pool.v1.SubscribeResponse0\SOH\DC2?\n\
    \\bTakeShot\DC2\CAN.pool.v1.TakeShotRequest\SUB\EM.pool.v1.TakeShotResponse\DC2K\n\
    \\fPlaceCueBall\DC2\FS.pool.v1.PlaceCueBallRequest\SUB\GS.pool.v1.PlaceCueBallResponse\DC29\n\
    \\ACKResign\DC2\SYN.pool.v1.ResignRequest\SUB\ETB.pool.v1.ResignResponse\DC2K\n\
    \\fSendPresence\DC2\FS.pool.v1.SendPresenceRequest\SUB\GS.pool.v1.SendPresenceResponseJ\226\GS\n\
    \\ACK\DC2\EOT\NUL\NULl\US\n\
    \\b\n\
    \\SOH\f\DC2\ETX\NUL\NUL\DC2\n\
    \\b\n\
    \\SOH\STX\DC2\ETX\STX\NUL\DLE\n\
    \\t\n\
    \\STX\ETX\NUL\DC2\ETX\EOT\NUL\RS\n\
    \\217\ETX\n\
    \\STX\ACK\NUL\DC2\EOT\SO\NUL\FS\SOH\SUB\204\ETX Playing a match.\n\
    \\n\
    \ Streaming shape, and why: browsers cannot client-stream. WebKit ships\n\
    \ streaming uploads only as `duplex: \"half\"`, which cannot carry bidi. So the\n\
    \ downlink is one server-stream per player and the uplink is unary \226\128\148 which is\n\
    \ also simply the right shape here. Commands are discrete and must be\n\
    \ idempotent; presence is lossy and latest-wins, and a reliable ordered\n\
    \ stream would only deliver stale aim frames behind head-of-line blocking.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\ACK\NUL\SOH\DC2\ETX\SO\b\f\n\
    \\172\SOH\n\
    \\EOT\ACK\NUL\STX\NUL\DC2\ETX\DC2\STXE\SUB\158\SOH One stream per player, carrying events for all of their matches.\n\
    \ Re-subscribing replays current state, so a dropped connection needs no\n\
    \ recovery protocol.\n\
    \\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\SOH\DC2\ETX\DC2\ACK\SI\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\STX\DC2\ETX\DC2\DLE \n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\ACK\DC2\ETX\DC2+1\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\NUL\ETX\DC2\ETX\DC22C\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\SOH\DC2\ETX\DC4\STX;\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\SOH\DC2\ETX\DC4\ACK\SO\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\STX\DC2\ETX\DC4\SI\RS\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\SOH\ETX\DC2\ETX\DC4)9\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\STX\DC2\ETX\NAK\STXG\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\STX\SOH\DC2\ETX\NAK\ACK\DC2\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\STX\STX\DC2\ETX\NAK\DC3&\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\STX\ETX\DC2\ETX\NAK1E\n\
    \\v\n\
    \\EOT\ACK\NUL\STX\ETX\DC2\ETX\SYN\STX5\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ETX\SOH\DC2\ETX\SYN\ACK\f\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ETX\STX\DC2\ETX\SYN\r\SUB\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\ETX\ETX\DC2\ETX\SYN%3\n\
    \\173\SOH\n\
    \\EOT\ACK\NUL\STX\EOT\DC2\ETX\ESC\STXG\SUB\159\SOH Aim telemetry, ~10 Hz while aiming. Never persisted, never affects a\n\
    \ verdict. Pool is turn-based, so at most one client per match sends this\n\
    \ at any moment.\n\
    \\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\EOT\SOH\DC2\ETX\ESC\ACK\DC2\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\EOT\STX\DC2\ETX\ESC\DC3&\n\
    \\f\n\
    \\ENQ\ACK\NUL\STX\EOT\ETX\DC2\ETX\ESC1E\n\
    \\t\n\
    \\STX\EOT\NUL\DC2\ETX\RS\NUL\ESC\n\
    \\n\
    \\n\
    \\ETX\EOT\NUL\SOH\DC2\ETX\RS\b\CAN\n\
    \r\n\
    \\STX\EOT\SOH\DC2\EOT\"\NUL)\SOH\SUBf Sent when a player takes a shot: the shot, its resolved trajectory, and the\n\
    \ match state afterwards.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\EOT\SOH\SOH\DC2\ETX\"\b\DC2\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\NUL\DC2\ETX#\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\ENQ\DC2\ETX#\STX\b\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\SOH\DC2\ETX#\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\ETX\DC2\ETX#\DC4\NAK\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\SOH\DC2\ETX$\STX\DLE\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\ENQ\DC2\ETX$\STX\b\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\SOH\DC2\ETX$\t\v\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\ETX\DC2\ETX$\SO\SI\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\STX\DC2\ETX%\STX\DLE\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\STX\ACK\DC2\ETX%\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\STX\SOH\DC2\ETX%\a\v\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\STX\ETX\DC2\ETX%\SO\SI\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\ETX\DC2\ETX&\STX\DC4\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\ETX\ACK\DC2\ETX&\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\ETX\SOH\DC2\ETX&\a\SI\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\ETX\ETX\DC2\ETX&\DC2\DC3\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\EOT\DC2\ETX'\STX\CAN\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\EOT\ACK\DC2\ETX'\STX\f\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\EOT\SOH\DC2\ETX'\r\DC3\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\EOT\ETX\DC2\ETX'\SYN\ETB\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\ENQ\DC2\ETX(\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\ENQ\ACK\DC2\ETX(\STX\v\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\ENQ\SOH\DC2\ETX(\f\DC1\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\ENQ\ETX\DC2\ETX(\DC4\NAK\n\
    \\n\
    \\n\
    \\STX\EOT\STX\DC2\EOT+\NUL3\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\STX\SOH\DC2\ETX+\b\DLE\n\
    \\v\n\
    \\EOT\EOT\STX\STX\NUL\DC2\ETX,\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\ENQ\DC2\ETX,\STX\b\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\SOH\DC2\ETX,\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\ETX\DC2\ETX,\DC4\NAK\n\
    \\v\n\
    \\EOT\EOT\STX\STX\SOH\DC2\ETX-\STX\DLE\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\SOH\ENQ\DC2\ETX-\STX\b\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\SOH\SOH\DC2\ETX-\t\v\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\SOH\ETX\DC2\ETX-\SO\SI\n\
    \\v\n\
    \\EOT\EOT\STX\STX\STX\DC2\ETX.\STX\DC2\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\STX\ENQ\DC2\ETX.\STX\a\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\STX\SOH\DC2\ETX.\b\r\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\STX\ETX\DC2\ETX.\DLE\DC1\n\
    \\v\n\
    \\EOT\EOT\STX\STX\ETX\DC2\ETX/\STX\DC2\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ETX\ENQ\DC2\ETX/\STX\a\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ETX\SOH\DC2\ETX/\b\r\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ETX\ETX\DC2\ETX/\DLE\DC1\n\
    \\v\n\
    \\EOT\EOT\STX\STX\EOT\DC2\ETX0\STX\DLE\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\EOT\ACK\DC2\ETX0\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\EOT\SOH\DC2\ETX0\a\v\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\EOT\ETX\DC2\ETX0\SO\SI\n\
    \Q\n\
    \\EOT\EOT\STX\STX\ENQ\DC2\ETX2\STX\GS\SUBD Present only while the sender has ball in hand and is positioning.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ENQ\EOT\DC2\ETX2\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ENQ\ACK\DC2\ETX2\v\SI\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ENQ\SOH\DC2\ETX2\DLE\CAN\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ENQ\ETX\DC2\ETX2\ESC\FS\n\
    \e\n\
    \\STX\EOT\ETX\DC2\EOT7\NULA\SOH\SUBY One event on a player's subscription. A single stream carries every match\n\
    \ they are in.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\EOT\ETX\SOH\DC2\ETX7\b\EM\n\
    \\f\n\
    \\EOT\EOT\ETX\b\NUL\DC2\EOT8\STX@\ETX\n\
    \\f\n\
    \\ENQ\EOT\ETX\b\NUL\SOH\DC2\ETX8\b\r\n\
    \c\n\
    \\EOT\EOT\ETX\STX\NUL\DC2\ETX;\EOT \SUBV Sent on subscribe for every live match, and on any state change that\n\
    \ is not a shot.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\ACK\DC2\ETX;\EOT\r\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\SOH\DC2\ETX;\SO\ESC\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\ETX\DC2\ETX;\RS\US\n\
    \\v\n\
    \\EOT\EOT\ETX\STX\SOH\DC2\ETX<\EOT\US\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\SOH\ACK\DC2\ETX<\EOT\SO\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\SOH\SOH\DC2\ETX<\SI\SUB\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\SOH\ETX\DC2\ETX<\GS\RS\n\
    \\v\n\
    \\EOT\EOT\ETX\STX\STX\DC2\ETX=\EOT\SUB\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\STX\ACK\DC2\ETX=\EOT\f\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\STX\SOH\DC2\ETX=\r\NAK\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\STX\ETX\DC2\ETX=\CAN\EM\n\
    \M\n\
    \\EOT\EOT\ETX\STX\ETX\DC2\ETX?\EOT\DC4\SUB@ The subscription is healthy and the initial burst is complete.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\ETX\ACK\DC2\ETX?\EOT\t\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\ETX\SOH\DC2\ETX?\n\
    \\SI\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\ETX\ETX\DC2\ETX?\DC2\DC3\n\
    \\t\n\
    \\STX\EOT\EOT\DC2\ETXC\NUL\DLE\n\
    \\n\
    \\n\
    \\ETX\EOT\EOT\SOH\DC2\ETXC\b\r\n\
    \\n\
    \\n\
    \\STX\EOT\ENQ\DC2\EOTE\NULK\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\ENQ\SOH\DC2\ETXE\b\ETB\n\
    \\v\n\
    \\EOT\EOT\ENQ\STX\NUL\DC2\ETXF\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\ENQ\DC2\ETXF\STX\b\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\SOH\DC2\ETXF\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\ETX\DC2\ETXF\DC4\NAK\n\
    \\v\n\
    \\EOT\EOT\ENQ\STX\SOH\DC2\ETXG\STX\DLE\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\SOH\ACK\DC2\ETXG\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\SOH\SOH\DC2\ETXG\a\v\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\SOH\ETX\DC2\ETXG\SO\SI\n\
    \\135\SOH\n\
    \\EOT\EOT\ENQ\STX\STX\DC2\ETXJ\STX\GS\SUBz Client-generated UUID. A retry after a dropped mobile connection returns\n\
    \ the original result instead of shooting twice.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\STX\ENQ\DC2\ETXJ\STX\b\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\STX\SOH\DC2\ETXJ\t\CAN\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\STX\ETX\DC2\ETXJ\ESC\FS\n\
    \\n\
    \\n\
    \\STX\EOT\ACK\DC2\EOTM\NULP\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\ACK\SOH\DC2\ETXM\b\CAN\n\
    \\v\n\
    \\EOT\EOT\ACK\STX\NUL\DC2\ETXN\STX\CAN\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\NUL\ACK\DC2\ETXN\STX\f\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\NUL\SOH\DC2\ETXN\r\DC3\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\NUL\ETX\DC2\ETXN\SYN\ETB\n\
    \\v\n\
    \\EOT\EOT\ACK\STX\SOH\DC2\ETXO\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\SOH\ACK\DC2\ETXO\STX\v\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\SOH\SOH\DC2\ETXO\f\DC1\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\SOH\ETX\DC2\ETXO\DC4\NAK\n\
    \\n\
    \\n\
    \\STX\EOT\a\DC2\EOTR\NULV\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\a\SOH\DC2\ETXR\b\ESC\n\
    \\v\n\
    \\EOT\EOT\a\STX\NUL\DC2\ETXS\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\ENQ\DC2\ETXS\STX\b\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\SOH\DC2\ETXS\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\ETX\DC2\ETXS\DC4\NAK\n\
    \\v\n\
    \\EOT\EOT\a\STX\SOH\DC2\ETXT\STX\SI\n\
    \\f\n\
    \\ENQ\EOT\a\STX\SOH\ACK\DC2\ETXT\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\a\STX\SOH\SOH\DC2\ETXT\a\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\a\STX\SOH\ETX\DC2\ETXT\r\SO\n\
    \\v\n\
    \\EOT\EOT\a\STX\STX\DC2\ETXU\STX\GS\n\
    \\f\n\
    \\ENQ\EOT\a\STX\STX\ENQ\DC2\ETXU\STX\b\n\
    \\f\n\
    \\ENQ\EOT\a\STX\STX\SOH\DC2\ETXU\t\CAN\n\
    \\f\n\
    \\ENQ\EOT\a\STX\STX\ETX\DC2\ETXU\ESC\FS\n\
    \\n\
    \\n\
    \\STX\EOT\b\DC2\EOTX\NULZ\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\b\SOH\DC2\ETXX\b\FS\n\
    \\v\n\
    \\EOT\EOT\b\STX\NUL\DC2\ETXY\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\b\STX\NUL\ACK\DC2\ETXY\STX\v\n\
    \\f\n\
    \\ENQ\EOT\b\STX\NUL\SOH\DC2\ETXY\f\DC1\n\
    \\f\n\
    \\ENQ\EOT\b\STX\NUL\ETX\DC2\ETXY\DC4\NAK\n\
    \\n\
    \\n\
    \\STX\EOT\t\DC2\EOT\\\NUL^\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\t\SOH\DC2\ETX\\\b\NAK\n\
    \\v\n\
    \\EOT\EOT\t\STX\NUL\DC2\ETX]\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\t\STX\NUL\ENQ\DC2\ETX]\STX\b\n\
    \\f\n\
    \\ENQ\EOT\t\STX\NUL\SOH\DC2\ETX]\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\t\STX\NUL\ETX\DC2\ETX]\DC4\NAK\n\
    \\n\
    \\n\
    \\STX\EOT\n\
    \\DC2\EOT`\NULb\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\n\
    \\SOH\DC2\ETX`\b\SYN\n\
    \\v\n\
    \\EOT\EOT\n\
    \\STX\NUL\DC2\ETXa\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\n\
    \\STX\NUL\ACK\DC2\ETXa\STX\v\n\
    \\f\n\
    \\ENQ\EOT\n\
    \\STX\NUL\SOH\DC2\ETXa\f\DC1\n\
    \\f\n\
    \\ENQ\EOT\n\
    \\STX\NUL\ETX\DC2\ETXa\DC4\NAK\n\
    \\n\
    \\n\
    \\STX\EOT\v\DC2\EOTd\NULj\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\v\SOH\DC2\ETXd\b\ESC\n\
    \\v\n\
    \\EOT\EOT\v\STX\NUL\DC2\ETXe\STX\SYN\n\
    \\f\n\
    \\ENQ\EOT\v\STX\NUL\ENQ\DC2\ETXe\STX\b\n\
    \\f\n\
    \\ENQ\EOT\v\STX\NUL\SOH\DC2\ETXe\t\DC1\n\
    \\f\n\
    \\ENQ\EOT\v\STX\NUL\ETX\DC2\ETXe\DC4\NAK\n\
    \\v\n\
    \\EOT\EOT\v\STX\SOH\DC2\ETXf\STX\DC2\n\
    \\f\n\
    \\ENQ\EOT\v\STX\SOH\ENQ\DC2\ETXf\STX\a\n\
    \\f\n\
    \\ENQ\EOT\v\STX\SOH\SOH\DC2\ETXf\b\r\n\
    \\f\n\
    \\ENQ\EOT\v\STX\SOH\ETX\DC2\ETXf\DLE\DC1\n\
    \\v\n\
    \\EOT\EOT\v\STX\STX\DC2\ETXg\STX\DC2\n\
    \\f\n\
    \\ENQ\EOT\v\STX\STX\ENQ\DC2\ETXg\STX\a\n\
    \\f\n\
    \\ENQ\EOT\v\STX\STX\SOH\DC2\ETXg\b\r\n\
    \\f\n\
    \\ENQ\EOT\v\STX\STX\ETX\DC2\ETXg\DLE\DC1\n\
    \\v\n\
    \\EOT\EOT\v\STX\ETX\DC2\ETXh\STX\DLE\n\
    \\f\n\
    \\ENQ\EOT\v\STX\ETX\ACK\DC2\ETXh\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\v\STX\ETX\SOH\DC2\ETXh\a\v\n\
    \\f\n\
    \\ENQ\EOT\v\STX\ETX\ETX\DC2\ETXh\SO\SI\n\
    \\v\n\
    \\EOT\EOT\v\STX\EOT\DC2\ETXi\STX\GS\n\
    \\f\n\
    \\ENQ\EOT\v\STX\EOT\EOT\DC2\ETXi\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\v\STX\EOT\ACK\DC2\ETXi\v\SI\n\
    \\f\n\
    \\ENQ\EOT\v\STX\EOT\SOH\DC2\ETXi\DLE\CAN\n\
    \\f\n\
    \\ENQ\EOT\v\STX\EOT\ETX\DC2\ETXi\ESC\FS\n\
    \\t\n\
    \\STX\EOT\f\DC2\ETXl\NUL\US\n\
    \\n\
    \\n\
    \\ETX\EOT\f\SOH\DC2\ETXl\b\FSb\ACKproto3"