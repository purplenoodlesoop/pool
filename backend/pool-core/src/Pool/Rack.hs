-- | Racking, and the deterministic randomness behind it.
--
-- The rack is generated from a seed stored on the match, so any rack can be
-- reproduced exactly. That is what lets a whole match be replayed from
-- nothing but the seed and the list of shots.
--
-- The generator is a hand-rolled SplitMix-style mixer rather than a
-- dependency: the pure core deliberately depends on nothing but @base@ and
-- @containers@ so that it builds everywhere, and a seeded shuffle is not
-- worth breaking that for.
module Pool.Rack
  ( Seed
  , rack
  , breakPosition
  , shuffleWithSeed
  ) where

import Data.Bits (shiftR, xor, (.&.))
import Data.IntMap.Strict qualified as IM
import Data.Word (Word64)
import Pool.Geometry (V2 (..))
import Pool.Physics.Types (Balls, stationaryAt)
import Pool.Table

type Seed = Word64

-- | One step of a SplitMix64 mixer: cheap, well-distributed, and identical on
-- every platform, which matters because the rack must be reproducible.
nextWord :: Word64 -> (Word64, Word64)
nextWord s0 =
  let s = s0 + 0x9E3779B97F4A7C15
      z0 = s
      z1 = (z0 `xor` (z0 `shiftR` 30)) * 0xBF58476D1CE4E5B9
      z2 = (z1 `xor` (z1 `shiftR` 27)) * 0x94D049BB133111EB
      z3 = z2 `xor` (z2 `shiftR` 31)
   in (z3, s)

-- | Uniform value in @[0, n)@ for small @n@, which is all a shuffle needs.
nextBelow :: Int -> Word64 -> (Int, Word64)
nextBelow n s =
  let (w, s') = nextWord s
   in (fromIntegral (w `mod` fromIntegral (max 1 n)) .&. maxBound, s')

-- | Fisher-Yates, seeded.
shuffleWithSeed :: Seed -> [a] -> [a]
shuffleWithSeed seed xs = go (length xs) (IM.fromList (zip [0 ..] xs)) seed
  where
    go 0 acc _ = IM.elems acc
    go k acc s =
      let i = k - 1
          (j, s') = nextBelow (i + 1) s
          vi = acc IM.! i
          vj = acc IM.! j
          acc' = IM.insert i vj (IM.insert j vi acc)
       in go i acc' s'

-- | Where the cue ball starts before the break: centred behind the head
-- string. The breaker may move it anywhere behind that line.
breakPosition :: V2
breakPosition = V2 (tableWidth / 2) (headString / 2)

-- | The fifteen object balls in a standard triangle, plus the cue ball.
--
-- The apex sits on the foot spot and the rack opens toward the foot rail.
-- Three constraints are fixed by the rules and everything else is shuffled:
-- the eight is in the middle of the third row, and the two back corners hold
-- one solid and one stripe.
rack :: Seed -> Balls
rack seed =
  IM.fromList ((cueBall, stationaryAt breakPosition) : zip assignment (map stationaryAt slots))
  where
    -- Row r holds r+1 balls, offset half a ball per row, touching.
    --
    -- Touching is not a detail: it is what makes a break behave like a break.
    -- Separate the balls by even a tenth of a millimetre and the impulse stops
    -- propagating through the pack as a shock — the front ball takes nearly
    -- everything and leaves, the rest barely stir, and a full-power break
    -- drives five balls to a cushion instead of ten and pots nothing. An
    -- earlier version spaced them apart to avoid a contact root sitting at
    -- t = 0; the event loop now resolves overlapping contacts directly, so
    -- the gap bought nothing and cost the break.
    spacing = ballDiameter
    slots =
      [ V2
          (footSpotX + (fromIntegral i - fromIntegral r / 2) * spacing)
          (footSpotY + fromIntegral r * spacing * sqrt 3 / 2)
      | r <- [0 .. 4 :: Int]
      , i <- [0 .. r]
      ]

    -- Indices into 'slots'.
    eightSlot = 4 -- middle of the third row
    backLeftSlot = 10 -- ends of the last row
    backRightSlot = 14

    (cornerSolid, cornerStripe, rest) = pickCorners seed

    assignment =
      let fixed =
            IM.fromList
              [ (eightSlot, eightBall)
              , (backLeftSlot, cornerSolid)
              , (backRightSlot, cornerStripe)
              ]
          free = [s | s <- [0 .. 14], not (IM.member s fixed)]
          filled = foldl' (\m (s, b) -> IM.insert s b m) fixed (zip free rest)
       in IM.elems filled

-- | Choose which solid and which stripe occupy the back corners, and shuffle
-- what remains.
pickCorners :: Seed -> (BallId, BallId, [BallId])
pickCorners seed =
  let solids = filter (/= eightBall) [1 .. 7]
      stripes = [9 .. 15]
      (s1, seed1) = nextBelow (length solids) seed
      (s2, seed2) = nextBelow (length stripes) seed1
      chosenSolid = solids !! s1
      chosenStripe = stripes !! s2
      remaining = filter (`notElem` [chosenSolid, chosenStripe]) (solids ++ stripes)
      -- Randomise which corner gets which, so the rack is not always
      -- solid-left.
      (flipCorners, seed3) = nextBelow 2 seed2
      (a, b) = if flipCorners == 0 then (chosenSolid, chosenStripe) else (chosenStripe, chosenSolid)
   in (a, b, shuffleWithSeed seed3 remaining)
