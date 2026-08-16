-- | Impulsive collisions: ball against ball, and ball against cushion.
--
-- Both are resolved as instantaneous rigid-body impulses at the true contact
-- point, with Coulomb friction limited by the normal impulse. That single
-- choice is what produces the behaviour the game needs without special
-- casing: throw appears on cut shots because the contact point carries
-- tangential slip, and a cushion reverses side spin because its nose sits
-- above the ball's centre, so the contact point is not where the ball's
-- velocity is.
--
-- Following Han's treatment, cushion contact is taken as instantaneous with
-- negligible deformation, at nose height. Balls never leave the cloth — the
-- specification excludes cue elevation, so any vertical velocity a cushion
-- imparts is discarded rather than launching the ball.
module Pool.Physics.Collision
  ( ballBall
  , ballCushion
  , ballJaw
  , contactNormal
  , restingSpeed
  , effectiveRestitution
  ) where

import Pool.Geometry
import Pool.Physics.Types
import Pool.Table

-- | Unit vector from the first ball's centre to the second's.
contactNormal :: Ball -> Ball -> V2
contactNormal a b = normalize2 (sub2 (ballPos b) (ballPos a))

-- | Approach speed below which a contact is treated as resting rather than
-- bouncing.
--
-- A cluster of balls left touching after a break otherwise trades
-- vanishingly small impulses forever: each bounce returns 85% of an
-- already-negligible speed, so the contact never dies, and an event-driven
-- loop will happily resolve millions of them while the clock stands still.
-- Below this speed the collision is made perfectly inelastic, which is also
-- what the balls visibly do.
restingSpeed :: Double
restingSpeed = 5e-3

-- | Restitution faded out as the approach speed falls to resting, so there is
-- no discontinuity at the threshold.
effectiveRestitution :: Double -> Double -> Double
effectiveRestitution e approach
  | approach >= restingSpeed = e
  | otherwise = e * (approach / restingSpeed)

-- | Resolve a collision between two balls, returning both and the kinetic
-- energy dissipated.
--
-- The tangential impulse that would exactly cancel slip is @m|v_t|/7@ for
-- equal spheres: applying @T@ at the contact changes the relative contact
-- velocity by @7T/m@, since each ball contributes @1/m@ linearly and
-- @R^2/I = 5/2m@ rotationally. Friction delivers the smaller of that and
-- @mu * J@, which is precisely the stick-or-slip distinction that decides
-- whether a cut shot throws.
ballBall :: Ball -> Ball -> (Ball, Ball, Double)
ballBall a b
  -- Balls that are separating are not colliding. Without this guard a root
  -- marking the end of an overlap would be resolved as a contact, and the
  -- resulting negative impulse would pull the pair back together — an
  -- overlap that deepens on every event and never resolves.
  | approach <= 0 = (a, b, 0)
  | otherwise = (a', b', energyBefore - energyAfter)
  where
    n = contactNormal a b
    n3 = upright n 0

    approach = dot2 (sub2 (ballVel a) (ballVel b)) n

    -- Normal impulse. Equal masses, so each takes half the relative change.
    jn = ballMass * approach * (1 + effectiveRestitution restitutionBall approach) / 2

    -- Velocity of the touching material points, relative.
    rc = scale2 ballRadius n
    contactRel =
      let spinTerm = cross3 (add3 (ballSpin a) (ballSpin b)) (upright rc 0)
      in add2 (sub2 (ballVel a) (ballVel b)) (horizontal spinTerm)
    slip = sub2 contactRel (scale2 (dot2 contactRel n) n)
    slipSpeed = norm2 slip

    stickImpulse = ballMass * slipSpeed / 7
    jt = min (muBall * abs jn) stickImpulse
    tdir = normalize2 slip
    tangentImpulse = scale2 (negate jt) tdir

    -- Ball a is pushed back along the normal, ball b forward.
    va' = add2 (sub2 (ballVel a) (scale2 (jn / ballMass) n)) (scale2 (1 / ballMass) tangentImpulse)
    vb' = sub2 (add2 (ballVel b) (scale2 (jn / ballMass) n)) (scale2 (1 / ballMass) tangentImpulse)

    -- Torque from the tangential impulse, applied at each ball's contact
    -- point. The normal impulse passes through both centres and so exerts
    -- none.
    ta = cross3 (scale3 ballRadius n3) (upright tangentImpulse 0)
    tb = cross3 (scale3 (negate ballRadius) n3) (upright (scale2 (-1) tangentImpulse) 0)
    wa' = add3 (ballSpin a) (scale3 (1 / momentOfInertia) ta)
    wb' = add3 (ballSpin b) (scale3 (1 / momentOfInertia) tb)

    a' = reclassify a {ballVel = va', ballSpin = wa'}
    b' = reclassify b {ballVel = vb', ballSpin = wb'}

    energyBefore = kineticEnergy a + kineticEnergy b
    energyAfter = kineticEnergy a' + kineticEnergy b'

-- | Resolve a ball striking a straight cushion whose inward normal is @n@.
ballCushion :: V2 -> Ball -> (Ball, Double)
ballCushion n ball = cushionImpulse n ball

-- | Resolve a ball striking a pocket jaw — the point at the end of a cushion.
-- Geometrically identical to a cushion whose normal points from the jaw to
-- the ball, which is what lets a ball rattle in the jaws instead of being
-- swallowed the moment it reaches the mouth.
ballJaw :: V2 -> Ball -> (Ball, Double)
ballJaw jawPoint ball =
  let n = normalize2 (sub2 (ballPos ball) jawPoint)
  in cushionImpulse n ball

-- | The shared impulse solution for an immovable obstacle.
--
-- The contact sits at nose height, above the ball's centre, so the vector
-- from centre to contact tilts upward by @asin((h - R) / R)@. Resolving the
-- impulse about that point — rather than about the ball's equator — is the
-- entire reason a cushion can reverse spin.
cushionImpulse :: V2 -> Ball -> (Ball, Double)
cushionImpulse n ball = (ball', energyBefore - energyAfter)
  where
    sinTheta = (cushionHeight - ballRadius) / ballRadius
    cosTheta = sqrt (max 0 (1 - sinTheta * sinTheta))

    -- From the ball's centre to the contact point: horizontally against the
    -- inward normal, and upward to nose height.
    rc = V3 (negate (v2x n) * ballRadius * cosTheta) (negate (v2y n) * ballRadius * cosTheta) (ballRadius * sinTheta)
    nc = scale3 (1 / ballRadius) rc

    v3 = upright (ballVel ball) 0
    contactVel = add3 v3 (cross3 (ballSpin ball) rc)

    -- @nc@ points from the ball's centre towards the contact, so a ball
    -- driving into the cushion has a positive component along it.
    approach = dot3 contactVel nc

    -- Only resolve if the ball is actually moving into the obstacle.
    jn =
      if approach <= 0
        then 0
        else (1 + effectiveRestitution restitutionCushion approach) * approach * ballMass

    tangential = sub3 contactVel (scale3 approach nc)
    slipSpeed = norm3 tangential
    stickImpulse = 2 * ballMass * slipSpeed / 7
    jt = min (muCushion * jn) stickImpulse
    tdir = if slipSpeed < epsilon then zero3 else scale3 (1 / slipSpeed) tangential

    -- Both components push back: the normal impulse away from the cushion,
    -- the frictional one against the slip.
    impulse = add3 (scale3 (negate jn) nc) (scale3 (negate jt) tdir)

    -- The ball stays on the cloth: the vertical component of the impulse is
    -- absorbed by the slate, since the specification excludes jump shots.
    dv = scale3 (1 / ballMass) impulse
    v' = add2 (ballVel ball) (horizontal dv)
    w' = add3 (ballSpin ball) (scale3 (1 / momentOfInertia) (cross3 rc impulse))

    ball' = reclassify ball {ballVel = v', ballSpin = w'}

    energyBefore = kineticEnergy ball
    energyAfter = kineticEnergy ball'

dot3 :: V3 -> V3 -> Double
dot3 (V3 ax ay az) (V3 bx by bz) = ax * bx + ay * by + az * bz

-- | Recompute the motion regime after a collision has changed the velocities.
-- Kept local so that 'Pool.Physics.Motion' need not be imported here, which
-- would be circular.
reclassify :: Ball -> Ball
reclassify b
  | ballState b == Pocketed = b
  | norm2 (contact b) > 1e-6 = b {ballState = Sliding}
  | norm2 (ballVel b) > 1e-6 = b {ballState = Rolling}
  | abs (v3z (ballSpin b)) > 1e-6 = b {ballState = Spinning}
  | otherwise = b {ballState = Stationary}
  where
    contact x =
      let V2 vx vy = ballVel x
          V3 wx wy _ = ballSpin x
      in V2 (vx - ballRadius * wy) (vy + ballRadius * wx)
