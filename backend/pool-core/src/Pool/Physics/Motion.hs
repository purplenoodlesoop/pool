-- | Free motion of a single ball across the cloth.
--
-- Every regime a ball can be in has constant linear and angular acceleration,
-- so within a regime the motion is exactly a quadratic in time. That is the
-- whole basis of the segment wire format: the simulator never integrates, it
-- solves for the moment the regime changes and jumps there.
--
-- The classical result that makes sliding tractable is that the contact-patch
-- velocity decays in a fixed direction. Friction decelerates the centre of
-- mass at @mu g@ against that direction while the friction torque spins the
-- ball up at @5 mu g / 2R@, and the two combine to give
-- @du/dt = -(7/2) mu g@ along a constant unit vector. So sliding ends at a
-- time known in closed form the instant it begins.
module Pool.Physics.Motion
  ( contactVelocity
  , classify
  , accelerations
  , timeToTransition
  , evolve
  , snapTransition
  , spinDecel
  , restThreshold
  , restSpinThreshold
  ) where

import Pool.Geometry
import Pool.Physics.Types
import Pool.Table (ballRadius, gravity, muRoll, muSlide, muSpin)

-- | Velocity of the material point where the ball touches the cloth:
-- @u = v + w x (-R z)@.
contactVelocity :: Ball -> V2
contactVelocity b =
  let V2 vx vy = ballVel b
      V3 wx wy _ = ballSpin b
  in V2 (vx - ballRadius * wy) (vy + ballRadius * wx)

-- | Rate at which vertical spin bleeds away, in radians per second squared.
spinDecel :: Double
spinDecel = 5 * muSpin * gravity / (2 * ballRadius)

-- | Speed below which a ball is declared stopped, in metres per second.
--
-- One millimetre per second. This is far coarser than 'epsilon' on purpose.
-- A ball creeping this slowly comes to rest under rolling friction within
-- ten milliseconds, having travelled five micrometres — invisible at any
-- scale the game renders. Tracking it any further is not extra realism, it is
-- a cluster of fourteen touching balls trading impulses too small to see for
-- thousands of events while the clock barely advances.
restThreshold :: Double
restThreshold = 1e-3

-- | Vertical spin below which a ball is treated as no longer spinning, in
-- radians per second. A hundredth of a radian per second moves the ball's
-- surface at under a third of a millimetre per second.
restSpinThreshold :: Double
restSpinThreshold = 1e-2

classify :: Ball -> MotionState
classify b
  | ballState b == Pocketed = Pocketed
  | norm2 (contactVelocity b) > restThreshold = Sliding
  | norm2 (ballVel b) > restThreshold = Rolling
  | abs (v3z (ballSpin b)) > restSpinThreshold = Spinning
  | otherwise = Stationary

-- | Linear and angular acceleration for the ball's current regime. Constant
-- for the whole of the segment that follows.
accelerations :: Ball -> (V2, V3)
accelerations b = case classify b of
  Pocketed -> (zero2, zero3)
  Stationary -> (zero2, zero3)
  Spinning -> (zero2, V3 0 0 (negate (signum wz) * spinDecel))
  Sliding ->
    let u = normalize2 (contactVelocity b)
        a = scale2 (negate (muSlide * gravity)) u
        -- Friction acts at the contact point, so its torque spins the ball
        -- about the horizontal axis perpendicular to the slip direction.
        k = 5 * muSlide * gravity / (2 * ballRadius)
        alphaH = scale2 k (V2 (negate (v2y u)) (v2x u))
    in (a, upright alphaH (negate (signum wz) * spinDecel))
  Rolling ->
    let dir = normalize2 (ballVel b)
        a = scale2 (negate (muRoll * gravity)) dir
        -- Rolling without slipping slaves the horizontal spin to the linear
        -- velocity, so its rate of change is slaved to the acceleration.
        alphaH = V2 (negate (v2y a) / ballRadius) (v2x a / ballRadius)
    in (a, upright alphaH (negate (signum wz) * spinDecel))
  where
    wz = v3z (ballSpin b)

-- | How long the current regime lasts.
--
-- Vertical spin is tracked separately from the regime because it decays on
-- its own schedule: a rolling ball whose side spin dies before it stops must
-- end its segment there, since angular acceleration has to stay constant
-- across a segment for the client's closed form to hold.
timeToTransition :: Ball -> Maybe Double
timeToTransition b = case classify b of
  Pocketed -> Nothing
  Stationary -> Nothing
  Spinning -> spinTime
  Sliding -> earliest [Just slideTime, spinTime]
  Rolling -> earliest [Just rollTime, spinTime]
  where
    slideTime = norm2 (contactVelocity b) / (3.5 * muSlide * gravity)
    rollTime = norm2 (ballVel b) / (muRoll * gravity)
    wz = abs (v3z (ballSpin b))
    spinTime
      | wz <= restSpinThreshold = Nothing
      | otherwise = Just (wz / spinDecel)
    earliest ts = case [t | Just t <- ts, t > 0] of
      [] -> Nothing
      xs -> Just (minimum xs)

-- | Advance a ball by @dt@ within its current regime. Exact, not integrated.
evolve :: Double -> Ball -> Ball
evolve dt b
  | ballState b == Pocketed = b
  | dt <= 0 = b
  | otherwise =
      let (a, alpha) = accelerations b
          p' = add2 (add2 (ballPos b) (scale2 dt (ballVel b))) (scale2 (0.5 * dt * dt) a)
          v' = add2 (ballVel b) (scale2 dt a)
          w' = add3 (ballSpin b) (scale3 dt alpha)
          moved = b {ballPos = p', ballVel = v', ballSpin = w'}
      in moved {ballState = classify moved}

-- | Clean up a ball that has just reached the end of its regime.
--
-- Floating point will not land exactly on the transition, and the residue
-- matters: an un-snapped sliding ball keeps a whisper of slip and generates
-- an unbounded run of ever-shorter segments. Snapping makes the transition
-- exact and the segment count finite.
snapTransition :: Ball -> Ball
snapTransition b
  | ballState b == Pocketed = b
  | otherwise =
      let wz = v3z (ballSpin b)
          -- Vertical spin that has decayed past zero is pinned there.
          spun =
            if abs wz <= restSpinThreshold
              then b {ballSpin = (ballSpin b) {v3z = 0}}
              else b
          u = contactVelocity spun
          rolled =
            if norm2 u <= restThreshold
              then
                -- Impose the rolling constraint exactly: w_h = (z x v) / R.
                let V2 vx vy = ballVel spun
                    V3 _ _ z = ballSpin spun
                in spun {ballSpin = V3 (negate vy / ballRadius) (vx / ballRadius) z}
              else spun
          stopped =
            if norm2 (ballVel rolled) <= restThreshold
              then rolled {ballVel = zero2, ballSpin = (ballSpin rolled) {v3x = 0, v3y = 0}}
              else rolled
      in stopped {ballState = classify stopped}
