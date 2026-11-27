divlist n = takeWhile (== True) [mod n x == 0 | x <- [1..20]]
sol = take 2 [x | x <- [0,20..], length (divlist x) == 20]
