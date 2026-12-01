{-# OPTIONS_GHC -Wno-orphans #-}
module Day01Lib
  ( dayName,
    DataType
  )
where

import Data.List (group, sort, sortOn)
import Util.AocDay(AocDay(..))
import Util.Parser (splitLines)
import Safe (headDef)

type DataType = [Integer]

dayName :: String
dayName = "Day01"

instance AocDay DataType where
  parseInput :: String -> DataType
  parseInput = map (\x -> read x :: Integer) . splitLines

  part1 :: DataType -> Integer
  part1 = product . getValues . take 3 . reverse . grouped

  part2 :: DataType -> Integer
  part2 = product . getValues . take 3 . grouped

grouped :: DataType -> [[Integer]]
grouped = sortOn length . group . sort

getValues :: [[Integer]] -> [Integer]
getValues = map (headDef 1)
