module Aoc
  ( Part (..),
    runDay,
    splitBy,
  )
where

import System.Exit (die)
import System.FilePath ((</>))

data Part = Part1 | Part2

splitBy :: Char -> String -> [String]
splitBy _ "" = []
splitBy delimiter str =
  let (first, rest) = break (== delimiter) str
   in first : case rest of
        [] -> []
        (_ : xs) -> splitBy delimiter xs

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
