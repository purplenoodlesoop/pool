{-# LANGUAGE OverloadedStrings #-}

-- | Whole-shot invariants. These are the properties that make the trajectory
-- safe to send to a client and safe to adjudicate: determinism, no energy
-- created, nothing tunnelling through a cushion or through another ball.
module Test.Simulate (tests) where

import Data.IntMap.Strict qualified as IM
import Data.List (sortOn)
import Hedgehog hiding (Seed)
import Hedgehog.Gen qualified as Gen
import Hedgehog.Range qualified as Range
import Pool.Geometry
import Pool.Physics.Simulate
import Pool.Physics.Types
import Pool.Rack
import Pool.Table

genShot :: Gen Shot
genShot = do
  angle <- Gen.double (Range.linearFrac 0 (2 * pi))
  power <- Gen.double (Range.linearFrac 0.05 1)
  sx <- Gen.double (Range.linearFrac (-0.5) 0.5)
  sy <- Gen.double (Range.linearFrac (-0.5) 0.5)
  pure
    Shot
      { shotAngle = angle
      , shotPower = power
      , shotSpin = V2 sx sy
      , shotCalledPocket = Nothing
      }

genSeed :: Gen Seed
genSeed = Gen.word64 (Range.linear 0 maxBound)

-- | Set up a racked table and strike the cue ball.
shootRack :: Seed -> Shot -> ShotResult
shootRack seed shot =
  let balls = rack seed
      (v, w) = cueStrike shot
      struck = IM.adjust (\b -> b {ballVel = v, ballSpin = w, ballState = Sliding}) cueBall balls
   in simulate struck

-- | The same inputs must produce byte-identical output. Everything downstream
-- depends on this: replays store only the shot and the seed.
prop_deterministic :: Property
prop_deterministic = withTests 300 $ property $ do
  seed <- forAll genSeed
  shot <- forAll genShot
  let a = shootRack seed shot
      b = shootRack seed shot
  resultDuration a === resultDuration b
  map segTStart (resultSegments a) === map segTStart (resultSegments b)
  fmap ballPos (resultFinal a) === fmap ballPos (resultFinal b)

-- | Energy is never created. Checked at the level of the whole shot: the
-- balls end with no more energy than the cue delivered.
prop_energyNeverCreated :: Property
prop_energyNeverCreated = withTests 300 $ property $ do
  seed <- forAll genSeed
  shot <- forAll genShot
  let balls = rack seed
      (v, w) = cueStrike shot
      struck = IM.adjust (\b -> b {ballVel = v, ballSpin = w, ballState = Sliding}) cueBall balls
      before = totalEnergy struck
      after = totalEnergy (resultFinal (simulate struck))
  annotateShow (before, after)
  assert (after <= before + 1e-6)

-- | Every ball ends at rest or pocketed. A shot that never settles would hang
-- the match.
prop_everythingSettles :: Property
prop_everythingSettles = withTests 300 $ property $ do
  seed <- forAll genSeed
  shot <- forAll genShot
  let res = shootRack seed shot
  annotateShow (resultDuration res)
  assert (resultDuration res < maxShotDuration)
  assert (all atRest (IM.elems (resultFinal res)))

-- | No two balls left on the table may overlap, and none may be outside the
-- cushions. Either would mean the event loop missed a collision.
prop_noOverlapOrEscape :: Property
prop_noOverlapOrEscape = withTests 300 $ property $ do
  seed <- forAll genSeed
  shot <- forAll genShot
  let res = shootRack seed shot
      onTable = [b | b <- IM.elems (resultFinal res), ballState b /= Pocketed]
      positions = map ballPos onTable
  mapM_
    ( \p -> do
        annotateShow p
        assert (v2x p > negate ballRadius && v2x p < tableWidth + ballRadius)
        assert (v2y p > negate ballRadius && v2y p < tableLength + ballRadius)
    )
    positions
  sequence_
    [ do
        annotateShow (p, q, norm2 (sub2 p q))
        assert (norm2 (sub2 p q) > 2 * ballRadius - 1e-4)
    | (i, p) <- zip [0 :: Int ..] positions
    , (j, q) <- zip [0 ..] positions
    , i < j
    ]

-- | Segments must tile each ball's timeline without gaps or overlaps: the
-- client evaluates them by looking up the segment containing the current
-- time, and a hole would leave a ball unrendered.
prop_segmentsTileTime :: Property
prop_segmentsTileTime = withTests 300 $ property $ do
  seed <- forAll genSeed
  shot <- forAll genShot
  let res = shootRack seed shot
      byBall = IM.fromListWith (++) [(segBall s, [s]) | s <- resultSegments res]
  sequence_
    [ do
        let ordered = sortOn segTStart segs
        annotateShow (ball, map (\s -> (segTStart s, segTEnd s)) ordered)
        sequence_
          [ assert (abs (segTEnd a - segTStart b) < 1e-9)
          | (a, b) <- zip ordered (drop 1 ordered)
          ]
    | (ball, segs) <- IM.toList byBall
    ]

tests :: IO Bool
tests =
  checkParallel $
    Group
      "Simulate"
      [ ("deterministic", prop_deterministic)
      , ("energy is never created", prop_energyNeverCreated)
      , ("every shot settles", prop_everythingSettles)
      , ("no overlap and no escape", prop_noOverlapOrEscape)
      , ("segments tile each timeline", prop_segmentsTileTime)
      ]
