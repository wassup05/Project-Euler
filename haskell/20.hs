import Common
import Data.Char

sol = sum [digitToInt s | s <- show $ factorial 100]
