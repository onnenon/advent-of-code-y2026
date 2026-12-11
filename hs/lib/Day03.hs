module Day03 (solve) where

import Aoc (Part (..))
import Data.Array (Array, bounds, listArray, range, (!))
import Data.Function ((&))

type Coord = (Int, Int)

type Vec = (Int, Int)

data Tile = Tree | Ground deriving (Show, Eq)

-- | A square described by one corner and the vector along one of its sides.
-- The square lies clockwise of that side, and @across = rotateCW side@ points
-- from that side to the opposite one. For example:
--
-- > ....#..    ....A..    A  anchor
-- > .......    .......
-- > #......    X......    X  anchor + across          across = (2, -4)
-- > .......    .......
-- > ......#    ......S    S  anchor + side            side   = (4,  2)
-- > .......    .......
-- > ..#....    ..F....    F  anchor + side + across
data Square
  = Square
      -- | The corner the side starts from (A).
      Coord
      -- | The vector from that corner to the next one (A→S).
      Vec
  deriving (Show)

newtype Forest = Forest (Array Coord Tile) deriving (Show)

infixl 6 .+

-- | Move a coordinate by a vector.
(.+) :: Coord -> Vec -> Coord
(r, c) .+ (dr, dc) = (r + dr, c + dc)

-- | Rotate 90° clockwise, with row 0 at the top: right @(0, 1)@ becomes
-- down @(1, 0)@. In the 'Square' example, @side = (4, 2)@ becomes
-- @across = (2, -4)@.
rotateCW :: Vec -> Vec
rotateCW (dr, dc) = (dc, -dr)

-- | All four corners: A, S, X and F in the 'Square' example.
corners :: Square -> [Coord]
corners (Square anchor side) =
  [ anchor,
    anchor .+ side,
    anchor .+ across,
    anchor .+ side .+ across
  ]
  where
    across = rotateCW side

tileAt :: Forest -> Coord -> Tile
tileAt (Forest grid) c = grid ! c

parseTile :: Char -> Tile
parseTile '#' = Tree
parseTile '.' = Ground
parseTile _ = error "Unexpected Tile"

parse :: String -> Forest
parse input = Forest $ listArray ((0, 0), (maxR, maxC)) tiles
  where
    rows = lines input
    maxR = length rows - 1
    maxC = case rows of
      [] -> error "invalid input"
      (r : _) -> length r - 1
    tiles = map parseTile (concat rows)

-- | Every square that fits on the grid with a tree at its anchor.
--
-- Walking a square clockwise, each side is the previous one rotated 90°:
--
-- > ....A..    A→S  ( 4,  2)  down-right  ← canonical
-- > .......    S→F  ( 2, -4)  down-left
-- > X......    F→X  (-4, -2)  up-left
-- > .......    X→A  (-2,  4)  up-right
-- > ......S
-- > .......
-- > ..F....
--
-- Canonical sides are those that point right or down-right (@dr >= 0@, @dc > 0@).
-- Enumerating only that canonical side generates each square exactly once.
candidateSquares :: Part -> Forest -> [Square]
candidateSquares part forest@(Forest grid) =
  [ Square anchor (dr, dc)
  | anchor@(r, c) <- range (bounds grid),
    tileAt forest anchor == Tree, -- cheap prune: every corner must be a tree
    dr <- sideDrs r c,
    dc <- [1 .. maxSideDc r c dr]
  ]
  where
    (_, (maxR, maxC)) = bounds grid
    sideDrs r c = case part of
      Part1 -> [0] -- axis-aligned: the canonical side is the top edge
      Part2 -> [0 .. min c (maxR - r - 1)]
    maxSideDc r c dr = min (maxC - c) (maxR - r - dr)

isTreeSquare :: Forest -> Square -> Bool
isTreeSquare forest = all ((== Tree) . tileAt forest) . corners

solve :: Part -> String -> Int
solve part input =
  forest
    & candidateSquares part
    & filter (isTreeSquare forest)
    & length
  where
    forest = parse input
