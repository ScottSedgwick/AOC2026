{-# OPTIONS_GHC -Wno-orphans #-}
module Day03Lib
  ( dayName,
    DataType,
    indices
  )
where

import Util.StringUtil(strip)
import Util.AocDay(AocDay(..))

type DataType = String

dayName :: String
dayName = "Day03"

instance AocDay DataType where
  parseInput :: String -> DataType
  parseInput = strip

  part1 :: DataType -> Integer
  part1 = sum . map getDist . mkPairs

  part2 :: DataType -> Integer
  part2 = part1 . sortForMaxLen

-- Part 1 helper functions
mkPairs :: DataType -> [(Char, Char)]
mkPairs xs = zip (init ('r':xs)) xs

indices :: (Char, Char) -> (Int, Int)
indices (a,b) = (indexOf a, indexOf b)

indexOf :: Char -> Int
indexOf 'r' = 0
indexOf 'o' = 1
indexOf 'y' = 2
indexOf 'g' = 3
indexOf 'b' = 4
indexOf 'v' = 5
indexOf _ = 0

getDist :: (Char, Char) -> Integer
getDist (a, b) = if (d <= 0) then d + 6 else d
  where
    (ax,bx) = indices (a,b)
    d = fromIntegral $ bx - ax

-- Part 2 helper functions
count :: Char -> String -> Int
count c xs = foldr (\a b -> if a == c then b + 1 else b) 0 xs

mkStr :: Char -> DataType -> DataType
mkStr c xs = replicate (count c xs) c

sortForMaxLen :: DataType -> DataType
sortForMaxLen xs = mkStr 'r' xs <> mkStr 'v' xs <> mkStr 'b' xs
                <> mkStr 'g' xs <> mkStr 'y' xs <> mkStr 'o' xs
