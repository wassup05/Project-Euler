powerSumOfDigits :: Integer -> Integer -> Integer
powerSumOfDigits x power
    | x == 0 = 0
    | otherwise = (x `mod` 10)^power + powerSumOfDigits (floor $ ((fromIntegral x) / 10)) power

sol = filter (\x -> x == powerSumOfDigits x 5) [1..]
