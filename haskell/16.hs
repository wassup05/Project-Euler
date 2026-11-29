import Data.Char

sol = sum [digitToInt s | s <- show (2^1000)]
