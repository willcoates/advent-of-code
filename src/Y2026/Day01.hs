module Y2026.Day01 (solve) where 

import Data.List (sortOn)
import Data.Ord (Down(..))
import qualified Data.Map.Strict as Map

countEntries :: Ord a => [a] -> Map.Map a Int
countEntries = foldl' countEntries' Map.empty

countEntries' :: Ord a => Map.Map a Int -> a -> Map.Map a Int
countEntries' counts entry = Map.insertWith (+) entry 1 counts

solve :: String -> (Int, Int)
solve input =
    let
        ids = read <$> lines input
        countedIds = countEntries ids
        leastCommonValues = map fst $ take 3 $ sortOn snd $ Map.toList countedIds
        mostCommonValues = map fst $ take 3 $ sortOn (Down . snd) $ Map.toList countedIds
    in
        (product mostCommonValues, product leastCommonValues)
