module Day02 (solve) where

import Aoc (Part (..))
import Data.Function ((&))
import Data.List (sortOn)
import Data.Maybe (mapMaybe)
import Data.Ord (Down (Down))

data Waypoint = R | O | Y | G | B | V deriving (Eq, Enum, Show)

parseInput :: String -> [Waypoint]
parseInput = mapMaybe parseWaypoint

parseWaypoint :: Char -> Maybe Waypoint
parseWaypoint 'r' = Just R
parseWaypoint 'o' = Just O
parseWaypoint 'y' = Just Y
parseWaypoint 'g' = Just G
parseWaypoint 'b' = Just B
parseWaypoint 'v' = Just V
parseWaypoint _ = Nothing

cycleLen :: Int
cycleLen = 6

stepDistance :: Waypoint -> Waypoint -> Int
stepDistance from to
  | from == to = cycleLen
  | otherwise = (fromEnum to - fromEnum from) `mod` cycleLen

walk :: [Waypoint] -> [Int]
walk ws = zipWith stepDistance (R : ws) ws

greedyWalk :: [Waypoint] -> [Int]
greedyWalk = walk . rearrange
  where
    rearrange = sortOn $ Down . stepDistance R

-- | Solve Day 2 (Fulminating Farmland) for the given 'Part'.
--
-- Starting from a red waypoint on a repeating @roygbv@ cycle:
--
-- * 'Part1': total distance traveled following the program as written.
-- * 'Part2': total distance after greedily rearranging instructions to maximize
--   each step's distance.
solve :: Part -> String -> Int
solve Part1 content = content & parseInput & walk & sum
solve Part2 content = content & parseInput & greedyWalk & sum
