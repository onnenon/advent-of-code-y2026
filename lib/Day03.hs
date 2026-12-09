module Day03 (solve) where

import Aoc (Part (..))
import Data.Array (Array, bounds, listArray, (!))
import Data.Function ((&))

type Coord = (Int, Int)

type Offset = (Int, Int)

data Tile = Tree | Ground deriving (Show, Eq)

data Square = Square Coord Offset deriving (Show)

newtype Forest = Forest (Array Coord Tile) deriving (Show)

tileAt :: Forest -> Coord -> Tile
tileAt (Forest f) c = f ! c

parseTile :: Char -> Tile
parseTile '#' = Tree
parseTile '.' = Ground
parseTile _ = error "Unexpected Tile"

parse :: String -> Forest
parse content = Forest $ listArray ((0, 0), (maxR, maxC)) tiles
  where
    rows = lines content
    maxR = length rows - 1
    maxC = case rows of
      [] -> error "invalid content"
      (r : _) -> length r - 1
    tiles = map parseTile (concat rows)

possibleSquares :: Part -> Forest -> [Square]
possibleSquares part forest@(Forest f) =
  [ Square (r, c) (dr, dc)
  | r <- [0 .. maxR],
    c <- [0 .. maxC],
    tileAt forest (r, c) == Tree,
    dr <- drs r c,
    dc <- [1 .. maxDc r c dr]
  ]
  where
    (_, (maxR, maxC)) = bounds f
    drs r c = case part of
      Part1 -> [0]
      Part2 -> [0 .. min c (maxR - r - 1)]
    maxDc r c dr = min (maxC - c) (maxR - r - dr)

corners :: Square -> [Coord]
corners (Square (r, c) (dr, dc)) =
  [ (r, c),
    (r + dr, c + dc),
    (r + dc, c - dr),
    (r + dr + dc, c + dc - dr)
  ]

isTreeSquare :: Forest -> Square -> Bool
isTreeSquare f = all ((== Tree) . tileAt f) . corners

solve :: Part -> String -> Int
solve part content = forest & possibleSquares part & filter (isTreeSquare forest) & length
  where
    forest = parse content
