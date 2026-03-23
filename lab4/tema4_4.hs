factorial 0 = 1
factorial n = factorial (n-1) * n
stepen (x, 0) = 1
stepen (x, y) = stepen (x, y-1) * x
fib 0 = 0
fib 1 = 1
fib x = fib (x-2) + fib (x-1)