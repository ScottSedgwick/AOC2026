{-# OPTIONS_GHC -Wno-orphans #-}
module Day02Lib
  ( dayName,
    DataType,
    indices
  )
where

import Data.List (findIndex)
import Data.String.Utils(strip)
import Util.AocDay(AocDay(..))
import Util.Parser (splitLines)
import Safe (headDef)

type DataType = String

dayName :: String
dayName = "Day02"

instance AocDay DataType where
  parseInput :: String -> DataType
  parseInput = id

  part1 :: DataType -> Integer
  part1 xs = p1 (mkPairs xs)
    where
      p1 [] = 0
      p1 (y:ys) = getDist y + p1 ys

  part2 :: DataType -> Integer
  part2 xs = part1 ys
    where
      cr = count 'r' xs
      co = count 'o' xs
      cy = count 'y' xs
      cg = count 'g' xs
      cb = count 'b' xs
      cv = count 'v' xs
      ys = replicate cr 'r' <> replicate cv 'v' <> replicate cb 'b'
        <> replicate cg 'g' <> replicate cy 'y' <> replicate co 'o'

mkPairs :: DataType -> [(Char, Char)]
mkPairs xs = zip (init ('r':xs)) xs

indices :: (Char, Char) -> (Int, Int)
indices (a,b) = ( maybe 0 id (findIndex (== a) "roygbv")
                , maybe 0 id (findIndex (== b) "roygbv"))

getDist :: (Char, Char) -> Integer
getDist (a, b) = if (d <= 0) then d + 6 else d
  where
    (ax,bx) = indices (a,b)
    d = fromIntegral $ bx - ax

count :: Char -> String -> Int
count c xs = foldr (\a b -> if a == c then b + 1 else b) 0 xs
