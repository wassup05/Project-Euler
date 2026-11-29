-- TODO: exceeds the time limit of 60s

collatz :: Integer -> [Integer]
collatz n = aux n [n]
    where
        aux n chain
            | n == 1 = reverse chain
            | even n = let c = div n 2 in aux c (c:chain)
            | otherwise = let c = 3*n + 1 in aux c (c:chain)

collatzChainLen :: Integer -> Integer
collatzChainLen n = aux n 0
    where
        aux n count
            | n == 1 = c
            | even n = aux (div n 2) c
            | otherwise = aux (3*n + 1) c
                where c = count + 1

sol = aux 1 0 0
    where
        aux n maxn maxLen
            | n >= 1000000 = (maxn, maxLen)
            | len > maxLen = aux (n+1) n len
            | otherwise = aux (n+1) maxn maxLen
                where len = collatzChainLen n
