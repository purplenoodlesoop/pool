{- This file was auto-generated from pool/v1/play.proto by the proto-lens-protoc program. -}
{-# LANGUAGE ScopedTypeVariables, DataKinds, TypeFamilies, UndecidableInstances, GeneralizedNewtypeDeriving, MultiParamTypeClasses, FlexibleContexts, FlexibleInstances, PatternSynonyms, MagicHash, NoImplicitPrelude, DataKinds, BangPatterns, TypeApplications, OverloadedStrings, DerivingStrategies#-}
{-# OPTIONS_GHC -Wno-unused-imports#-}
{-# OPTIONS_GHC -Wno-duplicate-exports#-}
{-# OPTIONS_GHC -Wno-dodgy-exports#-}
module Proto.Pool.V1.Play_Fields where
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
after ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "after" a) =>
  Lens.Family2.LensLike' f s a
after = Data.ProtoLens.Field.field @"after"
angle ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "angle" a) =>
  Lens.Family2.LensLike' f s a
angle = Data.ProtoLens.Field.field @"angle"
by ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "by" a) =>
  Lens.Family2.LensLike' f s a
by = Data.ProtoLens.Field.field @"by"
cueBall ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "cueBall" a) =>
  Lens.Family2.LensLike' f s a
cueBall = Data.ProtoLens.Field.field @"cueBall"
idempotencyKey ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "idempotencyKey" a) =>
  Lens.Family2.LensLike' f s a
idempotencyKey = Data.ProtoLens.Field.field @"idempotencyKey"
matchId ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "matchId" a) =>
  Lens.Family2.LensLike' f s a
matchId = Data.ProtoLens.Field.field @"matchId"
matchUpdated ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "matchUpdated" a) =>
  Lens.Family2.LensLike' f s a
matchUpdated = Data.ProtoLens.Field.field @"matchUpdated"
maybe'after ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'after" a) =>
  Lens.Family2.LensLike' f s a
maybe'after = Data.ProtoLens.Field.field @"maybe'after"
maybe'cueBall ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'cueBall" a) =>
  Lens.Family2.LensLike' f s a
maybe'cueBall = Data.ProtoLens.Field.field @"maybe'cueBall"
maybe'event ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'event" a) =>
  Lens.Family2.LensLike' f s a
maybe'event = Data.ProtoLens.Field.field @"maybe'event"
maybe'matchUpdated ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'matchUpdated" a) =>
  Lens.Family2.LensLike' f s a
maybe'matchUpdated
  = Data.ProtoLens.Field.field @"maybe'matchUpdated"
maybe'pos ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'pos" a) =>
  Lens.Family2.LensLike' f s a
maybe'pos = Data.ProtoLens.Field.field @"maybe'pos"
maybe'presence ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'presence" a) =>
  Lens.Family2.LensLike' f s a
maybe'presence = Data.ProtoLens.Field.field @"maybe'presence"
maybe'ready ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'ready" a) =>
  Lens.Family2.LensLike' f s a
maybe'ready = Data.ProtoLens.Field.field @"maybe'ready"
maybe'result ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'result" a) =>
  Lens.Family2.LensLike' f s a
maybe'result = Data.ProtoLens.Field.field @"maybe'result"
maybe'shot ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'shot" a) =>
  Lens.Family2.LensLike' f s a
maybe'shot = Data.ProtoLens.Field.field @"maybe'shot"
maybe'shotPlayed ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'shotPlayed" a) =>
  Lens.Family2.LensLike' f s a
maybe'shotPlayed = Data.ProtoLens.Field.field @"maybe'shotPlayed"
maybe'spin ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'spin" a) =>
  Lens.Family2.LensLike' f s a
maybe'spin = Data.ProtoLens.Field.field @"maybe'spin"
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
presence ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "presence" a) =>
  Lens.Family2.LensLike' f s a
presence = Data.ProtoLens.Field.field @"presence"
ready ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "ready" a) =>
  Lens.Family2.LensLike' f s a
ready = Data.ProtoLens.Field.field @"ready"
result ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "result" a) =>
  Lens.Family2.LensLike' f s a
result = Data.ProtoLens.Field.field @"result"
shot ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "shot" a) =>
  Lens.Family2.LensLike' f s a
shot = Data.ProtoLens.Field.field @"shot"
shotPlayed ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "shotPlayed" a) =>
  Lens.Family2.LensLike' f s a
shotPlayed = Data.ProtoLens.Field.field @"shotPlayed"
spin ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "spin" a) =>
  Lens.Family2.LensLike' f s a
spin = Data.ProtoLens.Field.field @"spin"