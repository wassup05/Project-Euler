import Common

sol = maximum [(xy,x,y) | x <- [1..999], y <- [1..999], let xy = x*y, isPalindrome xy]
