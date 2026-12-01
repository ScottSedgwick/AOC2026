module Day01.Lib where

import Data.Char (digitToInt, isDigit)
import Data.List (find)
import Util.Parser (strToListStr)
import Util.StringUtil (replace)

dayName :: String
dayName = "Day01"

dataFile :: String
dataFile = "src/" <> dayName <> "/Data.txt"

testFile :: String
testFile = "src/" <> dayName <> "/Test.txt"

type DataType = [String]

parse :: String -> IO DataType
parse = strToListStr

part1 :: DataType -> Integer
part1 = sum . map getP1

getP1 :: String -> Integer
getP1 x = getP1' x * 10 + getP1' (reverse x)

getP1' :: String -> Integer
getP1' xs = fromIntegral $ digitToInt z
  where
    y = find (\x -> isDigit x) xs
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
cnums (a,b) x = replace a b x
