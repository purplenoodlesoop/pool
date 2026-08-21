{-# LANGUAGE OverloadedStrings #-}

-- | Eight-ball adjudication. The rules engine reads only the event list, so
-- these tests construct event lists directly and assert the ruling — no
-- simulation required, which is what makes exhaustive coverage of fouls and
-- win conditions cheap.
module Test.Rules (tests) where

import Data.IntMap.Strict qualified as IM
import Hedgehog
import Pool.Geometry (zero2, zero3)
import Pool.Physics.Types
import Pool.Rack (rack)
import Pool.Rules
import Pool.Table

plainShot :: Shot
plainShot = Shot {shotAngle = 0, shotPower = 0.5, shotSpin = zero2, shotCalledPocket = Nothing}

-- | A shot result carrying only the events we care about. Positions do not
-- matter to the rules engine, which is precisely the point.
resultOf :: Balls -> [EventKind] -> ShotResult
resultOf final kinds =
  ShotResult
    { resultSegments = []
    , resultEvents = [Event {evTime = fromIntegral i * 0.1, evKind = k, evEnergy = 0} | (i, k) <- zip [1 :: Int ..] kinds]
    , resultDuration = 1
    , resultFinal = final
    }

pot :: BallId -> Balls -> Balls
pot i = IM.adjust (\b -> b {ballState = Pocketed, ballVel = zero2, ballSpin = zero3}) i

-- | A match already broken and in open play, with it being the breaker's turn.
openMatch :: MatchState
openMatch = (newMatch 1234) {msPhase = OpenTable, msBallInHand = False, msBehindHeadString = False}

prop_scratchIsAFoul :: Property
prop_scratchIsAFoul = withTests 1 $ property $ do
  let st = openMatch
      final = pot cueBall (msBalls st)
      res = resultOf final [BallBall cueBall 3, BallCushion 3, Scratch 0]
      v = applyShot st plainShot res
  annotateShow v
  assert (ScratchFoul `elem` vFouls v)
  vOutcome v === FoulAgainst Breaker
  assert (msBallInHand (vState v))
  msTurn (vState v) === Opponent

prop_missingEverythingIsAFoul :: Property
prop_missingEverythingIsAFoul = withTests 1 $ property $ do
  let st = openMatch
      res = resultOf (msBalls st) [BallCushion cueBall]
      v = applyShot st plainShot res
  annotateShow v
  assert (NoContact `elem` vFouls v)
  vOutcome v === FoulAgainst Breaker

prop_noRailAfterContactIsAFoul :: Property
prop_noRailAfterContactIsAFoul = withTests 1 $ property $ do
  let st = openMatch
      res = resultOf (msBalls st) [BallBall cueBall 3]
      v = applyShot st plainShot res
  annotateShow v
  assert (NoRailAfterContact `elem` vFouls v)

prop_legalPotContinuesAndAssignsGroup :: Property
prop_legalPotContinuesAndAssignsGroup = withTests 1 $ property $ do
  let st = openMatch
      final = pot 3 (msBalls st)
      res = resultOf final [BallBall cueBall 3, Potted 3 2]
      v = applyShot st plainShot res
  annotateShow v
  vOutcome v === ShootAgain
  msTurn (vState v) === Breaker
  msPhase (vState v) === Assigned Breaker Solids

-- | The commonest thing that happens in a game, and the one nothing checked:
-- a legal shot that pots nothing hands the table over, without a foul and
-- without ball in hand.
prop_aCleanMissPassesTheTurn :: Property
prop_aCleanMissPassesTheTurn = withTests 1 $ property $ do
  let st = openMatch {msPhase = Assigned Breaker Solids}
      res = resultOf (msBalls st) [BallBall cueBall 3, BallCushion 3]
      v = applyShot st plainShot res
  annotateShow v
  vFouls v === []
  vOutcome v === TurnPasses
  msTurn (vState v) === Opponent
  assert (not (msBallInHand (vState v)))
  msPhase (vState v) === Assigned Breaker Solids

-- | And it keeps changing hands: two clean misses in a row come back round.
prop_theTurnKeepsChangingHands :: Property
prop_theTurnKeepsChangingHands = withTests 1 $ property $ do
  let st = openMatch {msPhase = Assigned Breaker Solids}
      miss who balls = resultOf balls [BallBall cueBall who, BallCushion who]
      first = applyShot st plainShot (miss 3 (msBalls st))
      second = applyShot (vState first) plainShot (miss 11 (msBalls (vState first)))
  annotateShow (first, second)
  msTurn (vState first) === Opponent
  msTurn (vState second) === Breaker

-- | A foul hands over the table and the ball with it, wherever it happened.
prop_aFoulGivesBallInHand :: Property
prop_aFoulGivesBallInHand = withTests 1 $ property $ do
  let st = openMatch {msPhase = Assigned Breaker Solids}
      res = resultOf (msBalls st) [BallCushion cueBall]
      v = applyShot st plainShot res
  annotateShow v
  vOutcome v === FoulAgainst Breaker
  msTurn (vState v) === Opponent
  assert (msBallInHand (vState v))
  assert (not (msBehindHeadString (vState v)))

prop_hittingTheWrongGroupIsAFoul :: Property
prop_hittingTheWrongGroupIsAFoul = withTests 1 $ property $ do
  let st = openMatch {msPhase = Assigned Breaker Solids}
      res = resultOf (msBalls st) [BallBall cueBall 11, BallCushion 11]
      v = applyShot st plainShot res
  annotateShow v
  assert (WrongBallFirst 11 `elem` vFouls v)

prop_pottingTheEightEarlyLoses :: Property
prop_pottingTheEightEarlyLoses = withTests 1 $ property $ do
  let st = openMatch {msPhase = Assigned Breaker Solids}
      final = pot eightBall (msBalls st)
      res = resultOf final [BallBall cueBall 3, Potted eightBall 1]
      v = applyShot st plainShot res
  annotateShow v
  vOutcome v === Won Opponent
  msPhase (vState v) === Finished Opponent

-- | With the group cleared, the eight is the only legal target and the pocket
-- must be named. Naming it correctly wins.
prop_calledEightWins :: Property
prop_calledEightWins = withTests 1 $ property $ do
  let cleared = foldr pot (rack 1234) [1 .. 7]
      st = openMatch {msPhase = Assigned Breaker Solids, msBalls = cleared}
      final = pot eightBall cleared
      res = resultOf final [BallBall cueBall eightBall, Potted eightBall 3]
      shot = plainShot {shotCalledPocket = Just 3}
      v = applyShot st shot res
  annotateShow (legalTargets st, v)
  legalTargets st === [eightBall]
  vOutcome v === Won Breaker

-- | The same shot into a pocket other than the one named loses.
prop_eightInWrongPocketLoses :: Property
prop_eightInWrongPocketLoses = withTests 1 $ property $ do
  let cleared = foldr pot (rack 1234) [1 .. 7]
      st = openMatch {msPhase = Assigned Breaker Solids, msBalls = cleared}
      final = pot eightBall cleared
      res = resultOf final [BallBall cueBall eightBall, Potted eightBall 5]
      shot = plainShot {shotCalledPocket = Just 3}
      v = applyShot st shot res
  annotateShow v
  vOutcome v === Won Opponent

-- | Scratching while potting the eight loses even though the eight went in
-- the named pocket.
prop_scratchOnTheEightLoses :: Property
prop_scratchOnTheEightLoses = withTests 1 $ property $ do
  let cleared = foldr pot (rack 1234) [1 .. 7]
      st = openMatch {msPhase = Assigned Breaker Solids, msBalls = cleared}
      final = pot cueBall (pot eightBall cleared)
      res = resultOf final [BallBall cueBall eightBall, Potted eightBall 3, Scratch 0]
      shot = plainShot {shotCalledPocket = Just 3}
      v = applyShot st shot res
  annotateShow v
  vOutcome v === Won Opponent

-- | A break that drives nothing to a cushion and pots nothing is re-racked.
prop_weakBreakIsReracked :: Property
prop_weakBreakIsReracked = withTests 1 $ property $ do
  let st = newMatch 99
      res = resultOf (msBalls st) [BallBall cueBall 1]
      v = applyShot st plainShot res
  annotateShow v
  vOutcome v === Rerack
  msPhase (vState v) === AwaitingBreak

prop_legalBreakOpensTheTable :: Property
prop_legalBreakOpensTheTable = withTests 1 $ property $ do
  let st = newMatch 99
      res = resultOf (msBalls st) [BallBall cueBall 1, BallCushion 1, BallCushion 2, BallCushion 3, BallCushion 4]
      v = applyShot st plainShot res
  annotateShow v
  msPhase (vState v) === OpenTable

tests :: IO Bool
tests =
  checkParallel $
    Group
      "Rules"
      [ ("scratch is a foul", prop_scratchIsAFoul)
      , ("missing everything is a foul", prop_missingEverythingIsAFoul)
      , ("no rail after contact is a foul", prop_noRailAfterContactIsAFoul)
      , ("legal pot continues and assigns a group", prop_legalPotContinuesAndAssignsGroup)
      , ("a clean miss passes the turn", prop_aCleanMissPassesTheTurn)
      , ("the turn keeps changing hands", prop_theTurnKeepsChangingHands)
      , ("a foul gives ball in hand", prop_aFoulGivesBallInHand)
      , ("hitting the wrong group is a foul", prop_hittingTheWrongGroupIsAFoul)
      , ("potting the eight early loses", prop_pottingTheEightEarlyLoses)
      , ("the called eight wins", prop_calledEightWins)
      , ("the eight in the wrong pocket loses", prop_eightInWrongPocketLoses)
      , ("scratching on the eight loses", prop_scratchOnTheEightLoses)
      , ("a weak break is re-racked", prop_weakBreakIsReracked)
      , ("a legal break opens the table", prop_legalBreakOpensTheTable)
      ]
