main = do
    content1 <- readFile "matrix1.txt"
    content2 <- readFile "matrix2.txt"
    let matrix1 = map (map read . words) (lines content1)
        matrix2 = map (map read . words) (lines content2)
        result  = zipWith (zipWith (+)) matrix1 matrix2
    writeFile "matrix3.txt" (unlines (map (unwords . map show) result))
    mapM_ print result