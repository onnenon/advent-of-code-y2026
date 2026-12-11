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

-- | Product of the 3 most common ('Part1') or least common ('Part2') IDs in a list of IDs
--
-- @
-- >>> solve Part1 (unlines ["2", "2", "2", "2", "3", "3", "3", "5", "5", "7"])
-- 30
-- >>> solve Part2 (unlines ["2", "2", "2", "2", "3", "3", "3", "5", "5", "7"])
-- 105
-- @
solve :: Part -> String -> Int
solve part input = input & parseInput & buildFreqMap & getThree part & product
