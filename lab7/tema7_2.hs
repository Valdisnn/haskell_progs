import System.Environment (getArgs)

main = do
    args <- getArgs
    let filename = args !! 0
    content <- readFile filename
    let numbered = zip [1..] (lines content)
    mapM_ (\(n, l) -> putStrLn (show n ++ " " ++ l)) numbered