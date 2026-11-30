module Util.Parser where

strToListStr :: String -> IO [String]
strToListStr fname = do
  xs <- readFile fname
  pure $ lines xs
