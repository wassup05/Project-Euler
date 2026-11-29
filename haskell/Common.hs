module Common 
    (
        fsqrt,
        fibList,
        fib,
        factorial,
        isPrime,
        factors,
        primeFactors,
        primeList,
        isPalindrome,
        base,
        slice
    ) where

import Data.List
import Numeric
import Data.Char

-- floored sqrt (quite useful)
fsqrt n = floor $ sqrt $ fromIntegral n

-- List of fibonacci numbers
fibList = 1 : 1 : zipWith (+) fibList (drop 1 fibList)

-- ith fibonacci number
fib i = fibList !! (i + 1)

-- n!
factorial n = product [2..n]

isPrime n = n > 1 && null [x | x <- [2 .. (fsqrt n)], mod n x == 0]

factors n = concat [if x*x == n then [x] else [x, div n x] | x <- [1 .. (fsqrt n)], mod n x == 0]

primeFactors n = filter isPrime $ factors n

-- TODO: Can be improved with sieve of Eratosthenes
primeList = filter isPrime (2:[3,5..])

-- TODO: Looks hacky
isPalindrome n = let s = show n in s == reverse s

base b n = showIntAtBase b intToDigit n ""

slice i len xs = take len $ drop i xs
