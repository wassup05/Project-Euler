-- u = 500 gives the answer
-- TODO: How to make this better?
sol u = take 1 [(a,b,c) | a <- [1..u], b <- [(a+1)..u], c <- [(b+1)..u], a^2 + b^2 == c^2, a + b + c == 1000]
