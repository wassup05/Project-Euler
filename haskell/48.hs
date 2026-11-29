series x = sum [n^n | n <- [1..x]]

sol = reverse $ take 10 $ reverse $ show $ series 1000
