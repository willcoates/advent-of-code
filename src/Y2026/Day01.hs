module Y2026.Day01 (solve) where 

import Data.List (sortOn)
import Data.Ord (Down(..))
import qualified Data.Map.Strict as Map

countEntries :: Ord a => [a] -> Map.Map a Int
countEntries = foldl' countEntries' Map.empty

countEntries' :: Ord a => Map.Map a Int -> a -> Map.Map a Int
countEntries' counts entry = Map.insertWith (+) entry 1 counts

top3By :: (Ord a) => ((Int, Int) -> a) -> [(Int, Int)] -> [Int]
top3By orderer = map fst . take 3 . sortOn orderer

solve :: String -> (Int, Int)
solve input =
    let ids = read <$> lines input
        entries = Map.toList $ countEntries ids
        mostCommonValues = top3By (Down . snd) entries
        leastCommonValues = top3By snd entries
    in (product mostCommonValues, product leastCommonValues)
