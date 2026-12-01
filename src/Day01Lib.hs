{-# OPTIONS_GHC -Wno-orphans #-}
module Day01Lib
  ( dayName,
    DataType
  )
where

import Data.Char (digitToInt, isDigit)
import Data.List (group, sort, sortOn)
import Util.AocDay(AocDay(..))
import Util.Parser (splitLines)
import Util.StringUtil (replace)

type DataType = [Integer]

dayName :: String
dayName = "Day01"

instance AocDay DataType where
  parseInput :: String -> DataType
  parseInput = map (\x -> read x :: Integer) . splitLines

  part1 :: DataType -> Integer
  part1 xs = foldr (*) 1 $ map head ys
    where
      ys = take 3 $ reverse $ sortOn length $ group $ sort xs

  part2 :: DataType -> Integer
  part2 xs = foldr (*) 1 $ map head ys
    where
      ys = take 3 $ sortOn length $ group $ sort xs
