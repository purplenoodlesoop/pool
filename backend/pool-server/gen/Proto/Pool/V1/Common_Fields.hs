{- This file was auto-generated from pool/v1/common.proto by the proto-lens-protoc program. -}
{-# LANGUAGE ScopedTypeVariables, DataKinds, TypeFamilies, UndecidableInstances, GeneralizedNewtypeDeriving, MultiParamTypeClasses, FlexibleContexts, FlexibleInstances, PatternSynonyms, MagicHash, NoImplicitPrelude, DataKinds, BangPatterns, TypeApplications, OverloadedStrings, DerivingStrategies#-}
{-# OPTIONS_GHC -Wno-unused-imports#-}
{-# OPTIONS_GHC -Wno-duplicate-exports#-}
{-# OPTIONS_GHC -Wno-dodgy-exports#-}
module Proto.Pool.V1.Common_Fields where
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
a ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "a" a) =>
  Lens.Family2.LensLike' f s a
a = Data.ProtoLens.Field.field @"a"
alpha ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "alpha" a) =>
  Lens.Family2.LensLike' f s a
alpha = Data.ProtoLens.Field.field @"alpha"
angle ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "angle" a) =>
  Lens.Family2.LensLike' f s a
angle = Data.ProtoLens.Field.field @"angle"
ball ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "ball" a) =>
  Lens.Family2.LensLike' f s a
ball = Data.ProtoLens.Field.field @"ball"
ballInHand ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "ballInHand" a) =>
  Lens.Family2.LensLike' f s a
ballInHand = Data.ProtoLens.Field.field @"ballInHand"
balls ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "balls" a) =>
  Lens.Family2.LensLike' f s a
balls = Data.ProtoLens.Field.field @"balls"
behindHeadString ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "behindHeadString" a) =>
  Lens.Family2.LensLike' f s a
behindHeadString = Data.ProtoLens.Field.field @"behindHeadString"
calledPocket ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "calledPocket" a) =>
  Lens.Family2.LensLike' f s a
calledPocket = Data.ProtoLens.Field.field @"calledPocket"
createdAtMs ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "createdAtMs" a) =>
  Lens.Family2.LensLike' f s a
createdAtMs = Data.ProtoLens.Field.field @"createdAtMs"
dismissable ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "dismissable" a) =>
  Lens.Family2.LensLike' f s a
dismissable = Data.ProtoLens.Field.field @"dismissable"
duration ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "duration" a) =>
  Lens.Family2.LensLike' f s a
duration = Data.ProtoLens.Field.field @"duration"
energy ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "energy" a) =>
  Lens.Family2.LensLike' f s a
energy = Data.ProtoLens.Field.field @"energy"
events ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "events" a) =>
  Lens.Family2.LensLike' f s a
events = Data.ProtoLens.Field.field @"events"
kind ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "kind" a) =>
  Lens.Family2.LensLike' f s a
kind = Data.ProtoLens.Field.field @"kind"
matchId ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "matchId" a) =>
  Lens.Family2.LensLike' f s a
matchId = Data.ProtoLens.Field.field @"matchId"
maybe'a ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "maybe'a" a) =>
  Lens.Family2.LensLike' f s a
maybe'a = Data.ProtoLens.Field.field @"maybe'a"
maybe'alpha ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'alpha" a) =>
  Lens.Family2.LensLike' f s a
maybe'alpha = Data.ProtoLens.Field.field @"maybe'alpha"
maybe'calledPocket ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'calledPocket" a) =>
  Lens.Family2.LensLike' f s a
maybe'calledPocket
  = Data.ProtoLens.Field.field @"maybe'calledPocket"
maybe'p0 ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'p0" a) =>
  Lens.Family2.LensLike' f s a
maybe'p0 = Data.ProtoLens.Field.field @"maybe'p0"
maybe'pocket ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'pocket" a) =>
  Lens.Family2.LensLike' f s a
maybe'pocket = Data.ProtoLens.Field.field @"maybe'pocket"
maybe'pos ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'pos" a) =>
  Lens.Family2.LensLike' f s a
maybe'pos = Data.ProtoLens.Field.field @"maybe'pos"
maybe'spin ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'spin" a) =>
  Lens.Family2.LensLike' f s a
maybe'spin = Data.ProtoLens.Field.field @"maybe'spin"
maybe'table ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'table" a) =>
  Lens.Family2.LensLike' f s a
maybe'table = Data.ProtoLens.Field.field @"maybe'table"
maybe'v0 ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'v0" a) =>
  Lens.Family2.LensLike' f s a
maybe'v0 = Data.ProtoLens.Field.field @"maybe'v0"
maybe'w0 ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'w0" a) =>
  Lens.Family2.LensLike' f s a
maybe'w0 = Data.ProtoLens.Field.field @"maybe'w0"
myGroup ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "myGroup" a) =>
  Lens.Family2.LensLike' f s a
myGroup = Data.ProtoLens.Field.field @"myGroup"
opponent ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "opponent" a) =>
  Lens.Family2.LensLike' f s a
opponent = Data.ProtoLens.Field.field @"opponent"
p0 ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "p0" a) =>
  Lens.Family2.LensLike' f s a
p0 = Data.ProtoLens.Field.field @"p0"
phase ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "phase" a) =>
  Lens.Family2.LensLike' f s a
phase = Data.ProtoLens.Field.field @"phase"
pocket ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "pocket" a) =>
  Lens.Family2.LensLike' f s a
pocket = Data.ProtoLens.Field.field @"pocket"
pocketed ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "pocketed" a) =>
  Lens.Family2.LensLike' f s a
pocketed = Data.ProtoLens.Field.field @"pocketed"
pos ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "pos" a) =>
  Lens.Family2.LensLike' f s a
pos = Data.ProtoLens.Field.field @"pos"
power ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "power" a) =>
  Lens.Family2.LensLike' f s a
power = Data.ProtoLens.Field.field @"power"
rackSeed ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "rackSeed" a) =>
  Lens.Family2.LensLike' f s a
rackSeed = Data.ProtoLens.Field.field @"rackSeed"
segments ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "segments" a) =>
  Lens.Family2.LensLike' f s a
segments = Data.ProtoLens.Field.field @"segments"
shotCount ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "shotCount" a) =>
  Lens.Family2.LensLike' f s a
shotCount = Data.ProtoLens.Field.field @"shotCount"
spin ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "spin" a) =>
  Lens.Family2.LensLike' f s a
spin = Data.ProtoLens.Field.field @"spin"
state ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "state" a) =>
  Lens.Family2.LensLike' f s a
state = Data.ProtoLens.Field.field @"state"
t ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "t" a) =>
  Lens.Family2.LensLike' f s a
t = Data.ProtoLens.Field.field @"t"
tEnd ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "tEnd" a) =>
  Lens.Family2.LensLike' f s a
tEnd = Data.ProtoLens.Field.field @"tEnd"
tStart ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "tStart" a) =>
  Lens.Family2.LensLike' f s a
tStart = Data.ProtoLens.Field.field @"tStart"
table ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "table" a) =>
  Lens.Family2.LensLike' f s a
table = Data.ProtoLens.Field.field @"table"
turn ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "turn" a) =>
  Lens.Family2.LensLike' f s a
turn = Data.ProtoLens.Field.field @"turn"
updatedAtMs ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "updatedAtMs" a) =>
  Lens.Family2.LensLike' f s a
updatedAtMs = Data.ProtoLens.Field.field @"updatedAtMs"
v0 ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "v0" a) =>
  Lens.Family2.LensLike' f s a
v0 = Data.ProtoLens.Field.field @"v0"
vec'balls ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "vec'balls" a) =>
  Lens.Family2.LensLike' f s a
vec'balls = Data.ProtoLens.Field.field @"vec'balls"
vec'events ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "vec'events" a) =>
  Lens.Family2.LensLike' f s a
vec'events = Data.ProtoLens.Field.field @"vec'events"
vec'segments ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "vec'segments" a) =>
  Lens.Family2.LensLike' f s a
vec'segments = Data.ProtoLens.Field.field @"vec'segments"
w0 ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "w0" a) =>
  Lens.Family2.LensLike' f s a
w0 = Data.ProtoLens.Field.field @"w0"
winner ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "winner" a) =>
  Lens.Family2.LensLike' f s a
winner = Data.ProtoLens.Field.field @"winner"
x ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "x" a) =>
  Lens.Family2.LensLike' f s a
x = Data.ProtoLens.Field.field @"x"
y ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "y" a) =>
  Lens.Family2.LensLike' f s a
y = Data.ProtoLens.Field.field @"y"
z ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "z" a) =>
  Lens.Family2.LensLike' f s a
z = Data.ProtoLens.Field.field @"z"