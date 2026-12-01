module Y2026.Day01Spec (spec) where

import Test.Hspec
import Y2026.Day01

spec :: Spec
spec = do
    describe "greet" $ do
        it "says greetings to Haskell" $ do
            greet "Haskell" `shouldBe` "Greetings Haskell!"
        
        it "says greetings to Nix" $ do
            greet "Nix" `shouldBe` "Greetings Nix!"