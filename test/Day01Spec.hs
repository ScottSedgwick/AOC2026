module Day01Spec (spec) where

import Test.Hspec
import Day01.Lib

spec :: Spec
spec = do
  describe (dayName <> " Test") $ do
    testData <- runIO $ parse testFile
    it "part1" $ do
      part1 testData `shouldBe` 209
    it "part2" $ do
      part2 testData `shouldBe` 281
  describe "Day01 Data" $ do
    realData <- runIO $ parse dataFile
    it "part1" $ do
      part1 realData `shouldBe` 53386
    it "part2" $ do
      part2 realData `shouldBe` 53312
