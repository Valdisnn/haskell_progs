import Data.Char (isAlphaNum)
getAlphaNum [] = []
getAlphaNum xs =
    let word = takeWhile isAlphaNum (dropWhile (not . isAlphaNum) xs)
        rest = dropWhile (not . isAlphaNum) xs
        next = dropWhile isAlphaNum rest
    in if null word
       then []
       else word : getAlphaNum next

main = do
    content <- readFile "word.txt"
    let result = getAlphaNum content
    mapM_ putStrLn result