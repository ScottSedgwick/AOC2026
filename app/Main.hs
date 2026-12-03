module Main (main) where

import Day02Lib (DataType, dayName)
import Util.AocDay(AocDay(..))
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
  let xs = parseInput raw :: DataType
  putStrLn $ "Part 1: " <> show (part1 xs)
  putStrLn $ "Part 2: " <> show (part2 xs)
