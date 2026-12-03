-- Assumes the list is sorted in ascending order
inSortedList :: Ord a => a -> [a] -> Bool
inSortedList x xs = last (takeWhile (<=x) xs) == x

tn :: Integer -> Integer
tn n = n*(n+1) `div` 2

pn :: Integer -> Integer
pn n = n*(3*n-1) `div` 2

pns = [pn n | n <- [1..]]

hn :: Integer -> Integer
hn n = n*(2*n-1)

hns = [hn n | n <- [1..]]

sol = last $ take 3 [(n, tn n, hn n, pn n) | n <- [1..], (tn n `inSortedList` pns) && (tn n `inSortedList` hns)]
