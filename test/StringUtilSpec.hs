module StringUtilSpec (spec) where

import Test.Hspec
import Util.StringUtil (replace)

spec :: Spec
spec = describe "replace" $ do
  it "returns input unchanged when there are no matches" $ do
    replace ("cat", "dog") "hello world" `shouldBe` "hello world"

  it "replaces all non-overlapping matches from left to right" $ do
    replace ("one", "1") "one two one three one" `shouldBe` "1 two 1 three 1"

  it "uses non-overlapping semantics for potentially overlapping patterns" $ do
    replace ("aa", "b") "aaaaa" `shouldBe` "bba"

  it "returns input unchanged when old pattern is empty" $ do
    replace ("", "X") "abc" `shouldBe` "abc"
