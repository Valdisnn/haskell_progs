main = do
    contentM <- readFile "matrix.txt"
    contentV <- readFile "vector.txt"
    let matrix = map (map read . words) (lines contentM)
        vector = map read (words contentV)
        result = map (sum . zipWith (*) vector) matrix
    writeFile "result.txt" (unlines (map show result))
    mapM_ print result