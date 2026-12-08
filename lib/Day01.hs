module Day01 (solve) where

import Aoc (Part (..))
import Data.Function ((&))
import Data.List (sortOn)
import Data.Map.Strict (Map)
import Data.Map.Strict qualified as Map
import Data.Ord (Down (Down))

getThreeBy :: (Ord b) => ((Int, Int) -> b) -> Map Int Int -> [Int]
getThreeBy p m = m & Map.toList & sortOn p & map fst & take 3

getThree :: Part -> Map Int Int -> [Int]
getThree Part1 = getThreeBy (Down . snd)
getThree Part2 = getThreeBy snd

parseInput :: String -> [Int]
parseInput = map read . lines

buildFreqMap :: [Int] -> Map Int Int
buildFreqMap = Map.fromListWith (+) . map (,1)

solve :: Part -> String -> Int
solve p c = c & parseInput & buildFreqMap & (getThree p) & product
