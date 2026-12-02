module Day01Spec (spec) where

import Day01Lib (DataType, dayName)
import Util.AocDay(AocDay(..))
import Util.DataFiles (dataFile, testFile)
import Test.Hspec

spec :: Spec
spec = do
  describe (dayName <> " Test") $ do
    raw <- runIO (testFile dayName >>= readFile)
    let testData = parseInput raw :: DataType
    it "part1" $ part1 testData `shouldBe` 186276
    it "part2" $ part2 testData `shouldBe` 193050
  describe (dayName <> " Data") $ do
    raw <- runIO (dataFile dayName >>= readFile)
    let realData = parseInput raw :: DataType
    it "part1" $ part1 realData `shouldBe` 689672100
    it "part2" $ part2 realData `shouldBe` 157068288
