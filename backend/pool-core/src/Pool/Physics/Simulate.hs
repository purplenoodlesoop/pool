-- | The event-driven simulator.
--
-- Nothing here integrates. Each ball's motion is a closed-form quadratic
-- within its regime, so the loop solves for the exact time of the next event,
-- jumps there, resolves it, and repeats. Ball-cushion contact is a quadratic
-- in time; ball-ball contact, jaw contact and pocket capture are quartics,
-- because the separation of two bodies under constant acceleration is
-- quartic in @t@.
--
-- Two consequences fall out for free. There is no timestep, so nothing can
-- tunnel through a cushion or through another ball however hard the break.
-- And the trajectory is already a list of analytic pieces, which is exactly
-- what goes on the wire.
--
-- Two subtleties are worth stating, because both are silent when wrong.
-- First, a root of the contact polynomial is not by itself a collision: the
-- same polynomial has a root where two overlapping balls /separate/, and
-- treating that as a contact applies an impulse that pulls them back
-- together. Every root is therefore checked for approach before it is
-- accepted. Second, when two contacts fall within an epsilon of one another
-- the second can be resolved a hair late, leaving bodies interpenetrating —
-- at which point there is no future contact root at all. Those cases are
-- detected directly and resolved immediately.
module Pool.Physics.Simulate
  ( simulate
  , maxShotDuration
  ) where

import Data.IntMap.Strict (IntMap)
import Data.IntMap.Strict qualified as IM
import Data.List (sortOn)
import Pool.Geometry
import Pool.Physics.Collision
import Pool.Physics.Motion
import Pool.Physics.Types
import Pool.Solve
import Pool.Table

-- | A shot is abandoned after this long. Nothing physical takes remotely this
-- long to come to rest; the bound exists so that a pathological state cannot
-- produce an unbounded stream of segments.
maxShotDuration :: Double
maxShotDuration = 60

-- | Smallest gap between two events. Prevents the collision just resolved
-- from being rediscovered at zero.
eventEpsilon :: Double
eventEpsilon = 1e-9

-- | Hard ceiling on event count, for the same reason as 'maxShotDuration'.
maxEvents :: Int
maxEvents = 20000

-- | Depth of interpenetration tolerated before a contact is forced.
--
-- A micrometre. Without a tolerance, a dense cluster never settles: pushing
-- one pair apart nudges a neighbour a nanometre into its own neighbour, that
-- pair is then "overlapping" too, and the loop chases residue around the
-- cluster forever while the clock advances an epsilon at a time.
contactTolerance :: Double
contactTolerance = 1e-6

-- | Closing speed below which a contact is a resting contact rather than a
-- collision, in metres per second.
--
-- A tenth of a millimetre per second. Balls leaning on each other after a
-- soft shot touch, separate by nothing, and touch again indefinitely; each
-- such contact is real but carries a nanojoule and moves nothing. Treating
-- them as collisions costs thousands of events per millisecond of simulated
-- time and changes no outcome. Genuine contacts in play close three orders of
-- magnitude faster than this.
minApproachSpeed :: Double
minApproachSpeed = 1e-4

-- | A ball together with the accelerations of its current regime.
--
-- Cached because the accelerations are constant for the whole segment and are
-- otherwise recomputed for every cushion, jaw, pocket and pair considered —
-- some fifty times per ball per event.
data Kin = Kin
  { kinBall :: !Ball
  , kinAcc :: !V2
  , kinAlpha :: !V3
  }

mkKin :: Ball -> Kin
mkKin b =
  let (a, alpha) = accelerations b
   in Kin {kinBall = b, kinAcc = a, kinAlpha = alpha}

posAt :: Kin -> Double -> V2
posAt k t =
  add2
    (add2 (ballPos (kinBall k)) (scale2 t (ballVel (kinBall k))))
    (scale2 (0.5 * t * t) (kinAcc k))

velAt :: Kin -> Double -> V2
velAt k t = add2 (ballVel (kinBall k)) (scale2 t (kinAcc k))

-- | What the loop found. A regime change is an event to the simulator — the
-- acceleration changes, so a segment must end — but it is not an event to
-- the player, so it never reaches the wire.
data Trigger
  = Regime
  | HitCushion !BallId !Cushion
  | Jaw !BallId !V2
  | PocketDrop !BallId !Int
  | Pair !BallId !BallId

data Candidate = Candidate
  { candTime :: !Double
  , candTrigger :: !Trigger
  }

-- | Run a shot to completion.
simulate :: Balls -> ShotResult
simulate initial =
  let (segs, evs, tEnd, final) = loop 0 0 initial (IM.map (\b -> (0, b)) initial) [] []
   in ShotResult
        { resultSegments = sortOn (\s -> (segTStart s, segBall s)) segs
        , resultEvents = reverse evs
        , resultDuration = tEnd
        , resultFinal = final
        }
  where
    loop ::
      Int ->
      Double ->
      Balls ->
      IntMap (Double, Ball) ->
      [Segment] ->
      [Event] ->
      ([Segment], [Event], Double, Balls)
    loop n t balls open segs evs
      | n >= maxEvents || t >= maxShotDuration =
          (closeAll t open segs, evs, t, balls)
      | all atRest (IM.elems balls) =
          -- Balls can be shouldered into one another by a third and drop below
          -- the rest threshold while still overlapping, so the very last thing
          -- a shot does is let the pile settle. The settle takes a millisecond
          -- of shot time so that the corrected positions arrive as real
          -- segments rather than as a jump at the final instant.
          let relaxed = settle balls
              moved = or (IM.elems (IM.intersectionWith positionChanged balls relaxed))
              tEnd = if moved then t + settleTime else t
              (segs', open') = reconcile tEnd relaxed open segs
           in ( closeAll tEnd open' segs'
              , Event {evTime = tEnd, evKind = Rest, evEnergy = 0} : evs
              , tEnd
              , relaxed
              )
      | otherwise =
          case nextEvent (IM.map mkKin balls) of
            Nothing -> (closeAll t open segs, evs, t, balls)
            Just cand ->
              let dt = candTime cand
                  t' = t + dt
                  moved = IM.map (evolve dt) balls
                  (resolved, energy) = resolve (candTrigger cand) moved
                  snapped = IM.map snapTransition resolved
                  (segs', open') = reconcile t' snapped open segs
                  evs' = case wireEvent (candTrigger cand) energy of
                    Nothing -> evs
                    Just k -> Event {evTime = t', evKind = k, evEnergy = energy} : evs
               in loop (n + 1) t' snapped open' segs' evs'

    closeAll :: Double -> IntMap (Double, Ball) -> [Segment] -> [Segment]
    closeAll t open segs =
      IM.foldlWithKey' (\acc i (ts, b) -> mkSegment i ts b t : acc) segs open

    -- After an event, only a ball whose regime or acceleration actually
    -- changed closes its segment. Balls that were untouched keep
    -- accumulating, which is what keeps the segment count close to the event
    -- count rather than the product of events and balls.
    reconcile ::
      Double ->
      Balls ->
      IntMap (Double, Ball) ->
      [Segment] ->
      ([Segment], IntMap (Double, Ball))
    reconcile t balls open segs = IM.foldlWithKey' step (segs, open) balls
      where
        step (accSegs, accOpen) i b =
          case IM.lookup i accOpen of
            Nothing -> (accSegs, IM.insert i (t, b) accOpen)
            Just (ts, b0)
              | continuous t ts b0 b -> (accSegs, accOpen)
              | otherwise -> (mkSegment i ts b0 t : accSegs, IM.insert i (t, b) accOpen)

    -- A segment stays open only while the ball is still where the segment
    -- says it should be. The test is against the segment's own prediction,
    -- not against the ball's starting position: ordinary motion must not end
    -- a segment, but a collision or a positional correction must, or the
    -- client would keep evaluating a quadratic the simulator has abandoned.
    continuous :: Double -> Double -> Ball -> Ball -> Bool
    continuous t ts b0 b =
      let predicted = evolve (t - ts) b0
          (a0, alpha0) = accelerations b0
          (a1, alpha1) = accelerations b
       in ballState b0 == ballState b
            && norm2 (sub2 (ballPos predicted) (ballPos b)) < 1e-9
            && norm2 (sub2 (ballVel predicted) (ballVel b)) < 1e-9
            && norm2 (sub2 a0 a1) < 1e-9
            && norm3 (sub3 alpha0 alpha1) < 1e-9

positionChanged :: Ball -> Ball -> Bool
positionChanged a b = norm2 (sub2 (ballPos a) (ballPos b)) > 0

-- | How long the final settle takes, in seconds.
settleTime :: Double
settleTime = 1e-3

-- | Push apart any balls left overlapping once everything has stopped.
--
-- Gauss-Seidel: each pass separates every overlapping pair in turn, and a
-- handful of passes is enough for the shallow residues that reach here, since
-- each is at most a few tenths of a millimetre. Everything is stationary, so
-- this moves positions only — it is the pile settling, which is what real
-- balls do.
-- | Tidy the table once everything has stopped.
--
-- Three things can be left inconsistent when the last ball drops below the
-- rest threshold, and all three are corrected here rather than left for the
-- client and the rules engine to disagree about.
settle :: Balls -> Balls
settle = clampToTable . relaxOverlaps . capturePocketed

-- | Pocket anything whose centre has come to rest inside a pocket mouth.
--
-- A ball can cross into the mouth on the same step that takes it below the
-- rest threshold, and a stationary ball generates no further events, so
-- without this it sits inside the pocket forever while still counting as on
-- the table.
capturePocketed :: Balls -> Balls
capturePocketed = IM.map capture
  where
    capture b
      | ballState b == Pocketed = b
      | any (inside (ballPos b)) pockets =
          b {ballState = Pocketed, ballVel = zero2, ballSpin = zero3}
      | otherwise = b
    inside p pk =
      let (cx, cy) = pocketCentre pk
       in norm2 (sub2 p (V2 cx cy)) < pocketRadius pk

-- | Push apart any balls left overlapping.
--
-- Gauss-Seidel, separating every overlapping pair in turn. A rack is packed
-- close enough that pushing one pair apart compresses its neighbours, so this
-- needs enough passes for the disturbance to reach the edge of the cluster.
-- It separates to exactly touching rather than to touching plus a margin:
-- insisting on a gap inside a fifteen-ball pack is a constraint the geometry
-- cannot satisfy, and the relaxation would oscillate instead of converging.
relaxOverlaps :: Balls -> Balls
relaxOverlaps = go (64 :: Int)
  where
    go 0 balls = balls
    go n balls =
      let balls' = onePass balls
       in if IM.null (IM.filter id (IM.intersectionWith positionChanged balls balls'))
            then balls'
            else go (n - 1) balls'

    onePass balls = foldl' separateOne balls (distinctPairs (liveIds balls))

    liveIds balls = [i | (i, b) <- IM.toList balls, ballState b /= Pocketed]

    separateOne balls (i, j) =
      case (IM.lookup i balls, IM.lookup j balls) of
        (Just a, Just b)
          | ballState a /= Pocketed
          , ballState b /= Pocketed
          , gap a b > 0 ->
              let push = scale2 (gap a b / 2) (contactNormal a b)
               in IM.insert j (b {ballPos = add2 (ballPos b) push}) $
                    IM.insert i (a {ballPos = sub2 (ballPos a) push}) balls
        _ -> balls

    gap a b = 2 * ballRadius - norm2 (sub2 (ballPos b) (ballPos a))

-- | Keep resting balls on the playing surface. Relaxation can nudge a ball
-- lying against a cushion a fraction of a millimetre into it.
clampToTable :: Balls -> Balls
clampToTable = IM.map clamp
  where
    clamp b
      | ballState b == Pocketed = b
      | otherwise =
          let V2 x y = ballPos b
           in b
                { ballPos =
                    V2
                      (min (tableWidth - ballRadius) (max ballRadius x))
                      (min (tableLength - ballRadius) (max ballRadius y))
                }

-- | Which events reach the player. A contact that dissipated nothing did not
-- really happen — it is the tail of a resolution already applied — and must
-- not reach the rules engine, where a phantom cushion contact would satisfy
-- the rail requirement and a phantom ball contact would count as first
-- contact.
wireEvent :: Trigger -> Double -> Maybe EventKind
wireEvent trigger energy = case trigger of
  Regime -> Nothing
  HitCushion i _ -> ifReal (BallCushion i)
  Jaw i _ -> ifReal (BallCushion i)
  PocketDrop i p -> Just (if i == cueBall then Scratch p else Potted i p)
  Pair i j -> ifReal (BallBall i j)
  where
    ifReal k = if energy > 0 then Just k else Nothing

-- | Build a segment from the ball's state at the moment the segment opened.
mkSegment :: BallId -> Double -> Ball -> Double -> Segment
mkSegment i ts b te =
  let (a, alpha) = accelerations b
   in Segment
        { segBall = i
        , segTStart = ts
        , segTEnd = te
        , segState = ballState b
        , segP0 = ballPos b
        , segV0 = ballVel b
        , segA = a
        , segW0 = ballSpin b
        , segAlpha = alpha
        }

-- | The earliest thing that will happen next, if anything will.
nextEvent :: IntMap Kin -> Maybe Candidate
nextEvent kins = case candidates of
  [] -> Nothing
  cs -> Just (foldr1 earlier cs)
  where
    earlier x y = if candTime x <= candTime y then x else y

    live = [(i, k) | (i, k) <- IM.toList kins, ballState (kinBall k) /= Pocketed]
    moving = [(i, k) | (i, k) <- live, not (atRest (kinBall k))]

    candidates = concat [transitions, cushionHits, jawHits, drops, ballHits]

    transitions =
      [ Candidate t Regime
      | (_, k) <- moving
      , Just t <- [timeToTransition (kinBall k)]
      , t > eventEpsilon
      ]

    cushionHits =
      [ Candidate t (HitCushion i c)
      | (i, k) <- moving
      , c <- cushions
      , Just t <- [cushionTime c k]
      ]

    jawHits =
      [ Candidate t (Jaw i (V2 jx jy))
      | (i, k) <- moving
      , (jx, jy) <- jaws
      , Just t <- [jawTime (jx, jy) k]
      ]

    drops =
      [ Candidate t (PocketDrop i (pocketId p))
      | (i, k) <- moving
      , p <- pockets
      , Just t <- [pocketTime p k]
      ]

    ballHits =
      [ Candidate t (Pair i j)
      | ((i, ka), (j, kb)) <- distinctPairs live
      , not (atRest (kinBall ka)) || not (atRest (kinBall kb))
      , Just t <- [ballTime ka kb]
      ]

distinctPairs :: [a] -> [(a, a)]
distinctPairs xs = [(x, y) | (x : rest) <- suffixes xs, y <- rest]
  where
    suffixes [] = []
    suffixes l@(_ : rest) = l : suffixes rest

-- | Speed at which a separation vector is shrinking: positive when the two
-- bodies are closing on each other.
approachAlong :: V2 -> V2 -> Double
approachAlong offset relVel = negate (dot2 (normalize2 offset) relVel)

-- | The earliest root past the epsilon that also satisfies a validity test.
-- Roots that fail the test are skipped rather than aborting the search, since
-- a separation root is frequently followed by a genuine contact root.
firstValidRoot :: (Double -> Bool) -> Poly -> Maybe Double
firstValidRoot valid p =
  case filter (\t -> t > eventEpsilon && valid t) (realRoots p) of
    (t : _) -> Just t
    [] -> Nothing

-- | Time until a ball's centre reaches distance @R@ from a cushion's line,
-- provided the contact point lies within the cushion's extent. Outside that
-- span the ball is level with a pocket mouth, and any contact there is with a
-- jaw rather than the face.
cushionTime :: Cushion -> Kin -> Maybe Double
cushionTime c k
  -- Interpenetrating and still closing, at any speed. The separation applied
  -- on resolution is micrometres, so a resting contact cannot re-trigger for
  -- tens of milliseconds even at the slowest closing speed that reaches here.
  | c0 < negate contactTolerance
  , c1 < 0
  , withinExtent c (ballPos b) =
      Just eventEpsilon
  | otherwise = firstValidRoot valid (poly [c0, c1, c2])
  where
    b = kinBall k
    (nx, ny) = cushionNormal c
    n = V2 nx ny
    (qx, qy) = cushionFrom c
    q = V2 qx qy
    c0 = dot2 (sub2 (ballPos b) q) n - ballRadius
    c1 = dot2 (ballVel b) n
    c2 = 0.5 * dot2 (kinAcc k) n
    -- A root is a contact only if the ball is still moving into the cushion
    -- there, and only if it strikes the face rather than a pocket mouth.
    valid t = dot2 (velAt k t) n < negate minApproachSpeed && withinExtent c (posAt k t)

withinExtent :: Cushion -> V2 -> Bool
withinExtent c p =
  let (ax, ay) = cushionFrom c
      (bx, by) = cushionTo c
      aPt = V2 ax ay
      d = sub2 (V2 bx by) aPt
      len2 = normSq2 d
      s = if len2 < epsilon then 0 else dot2 (sub2 p aPt) d / len2
   in s >= 0 && s <= 1

-- | Quartic coefficients for the squared distance between a ball's centre and
-- a fixed point, minus a target radius.
distancePoly :: Kin -> V2 -> Double -> Poly
distancePoly k q target =
  let bigA = scale2 0.5 (kinAcc k)
      bigB = ballVel (kinBall k)
      bigC = sub2 (ballPos (kinBall k)) q
   in poly
        [ dot2 bigC bigC - target * target
        , 2 * dot2 bigB bigC
        , dot2 bigB bigB + 2 * dot2 bigA bigC
        , 2 * dot2 bigA bigB
        , dot2 bigA bigA
        ]

-- | Jaw contact — geometrically a cushion whose normal points from the jaw to
-- the ball, which is what lets a ball rattle in the jaws.
jawTime :: (Double, Double) -> Kin -> Maybe Double
jawTime (qx, qy) k
  | inside && closingNow = Just eventEpsilon
  | otherwise = firstValidRoot valid (distancePoly k q ballRadius)
  where
    q = V2 qx qy
    d = sub2 (ballPos (kinBall k)) q
    dist = norm2 d
    inside = dist < ballRadius - contactTolerance
    closingNow = approachAlong d (ballVel (kinBall k)) > 0
    valid t =
      approachAlong (sub2 (posAt k t) q) (velAt k t) > minApproachSpeed

-- | Pocket capture. A ball already inside the mouth is captured immediately
-- rather than on its way back out.
pocketTime :: Pocket -> Kin -> Maybe Double
pocketTime p k
  | normSq2 d < r * r = Just eventEpsilon
  | otherwise = firstValidRoot valid (distancePoly k q r)
  where
    r = pocketRadius p
    (cx, cy) = pocketCentre p
    q = V2 cx cy
    d = sub2 (ballPos (kinBall k)) q
    -- Only the inward crossing counts.
    valid t = dot2 (sub2 (posAt k t) q) (velAt k t) < 0

-- | Time until two balls touch, with a cheap conservative rejection first.
--
-- Most pairs on a table are nowhere near each other, and solving a quartic
-- for every pair at every event is the difference between a shot resolving in
-- milliseconds and in seconds. Relative speed and the largest possible
-- relative acceleration bound how quickly a gap can close, so a pair that
-- cannot possibly meet within the shot is skipped without any root finding.
ballTime :: Kin -> Kin -> Maybe Double
ballTime ka kb
  | gap < negate contactTolerance && closingNow = Just eventEpsilon
  | gap > 0 && closingBound > maxShotDuration = Nothing
  | otherwise = firstValidRoot valid contactPoly
  where
    a = kinBall ka
    b = kinBall kb

    dp = sub2 (ballPos a) (ballPos b)
    dv = sub2 (ballVel a) (ballVel b)
    da = sub2 (kinAcc ka) (kinAcc kb)

    gap = norm2 dp - 2 * ballRadius
    closingNow = approachAlong dp dv > 0

    contactPoly =
      let bigA = scale2 0.5 da
       in poly
            [ dot2 dp dp - 4 * ballRadius * ballRadius
            , 2 * dot2 dv dp
            , dot2 dv dv + 2 * dot2 bigA dp
            , 2 * dot2 bigA dv
            , dot2 bigA bigA
            ]

    -- A root where the balls are separating is where an overlap ends, not
    -- where a collision begins.
    valid t =
      let dpt = sub2 (posAt ka t) (posAt kb t)
          dvt = sub2 (velAt ka t) (velAt kb t)
       in approachAlong dpt dvt > minApproachSpeed

    relSpeed = norm2 dv
    -- Neither ball can accelerate harder than sliding friction, so their
    -- relative acceleration is bounded by twice that.
    maxAcc = 2 * muSlide * gravity
    closingBound = (sqrt (relSpeed * relSpeed + 2 * maxAcc * gap) - relSpeed) / maxAcc

-- | Apply an event to the ball set, returning the energy it dissipated.
resolve :: Trigger -> Balls -> (Balls, Double)
resolve trigger balls = case trigger of
  Regime -> (balls, 0)
  Pair i j -> case (IM.lookup i balls, IM.lookup j balls) of
    (Just a, Just b) ->
      let (a0, b0, e) = ballBall a b
          (a', b') = separatePair a0 b0
       in (IM.insert j b' (IM.insert i a' balls), e)
    _ -> (balls, 0)
  HitCushion i c -> withBall i (separateFromCushion c . fst) (ballCushion (cushionNormalV c))
  Jaw i j -> withBall i (separateFromPoint j ballRadius . fst) (ballJaw j)
  PocketDrop i _ ->
    ( IM.adjust (\b -> b {ballState = Pocketed, ballVel = zero2, ballSpin = zero3}) i balls
    , maybe 0 kineticEnergy (IM.lookup i balls)
    )
  where
    withBall i fix f = case IM.lookup i balls of
      Nothing -> (balls, 0)
      Just b -> let (b', e) = f b in (IM.insert i (fix (b', e)) balls, e)

cushionNormalV :: Cushion -> V2
cushionNormalV c = let (nx, ny) = cushionNormal c in V2 nx ny

-- | How far apart contacts are pushed once resolved. A nanometre is far below
-- anything renderable and far above the noise in the contact solution.
separationMargin :: Double
separationMargin = 4 * contactTolerance

-- | Push two overlapping balls apart so that they exactly touch.
--
-- Resolving an impulse changes velocities but not positions, so a pair that
-- was interpenetrating stays interpenetrating. The immediate-resolution path
-- then advances the clock by an epsilon, positions barely move, and the same
-- contact fires again — a Zeno cascade that consumes the entire event budget
-- while the simulation clock stands still. Correcting the position ends the
-- contact geometrically as well as dynamically. The correction is shared
-- equally, conserving the pair's centre of mass.
separatePair :: Ball -> Ball -> (Ball, Ball)
separatePair a b
  | overlap <= 0 = (a, b)
  | otherwise =
      ( a {ballPos = sub2 (ballPos a) (scale2 (overlap / 2) n)}
      , b {ballPos = add2 (ballPos b) (scale2 (overlap / 2) n)}
      )
  where
    n = contactNormal a b
    overlap = 2 * ballRadius + separationMargin - norm2 (sub2 (ballPos b) (ballPos a))

-- | Lift a ball back out of a cushion it has sunk into.
separateFromCushion :: Cushion -> Ball -> Ball
separateFromCushion c b
  | penetration <= 0 = b
  | otherwise = b {ballPos = add2 (ballPos b) (scale2 penetration n)}
  where
    n = cushionNormalV c
    (qx, qy) = cushionFrom c
    penetration = ballRadius + separationMargin - dot2 (sub2 (ballPos b) (V2 qx qy)) n

-- | Lift a ball back off a jaw it has sunk into.
separateFromPoint :: V2 -> Double -> Ball -> Ball
separateFromPoint q target b
  | penetration <= 0 = b
  | otherwise = b {ballPos = add2 (ballPos b) (scale2 penetration n)}
  where
    d = sub2 (ballPos b) q
    dist = norm2 d
    n = if dist < epsilon then V2 1 0 else scale2 (1 / dist) d
    penetration = target + separationMargin - dist
