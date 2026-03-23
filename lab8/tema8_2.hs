main = do
    content <- readFile "matrix.txt"
    let matrix = map (map read . words) (lines content)
        diag = [matrix !! i !! i | i <- [0..length matrix - 1]]
        diagSum = sum diag
    print diagSum