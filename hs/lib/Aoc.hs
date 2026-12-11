module Aoc
  ( Part (..),
    runDay,
  )
where

import System.Exit (die)
import System.FilePath ((</>))

data Part = Part1 | Part2

inputsDir :: FilePath
inputsDir = "inputs"

parseArgs :: [String] -> IO (Part, FilePath)
parseArgs ["part1", f] = pure (Part1, f)
parseArgs ["part2", f] = pure (Part2, f)
parseArgs _ = die "Need to provide <part1|part2> <filename>"

runDay :: (Show a) => (Part -> String -> a) -> [String] -> IO ()
runDay f rest = do
  (p, filename) <- parseArgs rest
  contents <- readFile (inputsDir </> filename)
  print $ f p contents
