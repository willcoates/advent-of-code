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
            let part1Result = part1 contents
            let part2Result = part2 contents
            print part1Result
            print part2Result
        _ -> die "Arguments: <file-path>"
