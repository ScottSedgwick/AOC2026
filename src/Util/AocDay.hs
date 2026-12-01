module Util.AocDay (AocDay(..)) where

class AocDay a where
  parseInput :: String -> a
  part1 :: a -> Integer
  part2 :: a -> Integer
