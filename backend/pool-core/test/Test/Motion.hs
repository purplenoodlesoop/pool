{-# LANGUAGE OverloadedStrings #-}

-- | Free motion of a single ball.
module Test.Motion (tests) where

import Hedgehog hiding (classify)
import Hedgehog.Gen qualified as Gen
import Hedgehog.Range qualified as Range
import Pool.Geometry
import Pool.Physics.Motion
import Pool.Physics.Types
import Pool.Table

genBall :: Gen Ball
genBall = do
  vx <- Gen.double (Range.linearFrac (-5) 5)
  vy <- Gen.double (Range.linearFrac (-5) 5)
  wx <- Gen.double (Range.linearFrac (-200) 200)
  wy <- Gen.double (Range.linearFrac (-200) 200)
  wz <- Gen.double (Range.linearFrac (-200) 200)
  let b =
        Ball
          { ballPos = V2 (tableWidth / 2) (tableLength / 2)
          , ballVel = V2 vx vy
          , ballSpin = V3 wx wy wz
          , ballState = Stationary
          }
  pure b {ballState = classify b}

-- | A ball never gains energy by rolling across cloth.
prop_energyNeverIncreases :: Property
prop_energyNeverIncreases = property $ do
  b <- forAll genBall
  dt <- forAll (Gen.double (Range.linearFrac 0 0.05))
  let before = kineticEnergy b
      after = kineticEnergy (evolve dt b)
  annotateShow (before, after)
  assert (after <= before + 1e-9)

-- | Sliding ends exactly when the contact patch stops slipping. Evolving for
-- the predicted duration must leave no slip behind.
prop_slidingEndsWhenPredicted :: Property
prop_slidingEndsWhenPredicted = property $ do
  b <- forAll genBall
  case (ballState b, timeToTransition b) of
    (Sliding, Just t) -> do
      let b' = evolve t b
          slip = norm2 (contactVelocity b')
      annotateShow (t, slip)
      -- Either the slip is gone, or the segment ended early because the
      -- vertical spin decayed first — both are legitimate transitions.
      assert (slip < 1e-6 || abs (v3z (ballSpin b')) < 1e-6)
    _ -> success

-- | Snapping to the rolling constraint must actually satisfy it.
prop_snapEstablishesRolling :: Property
prop_snapEstablishesRolling = property $ do
  b <- forAll genBall
  case (ballState b, timeToTransition b) of
    (Sliding, Just t) -> do
      let b' = snapTransition (evolve t b)
      annotateShow b'
      case ballState b' of
        Rolling -> assert (norm2 (contactVelocity b') < 1e-6)
        _ -> success
    _ -> success

-- | A ball at rest stays at rest.
prop_restIsStable :: Property
prop_restIsStable = property $ do
  dt <- forAll (Gen.double (Range.linearFrac 0 1))
  let b = stationaryAt (V2 0.3 0.4)
  evolve dt b === b

tests :: IO Bool
tests =
  checkParallel $
    Group
      "Motion"
      [ ("energy never increases", prop_energyNeverIncreases)
      , ("sliding ends when predicted", prop_slidingEndsWhenPredicted)
      , ("snapping establishes rolling", prop_snapEstablishesRolling)
      , ("rest is stable", prop_restIsStable)
      ]
