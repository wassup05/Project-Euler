import Common

leftChop :: [a] -> [[a]]
leftChop xs = let l = length xs in [[xs !! i | i <- [n..(l - 1)]] | n <- [0..(l - 1)]]

rightChop :: [a] -> [[a]]
rightChop xs = reverse [[xs !! i | i <- [0..n]] | n <- [0..(length xs - 1)]]

-- drop to get rid of the initial number copies.
totalChop xs = (drop 1 (leftChop xs)) ++ (drop 1 (rightChop xs))

sol = sum (take 11 [p | p <- primeList, p > 7, and $ map (\x -> isPrime (read x)) (totalChop (show p))])
