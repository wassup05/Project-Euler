module Common 
    (
        fibList,
        fib,
        isPrime,
        factors,
        primeFactors,
        primeList,
        isPalindrome,
        slice
    )
where

-- List of fibonacci numbers
fibList = 1 : 1 : zipWith (+) fibList (drop 1 fibList)

-- ith fibonacci number
fib i = fibList !! (i + 1)

isPrime n = n > 1 && null [x | x <- [2 .. (round $ sqrt $ fromIntegral n)], mod n x == 0]

factors n = concat [if x*x == n then [x] else [x, div n x] | x <- [1 .. (floor $ sqrt $ fromIntegral n)], mod n x == 0]

primeFactors n = filter isPrime $ factors n

primeList = filter isPrime (2:[3,5..])

isPalindrome n = let s = show n in s == reverse s

slice i len xs = take len $ drop i xs
