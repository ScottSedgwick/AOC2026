module Util.DataFiles (dataFile, testFile) where

import Paths_aoc2026 (getDataFileName)

dataFile :: String -> IO FilePath
dataFile dayName = getDataFileName ("data/" <> dayName <> "/Data.txt")

testFile :: String -> IO FilePath
testFile dayName = getDataFileName ("data/" <> dayName <> "/Test.txt")
