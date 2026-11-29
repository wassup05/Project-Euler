import Common

triangle n = (n*(n+1)) `div` 2

sol = head [t | n <- [1..], let t = triangle n, (length $ factors t) > 500]
