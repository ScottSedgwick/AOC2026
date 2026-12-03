module Util.StringUtil (replace, strip) where

import Data.Char (isSpace)
import Data.List (dropWhileEnd, stripPrefix)

replace :: (String, String) -> String -> String
replace (old, new) = go
  where
    go [] = []
    go s@(x : xs)
      | null old = s
      | Just rest <- stripPrefix old s = new ++ go rest
      | otherwise = x : go xs

strip :: String -> String
strip = dropWhileEnd isSpace . dropWhile isSpace
