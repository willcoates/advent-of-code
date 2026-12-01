module Y2026.Day01 (part1, part2) where 

import Data.List (sortOn)
import Data.Ord (Down(..))
import qualified Data.Map.Strict as Map

countEntries :: Ord a => [a] -> Map.Map a Int
countEntries = foldl' countEntries' Map.empty

countEntries' :: Ord a => Map.Map a Int -> a -> Map.Map a Int
countEntries' counts entry = Map.insertWith (+) entry 1 counts

solve :: Ord a => ((Int, Int) -> a) -> String -> Int
solve comparer input =
    let
        ids = read <$> lines input
        countedIds = countEntries ids
        topValues = map fst $ take 3 $ sortOn comparer $ Map.toList countedIds
    in
        product topValues

part1 :: String -> Int
part1 = solve (Down . snd)

part2 :: String -> Int
part2 = solve snd
