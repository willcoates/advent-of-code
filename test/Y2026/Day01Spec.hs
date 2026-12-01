module Y2026.Day01Spec (spec) where

import Test.Hspec
import Y2026.Day01

spec :: Spec
spec = do
    describe "part1" $ do
        let part1 = fst . solve
        it "returns 186276 when given the sample input" $ do
            part1 sampleInput `shouldBe` 186276
        
        it "returns multiple when given just 3 ids" $ do
            let input = unlines
                    [ "1"
                    , "2"
                    , "3"
                    ]
            part1 input `shouldBe` 6

        it "includes most common 3 ids when given multiple" $ do
            let input = unlines
                    [ "2"
                    , "5"
                    , "2"
                    , "4"
                    , "5"
                    , "4"
                    , "6"
                    ]
            part1 input `shouldBe` 40

    describe "part2" $ do
        let part2 = snd . solve
        it "returns 193050 when given the sample input" $ do
            part2 sampleInput `shouldBe` 193050
        
        it "returns multiple when given just 3 ids" $ do
            let input = unlines
                    [ "1"
                    , "2"
                    , "3"
                    ]
            part2 input `shouldBe` 6

        it "includes least common 3 ids when given multiple" $ do
            let input = unlines
                    [ "2"
                    , "7"
                    , "5"
                    , "2"
                    , "4"
                    , "9"
                    , "5"
                    , "4"
                    , "6"
                    ]
            part2 input `shouldBe` 378

sampleInput :: String
sampleInput =
    unlines
    [ "57"
    , "57"
    , "55"
    , "57"
    , "76"
    , "78"
    , "57"
    , "45"
    , "43"
    , "78"
    , "43"
    , "76"
    , "43"
    , "78"
    , "57"
    , "45"
    , "57"
    , "76"
    , "43"
    , "43"
    , "76"
    ]