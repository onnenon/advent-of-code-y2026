module Aoc
  ( Part (..),
    runDay,
  )
where

import System.Exit (die)

data Part = Part1 | Part2

parseArgs :: [String] -> IO (Part, String)
parseArgs ["part1", p] = pure (Part1, p)
parseArgs ["part2", p] = pure (Part2, p)
parseArgs _ = die "Need to provide a path"

runDay :: (Show a) => (Part -> String -> a) -> [String] -> IO ()
runDay f rest = do
  (p, path) <- parseArgs rest
  contents <- readFile path
  print $ f p contents
