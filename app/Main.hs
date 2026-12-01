module Main (main) where

import Day01Lib (DataType, dayName)
import Util.AocDay(AocDay(..))
import Util.DataFiles (dataFile, testFile)
import Data.List (group, sort, sortOn)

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
  let xs = parseInput raw :: DataType
  putStrLn "Part 1:"
  print (part1 xs)
  putStrLn "Part 2:"
  print (part2 xs)
