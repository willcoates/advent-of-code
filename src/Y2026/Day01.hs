module Y2026.Day01 (part1, part2) where 

import Data.List (sortOn)
import Data.Ord (Down(..))
import qualified Data.Map.Strict as Map

countEntries :: Ord a => [a] -> Map.Map a Int
countEntries = foldl' countEntries' Map.empty

countEntries' :: Ord a => Map.Map a Int -> a -> Map.Map a Int
countEntries' counts entry = Map.insertWith (+) entry 1 counts

part1 :: String -> Int
part1 input = do
    let ids = read <$> lines input
    let countedIds = countEntries ids
    let topValues = map fst $ take 3 $ sortOn (Down . snd) $ Map.toList countedIds
    product topValues

part2 :: String -> Int
part2 input = do
    let ids = read <$> lines input
    let countedIds = countEntries ids
    let topValues = map fst $ take 3 $ sortOn (snd) $ Map.toList countedIds
    product topValues
