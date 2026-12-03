import Data.Char (intToDigit)
import Data.List

isSame :: Integer -> Integer -> Bool
isSame x y = sort (show x) == sort (show y)

isSameList :: [Integer] -> Bool
isSameList xs = (isSame (xs !! 0) (last xs)) && (and (zipWith (\x y -> (isSame x y)) xs (drop 1 xs)))

sol = take 1 [x | x <- [1..], isSameList [n*x | n <- [1..6]]]
