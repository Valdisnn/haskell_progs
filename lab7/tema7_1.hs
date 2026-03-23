import System.Environment (getArgs)
main = do
    args <- getArgs
    let file1 = args !! 0
        file2 = args !! 1
    content1 <- readFile file1
    content2 <- readFile file2
    let lines1 = lines content1
        lines2 = lines content2
        diff = [l | (l1, l2) <- zip lines1 lines2, let l = l1 ++ " | " ++ l2, l1 /= l2]
    mapM_ putStrLn diff