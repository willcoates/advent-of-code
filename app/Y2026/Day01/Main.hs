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
            let (part1, part2) = solve contents
            print part1
            print part2
        _ -> die "Arguments: <file-path>"
