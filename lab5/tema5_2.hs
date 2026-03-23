import Data.Char (toUpper, toLower)
import System.Environment (getArgs)
main = do
    args <- getArgs
    let filename = args !! 0
        mode     = args !! 1
    content <- readFile filename
    case mode of
        "u" -> putStrLn (map toUpper content)
        "l" -> putStrLn (map toLower content)