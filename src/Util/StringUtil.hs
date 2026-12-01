module Util.StringUtil (replace) where

import Data.List (stripPrefix)

replace :: (String, String) -> String -> String
replace (old, new) = go
  where
    go [] = []
    go s@(x : xs)
      | null old = s
      | Just rest <- stripPrefix old s = new ++ go rest
      | otherwise = x : go xs
