module Day01.Lib
  ( dayName,
    DataType,
    dataFile,
    testFile,
    parseInput,
    part1,
    part2,
  )
where

import Data.Char (digitToInt, isDigit)
import Data.List (find)
import Util.Parser (splitLines)
import Util.StringUtil (replace)
import Paths_aoc2026 (getDataFileName)

dayName :: String
dayName = "Day01"

type DataType = [String]

dataFile :: IO FilePath
dataFile = getDataFileName ("data/" <> dayName <> "/Data.txt")

testFile :: IO FilePath
testFile = getDataFileName ("data/" <> dayName <> "/Test.txt")

parseInput :: String -> DataType
parseInput = splitLines

part1 :: DataType -> Integer
part1 = sum . map getP1

getP1 :: String -> Integer
getP1 x = getP1' x * 10 + getP1' (reverse x)

getP1' :: String -> Integer
getP1' xs = fromIntegral $ digitToInt z
  where
    y = find isDigit xs
    z = maybe '0' id y

part2 :: DataType -> Integer
part2 = part1 . part2'

part2' :: DataType -> DataType
part2' = map part2''

part2'' :: String -> String
part2'' = cnums ("zero", "z0o")
        . cnums ("one", "o1e")
        . cnums ("two", "t2o")
        . cnums ("three", "t3e")
        . cnums ("four", "f4r")
        . cnums ("five", "f5e")
        . cnums ("six", "s6x")
        . cnums ("seven", "s7n")
        . cnums ("eight", "e8t")
        . cnums ("nine", "n9e")

cnums :: (String, String) -> String -> String
cnums (a, b) x = replace a b x
