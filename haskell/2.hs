import Common

n = 4000000
sol = sum [x | x <- (takeWhile (<= n) fibList), even x]
