module Day06 (solve) where

import Aoc (Part (..), splitBy)
import Data.Map.Strict qualified as M
import Data.Set qualified as S

type LightId = Int

type Light = (LightId, S.Set LightId)

type Grid = M.Map LightId (S.Set LightId)

parseLights :: String -> [Light]
parseLights input = case splitBy '-' input of
  [idStr, rest] ->
    let lid = read idStr
        neighborIds = map read (splitBy ',' rest)
        light = (lid, S.fromList neighborIds)
        neighbors = [(n, S.singleton lid) | n <- neighborIds]
     in light : neighbors
  _ -> error ("Unexpected line: " ++ input)

buildGrid :: [Light] -> Grid
buildGrid = M.fromListWith S.union

findCenter :: Grid -> LightId
findCenter g = go S.empty $ (nextRing g)
  where
    nextRing = M.filter (\nbrs -> length nbrs <= 3)
    go _ [r] = r
    go _ _ = 1

-- go seen r = undefined

solve :: Part -> String -> Int
solve _part = findCenter . buildGrid . parseLights

-- >>> buildGrid $ parseLights "544-7,6,2"
-- fromList [(2,fromList [544]),(6,fromList [544]),(7,fromList [544]),(544,fromList [2,6,7])]
