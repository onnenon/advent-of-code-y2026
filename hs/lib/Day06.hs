module Day06 (solve) where

import Aoc (Part (..), splitBy)
import Data.Function ((&))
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
findCenter g = go outerRing outerRing
  where
    outerRing = M.keysSet $ M.filter (\nbrs -> length nbrs <= 3) g
    neighborsOf lid = M.findWithDefault S.empty lid g
    go seen ring = case S.toList ring of
      [a] -> a
      [] -> error "Invalid Grid"
      _ ->
        let ringNeighbors = foldMap neighborsOf ring
            nextOuter = S.difference ringNeighbors seen
            nextSeen = S.union seen nextOuter
         in go nextSeen nextOuter

solve :: Part -> String -> Int
solve _part input = input & lines & concatMap parseLights & buildGrid & findCenter
