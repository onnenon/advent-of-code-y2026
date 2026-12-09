module Day03 (solve) where

import Aoc (Part (..))
import Data.Function ((&))
import Data.List (tails)
import Data.Set (Set)
import Data.Set qualified as Set

type Coord = (Int, Int)

type Offset = (Int, Int)

data Tile = Tree | Ground deriving (Show, Eq)

data Square = Square Coord Offset deriving (Show)

newtype TreeMap = TreeMap (Set Coord) deriving (Show)

parseTile :: Char -> Tile
parseTile '#' = Tree
parseTile '.' = Ground
parseTile _ = error "Unexpected Tile"

parse :: String -> TreeMap
parse content =
  TreeMap $
    Set.fromDistinctAscList
      [ (r, c)
      | (r, row) <- zip [0 ..] (lines content),
        (c, ch) <- zip [0 ..] row,
        parseTile ch == Tree
      ]

isTree :: TreeMap -> Coord -> Bool
isTree (TreeMap trees) c = Set.member c trees

possibleSquares :: Part -> TreeMap -> [Square]
possibleSquares part (TreeMap trees) =
  [ Square (r1, c1) (r2 - r1, c2 - c1)
  | ((r1, c1) : rest) <- tails (Set.toAscList trees),
    (r2, c2) <- candidates r1 rest,
    c2 > c1
  ]
  where
    candidates r1 = case part of
      Part1 -> takeWhile ((== r1) . fst)
      Part2 -> id

remainingCorners :: Square -> [Coord]
remainingCorners (Square (r, c) (dr, dc)) =
  [ (r + dc, c - dr),
    (r + dr + dc, c + dc - dr)
  ]

hasRemainingCorners :: TreeMap -> Square -> Bool
hasRemainingCorners treeMap = all (isTree treeMap) . remainingCorners

solve :: Part -> String -> Int
solve part content =
  treeMap
    & possibleSquares part
    & filter (hasRemainingCorners treeMap)
    & length
  where
    treeMap = parse content
