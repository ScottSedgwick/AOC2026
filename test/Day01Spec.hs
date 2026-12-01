module Day01Spec (spec) where

import Day01Lib (dayName, parseInput, part1, part2)
import Util.DataFiles (dataFile, testFile)
import Test.Hspec

spec :: Spec
spec = do
  describe (dayName <> " Test") $ do
    testData <- runIO $ do
      path <- testFile dayName
      parseInput <$> readFile path
    it "part1" $ do
      part1 testData `shouldBe` 209
    it "part2" $ do
      part2 testData `shouldBe` 281
  describe "Day01 Data" $ do
    realData <- runIO $ do
      path <- dataFile dayName
      parseInput <$> readFile path
    it "part1" $ do
      part1 realData `shouldBe` 53386
    it "part2" $ do
      part2 realData `shouldBe` 53312
