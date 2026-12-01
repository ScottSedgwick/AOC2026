module Main (main) where

import Day01Lib (dayName, parseInput, part1, part2)
import Util.DataFiles (dataFile, testFile)

main :: IO ()
main = do
  testPath <- testFile dayName
  runDay testPath
  dataPath <- dataFile dayName
  runDay dataPath

runDay :: FilePath -> IO ()
runDay f = do
  putStrLn ("Data File: " ++ f)
  raw <- readFile f
  let xs = parseInput raw
  putStrLn "Part 1:"
  print (part1 xs)
  putStrLn "Part 2:"
  print (part2 xs)
