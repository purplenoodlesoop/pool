-- | Minimal vector algebra. Deliberately hand-rolled rather than pulled from
-- @linear@: the simulator needs exactly these operations, and keeping them
-- here means the pure core depends on nothing but @base@ and so builds on
-- every platform, including the aarch64-darwin development machine that the
-- server package cannot target.
module Pool.Geometry
  ( V2 (..)
  , V3 (..)
  , zero2
  , zero3
  , add2
  , sub2
  , scale2
  , dot2
  , norm2
  , normSq2
  , normalize2
  , perp2
  , rotate2
  , add3
  , sub3
  , scale3
  , cross3
  , norm3
  , normSq3
  , horizontal
  , upright
  , nearZero
  , epsilon
  ) where

-- | A point or vector in the table plane. Metres, or metres per second.
--
-- Strict, as are the other types the event loop builds: these are small
-- numeric records allocated millions of times per shot, and leaving the
-- fields lazy wraps every coordinate in a thunk. Measured over a
-- four-thousand-shot sweep, strict fields on the handful of types in this
-- loop are worth about a fifth of the running time, an eighth of allocation
-- and a third of peak residency. Nothing else in the project is strict.
data V2 = V2
  { v2x :: !Double
  , v2y :: !Double
  }
  deriving stock (Eq, Show)

-- | Angular velocity and other genuinely three-dimensional quantities.
data V3 = V3
  { v3x :: !Double
  , v3y :: !Double
  , v3z :: !Double
  }
  deriving stock (Eq, Show)

-- | Threshold below which a quantity is treated as zero. Chosen well beneath
-- anything physically meaningful on a pool table (a micrometre, a micrometre
-- per second) but comfortably above @Double@ noise.
epsilon :: Double
epsilon = 1e-9

nearZero :: Double -> Bool
nearZero x = abs x < epsilon

zero2 :: V2
zero2 = V2 0 0

zero3 :: V3
zero3 = V3 0 0 0

add2 :: V2 -> V2 -> V2
add2 (V2 ax ay) (V2 bx by) = V2 (ax + bx) (ay + by)

sub2 :: V2 -> V2 -> V2
sub2 (V2 ax ay) (V2 bx by) = V2 (ax - bx) (ay - by)

scale2 :: Double -> V2 -> V2
scale2 k (V2 x y) = V2 (k * x) (k * y)

dot2 :: V2 -> V2 -> Double
dot2 (V2 ax ay) (V2 bx by) = ax * bx + ay * by

normSq2 :: V2 -> Double
normSq2 v = dot2 v v

norm2 :: V2 -> Double
norm2 = sqrt . normSq2

-- | Unit vector, or the zero vector when the input is degenerate. Returning
-- zero rather than @NaN@ keeps the simulator total: a ball with no velocity
-- has no direction of travel, and every caller treats that as "no force".
normalize2 :: V2 -> V2
normalize2 v =
  let n = norm2 v
  in if n < epsilon then zero2 else scale2 (1 / n) v

-- | Rotate a quarter turn counter-clockwise.
perp2 :: V2 -> V2
perp2 (V2 x y) = V2 (negate y) x

rotate2 :: Double -> V2 -> V2
rotate2 theta (V2 x y) =
  let c = cos theta
      s = sin theta
  in V2 (c * x - s * y) (s * x + c * y)

add3 :: V3 -> V3 -> V3
add3 (V3 ax ay az) (V3 bx by bz) = V3 (ax + bx) (ay + by) (az + bz)

sub3 :: V3 -> V3 -> V3
sub3 (V3 ax ay az) (V3 bx by bz) = V3 (ax - bx) (ay - by) (az - bz)

scale3 :: Double -> V3 -> V3
scale3 k (V3 x y z) = V3 (k * x) (k * y) (k * z)

cross3 :: V3 -> V3 -> V3
cross3 (V3 ax ay az) (V3 bx by bz) =
  V3
    (ay * bz - az * by)
    (az * bx - ax * bz)
    (ax * by - ay * bx)

normSq3 :: V3 -> Double
normSq3 (V3 x y z) = x * x + y * y + z * z

norm3 :: V3 -> Double
norm3 = sqrt . normSq3

-- | The table-plane part of a three-dimensional quantity.
horizontal :: V3 -> V2
horizontal (V3 x y _) = V2 x y

-- | Embed a table-plane quantity, with the given vertical component.
upright :: V2 -> Double -> V3
upright (V2 x y) = V3 x y
