module Day05 (solve) where

import Aoc (Part (..))
import Data.Set (Set, fromList, singleton, toList, unions)
import Numeric (showOct)

data Button
  = Append Integer
  | Multiply Integer
  | Divide Integer
  | Replace Char Char
  | Oct
  | Bksp
  deriving (Show)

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

step :: [Button] -> Set Integer -> Set Integer
step buttons current = fromList $ applyButton <$> buttons <*> toList current

solve :: Part -> String -> Integer
solve _part input = sum $ reachable 3
  where
    buttons = parse input
    levels = iterate (step buttons) (singleton 0)
    reachable n = unions . take (n + 1) $ levels
