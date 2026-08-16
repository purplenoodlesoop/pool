module Main (main) where

import Hedgehog.Main (defaultMain)
import Test.Motion qualified
import Test.Rules qualified
import Test.Simulate qualified
import Test.Solve qualified

main :: IO ()
main =
  defaultMain
    [ Test.Solve.tests
    , Test.Motion.tests
    , Test.Simulate.tests
    , Test.Rules.tests
    ]
