module Day03 (solve) where

import Aoc (Part (..))
import Data.Array (Array, bounds, listArray, (!))
import Data.Function ((&))

type Coord = (Int, Int)

data Tile = Tree | Ground deriving (Show, Eq)

data Square = Square Coord Int deriving (Show)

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

possibleSquares :: Forest -> [Square]
possibleSquares forest@(Forest f) =
  [ Square (r, c) d
  | r <- [0 .. maxR],
    c <- [0 .. maxC],
    tileAt forest (r, c) == Tree,
    d <- [1 .. maxD r c]
  ]
  where
    (_, (maxR, maxC)) = bounds f
    maxD r c = min (maxR - r) (maxC - c)

corners :: Square -> [Coord]
corners (Square (r, c) d) = [(r, c), (r, c + d), (r + d, c), (r + d, c + d)]

isTreeSquare :: Forest -> Square -> Bool
isTreeSquare f = all ((== Tree) . tileAt f) . corners

solve :: Part -> String -> Int
solve _part content = forest & possibleSquares & filter (isTreeSquare forest) & length
  where
    forest = parse content
