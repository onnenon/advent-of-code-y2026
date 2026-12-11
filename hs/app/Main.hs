module Main (main) where

import Aoc (runDay)
import Day01 qualified
import Day02 qualified
import Day03 qualified
import Day04 qualified
import Day05 qualified
import Day06 qualified
import System.Environment (getArgs)
import System.Exit (die)

main :: IO ()
main = do
  args <- getArgs
  case args of
    ("1" : rest) -> runDay Day01.solve rest
    ("2" : rest) -> runDay Day02.solve rest
    ("3" : rest) -> runDay Day03.solve rest
    ("4" : rest) -> runDay Day04.solve rest
    ("5" : rest) -> runDay Day05.solve rest
    ("6" : rest) -> runDay Day06.solve rest
    _ -> die "Usage: y2026 <day> <part1|part2> <filename>"
