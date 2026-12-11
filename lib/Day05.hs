module Day05 (solve) where

import Aoc (Part (..))
import Data.Set qualified as S
import Numeric (showOct)

data Button
  = Append Integer
  | Multiply Integer
  | Divide Integer
  | Replace Char Char
  | Oct
  | Bksp
  deriving (Show)

maxValue :: Integer
maxValue = 9999

maxPresses :: Int
maxPresses = 3

-- | Apply a single microwave button to the currently displayed value.
--
-- @
-- >>> applyButton (Append 9) 9
-- 99
-- >>> applyButton Oct 123
-- 173
-- >>> applyButton Bksp 26
-- 2
-- @
applyButton :: Button -> Integer -> Integer
applyButton (Append i) a = 10 * a + i
applyButton (Multiply i) a = a * i
applyButton (Divide i) a = a `div` i
applyButton Oct a = read $ showOct a ""
applyButton Bksp a = a `div` 10
applyButton (Replace f t) a = read . map swap . show $ a
  where
    swap c = if c == f then t else c

parseButton :: String -> Button
parseButton [a, '-', '>', b] = Replace a b
parseButton ('*' : a) = Multiply $ read a
parseButton ('/' : a) = Divide $ read a
parseButton "oct" = Oct
parseButton "bksp" = Bksp
parseButton [a] = Append $ read [a]
parseButton e = error $ "Invalid input: " ++ e

parse :: String -> [Button]
parse = map parseButton . words . filter (`notElem` "[]")

-- | Compute all values reachable in one button press from the @current@ set.
--
-- @
-- >>> step [Append 9, Divide 2] (S.singleton 9)
-- fromList [4,99]
-- @
step :: [Button] -> S.Set Integer -> S.Set Integer
step buttons current = S.fromList $ applyButton <$> buttons <*> S.toList current

-- | Breadth-first search over all values reachable within the 4-digit display
-- limit (@0 .. maxValue@). Expands only newly discovered states (@frontier@)
-- until no new values remain, ensuring each state is processed at most once.
--
-- @
-- >>> explore [Append 9, Bksp] (S.singleton 0) (S.singleton 0)
-- fromList [0,9,99,999,9999]
-- @
explore :: [Button] -> S.Set Integer -> S.Set Integer -> S.Set Integer
explore buttons visited frontier
  | S.null frontier = visited
  | otherwise = explore buttons (S.union visited nextFrontier) nextFrontier
  where
    nextFrontier = (S.\\ visited) $ S.filter (<= maxValue) $ step buttons frontier

-- | Solve Day 5: sum all numbers reachable in at most 'maxPresses' button
-- presses for 'Part1', or sum all numbers reachable in any number of presses
-- within the 4-digit display limit ('maxValue') for 'Part2'.
solve :: Part -> String -> Integer
solve part input = sum $ case part of
  Part1 -> reachable maxPresses
  Part2 -> explore buttons start start
  where
    start = S.singleton 0
    buttons = parse input
    levels = iterate (step buttons) start
    reachable n = S.unions . take (n + 1) $ levels
