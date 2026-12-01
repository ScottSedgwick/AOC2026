{-# OPTIONS_GHC -Wno-orphans #-}
module Day01Lib
  ( dayName,
    DataType
  )
where

import Data.Char (digitToInt, isDigit)
import Data.List (find)
import Util.AocDay(AocDay(..))
import Util.Parser (splitLines)
import Util.StringUtil (replace)

type DataType = [String]

dayName :: String
dayName = "Day01"

instance AocDay DataType where
  parseInput :: String -> DataType
  parseInput = splitLines

  part1 :: DataType -> Integer
  part1 = sum . map p1
    where
      p1 x = p1' x * 10 + p1' (reverse x)
      p1' = fromIntegral . digitToInt . maybe '0' id . find isDigit

  part2 :: DataType -> Integer
  part2 = part1 . map p2
    where
      p2 = replace ("zero", "z0o")
          . replace ("one", "o1e")
          . replace ("two", "t2o")
          . replace ("three", "t3e")
          . replace ("four", "f4r")
          . replace ("five", "f5e")
          . replace ("six", "s6x")
          . replace ("seven", "s7n")
          . replace ("eight", "e8t")
          . replace ("nine", "n9e")
