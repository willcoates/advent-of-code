module Main (main) where

import Y2026.Day01
import System.Environment (getArgs)
import System.Exit (die)

main :: IO ()
main = do
    args <- getArgs
    case args of
        [filePath] -> do
            contents <- readFile filePath
            let result = part1 contents
            print result
        _ -> die "Arguments: <file-path>"
