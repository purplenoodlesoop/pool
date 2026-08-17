{- This file was auto-generated from pool/v1/common.proto by the proto-lens-protoc program. -}
{-# LANGUAGE ScopedTypeVariables, DataKinds, TypeFamilies, UndecidableInstances, GeneralizedNewtypeDeriving, MultiParamTypeClasses, FlexibleContexts, FlexibleInstances, PatternSynonyms, MagicHash, NoImplicitPrelude, DataKinds, BangPatterns, TypeApplications, OverloadedStrings, DerivingStrategies#-}
{-# OPTIONS_GHC -Wno-unused-imports#-}
{-# OPTIONS_GHC -Wno-duplicate-exports#-}
{-# OPTIONS_GHC -Wno-dodgy-exports#-}
module Proto.Pool.V1.Common (
        BallGroup(..), BallGroup(), BallGroup'UnrecognizedValue,
        BallState(), Event(), EventKind(..), EventKind(),
        EventKind'UnrecognizedValue, MatchPhase(..), MatchPhase(),
        MatchPhase'UnrecognizedValue, MatchView(), MotionState(..),
        MotionState(), MotionState'UnrecognizedValue, Segment(), Shot(),
        ShotResult(), TableState(), Vec2(), Vec3()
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
newtype BallGroup'UnrecognizedValue
  = BallGroup'UnrecognizedValue Data.Int.Int32
  deriving stock (Prelude.Eq, Prelude.Ord, Prelude.Show)
data BallGroup
  = BALL_GROUP_UNSPECIFIED |
    BALL_GROUP_SOLIDS |
    BALL_GROUP_STRIPES |
    BallGroup'Unrecognized !BallGroup'UnrecognizedValue
  deriving stock (Prelude.Show, Prelude.Eq, Prelude.Ord)
instance Data.ProtoLens.MessageEnum BallGroup where
  maybeToEnum 0 = Prelude.Just BALL_GROUP_UNSPECIFIED
  maybeToEnum 1 = Prelude.Just BALL_GROUP_SOLIDS
  maybeToEnum 2 = Prelude.Just BALL_GROUP_STRIPES
  maybeToEnum k
    = Prelude.Just
        (BallGroup'Unrecognized
           (BallGroup'UnrecognizedValue (Prelude.fromIntegral k)))
  showEnum BALL_GROUP_UNSPECIFIED = "BALL_GROUP_UNSPECIFIED"
  showEnum BALL_GROUP_SOLIDS = "BALL_GROUP_SOLIDS"
  showEnum BALL_GROUP_STRIPES = "BALL_GROUP_STRIPES"
  showEnum (BallGroup'Unrecognized (BallGroup'UnrecognizedValue k))
    = Prelude.show k
  readEnum k
    | (Prelude.==) k "BALL_GROUP_UNSPECIFIED"
    = Prelude.Just BALL_GROUP_UNSPECIFIED
    | (Prelude.==) k "BALL_GROUP_SOLIDS"
    = Prelude.Just BALL_GROUP_SOLIDS
    | (Prelude.==) k "BALL_GROUP_STRIPES"
    = Prelude.Just BALL_GROUP_STRIPES
    | Prelude.otherwise
    = (Prelude.>>=) (Text.Read.readMaybe k) Data.ProtoLens.maybeToEnum
instance Prelude.Bounded BallGroup where
  minBound = BALL_GROUP_UNSPECIFIED
  maxBound = BALL_GROUP_STRIPES
instance Prelude.Enum BallGroup where
  toEnum k__
    = Prelude.maybe
        (Prelude.error
           ((Prelude.++)
              "toEnum: unknown value for enum BallGroup: " (Prelude.show k__)))
        Prelude.id (Data.ProtoLens.maybeToEnum k__)
  fromEnum BALL_GROUP_UNSPECIFIED = 0
  fromEnum BALL_GROUP_SOLIDS = 1
  fromEnum BALL_GROUP_STRIPES = 2
  fromEnum (BallGroup'Unrecognized (BallGroup'UnrecognizedValue k))
    = Prelude.fromIntegral k
  succ BALL_GROUP_STRIPES
    = Prelude.error
        "BallGroup.succ: bad argument BALL_GROUP_STRIPES. This value would be out of bounds."
  succ BALL_GROUP_UNSPECIFIED = BALL_GROUP_SOLIDS
  succ BALL_GROUP_SOLIDS = BALL_GROUP_STRIPES
  succ (BallGroup'Unrecognized _)
    = Prelude.error "BallGroup.succ: bad argument: unrecognized value"
  pred BALL_GROUP_UNSPECIFIED
    = Prelude.error
        "BallGroup.pred: bad argument BALL_GROUP_UNSPECIFIED. This value would be out of bounds."
  pred BALL_GROUP_SOLIDS = BALL_GROUP_UNSPECIFIED
  pred BALL_GROUP_STRIPES = BALL_GROUP_SOLIDS
  pred (BallGroup'Unrecognized _)
    = Prelude.error "BallGroup.pred: bad argument: unrecognized value"
  enumFrom = Data.ProtoLens.Message.Enum.messageEnumFrom
  enumFromTo = Data.ProtoLens.Message.Enum.messageEnumFromTo
  enumFromThen = Data.ProtoLens.Message.Enum.messageEnumFromThen
  enumFromThenTo = Data.ProtoLens.Message.Enum.messageEnumFromThenTo
instance Data.ProtoLens.FieldDefault BallGroup where
  fieldDefault = BALL_GROUP_UNSPECIFIED
instance Control.DeepSeq.NFData BallGroup where
  rnf x__ = Prelude.seq x__ ()
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.ball' @:: Lens' BallState Data.Word.Word32@
         * 'Proto.Pool.V1.Common_Fields.pos' @:: Lens' BallState Vec2@
         * 'Proto.Pool.V1.Common_Fields.maybe'pos' @:: Lens' BallState (Prelude.Maybe Vec2)@
         * 'Proto.Pool.V1.Common_Fields.pocketed' @:: Lens' BallState Prelude.Bool@ -}
data BallState
  = BallState'_constructor {_BallState'ball :: !Data.Word.Word32,
                            _BallState'pos :: !(Prelude.Maybe Vec2),
                            _BallState'pocketed :: !Prelude.Bool,
                            _BallState'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show BallState where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField BallState "ball" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _BallState'ball (\ x__ y__ -> x__ {_BallState'ball = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField BallState "pos" Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _BallState'pos (\ x__ y__ -> x__ {_BallState'pos = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField BallState "maybe'pos" (Prelude.Maybe Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _BallState'pos (\ x__ y__ -> x__ {_BallState'pos = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField BallState "pocketed" Prelude.Bool where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _BallState'pocketed (\ x__ y__ -> x__ {_BallState'pocketed = y__}))
        Prelude.id
instance Data.ProtoLens.Message BallState where
  messageName _ = Data.Text.pack "pool.v1.BallState"
  packedMessageDescriptor _
    = "\n\
      \\tBallState\DC2\DC2\n\
      \\EOTball\CAN\SOH \SOH(\rR\EOTball\DC2\US\n\
      \\ETXpos\CAN\STX \SOH(\v2\r.pool.v1.Vec2R\ETXpos\DC2\SUB\n\
      \\bpocketed\CAN\ETX \SOH(\bR\bpocketed"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        ball__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "ball"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"ball")) ::
              Data.ProtoLens.FieldDescriptor BallState
        pos__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "pos"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'pos")) ::
              Data.ProtoLens.FieldDescriptor BallState
        pocketed__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "pocketed"
              (Data.ProtoLens.ScalarField Data.ProtoLens.BoolField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Bool)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"pocketed")) ::
              Data.ProtoLens.FieldDescriptor BallState
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, ball__field_descriptor),
           (Data.ProtoLens.Tag 2, pos__field_descriptor),
           (Data.ProtoLens.Tag 3, pocketed__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _BallState'_unknownFields
        (\ x__ y__ -> x__ {_BallState'_unknownFields = y__})
  defMessage
    = BallState'_constructor
        {_BallState'ball = Data.ProtoLens.fieldDefault,
         _BallState'pos = Prelude.Nothing,
         _BallState'pocketed = Data.ProtoLens.fieldDefault,
         _BallState'_unknownFields = []}
  parseMessage
    = let
        loop :: BallState -> Data.ProtoLens.Encoding.Bytes.Parser BallState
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
                                       "ball"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"ball") y x)
                        18
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "pos"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"pos") y x)
                        24
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          ((Prelude./=) 0) Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "pocketed"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"pocketed") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "BallState"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"ball") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 8)
                      ((Prelude..)
                         Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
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
                      _v = Lens.Family2.view (Data.ProtoLens.Field.field @"pocketed") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 24)
                            ((Prelude..)
                               Data.ProtoLens.Encoding.Bytes.putVarInt (\ b -> if b then 1 else 0)
                               _v))
                   (Data.ProtoLens.Encoding.Wire.buildFieldSet
                      (Lens.Family2.view Data.ProtoLens.unknownFields _x))))
instance Control.DeepSeq.NFData BallState where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_BallState'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_BallState'ball x__)
                (Control.DeepSeq.deepseq
                   (_BallState'pos x__)
                   (Control.DeepSeq.deepseq (_BallState'pocketed x__) ())))
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.t' @:: Lens' Event Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.kind' @:: Lens' Event EventKind@
         * 'Proto.Pool.V1.Common_Fields.balls' @:: Lens' Event [Data.Word.Word32]@
         * 'Proto.Pool.V1.Common_Fields.vec'balls' @:: Lens' Event (Data.Vector.Unboxed.Vector Data.Word.Word32)@
         * 'Proto.Pool.V1.Common_Fields.energy' @:: Lens' Event Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.pocket' @:: Lens' Event Data.Word.Word32@
         * 'Proto.Pool.V1.Common_Fields.maybe'pocket' @:: Lens' Event (Prelude.Maybe Data.Word.Word32)@ -}
data Event
  = Event'_constructor {_Event't :: !Prelude.Float,
                        _Event'kind :: !EventKind,
                        _Event'balls :: !(Data.Vector.Unboxed.Vector Data.Word.Word32),
                        _Event'energy :: !Prelude.Float,
                        _Event'pocket :: !(Prelude.Maybe Data.Word.Word32),
                        _Event'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show Event where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField Event "t" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Event't (\ x__ y__ -> x__ {_Event't = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Event "kind" EventKind where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Event'kind (\ x__ y__ -> x__ {_Event'kind = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Event "balls" [Data.Word.Word32] where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Event'balls (\ x__ y__ -> x__ {_Event'balls = y__}))
        (Lens.Family2.Unchecked.lens
           Data.Vector.Generic.toList
           (\ _ y__ -> Data.Vector.Generic.fromList y__))
instance Data.ProtoLens.Field.HasField Event "vec'balls" (Data.Vector.Unboxed.Vector Data.Word.Word32) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Event'balls (\ x__ y__ -> x__ {_Event'balls = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Event "energy" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Event'energy (\ x__ y__ -> x__ {_Event'energy = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Event "pocket" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Event'pocket (\ x__ y__ -> x__ {_Event'pocket = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.fieldDefault)
instance Data.ProtoLens.Field.HasField Event "maybe'pocket" (Prelude.Maybe Data.Word.Word32) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Event'pocket (\ x__ y__ -> x__ {_Event'pocket = y__}))
        Prelude.id
instance Data.ProtoLens.Message Event where
  messageName _ = Data.Text.pack "pool.v1.Event"
  packedMessageDescriptor _
    = "\n\
      \\ENQEvent\DC2\f\n\
      \\SOHt\CAN\SOH \SOH(\STXR\SOHt\DC2&\n\
      \\EOTkind\CAN\STX \SOH(\SO2\DC2.pool.v1.EventKindR\EOTkind\DC2\DC4\n\
      \\ENQballs\CAN\ETX \ETX(\rR\ENQballs\DC2\SYN\n\
      \\ACKenergy\CAN\EOT \SOH(\STXR\ACKenergy\DC2\ESC\n\
      \\ACKpocket\CAN\ENQ \SOH(\rH\NULR\ACKpocket\136\SOH\SOHB\t\n\
      \\a_pocket"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        t__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "t"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"t")) ::
              Data.ProtoLens.FieldDescriptor Event
        kind__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "kind"
              (Data.ProtoLens.ScalarField Data.ProtoLens.EnumField ::
                 Data.ProtoLens.FieldTypeDescriptor EventKind)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"kind")) ::
              Data.ProtoLens.FieldDescriptor Event
        balls__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "balls"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.RepeatedField
                 Data.ProtoLens.Packed (Data.ProtoLens.Field.field @"balls")) ::
              Data.ProtoLens.FieldDescriptor Event
        energy__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "energy"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"energy")) ::
              Data.ProtoLens.FieldDescriptor Event
        pocket__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "pocket"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'pocket")) ::
              Data.ProtoLens.FieldDescriptor Event
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, t__field_descriptor),
           (Data.ProtoLens.Tag 2, kind__field_descriptor),
           (Data.ProtoLens.Tag 3, balls__field_descriptor),
           (Data.ProtoLens.Tag 4, energy__field_descriptor),
           (Data.ProtoLens.Tag 5, pocket__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _Event'_unknownFields
        (\ x__ y__ -> x__ {_Event'_unknownFields = y__})
  defMessage
    = Event'_constructor
        {_Event't = Data.ProtoLens.fieldDefault,
         _Event'kind = Data.ProtoLens.fieldDefault,
         _Event'balls = Data.Vector.Generic.empty,
         _Event'energy = Data.ProtoLens.fieldDefault,
         _Event'pocket = Prelude.Nothing, _Event'_unknownFields = []}
  parseMessage
    = let
        loop ::
          Event
          -> Data.ProtoLens.Encoding.Growing.Growing Data.Vector.Unboxed.Vector Data.ProtoLens.Encoding.Growing.RealWorld Data.Word.Word32
             -> Data.ProtoLens.Encoding.Bytes.Parser Event
        loop x mutable'balls
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do frozen'balls <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                        (Data.ProtoLens.Encoding.Growing.unsafeFreeze mutable'balls)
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
                              (Data.ProtoLens.Field.field @"vec'balls") frozen'balls x))
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        13
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "t"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"t") y x)
                                  mutable'balls
                        16
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.toEnum
                                          (Prelude.fmap
                                             Prelude.fromIntegral
                                             Data.ProtoLens.Encoding.Bytes.getVarInt))
                                       "kind"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"kind") y x)
                                  mutable'balls
                        24
                          -> do !y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                        (Prelude.fmap
                                           Prelude.fromIntegral
                                           Data.ProtoLens.Encoding.Bytes.getVarInt)
                                        "balls"
                                v <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                       (Data.ProtoLens.Encoding.Growing.append mutable'balls y)
                                loop x v
                        26
                          -> do y <- do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                        Data.ProtoLens.Encoding.Bytes.isolate
                                          (Prelude.fromIntegral len)
                                          ((let
                                              ploop qs
                                                = do packedEnd <- Data.ProtoLens.Encoding.Bytes.atEnd
                                                     if packedEnd then
                                                         Prelude.return qs
                                                     else
                                                         do !q <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                                                    (Prelude.fmap
                                                                       Prelude.fromIntegral
                                                                       Data.ProtoLens.Encoding.Bytes.getVarInt)
                                                                    "balls"
                                                            qs' <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                                                     (Data.ProtoLens.Encoding.Growing.append
                                                                        qs q)
                                                            ploop qs'
                                            in ploop)
                                             mutable'balls)
                                loop x y
                        37
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "energy"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"energy") y x)
                                  mutable'balls
                        40
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "pocket"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"pocket") y x)
                                  mutable'balls
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
                                  mutable'balls
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do mutable'balls <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                 Data.ProtoLens.Encoding.Growing.new
              loop Data.ProtoLens.defMessage mutable'balls)
          "Event"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"t") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 13)
                      ((Prelude..)
                         Data.ProtoLens.Encoding.Bytes.putFixed32
                         Data.ProtoLens.Encoding.Bytes.floatToWord _v))
             ((Data.Monoid.<>)
                (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"kind") _x
                 in
                   if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                       Data.Monoid.mempty
                   else
                       (Data.Monoid.<>)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 16)
                         ((Prelude..)
                            ((Prelude..)
                               Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral)
                            Prelude.fromEnum _v))
                ((Data.Monoid.<>)
                   (let
                      p = Lens.Family2.view (Data.ProtoLens.Field.field @"vec'balls") _x
                    in
                      if Data.Vector.Generic.null p then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 26)
                            ((\ bs
                                -> (Data.Monoid.<>)
                                     (Data.ProtoLens.Encoding.Bytes.putVarInt
                                        (Prelude.fromIntegral (Data.ByteString.length bs)))
                                     (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                               (Data.ProtoLens.Encoding.Bytes.runBuilder
                                  (Data.ProtoLens.Encoding.Bytes.foldMapBuilder
                                     ((Prelude..)
                                        Data.ProtoLens.Encoding.Bytes.putVarInt
                                        Prelude.fromIntegral)
                                     p))))
                   ((Data.Monoid.<>)
                      (let
                         _v = Lens.Family2.view (Data.ProtoLens.Field.field @"energy") _x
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
                              Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'pocket") _x
                          of
                            Prelude.Nothing -> Data.Monoid.mempty
                            (Prelude.Just _v)
                              -> (Data.Monoid.<>)
                                   (Data.ProtoLens.Encoding.Bytes.putVarInt 40)
                                   ((Prelude..)
                                      Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral
                                      _v))
                         (Data.ProtoLens.Encoding.Wire.buildFieldSet
                            (Lens.Family2.view Data.ProtoLens.unknownFields _x))))))
instance Control.DeepSeq.NFData Event where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_Event'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_Event't x__)
                (Control.DeepSeq.deepseq
                   (_Event'kind x__)
                   (Control.DeepSeq.deepseq
                      (_Event'balls x__)
                      (Control.DeepSeq.deepseq
                         (_Event'energy x__)
                         (Control.DeepSeq.deepseq (_Event'pocket x__) ())))))
newtype EventKind'UnrecognizedValue
  = EventKind'UnrecognizedValue Data.Int.Int32
  deriving stock (Prelude.Eq, Prelude.Ord, Prelude.Show)
data EventKind
  = EVENT_KIND_UNSPECIFIED |
    EVENT_KIND_BALL_BALL |
    EVENT_KIND_BALL_CUSHION |
    EVENT_KIND_POCKETED |
    EVENT_KIND_SCRATCH |
    EVENT_KIND_OFF_TABLE |
    EVENT_KIND_REST |
    EventKind'Unrecognized !EventKind'UnrecognizedValue
  deriving stock (Prelude.Show, Prelude.Eq, Prelude.Ord)
instance Data.ProtoLens.MessageEnum EventKind where
  maybeToEnum 0 = Prelude.Just EVENT_KIND_UNSPECIFIED
  maybeToEnum 1 = Prelude.Just EVENT_KIND_BALL_BALL
  maybeToEnum 2 = Prelude.Just EVENT_KIND_BALL_CUSHION
  maybeToEnum 3 = Prelude.Just EVENT_KIND_POCKETED
  maybeToEnum 4 = Prelude.Just EVENT_KIND_SCRATCH
  maybeToEnum 5 = Prelude.Just EVENT_KIND_OFF_TABLE
  maybeToEnum 6 = Prelude.Just EVENT_KIND_REST
  maybeToEnum k
    = Prelude.Just
        (EventKind'Unrecognized
           (EventKind'UnrecognizedValue (Prelude.fromIntegral k)))
  showEnum EVENT_KIND_UNSPECIFIED = "EVENT_KIND_UNSPECIFIED"
  showEnum EVENT_KIND_BALL_BALL = "EVENT_KIND_BALL_BALL"
  showEnum EVENT_KIND_BALL_CUSHION = "EVENT_KIND_BALL_CUSHION"
  showEnum EVENT_KIND_POCKETED = "EVENT_KIND_POCKETED"
  showEnum EVENT_KIND_SCRATCH = "EVENT_KIND_SCRATCH"
  showEnum EVENT_KIND_OFF_TABLE = "EVENT_KIND_OFF_TABLE"
  showEnum EVENT_KIND_REST = "EVENT_KIND_REST"
  showEnum (EventKind'Unrecognized (EventKind'UnrecognizedValue k))
    = Prelude.show k
  readEnum k
    | (Prelude.==) k "EVENT_KIND_UNSPECIFIED"
    = Prelude.Just EVENT_KIND_UNSPECIFIED
    | (Prelude.==) k "EVENT_KIND_BALL_BALL"
    = Prelude.Just EVENT_KIND_BALL_BALL
    | (Prelude.==) k "EVENT_KIND_BALL_CUSHION"
    = Prelude.Just EVENT_KIND_BALL_CUSHION
    | (Prelude.==) k "EVENT_KIND_POCKETED"
    = Prelude.Just EVENT_KIND_POCKETED
    | (Prelude.==) k "EVENT_KIND_SCRATCH"
    = Prelude.Just EVENT_KIND_SCRATCH
    | (Prelude.==) k "EVENT_KIND_OFF_TABLE"
    = Prelude.Just EVENT_KIND_OFF_TABLE
    | (Prelude.==) k "EVENT_KIND_REST" = Prelude.Just EVENT_KIND_REST
    | Prelude.otherwise
    = (Prelude.>>=) (Text.Read.readMaybe k) Data.ProtoLens.maybeToEnum
instance Prelude.Bounded EventKind where
  minBound = EVENT_KIND_UNSPECIFIED
  maxBound = EVENT_KIND_REST
instance Prelude.Enum EventKind where
  toEnum k__
    = Prelude.maybe
        (Prelude.error
           ((Prelude.++)
              "toEnum: unknown value for enum EventKind: " (Prelude.show k__)))
        Prelude.id (Data.ProtoLens.maybeToEnum k__)
  fromEnum EVENT_KIND_UNSPECIFIED = 0
  fromEnum EVENT_KIND_BALL_BALL = 1
  fromEnum EVENT_KIND_BALL_CUSHION = 2
  fromEnum EVENT_KIND_POCKETED = 3
  fromEnum EVENT_KIND_SCRATCH = 4
  fromEnum EVENT_KIND_OFF_TABLE = 5
  fromEnum EVENT_KIND_REST = 6
  fromEnum (EventKind'Unrecognized (EventKind'UnrecognizedValue k))
    = Prelude.fromIntegral k
  succ EVENT_KIND_REST
    = Prelude.error
        "EventKind.succ: bad argument EVENT_KIND_REST. This value would be out of bounds."
  succ EVENT_KIND_UNSPECIFIED = EVENT_KIND_BALL_BALL
  succ EVENT_KIND_BALL_BALL = EVENT_KIND_BALL_CUSHION
  succ EVENT_KIND_BALL_CUSHION = EVENT_KIND_POCKETED
  succ EVENT_KIND_POCKETED = EVENT_KIND_SCRATCH
  succ EVENT_KIND_SCRATCH = EVENT_KIND_OFF_TABLE
  succ EVENT_KIND_OFF_TABLE = EVENT_KIND_REST
  succ (EventKind'Unrecognized _)
    = Prelude.error "EventKind.succ: bad argument: unrecognized value"
  pred EVENT_KIND_UNSPECIFIED
    = Prelude.error
        "EventKind.pred: bad argument EVENT_KIND_UNSPECIFIED. This value would be out of bounds."
  pred EVENT_KIND_BALL_BALL = EVENT_KIND_UNSPECIFIED
  pred EVENT_KIND_BALL_CUSHION = EVENT_KIND_BALL_BALL
  pred EVENT_KIND_POCKETED = EVENT_KIND_BALL_CUSHION
  pred EVENT_KIND_SCRATCH = EVENT_KIND_POCKETED
  pred EVENT_KIND_OFF_TABLE = EVENT_KIND_SCRATCH
  pred EVENT_KIND_REST = EVENT_KIND_OFF_TABLE
  pred (EventKind'Unrecognized _)
    = Prelude.error "EventKind.pred: bad argument: unrecognized value"
  enumFrom = Data.ProtoLens.Message.Enum.messageEnumFrom
  enumFromTo = Data.ProtoLens.Message.Enum.messageEnumFromTo
  enumFromThen = Data.ProtoLens.Message.Enum.messageEnumFromThen
  enumFromThenTo = Data.ProtoLens.Message.Enum.messageEnumFromThenTo
instance Data.ProtoLens.FieldDefault EventKind where
  fieldDefault = EVENT_KIND_UNSPECIFIED
instance Control.DeepSeq.NFData EventKind where
  rnf x__ = Prelude.seq x__ ()
newtype MatchPhase'UnrecognizedValue
  = MatchPhase'UnrecognizedValue Data.Int.Int32
  deriving stock (Prelude.Eq, Prelude.Ord, Prelude.Show)
data MatchPhase
  = MATCH_PHASE_UNSPECIFIED |
    MATCH_PHASE_BREAK |
    MATCH_PHASE_OPEN |
    MATCH_PHASE_ASSIGNED |
    MATCH_PHASE_FINISHED |
    MATCH_PHASE_DISMISSED |
    MatchPhase'Unrecognized !MatchPhase'UnrecognizedValue
  deriving stock (Prelude.Show, Prelude.Eq, Prelude.Ord)
instance Data.ProtoLens.MessageEnum MatchPhase where
  maybeToEnum 0 = Prelude.Just MATCH_PHASE_UNSPECIFIED
  maybeToEnum 1 = Prelude.Just MATCH_PHASE_BREAK
  maybeToEnum 2 = Prelude.Just MATCH_PHASE_OPEN
  maybeToEnum 3 = Prelude.Just MATCH_PHASE_ASSIGNED
  maybeToEnum 4 = Prelude.Just MATCH_PHASE_FINISHED
  maybeToEnum 5 = Prelude.Just MATCH_PHASE_DISMISSED
  maybeToEnum k
    = Prelude.Just
        (MatchPhase'Unrecognized
           (MatchPhase'UnrecognizedValue (Prelude.fromIntegral k)))
  showEnum MATCH_PHASE_UNSPECIFIED = "MATCH_PHASE_UNSPECIFIED"
  showEnum MATCH_PHASE_BREAK = "MATCH_PHASE_BREAK"
  showEnum MATCH_PHASE_OPEN = "MATCH_PHASE_OPEN"
  showEnum MATCH_PHASE_ASSIGNED = "MATCH_PHASE_ASSIGNED"
  showEnum MATCH_PHASE_FINISHED = "MATCH_PHASE_FINISHED"
  showEnum MATCH_PHASE_DISMISSED = "MATCH_PHASE_DISMISSED"
  showEnum (MatchPhase'Unrecognized (MatchPhase'UnrecognizedValue k))
    = Prelude.show k
  readEnum k
    | (Prelude.==) k "MATCH_PHASE_UNSPECIFIED"
    = Prelude.Just MATCH_PHASE_UNSPECIFIED
    | (Prelude.==) k "MATCH_PHASE_BREAK"
    = Prelude.Just MATCH_PHASE_BREAK
    | (Prelude.==) k "MATCH_PHASE_OPEN" = Prelude.Just MATCH_PHASE_OPEN
    | (Prelude.==) k "MATCH_PHASE_ASSIGNED"
    = Prelude.Just MATCH_PHASE_ASSIGNED
    | (Prelude.==) k "MATCH_PHASE_FINISHED"
    = Prelude.Just MATCH_PHASE_FINISHED
    | (Prelude.==) k "MATCH_PHASE_DISMISSED"
    = Prelude.Just MATCH_PHASE_DISMISSED
    | Prelude.otherwise
    = (Prelude.>>=) (Text.Read.readMaybe k) Data.ProtoLens.maybeToEnum
instance Prelude.Bounded MatchPhase where
  minBound = MATCH_PHASE_UNSPECIFIED
  maxBound = MATCH_PHASE_DISMISSED
instance Prelude.Enum MatchPhase where
  toEnum k__
    = Prelude.maybe
        (Prelude.error
           ((Prelude.++)
              "toEnum: unknown value for enum MatchPhase: " (Prelude.show k__)))
        Prelude.id (Data.ProtoLens.maybeToEnum k__)
  fromEnum MATCH_PHASE_UNSPECIFIED = 0
  fromEnum MATCH_PHASE_BREAK = 1
  fromEnum MATCH_PHASE_OPEN = 2
  fromEnum MATCH_PHASE_ASSIGNED = 3
  fromEnum MATCH_PHASE_FINISHED = 4
  fromEnum MATCH_PHASE_DISMISSED = 5
  fromEnum (MatchPhase'Unrecognized (MatchPhase'UnrecognizedValue k))
    = Prelude.fromIntegral k
  succ MATCH_PHASE_DISMISSED
    = Prelude.error
        "MatchPhase.succ: bad argument MATCH_PHASE_DISMISSED. This value would be out of bounds."
  succ MATCH_PHASE_UNSPECIFIED = MATCH_PHASE_BREAK
  succ MATCH_PHASE_BREAK = MATCH_PHASE_OPEN
  succ MATCH_PHASE_OPEN = MATCH_PHASE_ASSIGNED
  succ MATCH_PHASE_ASSIGNED = MATCH_PHASE_FINISHED
  succ MATCH_PHASE_FINISHED = MATCH_PHASE_DISMISSED
  succ (MatchPhase'Unrecognized _)
    = Prelude.error "MatchPhase.succ: bad argument: unrecognized value"
  pred MATCH_PHASE_UNSPECIFIED
    = Prelude.error
        "MatchPhase.pred: bad argument MATCH_PHASE_UNSPECIFIED. This value would be out of bounds."
  pred MATCH_PHASE_BREAK = MATCH_PHASE_UNSPECIFIED
  pred MATCH_PHASE_OPEN = MATCH_PHASE_BREAK
  pred MATCH_PHASE_ASSIGNED = MATCH_PHASE_OPEN
  pred MATCH_PHASE_FINISHED = MATCH_PHASE_ASSIGNED
  pred MATCH_PHASE_DISMISSED = MATCH_PHASE_FINISHED
  pred (MatchPhase'Unrecognized _)
    = Prelude.error "MatchPhase.pred: bad argument: unrecognized value"
  enumFrom = Data.ProtoLens.Message.Enum.messageEnumFrom
  enumFromTo = Data.ProtoLens.Message.Enum.messageEnumFromTo
  enumFromThen = Data.ProtoLens.Message.Enum.messageEnumFromThen
  enumFromThenTo = Data.ProtoLens.Message.Enum.messageEnumFromThenTo
instance Data.ProtoLens.FieldDefault MatchPhase where
  fieldDefault = MATCH_PHASE_UNSPECIFIED
instance Control.DeepSeq.NFData MatchPhase where
  rnf x__ = Prelude.seq x__ ()
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.matchId' @:: Lens' MatchView Data.Text.Text@
         * 'Proto.Pool.V1.Common_Fields.opponent' @:: Lens' MatchView Data.Text.Text@
         * 'Proto.Pool.V1.Common_Fields.phase' @:: Lens' MatchView MatchPhase@
         * 'Proto.Pool.V1.Common_Fields.turn' @:: Lens' MatchView Data.Text.Text@
         * 'Proto.Pool.V1.Common_Fields.myGroup' @:: Lens' MatchView BallGroup@
         * 'Proto.Pool.V1.Common_Fields.ballInHand' @:: Lens' MatchView Prelude.Bool@
         * 'Proto.Pool.V1.Common_Fields.behindHeadString' @:: Lens' MatchView Prelude.Bool@
         * 'Proto.Pool.V1.Common_Fields.table' @:: Lens' MatchView TableState@
         * 'Proto.Pool.V1.Common_Fields.maybe'table' @:: Lens' MatchView (Prelude.Maybe TableState)@
         * 'Proto.Pool.V1.Common_Fields.winner' @:: Lens' MatchView Data.Text.Text@
         * 'Proto.Pool.V1.Common_Fields.rackSeed' @:: Lens' MatchView Data.Word.Word64@
         * 'Proto.Pool.V1.Common_Fields.createdAtMs' @:: Lens' MatchView Data.Int.Int64@
         * 'Proto.Pool.V1.Common_Fields.updatedAtMs' @:: Lens' MatchView Data.Int.Int64@
         * 'Proto.Pool.V1.Common_Fields.shotCount' @:: Lens' MatchView Data.Word.Word32@
         * 'Proto.Pool.V1.Common_Fields.dismissable' @:: Lens' MatchView Prelude.Bool@ -}
data MatchView
  = MatchView'_constructor {_MatchView'matchId :: !Data.Text.Text,
                            _MatchView'opponent :: !Data.Text.Text,
                            _MatchView'phase :: !MatchPhase,
                            _MatchView'turn :: !Data.Text.Text,
                            _MatchView'myGroup :: !BallGroup,
                            _MatchView'ballInHand :: !Prelude.Bool,
                            _MatchView'behindHeadString :: !Prelude.Bool,
                            _MatchView'table :: !(Prelude.Maybe TableState),
                            _MatchView'winner :: !Data.Text.Text,
                            _MatchView'rackSeed :: !Data.Word.Word64,
                            _MatchView'createdAtMs :: !Data.Int.Int64,
                            _MatchView'updatedAtMs :: !Data.Int.Int64,
                            _MatchView'shotCount :: !Data.Word.Word32,
                            _MatchView'dismissable :: !Prelude.Bool,
                            _MatchView'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show MatchView where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField MatchView "matchId" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'matchId (\ x__ y__ -> x__ {_MatchView'matchId = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "opponent" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'opponent (\ x__ y__ -> x__ {_MatchView'opponent = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "phase" MatchPhase where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'phase (\ x__ y__ -> x__ {_MatchView'phase = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "turn" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'turn (\ x__ y__ -> x__ {_MatchView'turn = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "myGroup" BallGroup where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'myGroup (\ x__ y__ -> x__ {_MatchView'myGroup = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "ballInHand" Prelude.Bool where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'ballInHand
           (\ x__ y__ -> x__ {_MatchView'ballInHand = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "behindHeadString" Prelude.Bool where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'behindHeadString
           (\ x__ y__ -> x__ {_MatchView'behindHeadString = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "table" TableState where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'table (\ x__ y__ -> x__ {_MatchView'table = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField MatchView "maybe'table" (Prelude.Maybe TableState) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'table (\ x__ y__ -> x__ {_MatchView'table = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "winner" Data.Text.Text where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'winner (\ x__ y__ -> x__ {_MatchView'winner = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "rackSeed" Data.Word.Word64 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'rackSeed (\ x__ y__ -> x__ {_MatchView'rackSeed = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "createdAtMs" Data.Int.Int64 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'createdAtMs
           (\ x__ y__ -> x__ {_MatchView'createdAtMs = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "updatedAtMs" Data.Int.Int64 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'updatedAtMs
           (\ x__ y__ -> x__ {_MatchView'updatedAtMs = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "shotCount" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'shotCount
           (\ x__ y__ -> x__ {_MatchView'shotCount = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField MatchView "dismissable" Prelude.Bool where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _MatchView'dismissable
           (\ x__ y__ -> x__ {_MatchView'dismissable = y__}))
        Prelude.id
instance Data.ProtoLens.Message MatchView where
  messageName _ = Data.Text.pack "pool.v1.MatchView"
  packedMessageDescriptor _
    = "\n\
      \\tMatchView\DC2\EM\n\
      \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\SUB\n\
      \\bopponent\CAN\STX \SOH(\tR\bopponent\DC2)\n\
      \\ENQphase\CAN\ETX \SOH(\SO2\DC3.pool.v1.MatchPhaseR\ENQphase\DC2\DC2\n\
      \\EOTturn\CAN\EOT \SOH(\tR\EOTturn\DC2-\n\
      \\bmy_group\CAN\ENQ \SOH(\SO2\DC2.pool.v1.BallGroupR\amyGroup\DC2 \n\
      \\fball_in_hand\CAN\ACK \SOH(\bR\n\
      \ballInHand\DC2,\n\
      \\DC2behind_head_string\CAN\a \SOH(\bR\DLEbehindHeadString\DC2)\n\
      \\ENQtable\CAN\b \SOH(\v2\DC3.pool.v1.TableStateR\ENQtable\DC2\SYN\n\
      \\ACKwinner\CAN\t \SOH(\tR\ACKwinner\DC2\ESC\n\
      \\track_seed\CAN\n\
      \ \SOH(\EOTR\brackSeed\DC2\"\n\
      \\rcreated_at_ms\CAN\v \SOH(\ETXR\vcreatedAtMs\DC2\"\n\
      \\rupdated_at_ms\CAN\f \SOH(\ETXR\vupdatedAtMs\DC2\GS\n\
      \\n\
      \shot_count\CAN\r \SOH(\rR\tshotCount\DC2 \n\
      \\vdismissable\CAN\SO \SOH(\bR\vdismissable"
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
              Data.ProtoLens.FieldDescriptor MatchView
        opponent__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "opponent"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"opponent")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        phase__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "phase"
              (Data.ProtoLens.ScalarField Data.ProtoLens.EnumField ::
                 Data.ProtoLens.FieldTypeDescriptor MatchPhase)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"phase")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        turn__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "turn"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"turn")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        myGroup__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "my_group"
              (Data.ProtoLens.ScalarField Data.ProtoLens.EnumField ::
                 Data.ProtoLens.FieldTypeDescriptor BallGroup)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"myGroup")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        ballInHand__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "ball_in_hand"
              (Data.ProtoLens.ScalarField Data.ProtoLens.BoolField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Bool)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"ballInHand")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        behindHeadString__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "behind_head_string"
              (Data.ProtoLens.ScalarField Data.ProtoLens.BoolField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Bool)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"behindHeadString")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        table__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "table"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor TableState)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'table")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        winner__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "winner"
              (Data.ProtoLens.ScalarField Data.ProtoLens.StringField ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Text.Text)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"winner")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        rackSeed__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "rack_seed"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt64Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word64)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"rackSeed")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        createdAtMs__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "created_at_ms"
              (Data.ProtoLens.ScalarField Data.ProtoLens.Int64Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Int.Int64)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"createdAtMs")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        updatedAtMs__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "updated_at_ms"
              (Data.ProtoLens.ScalarField Data.ProtoLens.Int64Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Int.Int64)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"updatedAtMs")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        shotCount__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "shot_count"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"shotCount")) ::
              Data.ProtoLens.FieldDescriptor MatchView
        dismissable__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "dismissable"
              (Data.ProtoLens.ScalarField Data.ProtoLens.BoolField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Bool)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"dismissable")) ::
              Data.ProtoLens.FieldDescriptor MatchView
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, matchId__field_descriptor),
           (Data.ProtoLens.Tag 2, opponent__field_descriptor),
           (Data.ProtoLens.Tag 3, phase__field_descriptor),
           (Data.ProtoLens.Tag 4, turn__field_descriptor),
           (Data.ProtoLens.Tag 5, myGroup__field_descriptor),
           (Data.ProtoLens.Tag 6, ballInHand__field_descriptor),
           (Data.ProtoLens.Tag 7, behindHeadString__field_descriptor),
           (Data.ProtoLens.Tag 8, table__field_descriptor),
           (Data.ProtoLens.Tag 9, winner__field_descriptor),
           (Data.ProtoLens.Tag 10, rackSeed__field_descriptor),
           (Data.ProtoLens.Tag 11, createdAtMs__field_descriptor),
           (Data.ProtoLens.Tag 12, updatedAtMs__field_descriptor),
           (Data.ProtoLens.Tag 13, shotCount__field_descriptor),
           (Data.ProtoLens.Tag 14, dismissable__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _MatchView'_unknownFields
        (\ x__ y__ -> x__ {_MatchView'_unknownFields = y__})
  defMessage
    = MatchView'_constructor
        {_MatchView'matchId = Data.ProtoLens.fieldDefault,
         _MatchView'opponent = Data.ProtoLens.fieldDefault,
         _MatchView'phase = Data.ProtoLens.fieldDefault,
         _MatchView'turn = Data.ProtoLens.fieldDefault,
         _MatchView'myGroup = Data.ProtoLens.fieldDefault,
         _MatchView'ballInHand = Data.ProtoLens.fieldDefault,
         _MatchView'behindHeadString = Data.ProtoLens.fieldDefault,
         _MatchView'table = Prelude.Nothing,
         _MatchView'winner = Data.ProtoLens.fieldDefault,
         _MatchView'rackSeed = Data.ProtoLens.fieldDefault,
         _MatchView'createdAtMs = Data.ProtoLens.fieldDefault,
         _MatchView'updatedAtMs = Data.ProtoLens.fieldDefault,
         _MatchView'shotCount = Data.ProtoLens.fieldDefault,
         _MatchView'dismissable = Data.ProtoLens.fieldDefault,
         _MatchView'_unknownFields = []}
  parseMessage
    = let
        loop :: MatchView -> Data.ProtoLens.Encoding.Bytes.Parser MatchView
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
                                       "opponent"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"opponent") y x)
                        24
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.toEnum
                                          (Prelude.fmap
                                             Prelude.fromIntegral
                                             Data.ProtoLens.Encoding.Bytes.getVarInt))
                                       "phase"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"phase") y x)
                        34
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "turn"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"turn") y x)
                        40
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.toEnum
                                          (Prelude.fmap
                                             Prelude.fromIntegral
                                             Data.ProtoLens.Encoding.Bytes.getVarInt))
                                       "my_group"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"myGroup") y x)
                        48
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          ((Prelude./=) 0) Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "ball_in_hand"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"ballInHand") y x)
                        56
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          ((Prelude./=) 0) Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "behind_head_string"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"behindHeadString") y x)
                        66
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "table"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"table") y x)
                        74
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.getText
                                             (Prelude.fromIntegral len))
                                       "winner"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"winner") y x)
                        80
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       Data.ProtoLens.Encoding.Bytes.getVarInt "rack_seed"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"rackSeed") y x)
                        88
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "created_at_ms"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"createdAtMs") y x)
                        96
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "updated_at_ms"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"updatedAtMs") y x)
                        104
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "shot_count"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"shotCount") y x)
                        112
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          ((Prelude./=) 0) Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "dismissable"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"dismissable") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "MatchView"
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
                   _v = Lens.Family2.view (Data.ProtoLens.Field.field @"opponent") _x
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
                      _v = Lens.Family2.view (Data.ProtoLens.Field.field @"phase") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 24)
                            ((Prelude..)
                               ((Prelude..)
                                  Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral)
                               Prelude.fromEnum _v))
                   ((Data.Monoid.<>)
                      (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"turn") _x
                       in
                         if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                             Data.Monoid.mempty
                         else
                             (Data.Monoid.<>)
                               (Data.ProtoLens.Encoding.Bytes.putVarInt 34)
                               ((Prelude..)
                                  (\ bs
                                     -> (Data.Monoid.<>)
                                          (Data.ProtoLens.Encoding.Bytes.putVarInt
                                             (Prelude.fromIntegral (Data.ByteString.length bs)))
                                          (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                  Data.Text.Encoding.encodeUtf8 _v))
                      ((Data.Monoid.<>)
                         (let
                            _v = Lens.Family2.view (Data.ProtoLens.Field.field @"myGroup") _x
                          in
                            if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                Data.Monoid.mempty
                            else
                                (Data.Monoid.<>)
                                  (Data.ProtoLens.Encoding.Bytes.putVarInt 40)
                                  ((Prelude..)
                                     ((Prelude..)
                                        Data.ProtoLens.Encoding.Bytes.putVarInt
                                        Prelude.fromIntegral)
                                     Prelude.fromEnum _v))
                         ((Data.Monoid.<>)
                            (let
                               _v
                                 = Lens.Family2.view (Data.ProtoLens.Field.field @"ballInHand") _x
                             in
                               if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                   Data.Monoid.mempty
                               else
                                   (Data.Monoid.<>)
                                     (Data.ProtoLens.Encoding.Bytes.putVarInt 48)
                                     ((Prelude..)
                                        Data.ProtoLens.Encoding.Bytes.putVarInt
                                        (\ b -> if b then 1 else 0) _v))
                            ((Data.Monoid.<>)
                               (let
                                  _v
                                    = Lens.Family2.view
                                        (Data.ProtoLens.Field.field @"behindHeadString") _x
                                in
                                  if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                      Data.Monoid.mempty
                                  else
                                      (Data.Monoid.<>)
                                        (Data.ProtoLens.Encoding.Bytes.putVarInt 56)
                                        ((Prelude..)
                                           Data.ProtoLens.Encoding.Bytes.putVarInt
                                           (\ b -> if b then 1 else 0) _v))
                               ((Data.Monoid.<>)
                                  (case
                                       Lens.Family2.view
                                         (Data.ProtoLens.Field.field @"maybe'table") _x
                                   of
                                     Prelude.Nothing -> Data.Monoid.mempty
                                     (Prelude.Just _v)
                                       -> (Data.Monoid.<>)
                                            (Data.ProtoLens.Encoding.Bytes.putVarInt 66)
                                            ((Prelude..)
                                               (\ bs
                                                  -> (Data.Monoid.<>)
                                                       (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                          (Prelude.fromIntegral
                                                             (Data.ByteString.length bs)))
                                                       (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                               Data.ProtoLens.encodeMessage _v))
                                  ((Data.Monoid.<>)
                                     (let
                                        _v
                                          = Lens.Family2.view
                                              (Data.ProtoLens.Field.field @"winner") _x
                                      in
                                        if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                            Data.Monoid.mempty
                                        else
                                            (Data.Monoid.<>)
                                              (Data.ProtoLens.Encoding.Bytes.putVarInt 74)
                                              ((Prelude..)
                                                 (\ bs
                                                    -> (Data.Monoid.<>)
                                                         (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                            (Prelude.fromIntegral
                                                               (Data.ByteString.length bs)))
                                                         (Data.ProtoLens.Encoding.Bytes.putBytes
                                                            bs))
                                                 Data.Text.Encoding.encodeUtf8 _v))
                                     ((Data.Monoid.<>)
                                        (let
                                           _v
                                             = Lens.Family2.view
                                                 (Data.ProtoLens.Field.field @"rackSeed") _x
                                         in
                                           if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                               Data.Monoid.mempty
                                           else
                                               (Data.Monoid.<>)
                                                 (Data.ProtoLens.Encoding.Bytes.putVarInt 80)
                                                 (Data.ProtoLens.Encoding.Bytes.putVarInt _v))
                                        ((Data.Monoid.<>)
                                           (let
                                              _v
                                                = Lens.Family2.view
                                                    (Data.ProtoLens.Field.field @"createdAtMs") _x
                                            in
                                              if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                                  Data.Monoid.mempty
                                              else
                                                  (Data.Monoid.<>)
                                                    (Data.ProtoLens.Encoding.Bytes.putVarInt 88)
                                                    ((Prelude..)
                                                       Data.ProtoLens.Encoding.Bytes.putVarInt
                                                       Prelude.fromIntegral _v))
                                           ((Data.Monoid.<>)
                                              (let
                                                 _v
                                                   = Lens.Family2.view
                                                       (Data.ProtoLens.Field.field @"updatedAtMs")
                                                       _x
                                               in
                                                 if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                                                     Data.Monoid.mempty
                                                 else
                                                     (Data.Monoid.<>)
                                                       (Data.ProtoLens.Encoding.Bytes.putVarInt 96)
                                                       ((Prelude..)
                                                          Data.ProtoLens.Encoding.Bytes.putVarInt
                                                          Prelude.fromIntegral _v))
                                              ((Data.Monoid.<>)
                                                 (let
                                                    _v
                                                      = Lens.Family2.view
                                                          (Data.ProtoLens.Field.field @"shotCount")
                                                          _x
                                                  in
                                                    if (Prelude.==)
                                                         _v Data.ProtoLens.fieldDefault then
                                                        Data.Monoid.mempty
                                                    else
                                                        (Data.Monoid.<>)
                                                          (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                             104)
                                                          ((Prelude..)
                                                             Data.ProtoLens.Encoding.Bytes.putVarInt
                                                             Prelude.fromIntegral _v))
                                                 ((Data.Monoid.<>)
                                                    (let
                                                       _v
                                                         = Lens.Family2.view
                                                             (Data.ProtoLens.Field.field
                                                                @"dismissable")
                                                             _x
                                                     in
                                                       if (Prelude.==)
                                                            _v Data.ProtoLens.fieldDefault then
                                                           Data.Monoid.mempty
                                                       else
                                                           (Data.Monoid.<>)
                                                             (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                                112)
                                                             ((Prelude..)
                                                                Data.ProtoLens.Encoding.Bytes.putVarInt
                                                                (\ b -> if b then 1 else 0) _v))
                                                    (Data.ProtoLens.Encoding.Wire.buildFieldSet
                                                       (Lens.Family2.view
                                                          Data.ProtoLens.unknownFields
                                                          _x)))))))))))))))
instance Control.DeepSeq.NFData MatchView where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_MatchView'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_MatchView'matchId x__)
                (Control.DeepSeq.deepseq
                   (_MatchView'opponent x__)
                   (Control.DeepSeq.deepseq
                      (_MatchView'phase x__)
                      (Control.DeepSeq.deepseq
                         (_MatchView'turn x__)
                         (Control.DeepSeq.deepseq
                            (_MatchView'myGroup x__)
                            (Control.DeepSeq.deepseq
                               (_MatchView'ballInHand x__)
                               (Control.DeepSeq.deepseq
                                  (_MatchView'behindHeadString x__)
                                  (Control.DeepSeq.deepseq
                                     (_MatchView'table x__)
                                     (Control.DeepSeq.deepseq
                                        (_MatchView'winner x__)
                                        (Control.DeepSeq.deepseq
                                           (_MatchView'rackSeed x__)
                                           (Control.DeepSeq.deepseq
                                              (_MatchView'createdAtMs x__)
                                              (Control.DeepSeq.deepseq
                                                 (_MatchView'updatedAtMs x__)
                                                 (Control.DeepSeq.deepseq
                                                    (_MatchView'shotCount x__)
                                                    (Control.DeepSeq.deepseq
                                                       (_MatchView'dismissable x__) ()))))))))))))))
newtype MotionState'UnrecognizedValue
  = MotionState'UnrecognizedValue Data.Int.Int32
  deriving stock (Prelude.Eq, Prelude.Ord, Prelude.Show)
data MotionState
  = MOTION_STATE_UNSPECIFIED |
    MOTION_STATE_STATIONARY |
    MOTION_STATE_SLIDING |
    MOTION_STATE_ROLLING |
    MOTION_STATE_SPINNING |
    MOTION_STATE_POCKETED |
    MotionState'Unrecognized !MotionState'UnrecognizedValue
  deriving stock (Prelude.Show, Prelude.Eq, Prelude.Ord)
instance Data.ProtoLens.MessageEnum MotionState where
  maybeToEnum 0 = Prelude.Just MOTION_STATE_UNSPECIFIED
  maybeToEnum 1 = Prelude.Just MOTION_STATE_STATIONARY
  maybeToEnum 2 = Prelude.Just MOTION_STATE_SLIDING
  maybeToEnum 3 = Prelude.Just MOTION_STATE_ROLLING
  maybeToEnum 4 = Prelude.Just MOTION_STATE_SPINNING
  maybeToEnum 5 = Prelude.Just MOTION_STATE_POCKETED
  maybeToEnum k
    = Prelude.Just
        (MotionState'Unrecognized
           (MotionState'UnrecognizedValue (Prelude.fromIntegral k)))
  showEnum MOTION_STATE_UNSPECIFIED = "MOTION_STATE_UNSPECIFIED"
  showEnum MOTION_STATE_STATIONARY = "MOTION_STATE_STATIONARY"
  showEnum MOTION_STATE_SLIDING = "MOTION_STATE_SLIDING"
  showEnum MOTION_STATE_ROLLING = "MOTION_STATE_ROLLING"
  showEnum MOTION_STATE_SPINNING = "MOTION_STATE_SPINNING"
  showEnum MOTION_STATE_POCKETED = "MOTION_STATE_POCKETED"
  showEnum
    (MotionState'Unrecognized (MotionState'UnrecognizedValue k))
    = Prelude.show k
  readEnum k
    | (Prelude.==) k "MOTION_STATE_UNSPECIFIED"
    = Prelude.Just MOTION_STATE_UNSPECIFIED
    | (Prelude.==) k "MOTION_STATE_STATIONARY"
    = Prelude.Just MOTION_STATE_STATIONARY
    | (Prelude.==) k "MOTION_STATE_SLIDING"
    = Prelude.Just MOTION_STATE_SLIDING
    | (Prelude.==) k "MOTION_STATE_ROLLING"
    = Prelude.Just MOTION_STATE_ROLLING
    | (Prelude.==) k "MOTION_STATE_SPINNING"
    = Prelude.Just MOTION_STATE_SPINNING
    | (Prelude.==) k "MOTION_STATE_POCKETED"
    = Prelude.Just MOTION_STATE_POCKETED
    | Prelude.otherwise
    = (Prelude.>>=) (Text.Read.readMaybe k) Data.ProtoLens.maybeToEnum
instance Prelude.Bounded MotionState where
  minBound = MOTION_STATE_UNSPECIFIED
  maxBound = MOTION_STATE_POCKETED
instance Prelude.Enum MotionState where
  toEnum k__
    = Prelude.maybe
        (Prelude.error
           ((Prelude.++)
              "toEnum: unknown value for enum MotionState: " (Prelude.show k__)))
        Prelude.id (Data.ProtoLens.maybeToEnum k__)
  fromEnum MOTION_STATE_UNSPECIFIED = 0
  fromEnum MOTION_STATE_STATIONARY = 1
  fromEnum MOTION_STATE_SLIDING = 2
  fromEnum MOTION_STATE_ROLLING = 3
  fromEnum MOTION_STATE_SPINNING = 4
  fromEnum MOTION_STATE_POCKETED = 5
  fromEnum
    (MotionState'Unrecognized (MotionState'UnrecognizedValue k))
    = Prelude.fromIntegral k
  succ MOTION_STATE_POCKETED
    = Prelude.error
        "MotionState.succ: bad argument MOTION_STATE_POCKETED. This value would be out of bounds."
  succ MOTION_STATE_UNSPECIFIED = MOTION_STATE_STATIONARY
  succ MOTION_STATE_STATIONARY = MOTION_STATE_SLIDING
  succ MOTION_STATE_SLIDING = MOTION_STATE_ROLLING
  succ MOTION_STATE_ROLLING = MOTION_STATE_SPINNING
  succ MOTION_STATE_SPINNING = MOTION_STATE_POCKETED
  succ (MotionState'Unrecognized _)
    = Prelude.error
        "MotionState.succ: bad argument: unrecognized value"
  pred MOTION_STATE_UNSPECIFIED
    = Prelude.error
        "MotionState.pred: bad argument MOTION_STATE_UNSPECIFIED. This value would be out of bounds."
  pred MOTION_STATE_STATIONARY = MOTION_STATE_UNSPECIFIED
  pred MOTION_STATE_SLIDING = MOTION_STATE_STATIONARY
  pred MOTION_STATE_ROLLING = MOTION_STATE_SLIDING
  pred MOTION_STATE_SPINNING = MOTION_STATE_ROLLING
  pred MOTION_STATE_POCKETED = MOTION_STATE_SPINNING
  pred (MotionState'Unrecognized _)
    = Prelude.error
        "MotionState.pred: bad argument: unrecognized value"
  enumFrom = Data.ProtoLens.Message.Enum.messageEnumFrom
  enumFromTo = Data.ProtoLens.Message.Enum.messageEnumFromTo
  enumFromThen = Data.ProtoLens.Message.Enum.messageEnumFromThen
  enumFromThenTo = Data.ProtoLens.Message.Enum.messageEnumFromThenTo
instance Data.ProtoLens.FieldDefault MotionState where
  fieldDefault = MOTION_STATE_UNSPECIFIED
instance Control.DeepSeq.NFData MotionState where
  rnf x__ = Prelude.seq x__ ()
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.ball' @:: Lens' Segment Data.Word.Word32@
         * 'Proto.Pool.V1.Common_Fields.tStart' @:: Lens' Segment Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.tEnd' @:: Lens' Segment Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.state' @:: Lens' Segment MotionState@
         * 'Proto.Pool.V1.Common_Fields.p0' @:: Lens' Segment Vec2@
         * 'Proto.Pool.V1.Common_Fields.maybe'p0' @:: Lens' Segment (Prelude.Maybe Vec2)@
         * 'Proto.Pool.V1.Common_Fields.v0' @:: Lens' Segment Vec2@
         * 'Proto.Pool.V1.Common_Fields.maybe'v0' @:: Lens' Segment (Prelude.Maybe Vec2)@
         * 'Proto.Pool.V1.Common_Fields.a' @:: Lens' Segment Vec2@
         * 'Proto.Pool.V1.Common_Fields.maybe'a' @:: Lens' Segment (Prelude.Maybe Vec2)@
         * 'Proto.Pool.V1.Common_Fields.w0' @:: Lens' Segment Vec3@
         * 'Proto.Pool.V1.Common_Fields.maybe'w0' @:: Lens' Segment (Prelude.Maybe Vec3)@
         * 'Proto.Pool.V1.Common_Fields.alpha' @:: Lens' Segment Vec3@
         * 'Proto.Pool.V1.Common_Fields.maybe'alpha' @:: Lens' Segment (Prelude.Maybe Vec3)@ -}
data Segment
  = Segment'_constructor {_Segment'ball :: !Data.Word.Word32,
                          _Segment'tStart :: !Prelude.Float,
                          _Segment'tEnd :: !Prelude.Float,
                          _Segment'state :: !MotionState,
                          _Segment'p0 :: !(Prelude.Maybe Vec2),
                          _Segment'v0 :: !(Prelude.Maybe Vec2),
                          _Segment'a :: !(Prelude.Maybe Vec2),
                          _Segment'w0 :: !(Prelude.Maybe Vec3),
                          _Segment'alpha :: !(Prelude.Maybe Vec3),
                          _Segment'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show Segment where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField Segment "ball" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'ball (\ x__ y__ -> x__ {_Segment'ball = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Segment "tStart" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'tStart (\ x__ y__ -> x__ {_Segment'tStart = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Segment "tEnd" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'tEnd (\ x__ y__ -> x__ {_Segment'tEnd = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Segment "state" MotionState where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'state (\ x__ y__ -> x__ {_Segment'state = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Segment "p0" Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'p0 (\ x__ y__ -> x__ {_Segment'p0 = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField Segment "maybe'p0" (Prelude.Maybe Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'p0 (\ x__ y__ -> x__ {_Segment'p0 = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Segment "v0" Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'v0 (\ x__ y__ -> x__ {_Segment'v0 = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField Segment "maybe'v0" (Prelude.Maybe Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'v0 (\ x__ y__ -> x__ {_Segment'v0 = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Segment "a" Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'a (\ x__ y__ -> x__ {_Segment'a = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField Segment "maybe'a" (Prelude.Maybe Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'a (\ x__ y__ -> x__ {_Segment'a = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Segment "w0" Vec3 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'w0 (\ x__ y__ -> x__ {_Segment'w0 = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField Segment "maybe'w0" (Prelude.Maybe Vec3) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'w0 (\ x__ y__ -> x__ {_Segment'w0 = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Segment "alpha" Vec3 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'alpha (\ x__ y__ -> x__ {_Segment'alpha = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField Segment "maybe'alpha" (Prelude.Maybe Vec3) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Segment'alpha (\ x__ y__ -> x__ {_Segment'alpha = y__}))
        Prelude.id
instance Data.ProtoLens.Message Segment where
  messageName _ = Data.Text.pack "pool.v1.Segment"
  packedMessageDescriptor _
    = "\n\
      \\aSegment\DC2\DC2\n\
      \\EOTball\CAN\SOH \SOH(\rR\EOTball\DC2\ETB\n\
      \\at_start\CAN\STX \SOH(\STXR\ACKtStart\DC2\DC3\n\
      \\ENQt_end\CAN\ETX \SOH(\STXR\EOTtEnd\DC2*\n\
      \\ENQstate\CAN\EOT \SOH(\SO2\DC4.pool.v1.MotionStateR\ENQstate\DC2\GS\n\
      \\STXp0\CAN\ENQ \SOH(\v2\r.pool.v1.Vec2R\STXp0\DC2\GS\n\
      \\STXv0\CAN\ACK \SOH(\v2\r.pool.v1.Vec2R\STXv0\DC2\ESC\n\
      \\SOHa\CAN\a \SOH(\v2\r.pool.v1.Vec2R\SOHa\DC2\GS\n\
      \\STXw0\CAN\b \SOH(\v2\r.pool.v1.Vec3R\STXw0\DC2#\n\
      \\ENQalpha\CAN\t \SOH(\v2\r.pool.v1.Vec3R\ENQalpha"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        ball__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "ball"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"ball")) ::
              Data.ProtoLens.FieldDescriptor Segment
        tStart__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "t_start"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"tStart")) ::
              Data.ProtoLens.FieldDescriptor Segment
        tEnd__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "t_end"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"tEnd")) ::
              Data.ProtoLens.FieldDescriptor Segment
        state__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "state"
              (Data.ProtoLens.ScalarField Data.ProtoLens.EnumField ::
                 Data.ProtoLens.FieldTypeDescriptor MotionState)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"state")) ::
              Data.ProtoLens.FieldDescriptor Segment
        p0__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "p0"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'p0")) ::
              Data.ProtoLens.FieldDescriptor Segment
        v0__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "v0"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'v0")) ::
              Data.ProtoLens.FieldDescriptor Segment
        a__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "a"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'a")) ::
              Data.ProtoLens.FieldDescriptor Segment
        w0__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "w0"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Vec3)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'w0")) ::
              Data.ProtoLens.FieldDescriptor Segment
        alpha__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "alpha"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Vec3)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'alpha")) ::
              Data.ProtoLens.FieldDescriptor Segment
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, ball__field_descriptor),
           (Data.ProtoLens.Tag 2, tStart__field_descriptor),
           (Data.ProtoLens.Tag 3, tEnd__field_descriptor),
           (Data.ProtoLens.Tag 4, state__field_descriptor),
           (Data.ProtoLens.Tag 5, p0__field_descriptor),
           (Data.ProtoLens.Tag 6, v0__field_descriptor),
           (Data.ProtoLens.Tag 7, a__field_descriptor),
           (Data.ProtoLens.Tag 8, w0__field_descriptor),
           (Data.ProtoLens.Tag 9, alpha__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _Segment'_unknownFields
        (\ x__ y__ -> x__ {_Segment'_unknownFields = y__})
  defMessage
    = Segment'_constructor
        {_Segment'ball = Data.ProtoLens.fieldDefault,
         _Segment'tStart = Data.ProtoLens.fieldDefault,
         _Segment'tEnd = Data.ProtoLens.fieldDefault,
         _Segment'state = Data.ProtoLens.fieldDefault,
         _Segment'p0 = Prelude.Nothing, _Segment'v0 = Prelude.Nothing,
         _Segment'a = Prelude.Nothing, _Segment'w0 = Prelude.Nothing,
         _Segment'alpha = Prelude.Nothing, _Segment'_unknownFields = []}
  parseMessage
    = let
        loop :: Segment -> Data.ProtoLens.Encoding.Bytes.Parser Segment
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
                                       "ball"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"ball") y x)
                        21
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "t_start"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"tStart") y x)
                        29
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "t_end"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"tEnd") y x)
                        32
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.toEnum
                                          (Prelude.fmap
                                             Prelude.fromIntegral
                                             Data.ProtoLens.Encoding.Bytes.getVarInt))
                                       "state"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"state") y x)
                        42
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "p0"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"p0") y x)
                        50
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "v0"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"v0") y x)
                        58
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "a"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"a") y x)
                        66
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "w0"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"w0") y x)
                        74
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "alpha"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"alpha") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "Segment"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"ball") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 8)
                      ((Prelude..)
                         Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
             ((Data.Monoid.<>)
                (let
                   _v = Lens.Family2.view (Data.ProtoLens.Field.field @"tStart") _x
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
                   (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"tEnd") _x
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
                         _v = Lens.Family2.view (Data.ProtoLens.Field.field @"state") _x
                       in
                         if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                             Data.Monoid.mempty
                         else
                             (Data.Monoid.<>)
                               (Data.ProtoLens.Encoding.Bytes.putVarInt 32)
                               ((Prelude..)
                                  ((Prelude..)
                                     Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral)
                                  Prelude.fromEnum _v))
                      ((Data.Monoid.<>)
                         (case
                              Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'p0") _x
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
                                 Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'v0") _x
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
                            ((Data.Monoid.<>)
                               (case
                                    Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'a") _x
                                of
                                  Prelude.Nothing -> Data.Monoid.mempty
                                  (Prelude.Just _v)
                                    -> (Data.Monoid.<>)
                                         (Data.ProtoLens.Encoding.Bytes.putVarInt 58)
                                         ((Prelude..)
                                            (\ bs
                                               -> (Data.Monoid.<>)
                                                    (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                       (Prelude.fromIntegral
                                                          (Data.ByteString.length bs)))
                                                    (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                            Data.ProtoLens.encodeMessage _v))
                               ((Data.Monoid.<>)
                                  (case
                                       Lens.Family2.view (Data.ProtoLens.Field.field @"maybe'w0") _x
                                   of
                                     Prelude.Nothing -> Data.Monoid.mempty
                                     (Prelude.Just _v)
                                       -> (Data.Monoid.<>)
                                            (Data.ProtoLens.Encoding.Bytes.putVarInt 66)
                                            ((Prelude..)
                                               (\ bs
                                                  -> (Data.Monoid.<>)
                                                       (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                          (Prelude.fromIntegral
                                                             (Data.ByteString.length bs)))
                                                       (Data.ProtoLens.Encoding.Bytes.putBytes bs))
                                               Data.ProtoLens.encodeMessage _v))
                                  ((Data.Monoid.<>)
                                     (case
                                          Lens.Family2.view
                                            (Data.ProtoLens.Field.field @"maybe'alpha") _x
                                      of
                                        Prelude.Nothing -> Data.Monoid.mempty
                                        (Prelude.Just _v)
                                          -> (Data.Monoid.<>)
                                               (Data.ProtoLens.Encoding.Bytes.putVarInt 74)
                                               ((Prelude..)
                                                  (\ bs
                                                     -> (Data.Monoid.<>)
                                                          (Data.ProtoLens.Encoding.Bytes.putVarInt
                                                             (Prelude.fromIntegral
                                                                (Data.ByteString.length bs)))
                                                          (Data.ProtoLens.Encoding.Bytes.putBytes
                                                             bs))
                                                  Data.ProtoLens.encodeMessage _v))
                                     (Data.ProtoLens.Encoding.Wire.buildFieldSet
                                        (Lens.Family2.view Data.ProtoLens.unknownFields _x))))))))))
instance Control.DeepSeq.NFData Segment where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_Segment'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_Segment'ball x__)
                (Control.DeepSeq.deepseq
                   (_Segment'tStart x__)
                   (Control.DeepSeq.deepseq
                      (_Segment'tEnd x__)
                      (Control.DeepSeq.deepseq
                         (_Segment'state x__)
                         (Control.DeepSeq.deepseq
                            (_Segment'p0 x__)
                            (Control.DeepSeq.deepseq
                               (_Segment'v0 x__)
                               (Control.DeepSeq.deepseq
                                  (_Segment'a x__)
                                  (Control.DeepSeq.deepseq
                                     (_Segment'w0 x__)
                                     (Control.DeepSeq.deepseq (_Segment'alpha x__) ())))))))))
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.angle' @:: Lens' Shot Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.power' @:: Lens' Shot Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.spin' @:: Lens' Shot Vec2@
         * 'Proto.Pool.V1.Common_Fields.maybe'spin' @:: Lens' Shot (Prelude.Maybe Vec2)@
         * 'Proto.Pool.V1.Common_Fields.calledPocket' @:: Lens' Shot Data.Word.Word32@
         * 'Proto.Pool.V1.Common_Fields.maybe'calledPocket' @:: Lens' Shot (Prelude.Maybe Data.Word.Word32)@ -}
data Shot
  = Shot'_constructor {_Shot'angle :: !Prelude.Float,
                       _Shot'power :: !Prelude.Float,
                       _Shot'spin :: !(Prelude.Maybe Vec2),
                       _Shot'calledPocket :: !(Prelude.Maybe Data.Word.Word32),
                       _Shot'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show Shot where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField Shot "angle" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Shot'angle (\ x__ y__ -> x__ {_Shot'angle = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Shot "power" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Shot'power (\ x__ y__ -> x__ {_Shot'power = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Shot "spin" Vec2 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Shot'spin (\ x__ y__ -> x__ {_Shot'spin = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.defMessage)
instance Data.ProtoLens.Field.HasField Shot "maybe'spin" (Prelude.Maybe Vec2) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Shot'spin (\ x__ y__ -> x__ {_Shot'spin = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Shot "calledPocket" Data.Word.Word32 where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Shot'calledPocket (\ x__ y__ -> x__ {_Shot'calledPocket = y__}))
        (Data.ProtoLens.maybeLens Data.ProtoLens.fieldDefault)
instance Data.ProtoLens.Field.HasField Shot "maybe'calledPocket" (Prelude.Maybe Data.Word.Word32) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Shot'calledPocket (\ x__ y__ -> x__ {_Shot'calledPocket = y__}))
        Prelude.id
instance Data.ProtoLens.Message Shot where
  messageName _ = Data.Text.pack "pool.v1.Shot"
  packedMessageDescriptor _
    = "\n\
      \\EOTShot\DC2\DC4\n\
      \\ENQangle\CAN\SOH \SOH(\STXR\ENQangle\DC2\DC4\n\
      \\ENQpower\CAN\STX \SOH(\STXR\ENQpower\DC2!\n\
      \\EOTspin\CAN\ETX \SOH(\v2\r.pool.v1.Vec2R\EOTspin\DC2(\n\
      \\rcalled_pocket\CAN\EOT \SOH(\rH\NULR\fcalledPocket\136\SOH\SOHB\DLE\n\
      \\SO_called_pocket"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        angle__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "angle"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"angle")) ::
              Data.ProtoLens.FieldDescriptor Shot
        power__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "power"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"power")) ::
              Data.ProtoLens.FieldDescriptor Shot
        spin__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "spin"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Vec2)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'spin")) ::
              Data.ProtoLens.FieldDescriptor Shot
        calledPocket__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "called_pocket"
              (Data.ProtoLens.ScalarField Data.ProtoLens.UInt32Field ::
                 Data.ProtoLens.FieldTypeDescriptor Data.Word.Word32)
              (Data.ProtoLens.OptionalField
                 (Data.ProtoLens.Field.field @"maybe'calledPocket")) ::
              Data.ProtoLens.FieldDescriptor Shot
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, angle__field_descriptor),
           (Data.ProtoLens.Tag 2, power__field_descriptor),
           (Data.ProtoLens.Tag 3, spin__field_descriptor),
           (Data.ProtoLens.Tag 4, calledPocket__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _Shot'_unknownFields
        (\ x__ y__ -> x__ {_Shot'_unknownFields = y__})
  defMessage
    = Shot'_constructor
        {_Shot'angle = Data.ProtoLens.fieldDefault,
         _Shot'power = Data.ProtoLens.fieldDefault,
         _Shot'spin = Prelude.Nothing, _Shot'calledPocket = Prelude.Nothing,
         _Shot'_unknownFields = []}
  parseMessage
    = let
        loop :: Shot -> Data.ProtoLens.Encoding.Bytes.Parser Shot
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
                        13
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "angle"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"angle") y x)
                        21
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "power"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"power") y x)
                        26
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                           Data.ProtoLens.Encoding.Bytes.isolate
                                             (Prelude.fromIntegral len) Data.ProtoLens.parseMessage)
                                       "spin"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"spin") y x)
                        32
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Prelude.fromIntegral
                                          Data.ProtoLens.Encoding.Bytes.getVarInt)
                                       "called_pocket"
                                loop
                                  (Lens.Family2.set
                                     (Data.ProtoLens.Field.field @"calledPocket") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "Shot"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let
                _v = Lens.Family2.view (Data.ProtoLens.Field.field @"angle") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 13)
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
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 21)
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
                           Lens.Family2.view
                             (Data.ProtoLens.Field.field @"maybe'calledPocket") _x
                       of
                         Prelude.Nothing -> Data.Monoid.mempty
                         (Prelude.Just _v)
                           -> (Data.Monoid.<>)
                                (Data.ProtoLens.Encoding.Bytes.putVarInt 32)
                                ((Prelude..)
                                   Data.ProtoLens.Encoding.Bytes.putVarInt Prelude.fromIntegral _v))
                      (Data.ProtoLens.Encoding.Wire.buildFieldSet
                         (Lens.Family2.view Data.ProtoLens.unknownFields _x)))))
instance Control.DeepSeq.NFData Shot where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_Shot'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_Shot'angle x__)
                (Control.DeepSeq.deepseq
                   (_Shot'power x__)
                   (Control.DeepSeq.deepseq
                      (_Shot'spin x__)
                      (Control.DeepSeq.deepseq (_Shot'calledPocket x__) ()))))
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.segments' @:: Lens' ShotResult [Segment]@
         * 'Proto.Pool.V1.Common_Fields.vec'segments' @:: Lens' ShotResult (Data.Vector.Vector Segment)@
         * 'Proto.Pool.V1.Common_Fields.events' @:: Lens' ShotResult [Event]@
         * 'Proto.Pool.V1.Common_Fields.vec'events' @:: Lens' ShotResult (Data.Vector.Vector Event)@
         * 'Proto.Pool.V1.Common_Fields.duration' @:: Lens' ShotResult Prelude.Float@ -}
data ShotResult
  = ShotResult'_constructor {_ShotResult'segments :: !(Data.Vector.Vector Segment),
                             _ShotResult'events :: !(Data.Vector.Vector Event),
                             _ShotResult'duration :: !Prelude.Float,
                             _ShotResult'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show ShotResult where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField ShotResult "segments" [Segment] where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotResult'segments
           (\ x__ y__ -> x__ {_ShotResult'segments = y__}))
        (Lens.Family2.Unchecked.lens
           Data.Vector.Generic.toList
           (\ _ y__ -> Data.Vector.Generic.fromList y__))
instance Data.ProtoLens.Field.HasField ShotResult "vec'segments" (Data.Vector.Vector Segment) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotResult'segments
           (\ x__ y__ -> x__ {_ShotResult'segments = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ShotResult "events" [Event] where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotResult'events (\ x__ y__ -> x__ {_ShotResult'events = y__}))
        (Lens.Family2.Unchecked.lens
           Data.Vector.Generic.toList
           (\ _ y__ -> Data.Vector.Generic.fromList y__))
instance Data.ProtoLens.Field.HasField ShotResult "vec'events" (Data.Vector.Vector Event) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotResult'events (\ x__ y__ -> x__ {_ShotResult'events = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField ShotResult "duration" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _ShotResult'duration
           (\ x__ y__ -> x__ {_ShotResult'duration = y__}))
        Prelude.id
instance Data.ProtoLens.Message ShotResult where
  messageName _ = Data.Text.pack "pool.v1.ShotResult"
  packedMessageDescriptor _
    = "\n\
      \\n\
      \ShotResult\DC2,\n\
      \\bsegments\CAN\SOH \ETX(\v2\DLE.pool.v1.SegmentR\bsegments\DC2&\n\
      \\ACKevents\CAN\STX \ETX(\v2\SO.pool.v1.EventR\ACKevents\DC2\SUB\n\
      \\bduration\CAN\ETX \SOH(\STXR\bduration"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        segments__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "segments"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Segment)
              (Data.ProtoLens.RepeatedField
                 Data.ProtoLens.Unpacked
                 (Data.ProtoLens.Field.field @"segments")) ::
              Data.ProtoLens.FieldDescriptor ShotResult
        events__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "events"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor Event)
              (Data.ProtoLens.RepeatedField
                 Data.ProtoLens.Unpacked (Data.ProtoLens.Field.field @"events")) ::
              Data.ProtoLens.FieldDescriptor ShotResult
        duration__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "duration"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional
                 (Data.ProtoLens.Field.field @"duration")) ::
              Data.ProtoLens.FieldDescriptor ShotResult
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, segments__field_descriptor),
           (Data.ProtoLens.Tag 2, events__field_descriptor),
           (Data.ProtoLens.Tag 3, duration__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _ShotResult'_unknownFields
        (\ x__ y__ -> x__ {_ShotResult'_unknownFields = y__})
  defMessage
    = ShotResult'_constructor
        {_ShotResult'segments = Data.Vector.Generic.empty,
         _ShotResult'events = Data.Vector.Generic.empty,
         _ShotResult'duration = Data.ProtoLens.fieldDefault,
         _ShotResult'_unknownFields = []}
  parseMessage
    = let
        loop ::
          ShotResult
          -> Data.ProtoLens.Encoding.Growing.Growing Data.Vector.Vector Data.ProtoLens.Encoding.Growing.RealWorld Event
             -> Data.ProtoLens.Encoding.Growing.Growing Data.Vector.Vector Data.ProtoLens.Encoding.Growing.RealWorld Segment
                -> Data.ProtoLens.Encoding.Bytes.Parser ShotResult
        loop x mutable'events mutable'segments
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do frozen'events <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                         (Data.ProtoLens.Encoding.Growing.unsafeFreeze
                                            mutable'events)
                      frozen'segments <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                           (Data.ProtoLens.Encoding.Growing.unsafeFreeze
                                              mutable'segments)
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
                              (Data.ProtoLens.Field.field @"vec'events") frozen'events
                              (Lens.Family2.set
                                 (Data.ProtoLens.Field.field @"vec'segments") frozen'segments x)))
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        10
                          -> do !y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                        (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                            Data.ProtoLens.Encoding.Bytes.isolate
                                              (Prelude.fromIntegral len)
                                              Data.ProtoLens.parseMessage)
                                        "segments"
                                v <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                       (Data.ProtoLens.Encoding.Growing.append mutable'segments y)
                                loop x mutable'events v
                        18
                          -> do !y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                        (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                            Data.ProtoLens.Encoding.Bytes.isolate
                                              (Prelude.fromIntegral len)
                                              Data.ProtoLens.parseMessage)
                                        "events"
                                v <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                       (Data.ProtoLens.Encoding.Growing.append mutable'events y)
                                loop x v mutable'segments
                        29
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "duration"
                                loop
                                  (Lens.Family2.set (Data.ProtoLens.Field.field @"duration") y x)
                                  mutable'events mutable'segments
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
                                  mutable'events mutable'segments
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do mutable'events <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                  Data.ProtoLens.Encoding.Growing.new
              mutable'segments <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                    Data.ProtoLens.Encoding.Growing.new
              loop Data.ProtoLens.defMessage mutable'events mutable'segments)
          "ShotResult"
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
                (Lens.Family2.view
                   (Data.ProtoLens.Field.field @"vec'segments") _x))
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
                   (Lens.Family2.view (Data.ProtoLens.Field.field @"vec'events") _x))
                ((Data.Monoid.<>)
                   (let
                      _v = Lens.Family2.view (Data.ProtoLens.Field.field @"duration") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 29)
                            ((Prelude..)
                               Data.ProtoLens.Encoding.Bytes.putFixed32
                               Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                   (Data.ProtoLens.Encoding.Wire.buildFieldSet
                      (Lens.Family2.view Data.ProtoLens.unknownFields _x))))
instance Control.DeepSeq.NFData ShotResult where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_ShotResult'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_ShotResult'segments x__)
                (Control.DeepSeq.deepseq
                   (_ShotResult'events x__)
                   (Control.DeepSeq.deepseq (_ShotResult'duration x__) ())))
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.balls' @:: Lens' TableState [BallState]@
         * 'Proto.Pool.V1.Common_Fields.vec'balls' @:: Lens' TableState (Data.Vector.Vector BallState)@ -}
data TableState
  = TableState'_constructor {_TableState'balls :: !(Data.Vector.Vector BallState),
                             _TableState'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show TableState where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField TableState "balls" [BallState] where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TableState'balls (\ x__ y__ -> x__ {_TableState'balls = y__}))
        (Lens.Family2.Unchecked.lens
           Data.Vector.Generic.toList
           (\ _ y__ -> Data.Vector.Generic.fromList y__))
instance Data.ProtoLens.Field.HasField TableState "vec'balls" (Data.Vector.Vector BallState) where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _TableState'balls (\ x__ y__ -> x__ {_TableState'balls = y__}))
        Prelude.id
instance Data.ProtoLens.Message TableState where
  messageName _ = Data.Text.pack "pool.v1.TableState"
  packedMessageDescriptor _
    = "\n\
      \\n\
      \TableState\DC2(\n\
      \\ENQballs\CAN\SOH \ETX(\v2\DC2.pool.v1.BallStateR\ENQballs"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        balls__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "balls"
              (Data.ProtoLens.MessageField Data.ProtoLens.MessageType ::
                 Data.ProtoLens.FieldTypeDescriptor BallState)
              (Data.ProtoLens.RepeatedField
                 Data.ProtoLens.Unpacked (Data.ProtoLens.Field.field @"balls")) ::
              Data.ProtoLens.FieldDescriptor TableState
      in
        Data.Map.fromList [(Data.ProtoLens.Tag 1, balls__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _TableState'_unknownFields
        (\ x__ y__ -> x__ {_TableState'_unknownFields = y__})
  defMessage
    = TableState'_constructor
        {_TableState'balls = Data.Vector.Generic.empty,
         _TableState'_unknownFields = []}
  parseMessage
    = let
        loop ::
          TableState
          -> Data.ProtoLens.Encoding.Growing.Growing Data.Vector.Vector Data.ProtoLens.Encoding.Growing.RealWorld BallState
             -> Data.ProtoLens.Encoding.Bytes.Parser TableState
        loop x mutable'balls
          = do end <- Data.ProtoLens.Encoding.Bytes.atEnd
               if end then
                   do frozen'balls <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                        (Data.ProtoLens.Encoding.Growing.unsafeFreeze mutable'balls)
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
                              (Data.ProtoLens.Field.field @"vec'balls") frozen'balls x))
               else
                   do tag <- Data.ProtoLens.Encoding.Bytes.getVarInt
                      case tag of
                        10
                          -> do !y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                        (do len <- Data.ProtoLens.Encoding.Bytes.getVarInt
                                            Data.ProtoLens.Encoding.Bytes.isolate
                                              (Prelude.fromIntegral len)
                                              Data.ProtoLens.parseMessage)
                                        "balls"
                                v <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                       (Data.ProtoLens.Encoding.Growing.append mutable'balls y)
                                loop x v
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
                                  mutable'balls
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do mutable'balls <- Data.ProtoLens.Encoding.Parser.Unsafe.unsafeLiftIO
                                 Data.ProtoLens.Encoding.Growing.new
              loop Data.ProtoLens.defMessage mutable'balls)
          "TableState"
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
                (Lens.Family2.view (Data.ProtoLens.Field.field @"vec'balls") _x))
             (Data.ProtoLens.Encoding.Wire.buildFieldSet
                (Lens.Family2.view Data.ProtoLens.unknownFields _x))
instance Control.DeepSeq.NFData TableState where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_TableState'_unknownFields x__)
             (Control.DeepSeq.deepseq (_TableState'balls x__) ())
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.x' @:: Lens' Vec2 Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.y' @:: Lens' Vec2 Prelude.Float@ -}
data Vec2
  = Vec2'_constructor {_Vec2'x :: !Prelude.Float,
                       _Vec2'y :: !Prelude.Float,
                       _Vec2'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show Vec2 where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField Vec2 "x" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Vec2'x (\ x__ y__ -> x__ {_Vec2'x = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Vec2 "y" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Vec2'y (\ x__ y__ -> x__ {_Vec2'y = y__}))
        Prelude.id
instance Data.ProtoLens.Message Vec2 where
  messageName _ = Data.Text.pack "pool.v1.Vec2"
  packedMessageDescriptor _
    = "\n\
      \\EOTVec2\DC2\f\n\
      \\SOHx\CAN\SOH \SOH(\STXR\SOHx\DC2\f\n\
      \\SOHy\CAN\STX \SOH(\STXR\SOHy"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        x__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "x"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"x")) ::
              Data.ProtoLens.FieldDescriptor Vec2
        y__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "y"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"y")) ::
              Data.ProtoLens.FieldDescriptor Vec2
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, x__field_descriptor),
           (Data.ProtoLens.Tag 2, y__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _Vec2'_unknownFields
        (\ x__ y__ -> x__ {_Vec2'_unknownFields = y__})
  defMessage
    = Vec2'_constructor
        {_Vec2'x = Data.ProtoLens.fieldDefault,
         _Vec2'y = Data.ProtoLens.fieldDefault, _Vec2'_unknownFields = []}
  parseMessage
    = let
        loop :: Vec2 -> Data.ProtoLens.Encoding.Bytes.Parser Vec2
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
                        13
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "x"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"x") y x)
                        21
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "y"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"y") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "Vec2"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"x") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 13)
                      ((Prelude..)
                         Data.ProtoLens.Encoding.Bytes.putFixed32
                         Data.ProtoLens.Encoding.Bytes.floatToWord _v))
             ((Data.Monoid.<>)
                (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"y") _x
                 in
                   if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                       Data.Monoid.mempty
                   else
                       (Data.Monoid.<>)
                         (Data.ProtoLens.Encoding.Bytes.putVarInt 21)
                         ((Prelude..)
                            Data.ProtoLens.Encoding.Bytes.putFixed32
                            Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                (Data.ProtoLens.Encoding.Wire.buildFieldSet
                   (Lens.Family2.view Data.ProtoLens.unknownFields _x)))
instance Control.DeepSeq.NFData Vec2 where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_Vec2'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_Vec2'x x__) (Control.DeepSeq.deepseq (_Vec2'y x__) ()))
{- | Fields :
     
         * 'Proto.Pool.V1.Common_Fields.x' @:: Lens' Vec3 Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.y' @:: Lens' Vec3 Prelude.Float@
         * 'Proto.Pool.V1.Common_Fields.z' @:: Lens' Vec3 Prelude.Float@ -}
data Vec3
  = Vec3'_constructor {_Vec3'x :: !Prelude.Float,
                       _Vec3'y :: !Prelude.Float,
                       _Vec3'z :: !Prelude.Float,
                       _Vec3'_unknownFields :: !Data.ProtoLens.FieldSet}
  deriving stock (Prelude.Eq, Prelude.Ord)
instance Prelude.Show Vec3 where
  showsPrec _ __x __s
    = Prelude.showChar
        '{'
        (Prelude.showString
           (Data.ProtoLens.showMessageShort __x) (Prelude.showChar '}' __s))
instance Data.ProtoLens.Field.HasField Vec3 "x" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Vec3'x (\ x__ y__ -> x__ {_Vec3'x = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Vec3 "y" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Vec3'y (\ x__ y__ -> x__ {_Vec3'y = y__}))
        Prelude.id
instance Data.ProtoLens.Field.HasField Vec3 "z" Prelude.Float where
  fieldOf _
    = (Prelude..)
        (Lens.Family2.Unchecked.lens
           _Vec3'z (\ x__ y__ -> x__ {_Vec3'z = y__}))
        Prelude.id
instance Data.ProtoLens.Message Vec3 where
  messageName _ = Data.Text.pack "pool.v1.Vec3"
  packedMessageDescriptor _
    = "\n\
      \\EOTVec3\DC2\f\n\
      \\SOHx\CAN\SOH \SOH(\STXR\SOHx\DC2\f\n\
      \\SOHy\CAN\STX \SOH(\STXR\SOHy\DC2\f\n\
      \\SOHz\CAN\ETX \SOH(\STXR\SOHz"
  packedFileDescriptor _ = packedFileDescriptor
  fieldsByTag
    = let
        x__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "x"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"x")) ::
              Data.ProtoLens.FieldDescriptor Vec3
        y__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "y"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"y")) ::
              Data.ProtoLens.FieldDescriptor Vec3
        z__field_descriptor
          = Data.ProtoLens.FieldDescriptor
              "z"
              (Data.ProtoLens.ScalarField Data.ProtoLens.FloatField ::
                 Data.ProtoLens.FieldTypeDescriptor Prelude.Float)
              (Data.ProtoLens.PlainField
                 Data.ProtoLens.Optional (Data.ProtoLens.Field.field @"z")) ::
              Data.ProtoLens.FieldDescriptor Vec3
      in
        Data.Map.fromList
          [(Data.ProtoLens.Tag 1, x__field_descriptor),
           (Data.ProtoLens.Tag 2, y__field_descriptor),
           (Data.ProtoLens.Tag 3, z__field_descriptor)]
  unknownFields
    = Lens.Family2.Unchecked.lens
        _Vec3'_unknownFields
        (\ x__ y__ -> x__ {_Vec3'_unknownFields = y__})
  defMessage
    = Vec3'_constructor
        {_Vec3'x = Data.ProtoLens.fieldDefault,
         _Vec3'y = Data.ProtoLens.fieldDefault,
         _Vec3'z = Data.ProtoLens.fieldDefault, _Vec3'_unknownFields = []}
  parseMessage
    = let
        loop :: Vec3 -> Data.ProtoLens.Encoding.Bytes.Parser Vec3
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
                        13
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "x"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"x") y x)
                        21
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "y"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"y") y x)
                        29
                          -> do y <- (Data.ProtoLens.Encoding.Bytes.<?>)
                                       (Prelude.fmap
                                          Data.ProtoLens.Encoding.Bytes.wordToFloat
                                          Data.ProtoLens.Encoding.Bytes.getFixed32)
                                       "z"
                                loop (Lens.Family2.set (Data.ProtoLens.Field.field @"z") y x)
                        wire
                          -> do !y <- Data.ProtoLens.Encoding.Wire.parseTaggedValueFromWire
                                        wire
                                loop
                                  (Lens.Family2.over
                                     Data.ProtoLens.unknownFields (\ !t -> (:) y t) x)
      in
        (Data.ProtoLens.Encoding.Bytes.<?>)
          (do loop Data.ProtoLens.defMessage) "Vec3"
  buildMessage
    = \ _x
        -> (Data.Monoid.<>)
             (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"x") _x
              in
                if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                    Data.Monoid.mempty
                else
                    (Data.Monoid.<>)
                      (Data.ProtoLens.Encoding.Bytes.putVarInt 13)
                      ((Prelude..)
                         Data.ProtoLens.Encoding.Bytes.putFixed32
                         Data.ProtoLens.Encoding.Bytes.floatToWord _v))
             ((Data.Monoid.<>)
                (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"y") _x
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
                   (let _v = Lens.Family2.view (Data.ProtoLens.Field.field @"z") _x
                    in
                      if (Prelude.==) _v Data.ProtoLens.fieldDefault then
                          Data.Monoid.mempty
                      else
                          (Data.Monoid.<>)
                            (Data.ProtoLens.Encoding.Bytes.putVarInt 29)
                            ((Prelude..)
                               Data.ProtoLens.Encoding.Bytes.putFixed32
                               Data.ProtoLens.Encoding.Bytes.floatToWord _v))
                   (Data.ProtoLens.Encoding.Wire.buildFieldSet
                      (Lens.Family2.view Data.ProtoLens.unknownFields _x))))
instance Control.DeepSeq.NFData Vec3 where
  rnf
    = \ x__
        -> Control.DeepSeq.deepseq
             (_Vec3'_unknownFields x__)
             (Control.DeepSeq.deepseq
                (_Vec3'x x__)
                (Control.DeepSeq.deepseq
                   (_Vec3'y x__) (Control.DeepSeq.deepseq (_Vec3'z x__) ())))
packedFileDescriptor :: Data.ByteString.ByteString
packedFileDescriptor
  = "\n\
    \\DC4pool/v1/common.proto\DC2\apool.v1\"\"\n\
    \\EOTVec2\DC2\f\n\
    \\SOHx\CAN\SOH \SOH(\STXR\SOHx\DC2\f\n\
    \\SOHy\CAN\STX \SOH(\STXR\SOHy\"0\n\
    \\EOTVec3\DC2\f\n\
    \\SOHx\CAN\SOH \SOH(\STXR\SOHx\DC2\f\n\
    \\SOHy\CAN\STX \SOH(\STXR\SOHy\DC2\f\n\
    \\SOHz\CAN\ETX \SOH(\STXR\SOHz\"\150\STX\n\
    \\aSegment\DC2\DC2\n\
    \\EOTball\CAN\SOH \SOH(\rR\EOTball\DC2\ETB\n\
    \\at_start\CAN\STX \SOH(\STXR\ACKtStart\DC2\DC3\n\
    \\ENQt_end\CAN\ETX \SOH(\STXR\EOTtEnd\DC2*\n\
    \\ENQstate\CAN\EOT \SOH(\SO2\DC4.pool.v1.MotionStateR\ENQstate\DC2\GS\n\
    \\STXp0\CAN\ENQ \SOH(\v2\r.pool.v1.Vec2R\STXp0\DC2\GS\n\
    \\STXv0\CAN\ACK \SOH(\v2\r.pool.v1.Vec2R\STXv0\DC2\ESC\n\
    \\SOHa\CAN\a \SOH(\v2\r.pool.v1.Vec2R\SOHa\DC2\GS\n\
    \\STXw0\CAN\b \SOH(\v2\r.pool.v1.Vec3R\STXw0\DC2#\n\
    \\ENQalpha\CAN\t \SOH(\v2\r.pool.v1.Vec3R\ENQalpha\"\147\SOH\n\
    \\ENQEvent\DC2\f\n\
    \\SOHt\CAN\SOH \SOH(\STXR\SOHt\DC2&\n\
    \\EOTkind\CAN\STX \SOH(\SO2\DC2.pool.v1.EventKindR\EOTkind\DC2\DC4\n\
    \\ENQballs\CAN\ETX \ETX(\rR\ENQballs\DC2\SYN\n\
    \\ACKenergy\CAN\EOT \SOH(\STXR\ACKenergy\DC2\ESC\n\
    \\ACKpocket\CAN\ENQ \SOH(\rH\NULR\ACKpocket\136\SOH\SOHB\t\n\
    \\a_pocket\"\\\n\
    \\tBallState\DC2\DC2\n\
    \\EOTball\CAN\SOH \SOH(\rR\EOTball\DC2\US\n\
    \\ETXpos\CAN\STX \SOH(\v2\r.pool.v1.Vec2R\ETXpos\DC2\SUB\n\
    \\bpocketed\CAN\ETX \SOH(\bR\bpocketed\"6\n\
    \\n\
    \TableState\DC2(\n\
    \\ENQballs\CAN\SOH \ETX(\v2\DC2.pool.v1.BallStateR\ENQballs\"\145\SOH\n\
    \\EOTShot\DC2\DC4\n\
    \\ENQangle\CAN\SOH \SOH(\STXR\ENQangle\DC2\DC4\n\
    \\ENQpower\CAN\STX \SOH(\STXR\ENQpower\DC2!\n\
    \\EOTspin\CAN\ETX \SOH(\v2\r.pool.v1.Vec2R\EOTspin\DC2(\n\
    \\rcalled_pocket\CAN\EOT \SOH(\rH\NULR\fcalledPocket\136\SOH\SOHB\DLE\n\
    \\SO_called_pocket\"~\n\
    \\n\
    \ShotResult\DC2,\n\
    \\bsegments\CAN\SOH \ETX(\v2\DLE.pool.v1.SegmentR\bsegments\DC2&\n\
    \\ACKevents\CAN\STX \ETX(\v2\SO.pool.v1.EventR\ACKevents\DC2\SUB\n\
    \\bduration\CAN\ETX \SOH(\STXR\bduration\"\233\ETX\n\
    \\tMatchView\DC2\EM\n\
    \\bmatch_id\CAN\SOH \SOH(\tR\amatchId\DC2\SUB\n\
    \\bopponent\CAN\STX \SOH(\tR\bopponent\DC2)\n\
    \\ENQphase\CAN\ETX \SOH(\SO2\DC3.pool.v1.MatchPhaseR\ENQphase\DC2\DC2\n\
    \\EOTturn\CAN\EOT \SOH(\tR\EOTturn\DC2-\n\
    \\bmy_group\CAN\ENQ \SOH(\SO2\DC2.pool.v1.BallGroupR\amyGroup\DC2 \n\
    \\fball_in_hand\CAN\ACK \SOH(\bR\n\
    \ballInHand\DC2,\n\
    \\DC2behind_head_string\CAN\a \SOH(\bR\DLEbehindHeadString\DC2)\n\
    \\ENQtable\CAN\b \SOH(\v2\DC3.pool.v1.TableStateR\ENQtable\DC2\SYN\n\
    \\ACKwinner\CAN\t \SOH(\tR\ACKwinner\DC2\ESC\n\
    \\track_seed\CAN\n\
    \ \SOH(\EOTR\brackSeed\DC2\"\n\
    \\rcreated_at_ms\CAN\v \SOH(\ETXR\vcreatedAtMs\DC2\"\n\
    \\rupdated_at_ms\CAN\f \SOH(\ETXR\vupdatedAtMs\DC2\GS\n\
    \\n\
    \shot_count\CAN\r \SOH(\rR\tshotCount\DC2 \n\
    \\vdismissable\CAN\SO \SOH(\bR\vdismissable*V\n\
    \\tBallGroup\DC2\SUB\n\
    \\SYNBALL_GROUP_UNSPECIFIED\DLE\NUL\DC2\NAK\n\
    \\DC1BALL_GROUP_SOLIDS\DLE\SOH\DC2\SYN\n\
    \\DC2BALL_GROUP_STRIPES\DLE\STX*\178\SOH\n\
    \\vMotionState\DC2\FS\n\
    \\CANMOTION_STATE_UNSPECIFIED\DLE\NUL\DC2\ESC\n\
    \\ETBMOTION_STATE_STATIONARY\DLE\SOH\DC2\CAN\n\
    \\DC4MOTION_STATE_SLIDING\DLE\STX\DC2\CAN\n\
    \\DC4MOTION_STATE_ROLLING\DLE\ETX\DC2\EM\n\
    \\NAKMOTION_STATE_SPINNING\DLE\EOT\DC2\EM\n\
    \\NAKMOTION_STATE_POCKETED\DLE\ENQ*\190\SOH\n\
    \\tEventKind\DC2\SUB\n\
    \\SYNEVENT_KIND_UNSPECIFIED\DLE\NUL\DC2\CAN\n\
    \\DC4EVENT_KIND_BALL_BALL\DLE\SOH\DC2\ESC\n\
    \\ETBEVENT_KIND_BALL_CUSHION\DLE\STX\DC2\ETB\n\
    \\DC3EVENT_KIND_POCKETED\DLE\ETX\DC2\SYN\n\
    \\DC2EVENT_KIND_SCRATCH\DLE\EOT\DC2\CAN\n\
    \\DC4EVENT_KIND_OFF_TABLE\DLE\ENQ\DC2\DC3\n\
    \\SIEVENT_KIND_REST\DLE\ACK*\165\SOH\n\
    \\n\
    \MatchPhase\DC2\ESC\n\
    \\ETBMATCH_PHASE_UNSPECIFIED\DLE\NUL\DC2\NAK\n\
    \\DC1MATCH_PHASE_BREAK\DLE\SOH\DC2\DC4\n\
    \\DLEMATCH_PHASE_OPEN\DLE\STX\DC2\CAN\n\
    \\DC4MATCH_PHASE_ASSIGNED\DLE\ETX\DC2\CAN\n\
    \\DC4MATCH_PHASE_FINISHED\DLE\EOT\DC2\EM\n\
    \\NAKMATCH_PHASE_DISMISSED\DLE\ENQJ\236/\n\
    \\a\DC2\ENQ\NUL\NUL\150\SOH\SOH\n\
    \\b\n\
    \\SOH\f\DC2\ETX\NUL\NUL\DC2\n\
    \\b\n\
    \\SOH\STX\DC2\ETX\STX\NUL\DLE\n\
    \\230\SOH\n\
    \\STX\EOT\NUL\DC2\EOT\b\NUL\v\SOH2\217\SOH All spatial quantities are SI: metres, seconds, radians. float32 over a\n\
    \ 2.54 m table resolves to ~0.15 micrometres, far below anything renderable;\n\
    \ the simulator itself works in double and narrows only at the wire.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\EOT\NUL\SOH\DC2\ETX\b\b\f\n\
    \\v\n\
    \\EOT\EOT\NUL\STX\NUL\DC2\ETX\t\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\NUL\ENQ\DC2\ETX\t\STX\a\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\NUL\SOH\DC2\ETX\t\b\t\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\NUL\ETX\DC2\ETX\t\f\r\n\
    \\v\n\
    \\EOT\EOT\NUL\STX\SOH\DC2\ETX\n\
    \\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\SOH\ENQ\DC2\ETX\n\
    \\STX\a\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\SOH\SOH\DC2\ETX\n\
    \\b\t\n\
    \\f\n\
    \\ENQ\EOT\NUL\STX\SOH\ETX\DC2\ETX\n\
    \\f\r\n\
    \\n\
    \\n\
    \\STX\EOT\SOH\DC2\EOT\r\NUL\DC1\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\SOH\SOH\DC2\ETX\r\b\f\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\NUL\DC2\ETX\SO\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\ENQ\DC2\ETX\SO\STX\a\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\SOH\DC2\ETX\SO\b\t\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\NUL\ETX\DC2\ETX\SO\f\r\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\SOH\DC2\ETX\SI\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\ENQ\DC2\ETX\SI\STX\a\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\SOH\DC2\ETX\SI\b\t\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\SOH\ETX\DC2\ETX\SI\f\r\n\
    \\v\n\
    \\EOT\EOT\SOH\STX\STX\DC2\ETX\DLE\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\STX\ENQ\DC2\ETX\DLE\STX\a\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\STX\SOH\DC2\ETX\DLE\b\t\n\
    \\f\n\
    \\ENQ\EOT\SOH\STX\STX\ETX\DC2\ETX\DLE\f\r\n\
    \|\n\
    \\STX\ENQ\NUL\DC2\EOT\SYN\NUL\SUB\SOH2p Ball 0 is the cue ball; 1-15 are the object balls, 8 being the eight.\n\
    \ Balls 1-7 are solids, 9-15 are stripes.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\ENQ\NUL\SOH\DC2\ETX\SYN\ENQ\SO\n\
    \\v\n\
    \\EOT\ENQ\NUL\STX\NUL\DC2\ETX\ETB\STX\GS\n\
    \\f\n\
    \\ENQ\ENQ\NUL\STX\NUL\SOH\DC2\ETX\ETB\STX\CAN\n\
    \\f\n\
    \\ENQ\ENQ\NUL\STX\NUL\STX\DC2\ETX\ETB\ESC\FS\n\
    \\v\n\
    \\EOT\ENQ\NUL\STX\SOH\DC2\ETX\CAN\STX\CAN\n\
    \\f\n\
    \\ENQ\ENQ\NUL\STX\SOH\SOH\DC2\ETX\CAN\STX\DC3\n\
    \\f\n\
    \\ENQ\ENQ\NUL\STX\SOH\STX\DC2\ETX\CAN\SYN\ETB\n\
    \\v\n\
    \\EOT\ENQ\NUL\STX\STX\DC2\ETX\EM\STX\EM\n\
    \\f\n\
    \\ENQ\ENQ\NUL\STX\STX\SOH\DC2\ETX\EM\STX\DC4\n\
    \\f\n\
    \\ENQ\ENQ\NUL\STX\STX\STX\DC2\ETX\EM\ETB\CAN\n\
    \\194\SOH\n\
    \\STX\ENQ\SOH\DC2\EOT\US\NUL&\SOH\SUB\181\SOH The motion regime a ball is in for the duration of a segment. Each regime\n\
    \ has a closed-form solution, which is what lets a shot travel as segments\n\
    \ rather than as sampled frames.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\ENQ\SOH\SOH\DC2\ETX\US\ENQ\DLE\n\
    \\v\n\
    \\EOT\ENQ\SOH\STX\NUL\DC2\ETX \STX\US\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\NUL\SOH\DC2\ETX \STX\SUB\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\NUL\STX\DC2\ETX \GS\RS\n\
    \\v\n\
    \\EOT\ENQ\SOH\STX\SOH\DC2\ETX!\STX\RS\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\SOH\SOH\DC2\ETX!\STX\EM\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\SOH\STX\DC2\ETX!\FS\GS\n\
    \\v\n\
    \\EOT\ENQ\SOH\STX\STX\DC2\ETX\"\STX\ESC\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\STX\SOH\DC2\ETX\"\STX\SYN\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\STX\STX\DC2\ETX\"\EM\SUB\n\
    \\v\n\
    \\EOT\ENQ\SOH\STX\ETX\DC2\ETX#\STX\ESC\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\ETX\SOH\DC2\ETX#\STX\SYN\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\ETX\STX\DC2\ETX#\EM\SUB\n\
    \\v\n\
    \\EOT\ENQ\SOH\STX\EOT\DC2\ETX$\STX\FS\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\EOT\SOH\DC2\ETX$\STX\ETB\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\EOT\STX\DC2\ETX$\SUB\ESC\n\
    \\v\n\
    \\EOT\ENQ\SOH\STX\ENQ\DC2\ETX%\STX\FS\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\ENQ\SOH\DC2\ETX%\STX\ETB\n\
    \\f\n\
    \\ENQ\ENQ\SOH\STX\ENQ\STX\DC2\ETX%\SUB\ESC\n\
    \\146\STX\n\
    \\STX\EOT\STX\DC2\EOT/\NUL9\SOH\SUB\133\STX One ball's motion over [t_start, t_end), during which acceleration and\n\
    \ angular acceleration are constant:\n\
    \\n\
    \   p(t) = p0 + v0*dt + a*dt*dt/2\n\
    \   w(t) = w0 + alpha*dt              (dt = t - t_start)\n\
    \\n\
    \ The client evaluates these directly. It performs no physics.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\EOT\STX\SOH\DC2\ETX/\b\SI\n\
    \\v\n\
    \\EOT\EOT\STX\STX\NUL\DC2\ETX0\STX\DC2\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\ENQ\DC2\ETX0\STX\b\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\SOH\DC2\ETX0\t\r\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\NUL\ETX\DC2\ETX0\DLE\DC1\n\
    \\v\n\
    \\EOT\EOT\STX\STX\SOH\DC2\ETX1\STX\DC4\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\SOH\ENQ\DC2\ETX1\STX\a\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\SOH\SOH\DC2\ETX1\b\SI\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\SOH\ETX\DC2\ETX1\DC2\DC3\n\
    \\v\n\
    \\EOT\EOT\STX\STX\STX\DC2\ETX2\STX\DC2\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\STX\ENQ\DC2\ETX2\STX\a\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\STX\SOH\DC2\ETX2\b\r\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\STX\ETX\DC2\ETX2\DLE\DC1\n\
    \\v\n\
    \\EOT\EOT\STX\STX\ETX\DC2\ETX3\STX\CAN\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ETX\ACK\DC2\ETX3\STX\r\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ETX\SOH\DC2\ETX3\SO\DC3\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ETX\ETX\DC2\ETX3\SYN\ETB\n\
    \\v\n\
    \\EOT\EOT\STX\STX\EOT\DC2\ETX4\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\EOT\ACK\DC2\ETX4\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\EOT\SOH\DC2\ETX4\a\t\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\EOT\ETX\DC2\ETX4\f\r\n\
    \\v\n\
    \\EOT\EOT\STX\STX\ENQ\DC2\ETX5\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ENQ\ACK\DC2\ETX5\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ENQ\SOH\DC2\ETX5\a\t\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ENQ\ETX\DC2\ETX5\f\r\n\
    \\v\n\
    \\EOT\EOT\STX\STX\ACK\DC2\ETX6\STX\r\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ACK\ACK\DC2\ETX6\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ACK\SOH\DC2\ETX6\a\b\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\ACK\ETX\DC2\ETX6\v\f\n\
    \\v\n\
    \\EOT\EOT\STX\STX\a\DC2\ETX7\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\a\ACK\DC2\ETX7\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\a\SOH\DC2\ETX7\a\t\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\a\ETX\DC2\ETX7\f\r\n\
    \\v\n\
    \\EOT\EOT\STX\STX\b\DC2\ETX8\STX\DC1\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\b\ACK\DC2\ETX8\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\b\SOH\DC2\ETX8\a\f\n\
    \\f\n\
    \\ENQ\EOT\STX\STX\b\ETX\DC2\ETX8\SI\DLE\n\
    \\n\
    \\n\
    \\STX\ENQ\STX\DC2\EOT;\NULC\SOH\n\
    \\n\
    \\n\
    \\ETX\ENQ\STX\SOH\DC2\ETX;\ENQ\SO\n\
    \\v\n\
    \\EOT\ENQ\STX\STX\NUL\DC2\ETX<\STX\GS\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\NUL\SOH\DC2\ETX<\STX\CAN\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\NUL\STX\DC2\ETX<\ESC\FS\n\
    \\v\n\
    \\EOT\ENQ\STX\STX\SOH\DC2\ETX=\STX\ESC\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\SOH\SOH\DC2\ETX=\STX\SYN\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\SOH\STX\DC2\ETX=\EM\SUB\n\
    \\v\n\
    \\EOT\ENQ\STX\STX\STX\DC2\ETX>\STX\RS\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\STX\SOH\DC2\ETX>\STX\EM\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\STX\STX\DC2\ETX>\FS\GS\n\
    \\v\n\
    \\EOT\ENQ\STX\STX\ETX\DC2\ETX?\STX\SUB\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\ETX\SOH\DC2\ETX?\STX\NAK\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\ETX\STX\DC2\ETX?\CAN\EM\n\
    \\v\n\
    \\EOT\ENQ\STX\STX\EOT\DC2\ETX@\STX\EM\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\EOT\SOH\DC2\ETX@\STX\DC4\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\EOT\STX\DC2\ETX@\ETB\CAN\n\
    \\v\n\
    \\EOT\ENQ\STX\STX\ENQ\DC2\ETXA\STX\ESC\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\ENQ\SOH\DC2\ETXA\STX\SYN\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\ENQ\STX\DC2\ETXA\EM\SUB\n\
    \\v\n\
    \\EOT\ENQ\STX\STX\ACK\DC2\ETXB\STX\SYN\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\ACK\SOH\DC2\ETXB\STX\DC1\n\
    \\f\n\
    \\ENQ\ENQ\STX\STX\ACK\STX\DC2\ETXB\DC4\NAK\n\
    \\183\SOH\n\
    \\STX\EOT\ETX\DC2\EOTH\NULQ\SOH\SUB\170\SOH Semantic events, in time order. These drive procedural audio on the client\n\
    \ and are the sole basis for the rules verdict \226\128\148 nothing is re-derived from\n\
    \ the trajectory.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\EOT\ETX\SOH\DC2\ETXH\b\r\n\
    \\v\n\
    \\EOT\EOT\ETX\STX\NUL\DC2\ETXI\STX\SO\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\ENQ\DC2\ETXI\STX\a\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\SOH\DC2\ETXI\b\t\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\NUL\ETX\DC2\ETXI\f\r\n\
    \\v\n\
    \\EOT\EOT\ETX\STX\SOH\DC2\ETXJ\STX\NAK\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\SOH\ACK\DC2\ETXJ\STX\v\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\SOH\SOH\DC2\ETXJ\f\DLE\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\SOH\ETX\DC2\ETXJ\DC3\DC4\n\
    \\v\n\
    \\EOT\EOT\ETX\STX\STX\DC2\ETXK\STX\FS\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\STX\EOT\DC2\ETXK\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\STX\ENQ\DC2\ETXK\v\DC1\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\STX\SOH\DC2\ETXK\DC2\ETB\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\STX\ETX\DC2\ETXK\SUB\ESC\n\
    \V\n\
    \\EOT\EOT\ETX\STX\ETX\DC2\ETXM\STX\DC3\SUBI Kinetic energy lost in the collision, in joules. Drives synthesis gain.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\ETX\ENQ\DC2\ETXM\STX\a\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\ETX\SOH\DC2\ETXM\b\SO\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\ETX\ETX\DC2\ETXM\DC1\DC2\n\
    \\157\SOH\n\
    \\EOT\EOT\ETX\STX\EOT\DC2\ETXP\STX\GS\SUB\143\SOH Set only for EVENT_KIND_POCKETED and EVENT_KIND_SCRATCH. Pockets are\n\
    \ numbered 0-5: 0,2 bottom/top left, 1,3 bottom/top right, 4,5 the sides.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\EOT\EOT\DC2\ETXP\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\EOT\ENQ\DC2\ETXP\v\DC1\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\EOT\SOH\DC2\ETXP\DC2\CAN\n\
    \\f\n\
    \\ENQ\EOT\ETX\STX\EOT\ETX\DC2\ETXP\ESC\FS\n\
    \\n\
    \\n\
    \\STX\EOT\EOT\DC2\EOTS\NULW\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\EOT\SOH\DC2\ETXS\b\DC1\n\
    \\v\n\
    \\EOT\EOT\EOT\STX\NUL\DC2\ETXT\STX\DC2\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\NUL\ENQ\DC2\ETXT\STX\b\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\NUL\SOH\DC2\ETXT\t\r\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\NUL\ETX\DC2\ETXT\DLE\DC1\n\
    \\v\n\
    \\EOT\EOT\EOT\STX\SOH\DC2\ETXU\STX\SI\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\SOH\ACK\DC2\ETXU\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\SOH\SOH\DC2\ETXU\a\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\SOH\ETX\DC2\ETXU\r\SO\n\
    \\v\n\
    \\EOT\EOT\EOT\STX\STX\DC2\ETXV\STX\DC4\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\STX\ENQ\DC2\ETXV\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\STX\SOH\DC2\ETXV\a\SI\n\
    \\f\n\
    \\ENQ\EOT\EOT\STX\STX\ETX\DC2\ETXV\DC2\DC3\n\
    \\n\
    \\n\
    \\STX\EOT\ENQ\DC2\EOTY\NUL[\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\ENQ\SOH\DC2\ETXY\b\DC2\n\
    \\v\n\
    \\EOT\EOT\ENQ\STX\NUL\DC2\ETXZ\STX\US\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\EOT\DC2\ETXZ\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\ACK\DC2\ETXZ\v\DC4\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\SOH\DC2\ETXZ\NAK\SUB\n\
    \\f\n\
    \\ENQ\EOT\ENQ\STX\NUL\ETX\DC2\ETXZ\GS\RS\n\
    \\156\SOH\n\
    \\STX\EOT\ACK\DC2\EOT_\NULj\SOH\SUB\143\SOH A shot as the player specifies it. This, plus the rack seed, is the entire\n\
    \ stored record of a shot: everything else is reproducible from it.\n\
    \\n\
    \\n\
    \\n\
    \\ETX\EOT\ACK\SOH\DC2\ETX_\b\f\n\
    \2\n\
    \\EOT\EOT\ACK\STX\NUL\DC2\ETXa\STX\DC2\SUB% Radians, measured from the +x axis.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\NUL\ENQ\DC2\ETXa\STX\a\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\NUL\SOH\DC2\ETXa\b\r\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\NUL\ETX\DC2\ETXa\DLE\DC1\n\
    \L\n\
    \\EOT\EOT\ACK\STX\SOH\DC2\ETXc\STX\DC2\SUB? Normalised 0..1, scaled to the maximum cue speed server-side.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\SOH\ENQ\DC2\ETXc\STX\a\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\SOH\SOH\DC2\ETXc\b\r\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\SOH\ETX\DC2\ETXc\DLE\DC1\n\
    \\213\SOH\n\
    \\EOT\EOT\ACK\STX\STX\DC2\ETXg\STX\DLE\SUB\199\SOH Contact point on the cue ball's face, normalised to the ball radius.\n\
    \ (0,0) is centre; y > 0 is follow, y < 0 is draw, x is side spin.\n\
    \ Magnitude is clamped server-side to keep the tip on the ball.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\STX\ACK\DC2\ETXg\STX\ACK\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\STX\SOH\DC2\ETXg\a\v\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\STX\ETX\DC2\ETXg\SO\SI\n\
    \S\n\
    \\EOT\EOT\ACK\STX\ETX\DC2\ETXi\STX$\SUBF Required only when the eight is the legal target; ignored otherwise.\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\ETX\EOT\DC2\ETXi\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\ETX\ENQ\DC2\ETXi\v\DC1\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\ETX\SOH\DC2\ETXi\DC2\US\n\
    \\f\n\
    \\ENQ\EOT\ACK\STX\ETX\ETX\DC2\ETXi\"#\n\
    \\n\
    \\n\
    \\STX\EOT\a\DC2\EOTl\NULp\SOH\n\
    \\n\
    \\n\
    \\ETX\EOT\a\SOH\DC2\ETXl\b\DC2\n\
    \\v\n\
    \\EOT\EOT\a\STX\NUL\DC2\ETXm\STX \n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\EOT\DC2\ETXm\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\ACK\DC2\ETXm\v\DC2\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\SOH\DC2\ETXm\DC3\ESC\n\
    \\f\n\
    \\ENQ\EOT\a\STX\NUL\ETX\DC2\ETXm\RS\US\n\
    \\v\n\
    \\EOT\EOT\a\STX\SOH\DC2\ETXn\STX\FS\n\
    \\f\n\
    \\ENQ\EOT\a\STX\SOH\EOT\DC2\ETXn\STX\n\
    \\n\
    \\f\n\
    \\ENQ\EOT\a\STX\SOH\ACK\DC2\ETXn\v\DLE\n\
    \\f\n\
    \\ENQ\EOT\a\STX\SOH\SOH\DC2\ETXn\DC1\ETB\n\
    \\f\n\
    \\ENQ\EOT\a\STX\SOH\ETX\DC2\ETXn\SUB\ESC\n\
    \\v\n\
    \\EOT\EOT\a\STX\STX\DC2\ETXo\STX\NAK\n\
    \\f\n\
    \\ENQ\EOT\a\STX\STX\ENQ\DC2\ETXo\STX\a\n\
    \\f\n\
    \\ENQ\EOT\a\STX\STX\SOH\DC2\ETXo\b\DLE\n\
    \\f\n\
    \\ENQ\EOT\a\STX\STX\ETX\DC2\ETXo\DC3\DC4\n\
    \\n\
    \\n\
    \\STX\ENQ\ETX\DC2\EOTr\NUL|\SOH\n\
    \\n\
    \\n\
    \\ETX\ENQ\ETX\SOH\DC2\ETXr\ENQ\SI\n\
    \\v\n\
    \\EOT\ENQ\ETX\STX\NUL\DC2\ETXs\STX\RS\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\NUL\SOH\DC2\ETXs\STX\EM\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\NUL\STX\DC2\ETXs\FS\GS\n\
    \N\n\
    \\EOT\ENQ\ETX\STX\SOH\DC2\ETXu\STX\CAN\SUBA Cue ball in hand behind the head string; nobody has broken yet.\n\
    \\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\SOH\SOH\DC2\ETXu\STX\DC3\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\SOH\STX\DC2\ETXu\SYN\ETB\n\
    \1\n\
    \\EOT\ENQ\ETX\STX\STX\DC2\ETXw\STX\ETB\SUB$ Broken, but no group assigned yet.\n\
    \\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\STX\SOH\DC2\ETXw\STX\DC2\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\STX\STX\DC2\ETXw\NAK\SYN\n\
    \\US\n\
    \\EOT\ENQ\ETX\STX\ETX\DC2\ETXy\STX\ESC\SUB\DC2 Groups assigned.\n\
    \\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\ETX\SOH\DC2\ETXy\STX\SYN\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\ETX\STX\DC2\ETXy\EM\SUB\n\
    \\v\n\
    \\EOT\ENQ\ETX\STX\EOT\DC2\ETXz\STX\ESC\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\EOT\SOH\DC2\ETXz\STX\SYN\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\EOT\STX\DC2\ETXz\EM\SUB\n\
    \\v\n\
    \\EOT\ENQ\ETX\STX\ENQ\DC2\ETX{\STX\FS\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\ENQ\SOH\DC2\ETX{\STX\ETB\n\
    \\f\n\
    \\ENQ\ENQ\ETX\STX\ENQ\STX\DC2\ETX{\SUB\ESC\n\
    \\157\SOH\n\
    \\STX\EOT\b\DC2\ACK\128\SOH\NUL\150\SOH\SOH\SUB\142\SOH Everything a client needs to render a match. Sent whole on every change:\n\
    \ the payload is small and it removes an entire class of desync bug.\n\
    \\n\
    \\v\n\
    \\ETX\EOT\b\SOH\DC2\EOT\128\SOH\b\DC1\n\
    \\f\n\
    \\EOT\EOT\b\STX\NUL\DC2\EOT\129\SOH\STX\SYN\n\
    \\r\n\
    \\ENQ\EOT\b\STX\NUL\ENQ\DC2\EOT\129\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\b\STX\NUL\SOH\DC2\EOT\129\SOH\t\DC1\n\
    \\r\n\
    \\ENQ\EOT\b\STX\NUL\ETX\DC2\EOT\129\SOH\DC4\NAK\n\
    \9\n\
    \\EOT\EOT\b\STX\SOH\DC2\EOT\131\SOH\STX\SYN\SUB+ The opponent's public id, as three words.\n\
    \\n\
    \\r\n\
    \\ENQ\EOT\b\STX\SOH\ENQ\DC2\EOT\131\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\b\STX\SOH\SOH\DC2\EOT\131\SOH\t\DC1\n\
    \\r\n\
    \\ENQ\EOT\b\STX\SOH\ETX\DC2\EOT\131\SOH\DC4\NAK\n\
    \\f\n\
    \\EOT\EOT\b\STX\STX\DC2\EOT\132\SOH\STX\ETB\n\
    \\r\n\
    \\ENQ\EOT\b\STX\STX\ACK\DC2\EOT\132\SOH\STX\f\n\
    \\r\n\
    \\ENQ\EOT\b\STX\STX\SOH\DC2\EOT\132\SOH\r\DC2\n\
    \\r\n\
    \\ENQ\EOT\b\STX\STX\ETX\DC2\EOT\132\SOH\NAK\SYN\n\
    \1\n\
    \\EOT\EOT\b\STX\ETX\DC2\EOT\134\SOH\STX\DC2\SUB# Public id of the player to shoot.\n\
    \\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ETX\ENQ\DC2\EOT\134\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ETX\SOH\DC2\EOT\134\SOH\t\r\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ETX\ETX\DC2\EOT\134\SOH\DLE\DC1\n\
    \4\n\
    \\EOT\EOT\b\STX\EOT\DC2\EOT\136\SOH\STX\EM\SUB& Unspecified while the table is open.\n\
    \\n\
    \\r\n\
    \\ENQ\EOT\b\STX\EOT\ACK\DC2\EOT\136\SOH\STX\v\n\
    \\r\n\
    \\ENQ\EOT\b\STX\EOT\SOH\DC2\EOT\136\SOH\f\DC4\n\
    \\r\n\
    \\ENQ\EOT\b\STX\EOT\ETX\DC2\EOT\136\SOH\ETB\CAN\n\
    \\f\n\
    \\EOT\EOT\b\STX\ENQ\DC2\EOT\137\SOH\STX\CAN\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ENQ\ENQ\DC2\EOT\137\SOH\STX\ACK\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ENQ\SOH\DC2\EOT\137\SOH\a\DC3\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ENQ\ETX\DC2\EOT\137\SOH\SYN\ETB\n\
    \W\n\
    \\EOT\EOT\b\STX\ACK\DC2\EOT\139\SOH\STX\RS\SUBI Restricts placement to behind the head string. True only for the break.\n\
    \\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ACK\ENQ\DC2\EOT\139\SOH\STX\ACK\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ACK\SOH\DC2\EOT\139\SOH\a\EM\n\
    \\r\n\
    \\ENQ\EOT\b\STX\ACK\ETX\DC2\EOT\139\SOH\FS\GS\n\
    \\f\n\
    \\EOT\EOT\b\STX\a\DC2\EOT\140\SOH\STX\ETB\n\
    \\r\n\
    \\ENQ\EOT\b\STX\a\ACK\DC2\EOT\140\SOH\STX\f\n\
    \\r\n\
    \\ENQ\EOT\b\STX\a\SOH\DC2\EOT\140\SOH\r\DC2\n\
    \\r\n\
    \\ENQ\EOT\b\STX\a\ETX\DC2\EOT\140\SOH\NAK\SYN\n\
    \>\n\
    \\EOT\EOT\b\STX\b\DC2\EOT\142\SOH\STX\DC4\SUB0 Public id of the winner; empty until finished.\n\
    \\n\
    \\r\n\
    \\ENQ\EOT\b\STX\b\ENQ\DC2\EOT\142\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\b\STX\b\SOH\DC2\EOT\142\SOH\t\SI\n\
    \\r\n\
    \\ENQ\EOT\b\STX\b\ETX\DC2\EOT\142\SOH\DC2\DC3\n\
    \\f\n\
    \\EOT\EOT\b\STX\t\DC2\EOT\143\SOH\STX\CAN\n\
    \\r\n\
    \\ENQ\EOT\b\STX\t\ENQ\DC2\EOT\143\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\b\STX\t\SOH\DC2\EOT\143\SOH\t\DC2\n\
    \\r\n\
    \\ENQ\EOT\b\STX\t\ETX\DC2\EOT\143\SOH\NAK\ETB\n\
    \\f\n\
    \\EOT\EOT\b\STX\n\
    \\DC2\EOT\144\SOH\STX\ESC\n\
    \\r\n\
    \\ENQ\EOT\b\STX\n\
    \\ENQ\DC2\EOT\144\SOH\STX\a\n\
    \\r\n\
    \\ENQ\EOT\b\STX\n\
    \\SOH\DC2\EOT\144\SOH\b\NAK\n\
    \\r\n\
    \\ENQ\EOT\b\STX\n\
    \\ETX\DC2\EOT\144\SOH\CAN\SUB\n\
    \\f\n\
    \\EOT\EOT\b\STX\v\DC2\EOT\145\SOH\STX\ESC\n\
    \\r\n\
    \\ENQ\EOT\b\STX\v\ENQ\DC2\EOT\145\SOH\STX\a\n\
    \\r\n\
    \\ENQ\EOT\b\STX\v\SOH\DC2\EOT\145\SOH\b\NAK\n\
    \\r\n\
    \\ENQ\EOT\b\STX\v\ETX\DC2\EOT\145\SOH\CAN\SUB\n\
    \\f\n\
    \\EOT\EOT\b\STX\f\DC2\EOT\146\SOH\STX\EM\n\
    \\r\n\
    \\ENQ\EOT\b\STX\f\ENQ\DC2\EOT\146\SOH\STX\b\n\
    \\r\n\
    \\ENQ\EOT\b\STX\f\SOH\DC2\EOT\146\SOH\t\DC3\n\
    \\r\n\
    \\ENQ\EOT\b\STX\f\ETX\DC2\EOT\146\SOH\SYN\CAN\n\
    \i\n\
    \\EOT\EOT\b\STX\r\DC2\EOT\149\SOH\STX\CAN\SUB[ False once this player has taken a shot, after which dismissal is a\n\
    \ resignation instead.\n\
    \\n\
    \\r\n\
    \\ENQ\EOT\b\STX\r\ENQ\DC2\EOT\149\SOH\STX\ACK\n\
    \\r\n\
    \\ENQ\EOT\b\STX\r\SOH\DC2\EOT\149\SOH\a\DC2\n\
    \\r\n\
    \\ENQ\EOT\b\STX\r\ETX\DC2\EOT\149\SOH\NAK\ETBb\ACKproto3"