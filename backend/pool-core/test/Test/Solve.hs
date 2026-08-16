{-# LANGUAGE OverloadedStrings #-}

-- | Root finding is load-bearing: every event time in the simulator comes out
-- of it, and a missed root is a ball passing through a cushion.
module Test.Solve (tests) where

import Hedgehog
import Hedgehog.Gen qualified as Gen
import Hedgehog.Range qualified as Range
import Pool.Solve

genRoot :: Gen Double
genRoot = Gen.double (Range.linearFrac (-20) 20)

-- | Expand @(x - r1)(x - r2)...@ into ascending coefficients.
fromRoots :: [Double] -> Poly
fromRoots = poly . foldr multiplyOut [1]
  where
    multiplyOut r acc =
      let shifted = 0 : acc
          scaled = map (* negate r) acc ++ [0]
       in zipWith (+) shifted scaled

prop_findsEveryRealRoot :: Property
prop_findsEveryRealRoot = property $ do
  rs <- forAll (Gen.list (Range.linear 1 4) genRoot)
  let p = fromRoots rs
      found = realRoots p
  annotateShow (rs, found)
  assert (not (null found))
  mapM_
    ( \r -> do
        let nearest = minimum [abs (r - f) | f <- found]
        annotateShow (r, nearest)
        assert (nearest < 1e-4 * (1 + abs r))
    )
    rs

prop_rootsAreRoots :: Property
prop_rootsAreRoots = property $ do
  rs <- forAll (Gen.list (Range.linear 1 4) genRoot)
  let p = fromRoots rs
  mapM_
    ( \r -> do
        annotateShow (r, polyEval p r)
        assert (abs (polyEval p r) < 1e-3 * (1 + abs r) ^ (4 :: Int))
    )
    (realRoots p)

prop_smallestRootAfterIsSmallest :: Property
prop_smallestRootAfterIsSmallest = property $ do
  rs <- forAll (Gen.list (Range.linear 1 4) genRoot)
  let p = fromRoots rs
  case smallestRootAfter 0 p of
    Nothing -> assert (all (<= 0) (realRoots p))
    Just r -> do
      annotateShow (r, realRoots p)
      assert (r > 0)
      assert (all (\x -> x <= 0 || x >= r - 1e-9) (realRoots p))

tests :: IO Bool
tests =
  checkParallel $
    Group
      "Solve"
      [ ("finds every real root", prop_findsEveryRealRoot)
      , ("returned roots satisfy the polynomial", prop_rootsAreRoots)
      , ("smallestRootAfter is the smallest", prop_smallestRootAfterIsSmallest)
      ]
