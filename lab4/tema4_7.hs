spiskvat n = [x*x | x <- [1..n]]
fact 0 = 1
fact x = fact (x-1) * x
spisfact n = [fact x | x <- [1..n]]
spisstepdvoik n = [2^x | x <- [1..n]]
treugferma n = [(x*(x+1)) `div` 2 | x <- [1..n]]
piramferma n = [(x*(3*x-1)) `div` 2 | x <- [1..n]]