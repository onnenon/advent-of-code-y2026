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

step :: [Button] -> S.Set Integer -> S.Set Integer
step buttons current = S.fromList $ applyButton <$> buttons <*> S.toList current

explore :: [Button] -> S.Set Integer -> S.Set Integer -> S.Set Integer
explore buttons visited frontier
  | S.null frontier = visited
  | otherwise = explore buttons (S.union visited nextFrontier) nextFrontier
  where
    nextFrontier = (S.\\ visited) $ S.filter (<= maxValue) $ step buttons frontier

solve :: Part -> String -> Integer
solve part input = sum $ case part of
  Part1 -> reachable maxPresses
  Part2 -> explore buttons start start
  where
    start = S.singleton 0
    buttons = parse input
    levels = iterate (step buttons) start
    reachable n = S.unions . take (n + 1) $ levels
