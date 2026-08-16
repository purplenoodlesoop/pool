-- | Polynomial root finding.
--
-- The simulator advances by solving for the exact time of the next event.
-- Ball-cushion contact is a quadratic in time; ball-ball contact, jaw contact
-- and pocket capture are quartics, because the separation between two bodies
-- each moving under constant acceleration is a quartic in @t@. Everything the
-- event loop needs therefore reduces to "the smallest real root greater than
-- some threshold".
--
-- Every degree is solved in closed form — stable quadratic, trigonometric
-- cubic, Ferrari quartic — and then polished with Newton's method against the
-- original polynomial. Closed form is not a micro-optimisation here: a single
-- shot resolves hundreds of roots per event and thousands of events per
-- shot, and an iterative solver makes the difference between a shot taking
-- milliseconds and taking seconds. Polishing matters too, because a root that
-- lands a nanometre on the wrong side of contact makes the event loop detect
-- the same collision twice.
module Pool.Solve
  ( Poly (..)
  , poly
  , polyEval
  , polyDerivative
  , polyDegree
  , realRoots
  , smallestRootAfter
  , solveQuadratic
  , solveCubic
  , solveQuartic
  ) where

import Data.List (sort)

-- | Coefficients in ascending order of degree: @Poly [c0, c1, c2]@ is
-- @c0 + c1*x + c2*x^2@.
newtype Poly = Poly [Double]
  deriving stock (Eq, Show)

-- | Build a polynomial, dropping leading coefficients that are negligible
-- /relative to the rest/, so the degree reflects the polynomial's actual
-- shape. Without this a quartic whose quartic term has cancelled to nothing
-- is still solved as a quartic, and the enormous spurious roots that follow
-- are a rich source of phantom events.
poly :: [Double] -> Poly
poly cs = Poly (reverse (dropWhile negligible (reverse cs)))
  where
    scale = maximum (1e-300 : map abs cs)
    negligible c = abs c < 1e-12 * scale

polyDegree :: Poly -> Int
polyDegree (Poly cs) = length cs - 1

polyEval :: Poly -> Double -> Double
polyEval (Poly cs) x = foldr (\c acc -> c + x * acc) 0 cs

polyDerivative :: Poly -> Poly
polyDerivative (Poly []) = Poly []
polyDerivative (Poly (_ : cs)) = poly (zipWith (*) (map fromIntegral [1 :: Int ..]) cs)

-- | All real roots, ascending.
realRoots :: Poly -> [Double]
realRoots p = sort (map (newtonPolish p) (rawRoots p))

rawRoots :: Poly -> [Double]
rawRoots p@(Poly cs) = case cs of
  [] -> []
  [_] -> []
  [c0, c1] -> [negate c0 / c1]
  [c0, c1, c2] -> solveQuadratic c2 c1 c0
  [c0, c1, c2, c3] -> solveCubic c3 c2 c1 c0
  [c0, c1, c2, c3, c4] -> solveQuartic c4 c3 c2 c1 c0
  _ -> error ("Pool.Solve: unsupported degree " ++ show (polyDegree p))

-- | @a x^2 + b x + c@, using the numerically stable form that avoids
-- catastrophic cancellation when @b@ dominates.
solveQuadratic :: Double -> Double -> Double -> [Double]
solveQuadratic a b c
  | a == 0 = if b == 0 then [] else [negate c / b]
  | disc < 0 = []
  | disc == 0 = [negate b / (2 * a)]
  | otherwise = [x1, x2]
  where
    disc = b * b - 4 * a * c
    sq = sqrt disc
    q = negate 0.5 * (b + signum' b * sq)
    signum' x = if x < 0 then -1 else 1
    x1 = q / a
    x2 = if q == 0 then x1 else c / q

-- | @a x^3 + b x^2 + c x + d@. Depressed, then solved trigonometrically when
-- all three roots are real and by Cardano otherwise.
solveCubic :: Double -> Double -> Double -> Double -> [Double]
solveCubic a b c d
  | a == 0 = solveQuadratic b c d
  | otherwise = map (subtract (a2 / 3)) depressedRoots
  where
    a2 = b / a
    a1 = c / a
    a0 = d / a

    p = a1 - a2 * a2 / 3
    q = 2 * a2 * a2 * a2 / 27 - a2 * a1 / 3 + a0

    disc = q * q / 4 + p * p * p / 27

    depressedRoots
      | abs p < 1e-300 && abs q < 1e-300 = [0]
      | disc > 0 =
          let s = sqrt disc
           in [cbrt (negate q / 2 + s) + cbrt (negate q / 2 - s)]
      | otherwise =
          -- Three real roots. acos is fed a clamped argument because rounding
          -- can push it a hair outside [-1, 1] at a double root.
          let m = 2 * sqrt (negate p / 3)
              arg = clamp (3 * q / (p * m))
              theta = acos arg / 3
           in [ m * cos (theta - 2 * pi * fromIntegral k / 3)
              | k <- [0 .. 2 :: Int]
              ]

    clamp x = max (-1) (min 1 x)
    cbrt x = signum x * (abs x ** (1 / 3))

-- | @a x^4 + b x^3 + c x^2 + d x + e@, by Ferrari's method.
--
-- The quartic is depressed to @y^4 + p y^2 + q y + r@ and factored into two
-- quadratics using a positive root of the resolvent cubic
-- @z^3 + 2p z^2 + (p^2 - 4r) z - q^2@. A positive root always exists: the
-- cubic is @-q^2 <= 0@ at the origin and grows without bound.
solveQuartic :: Double -> Double -> Double -> Double -> Double -> [Double]
solveQuartic a b c d e
  | a == 0 = solveCubic b c d e
  | otherwise = map (subtract shift) depressedRoots
  where
    b' = b / a
    c' = c / a
    d' = d / a
    e' = e / a

    shift = b' / 4

    p = c' - 3 * b' * b' / 8
    q = d' - b' * c' / 2 + b' * b' * b' / 8
    r = e' - b' * d' / 4 + b' * b' * c' / 16 - 3 * b' * b' * b' * b' / 256

    depressedRoots
      -- No cubic term: a quadratic in y^2.
      | abs q < 1e-14 =
          concat
            [ if y2 >= 0 then [sqrt y2, negate (sqrt y2)] else []
            | y2 <- solveQuadratic 1 p r
            ]
      | otherwise =
          case filter (> 0) (solveCubic 1 (2 * p) (p * p - 4 * r) (negate (q * q))) of
            [] -> []
            (z : _) ->
              let u = sqrt z
                  half = (p + z) / 2
                  lo = half - q / (2 * u)
                  hi = half + q / (2 * u)
               in solveQuadratic 1 u lo ++ solveQuadratic 1 (negate u) hi

-- | A few Newton steps against the exact polynomial. Guarded so that a
-- vanishing derivative leaves the estimate untouched rather than producing an
-- infinity.
newtonPolish :: Poly -> Double -> Double
newtonPolish p = go (0 :: Int)
  where
    p' = polyDerivative p
    go k x
      | k >= 8 = x
      | otherwise =
          let fx = polyEval p x
              dfx = polyEval p' x
           in if abs dfx < 1e-18
                then x
                else
                  let x' = x - fx / dfx
                   in if abs (x' - x) < 1e-15 * (1 + abs x) then x' else go (k + 1) x'

-- | The smallest root strictly greater than @after@. The only entry point the
-- event loop uses: @after@ is a small positive epsilon that stops the
-- collision just resolved from being rediscovered at time zero.
smallestRootAfter :: Double -> Poly -> Maybe Double
smallestRootAfter after p =
  case filter (> after) (realRoots p) of
    [] -> Nothing
    (r : _) -> Just r
