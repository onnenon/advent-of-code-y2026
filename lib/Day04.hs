module Day04 (solve) where

import Aoc (Part (..))
import Data.Function ((&))
import Data.List (find, tails)
import Data.Maybe (catMaybes, fromMaybe)

data Color = R | O | Y | G | B | V deriving (Eq)

type Cell = Maybe Color

type Barcode = [Cell]

columns :: Int -> [a] -> [[a]]
columns k = map takeEvery . take k . tails
  where
    takeEvery [] = []
    takeEvery (x : xs) = x : takeEvery (drop (k - 1) xs)

consistent :: (Eq a) => [Maybe a] -> Bool
consistent a =
  case catMaybes a of
    (x : xs) -> all (== x) xs
    [] -> True

minInstructions :: Barcode -> Int
minInstructions b = fromMaybe len $ find validPeriod [1 .. len - 1]
  where
    len = length b
    validPeriod n = all consistent $ columns n b

parseCell :: Char -> Cell
parseCell 'r' = Just R
parseCell 'o' = Just O
parseCell 'y' = Just Y
parseCell 'g' = Just G
parseCell 'b' = Just B
parseCell 'v' = Just V
parseCell '?' = Nothing
parseCell c = error $ "Invalid input: " ++ show c

parseBarcode :: String -> Barcode
parseBarcode = map parseCell

parse :: String -> [Barcode]
parse c = c & lines & map parseBarcode

solve :: Part -> String -> Int
solve Part1 content = content & parse & map minInstructions & sum
solve Part2 content = content & parse & concat & minInstructions
