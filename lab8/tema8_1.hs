main = do
    content <- readFile "matrix.txt"
    let matrix = map (map read . words) (lines content)
        colSums = foldr1 (zipWith (+)) matrix
    putStrLn "Суммы столбцов:"
    print colSums