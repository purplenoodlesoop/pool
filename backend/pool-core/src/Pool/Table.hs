-- | Table geometry and physical constants.
--
-- Coordinates are portrait-native: the long axis runs along +y, so the client
-- renders the table directly without rotating anything. The origin is the
-- bottom-left corner of the playing surface, which is the head end — the
-- break is taken from behind the head string at low y.
--
-- Every constant here is normative and comes from SPEC.md section 6.
module Pool.Table
  ( -- * Dimensions
    tableWidth
  , tableLength
  , ballRadius
  , ballDiameter
  , ballMass
  , cushionHeight
  , headString
  , footSpotX
  , footSpotY
    -- * Physical constants
  , gravity
  , muSlide
  , muRoll
  , muSpin
  , restitutionBall
  , restitutionCushion
  , muCushion
  , muBall
  , momentOfInertia
    -- * Geometry
  , Cushion (..)
  , Pocket (..)
  , cushions
  , pockets
  , jaws
  , inBounds
  , behindHeadString
    -- * Balls
  , BallId
  , cueBall
  , eightBall
  , objectBalls
  , allBalls
  , isSolid
  , isStripe
  ) where

-- | Playing surface, metres. Regulation nine-foot.
tableWidth, tableLength :: Double
tableWidth = 1.270
tableLength = 2.540

ballRadius, ballDiameter, ballMass :: Double
ballDiameter = 0.05715
ballRadius = ballDiameter / 2
ballMass = 0.170

-- | Height of the cushion nose above the slate. Above the ball's centre,
-- which is precisely why a cushion can reverse spin.
cushionHeight :: Double
cushionHeight = 0.0363

-- | Distance of the head string from the head cushion. Cue ball placement on
-- the break is restricted to @y < headString@.
headString :: Double
headString = 0.635

-- | Where the apex ball of the rack sits.
footSpotX, footSpotY :: Double
footSpotX = tableWidth / 2
footSpotY = tableLength - headString

gravity :: Double
gravity = 9.8

-- | Sliding, rolling and spinning friction against the cloth.
muSlide, muRoll, muSpin :: Double
muSlide = 0.2
muRoll = 0.01
muSpin = 0.044

restitutionBall, restitutionCushion, muCushion :: Double
restitutionBall = 0.95
restitutionCushion = 0.85
muCushion = 0.14

-- | Friction between two balls. Not listed in SPEC.md section 6, but throw is
-- required by section 7 and cannot be modelled without it; this is the
-- accepted measured value for polished phenolic resin.
muBall :: Double
muBall = 0.06

-- | A solid sphere: @2/5 m R²@.
momentOfInertia :: Double
momentOfInertia = 0.4 * ballMass * ballRadius * ballRadius

-- | A straight length of cushion, given as the segment its nose traces.
-- The normal points into the table.
data Cushion = Cushion
  { cushionFrom :: !(Double, Double)
  , cushionTo :: !(Double, Double)
  , cushionNormal :: !(Double, Double)
  }
  deriving stock (Eq, Show)

-- | A pocket, as the circle a ball's centre must enter to be captured.
data Pocket = Pocket
  { pocketId :: !Int
  , pocketCentre :: !(Double, Double)
  , pocketRadius :: !Double
  }
  deriving stock (Eq, Show)

-- | Half-widths of the pocket mouths, measured along the rail.
cornerGap, sideGap :: Double
cornerGap = 0.0805
sideGap = 0.0635

-- | The six straight cushion faces. Pocket mouths are the gaps between them;
-- the jaw points at their ends are handled separately by 'jaws', which is
-- what lets a ball rattle instead of teleporting into a pocket.
cushions :: [Cushion]
cushions =
  [ -- Head rail (y = 0), normal points to +y.
    Cushion (cornerGap, 0) (tableWidth - cornerGap, 0) (0, 1)
  , -- Foot rail (y = tableLength), normal points to -y.
    Cushion (cornerGap, tableLength) (tableWidth - cornerGap, tableLength) (0, -1)
  , -- Left rail, lower and upper halves either side of the side pocket.
    Cushion (0, cornerGap) (0, tableLength / 2 - sideGap) (1, 0)
  , Cushion (0, tableLength / 2 + sideGap) (0, tableLength - cornerGap) (1, 0)
  , -- Right rail.
    Cushion (tableWidth, cornerGap) (tableWidth, tableLength / 2 - sideGap) (-1, 0)
  , Cushion (tableWidth, tableLength / 2 + sideGap) (tableWidth, tableLength - cornerGap) (-1, 0)
  ]

-- | Pockets, numbered as the protocol documents: 0 and 2 are the left corners
-- bottom then top, 1 and 3 the right corners, 4 and 5 the sides.
pockets :: [Pocket]
pockets =
  [ Pocket 0 (0, 0) cornerPocketRadius
  , Pocket 1 (tableWidth, 0) cornerPocketRadius
  , Pocket 2 (0, tableLength) cornerPocketRadius
  , Pocket 3 (tableWidth, tableLength) cornerPocketRadius
  , Pocket 4 (0, tableLength / 2) sidePocketRadius
  , Pocket 5 (tableWidth, tableLength / 2) sidePocketRadius
  ]
  where
    -- A ball is captured once its centre is inside the mouth; the mouth is
    -- measured across the jaws, so the capture circle is half that.
    cornerPocketRadius = 0.114 / 2
    sidePocketRadius = 0.127 / 2

-- | The jaw points at the ends of every cushion, off which a ball can rattle.
jaws :: [(Double, Double)]
jaws = concatMap (\c -> [cushionFrom c, cushionTo c]) cushions

-- | Whether a ball centre lies on the playing surface.
inBounds :: (Double, Double) -> Bool
inBounds (x, y) =
  x >= ballRadius
    && x <= tableWidth - ballRadius
    && y >= ballRadius
    && y <= tableLength - ballRadius

behindHeadString :: (Double, Double) -> Bool
behindHeadString (_, y) = y < headString

-- | 0 is the cue ball, 1-15 the object balls.
type BallId = Int

cueBall :: BallId
cueBall = 0

eightBall :: BallId
eightBall = 8

objectBalls :: [BallId]
objectBalls = [1 .. 15]

allBalls :: [BallId]
allBalls = [0 .. 15]

isSolid :: BallId -> Bool
isSolid b = b >= 1 && b <= 7

isStripe :: BallId -> Bool
isStripe b = b >= 9 && b <= 15
