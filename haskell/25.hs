import Common
import Data.List (elemIndex, find)

sol = ([f | f <- fibList, length (show f) >= 1000] !! 0) `elemIndex` fibList
