import Common

sol = sum [ i | i <- [1..999999], isPalindrome i, isPalindrome (base 2 i)]
