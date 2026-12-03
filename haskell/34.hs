import Common (factorial)

-- I didn't wanna use `show`
factorialSumOfDigits :: Integer -> Integer
factorialSumOfDigits x
    | x == 0 = 0
    | otherwise = factorial (x `mod` 10) + factorialSumOfDigits (floor $ (fromIntegral x) / 10)

sol = [n | n <- [3..], n == factorialSumOfDigits n]
