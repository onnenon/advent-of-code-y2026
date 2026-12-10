module Day04 (solve) where

import Aoc (Part (..))
import Data.Function ((&))
import Data.List (find, transpose)
import Data.Maybe (catMaybes, fromMaybe)

data Color = R | O | Y | G | B | V deriving (Eq)

type Cell = Maybe Color

type Barcode = [Cell]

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

-- | Partition a list into @k@ columns by taking every @k@-th element from each
-- starting offset @0 .. k - 1@.
--
-- @
-- >>> columns 3 "abcdefg"
-- ["adg","be","cf"]
-- @
columns :: Int -> [a] -> [[a]]
columns k = transpose . chunks
  where
    chunks [] = []
    chunks xs = let (row, rest) = splitAt k xs in row : chunks rest

-- >>> fst $ splitAt 3 "abcdefghijk"
-- "abc"

-- | Check whether all known (@Just@) values in a column are equal.
-- Columns with zero or one known values are trivially consistent.
--
-- @
-- >>> consistent [Just R, Just R, Nothing]
-- True
-- >>> consistent [Just R, Nothing, Just O]
-- False
-- @
consistent :: (Eq a) => [Maybe a] -> Bool
consistent a =
  case catMaybes a of
    (x : xs) -> all (== x) xs
    [] -> True

-- | Find the shortest repeating instruction length that reproduces a barcode,
-- matching all legible cells.
--
-- @
-- >>> minInstructions [Just R, Just O, Just R]
-- 2
-- @
minInstructions :: Barcode -> Int
minInstructions b = fromMaybe len $ find validPeriod [1 .. len - 1]
  where
    len = length b
    validPeriod n = all consistent $ columns n b

-- | Solve Day 4: sum minimum instruction lengths per line for 'Part1', or find
-- the minimum instruction length for the concatenated barcode for 'Part2'.
solve :: Part -> String -> Int
solve Part1 input = input & parse & map minInstructions & sum
solve Part2 input = input & parse & concat & minInstructions
