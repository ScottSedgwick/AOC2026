module Day01Spec (spec) where

import Day01.Lib (dayName, dataFile, testFile, parseInput, part1, part2)
import Test.Hspec

spec :: Spec
spec = do
  describe (dayName <> " Test") $ do
    testData <- runIO $ do
      path <- testFile
      parseInput <$> readFile path
    it "part1" $ do
      part1 testData `shouldBe` 209
    it "part2" $ do
      part2 testData `shouldBe` 281
  describe "Day01 Data" $ do
    realData <- runIO $ do
      path <- dataFile
      parseInput <$> readFile path
    it "part1" $ do
      part1 realData `shouldBe` 53386
    it "part2" $ do
      part2 realData `shouldBe` 53312
