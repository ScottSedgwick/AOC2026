module Main (main) where

import Day01.Lib (dataFile, testFile, parseInput, part1, part2)

main :: IO ()
main = do
  testPath <- testFile
  runDay testPath
  dataPath <- dataFile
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
