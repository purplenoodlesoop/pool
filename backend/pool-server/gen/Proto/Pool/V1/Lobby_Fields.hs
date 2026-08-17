{- This file was auto-generated from pool/v1/lobby.proto by the proto-lens-protoc program. -}
{-# LANGUAGE ScopedTypeVariables, DataKinds, TypeFamilies, UndecidableInstances, GeneralizedNewtypeDeriving, MultiParamTypeClasses, FlexibleContexts, FlexibleInstances, PatternSynonyms, MagicHash, NoImplicitPrelude, DataKinds, BangPatterns, TypeApplications, OverloadedStrings, DerivingStrategies#-}
{-# OPTIONS_GHC -Wno-unused-imports#-}
{-# OPTIONS_GHC -Wno-duplicate-exports#-}
{-# OPTIONS_GHC -Wno-dodgy-exports#-}
module Proto.Pool.V1.Lobby_Fields where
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
averagePower ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "averagePower" a) =>
  Lens.Family2.LensLike' f s a
averagePower = Data.ProtoLens.Field.field @"averagePower"
breakAndRuns ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "breakAndRuns" a) =>
  Lens.Family2.LensLike' f s a
breakAndRuns = Data.ProtoLens.Field.field @"breakAndRuns"
breaker ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "breaker" a) =>
  Lens.Family2.LensLike' f s a
breaker = Data.ProtoLens.Field.field @"breaker"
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
cueBallDistance ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "cueBallDistance" a) =>
  Lens.Family2.LensLike' f s a
cueBallDistance = Data.ProtoLens.Field.field @"cueBallDistance"
finalState ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "finalState" a) =>
  Lens.Family2.LensLike' f s a
finalState = Data.ProtoLens.Field.field @"finalState"
fouls ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "fouls" a) =>
  Lens.Family2.LensLike' f s a
fouls = Data.ProtoLens.Field.field @"fouls"
friend ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "friend" a) =>
  Lens.Family2.LensLike' f s a
friend = Data.ProtoLens.Field.field @"friend"
friends ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "friends" a) =>
  Lens.Family2.LensLike' f s a
friends = Data.ProtoLens.Field.field @"friends"
headToHead ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "headToHead" a) =>
  Lens.Family2.LensLike' f s a
headToHead = Data.ProtoLens.Field.field @"headToHead"
idempotencyKey ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "idempotencyKey" a) =>
  Lens.Family2.LensLike' f s a
idempotencyKey = Data.ProtoLens.Field.field @"idempotencyKey"
includeFinished ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "includeFinished" a) =>
  Lens.Family2.LensLike' f s a
includeFinished = Data.ProtoLens.Field.field @"includeFinished"
index ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "index" a) =>
  Lens.Family2.LensLike' f s a
index = Data.ProtoLens.Field.field @"index"
longestRun ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "longestRun" a) =>
  Lens.Family2.LensLike' f s a
longestRun = Data.ProtoLens.Field.field @"longestRun"
lost ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "lost" a) =>
  Lens.Family2.LensLike' f s a
lost = Data.ProtoLens.Field.field @"lost"
match ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "match" a) =>
  Lens.Family2.LensLike' f s a
match = Data.ProtoLens.Field.field @"match"
matchId ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "matchId" a) =>
  Lens.Family2.LensLike' f s a
matchId = Data.ProtoLens.Field.field @"matchId"
matches ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "matches" a) =>
  Lens.Family2.LensLike' f s a
matches = Data.ProtoLens.Field.field @"matches"
matchesAwaitingYou ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "matchesAwaitingYou" a) =>
  Lens.Family2.LensLike' f s a
matchesAwaitingYou
  = Data.ProtoLens.Field.field @"matchesAwaitingYou"
matchesLost ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "matchesLost" a) =>
  Lens.Family2.LensLike' f s a
matchesLost = Data.ProtoLens.Field.field @"matchesLost"
matchesPlayed ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "matchesPlayed" a) =>
  Lens.Family2.LensLike' f s a
matchesPlayed = Data.ProtoLens.Field.field @"matchesPlayed"
matchesWon ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "matchesWon" a) =>
  Lens.Family2.LensLike' f s a
matchesWon = Data.ProtoLens.Field.field @"matchesWon"
maybe'cueBall ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'cueBall" a) =>
  Lens.Family2.LensLike' f s a
maybe'cueBall = Data.ProtoLens.Field.field @"maybe'cueBall"
maybe'finalState ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'finalState" a) =>
  Lens.Family2.LensLike' f s a
maybe'finalState = Data.ProtoLens.Field.field @"maybe'finalState"
maybe'friend ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'friend" a) =>
  Lens.Family2.LensLike' f s a
maybe'friend = Data.ProtoLens.Field.field @"maybe'friend"
maybe'match ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'match" a) =>
  Lens.Family2.LensLike' f s a
maybe'match = Data.ProtoLens.Field.field @"maybe'match"
maybe'shot ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'shot" a) =>
  Lens.Family2.LensLike' f s a
maybe'shot = Data.ProtoLens.Field.field @"maybe'shot"
maybe'stats ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "maybe'stats" a) =>
  Lens.Family2.LensLike' f s a
maybe'stats = Data.ProtoLens.Field.field @"maybe'stats"
opponentPublicId ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "opponentPublicId" a) =>
  Lens.Family2.LensLike' f s a
opponentPublicId = Data.ProtoLens.Field.field @"opponentPublicId"
potPercentage ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "potPercentage" a) =>
  Lens.Family2.LensLike' f s a
potPercentage = Data.ProtoLens.Field.field @"potPercentage"
publicId ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "publicId" a) =>
  Lens.Family2.LensLike' f s a
publicId = Data.ProtoLens.Field.field @"publicId"
rackSeed ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "rackSeed" a) =>
  Lens.Family2.LensLike' f s a
rackSeed = Data.ProtoLens.Field.field @"rackSeed"
shot ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "shot" a) =>
  Lens.Family2.LensLike' f s a
shot = Data.ProtoLens.Field.field @"shot"
shots ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "shots" a) =>
  Lens.Family2.LensLike' f s a
shots = Data.ProtoLens.Field.field @"shots"
stats ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "stats" a) =>
  Lens.Family2.LensLike' f s a
stats = Data.ProtoLens.Field.field @"stats"
vec'friends ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "vec'friends" a) =>
  Lens.Family2.LensLike' f s a
vec'friends = Data.ProtoLens.Field.field @"vec'friends"
vec'headToHead ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "vec'headToHead" a) =>
  Lens.Family2.LensLike' f s a
vec'headToHead = Data.ProtoLens.Field.field @"vec'headToHead"
vec'matches ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "vec'matches" a) =>
  Lens.Family2.LensLike' f s a
vec'matches = Data.ProtoLens.Field.field @"vec'matches"
vec'shots ::
  forall f s a.
  (Prelude.Functor f,
   Data.ProtoLens.Field.HasField s "vec'shots" a) =>
  Lens.Family2.LensLike' f s a
vec'shots = Data.ProtoLens.Field.field @"vec'shots"
won ::
  forall f s a.
  (Prelude.Functor f, Data.ProtoLens.Field.HasField s "won" a) =>
  Lens.Family2.LensLike' f s a
won = Data.ProtoLens.Field.field @"won"