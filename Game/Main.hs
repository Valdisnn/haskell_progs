module Main (main) where

import System.Exit        (exitSuccess)
import System.Environment (getArgs)

type Grid = [[Char]]

alive :: Char
alive = '#'

dead :: Char
dead = '.'

neighbours :: Grid -> Int -> Int -> Int
neighbours g r c = length
    [ () | dr <- [-1,0,1], dc <- [-1,0,1],
      not (dr==0 && dc==0),
      let nr=r+dr, let nc=c+dc,
      nr>=0, nr<length g,
      nc>=0, nc<length (head g),
      g!!nr!!nc == alive ]

step :: Grid -> Grid
step g =
    [ [ cell r c | c <- [0..cols-1] ] | r <- [0..rows-1] ]
  where
    rows   = length g
    cols   = length (head g)
    cell r c =
        let n = neighbours g r c
        in if g!!r!!c == alive
            then if n==2||n==3 then alive else dead
            else if n==3       then alive else dead

loop :: Int -> Grid -> IO ()
loop gen g = do
    putStrLn ("Generation: " ++ show gen)
    mapM_ putStrLn g
    putStrLn "Enter = next | quit = exit"
    input <- getLine
    case input of
        "quit" -> putStrLn "Goodbye!" >> exitSuccess
        _      -> loop (gen+1) (step g)

main :: IO ()
main = do
    args <- getArgs
    case args of
        [scene] -> do
            putStrLn ("=== Game of Life === " ++ scene)
            contents <- readFile scene
            let g = filter (not.null) (lines contents)
            if null g
                then putStrLn "Error: empty file"
                else loop 0 g
        _ -> putStrLn "Usage: life <scene-file>"