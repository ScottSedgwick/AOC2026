module Main (main) where

import Day01.Lib

main :: IO ()
main = do
  runDay testFile
  runDay dataFile

runDay :: String -> IO ()
runDay f = do
  putStrLn ("Data File: " ++ f)
  xs <- parse f
  putStrLn("Part 1:")
  print (part1 xs)
  putStrLn("Part 2:")
  print (part2 xs)
