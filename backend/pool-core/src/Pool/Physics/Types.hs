-- | The vocabulary of the simulator: what a ball is doing, what happened, and
-- how a shot is described.
module Pool.Physics.Types
  ( MotionState (..)
  , Ball (..)
  , Balls
  , atRest
  , stationaryAt
  , Segment (..)
  , EventKind (..)
  , Event (..)
  , Shot (..)
  , ShotResult (..)
  , maxCueSpeed
  , miscueLimit
  , cueStrike
  , kineticEnergy
  , totalEnergy
  ) where

import Data.IntMap.Strict (IntMap)
import Pool.Geometry
import Pool.Table (BallId, ballMass, ballRadius, momentOfInertia)

-- | Which closed-form regime a ball is in. Each has constant linear and
-- angular acceleration, which is exactly why a shot can be transmitted as
-- analytic segments rather than sampled frames.
data MotionState
  = -- | Not moving and not spinning.
    Stationary
  | -- | The contact patch is slipping across the cloth.
    Sliding
  | -- | Rolling without slipping; angular velocity is slaved to linear.
    Rolling
  | -- | Stationary but spinning about the vertical axis.
    Spinning
  | -- | Removed from play.
    Pocketed
  deriving stock (Eq, Show, Enum, Bounded)

-- | Strict for the reason given on 'V2': this is the event loop's working
-- value.
data Ball = Ball
  { ballPos :: !V2
  , ballVel :: !V2
  , ballSpin :: !V3
  , ballState :: !MotionState
  }
  deriving stock (Eq, Show)

type Balls = IntMap Ball

stationaryAt :: V2 -> Ball
stationaryAt p = Ball {ballPos = p, ballVel = zero2, ballSpin = zero3, ballState = Stationary}

atRest :: Ball -> Bool
atRest b = case ballState b of
  Stationary -> True
  Pocketed -> True
  _ -> False

-- | A ball's motion over @[segTStart, segTEnd)@, during which acceleration is
-- constant:
--
-- > p(t) = segP0 + segV0 * dt + segA * dt^2 / 2
-- > w(t) = segW0 + segAlpha * dt
--
-- The client evaluates these directly and performs no physics of its own.
data Segment = Segment
  { segBall :: !BallId
  , segTStart :: !Double
  , segTEnd :: !Double
  , segState :: !MotionState
  , segP0 :: !V2
  , segV0 :: !V2
  , segA :: !V2
  , segW0 :: !V3
  , segAlpha :: !V3
  }
  deriving stock (Eq, Show)

data EventKind
  = BallBall BallId BallId
  | BallCushion BallId
  | -- | Ball and pocket.
    Potted BallId Int
  | -- | The cue ball specifically, and the pocket it fell in.
    Scratch Int
  | OffTable BallId
  | -- | Every ball has come to rest; the shot is over.
    Rest
  deriving stock (Eq, Show)

data Event = Event
  { evTime :: Double
  , evKind :: EventKind
  , -- | Kinetic energy dissipated, in joules. Drives audio synthesis on the
    -- client, which is the only consumer that cares about magnitude.
    evEnergy :: Double
  }
  deriving stock (Eq, Show)

-- | A shot exactly as the player specifies it. This plus the rack seed is the
-- entire persisted record: the simulator is deterministic, so the trajectory
-- is reproducible and never stored.
data Shot = Shot
  { shotAngle :: Double
  , -- | Normalised 0..1.
    shotPower :: Double
  , -- | Contact point on the cue ball face in units of the radius. x is side
    -- spin, positive to the right of the aim line; y is follow when positive
    -- and draw when negative.
    shotSpin :: V2
  , shotCalledPocket :: Maybe Int
  }
  deriving stock (Eq, Show)

data ShotResult = ShotResult
  { resultSegments :: [Segment]
  , resultEvents :: [Event]
  , resultDuration :: Double
  , resultFinal :: Balls
  }
  deriving stock (Eq, Show)

-- | Cue speed at full power, metres per second. A hard break is around nine.
maxCueSpeed :: Double
maxCueSpeed = 9.0

-- | Contact beyond roughly half a radius from centre miscues in reality. The
-- offset is clamped to this rather than rejected, so a player dragging the
-- spin puck to its edge gets the hardest legal spin instead of an error.
miscueLimit :: Double
miscueLimit = 0.5

-- | Convert a shot into the cue ball's initial linear and angular velocity.
--
-- With a level cue delivering impulse @J = m V n@ at a contact point @p@ on
-- the ball's face, the angular velocity follows from @w = (p x J) / I@. For
-- offsets @(a, b)@ in units of the radius this reduces to
--
-- > w = (5 V / 2R) * (b * t - a * z)
--
-- where @t = z x n@ is the left-perpendicular of the aim direction. Positive
-- @b@ therefore produces exactly the angular velocity that rolling demands,
-- which is why a follow shot at the right speed rolls immediately.
cueStrike :: Shot -> (V2, V3)
cueStrike shot = (velocity, spin)
  where
    speed = max 0 (min 1 (shotPower shot)) * maxCueSpeed
    theta = shotAngle shot
    aim = V2 (cos theta) (sin theta)
    tangent = perp2 aim

    offset = clampOffset (shotSpin shot)
    a = v2x offset
    b = v2y offset

    velocity = scale2 speed aim
    k = 5 * speed / (2 * ballRadius)
    spin = add3 (upright (scale2 (k * b) tangent) 0) (V3 0 0 (negate (k * a)))

clampOffset :: V2 -> V2
clampOffset v =
  let n = norm2 v
  in if n <= miscueLimit then v else scale2 (miscueLimit / n) v

-- | Translational plus rotational kinetic energy of one ball.
kineticEnergy :: Ball -> Double
kineticEnergy b =
  0.5 * ballMass * normSq2 (ballVel b)
    + 0.5 * momentOfInertia * normSq3 (ballSpin b)

totalEnergy :: Balls -> Double
totalEnergy = sum . fmap kineticEnergy
