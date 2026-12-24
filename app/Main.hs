module Main where

    double :: Int -> Int
    double x = x * 2

    greet :: String -> String
    greet name = "Hello, " ++ name ++ "!"

    main :: IO ()
    main = do
        print(double 5)
        putStrLn(greet "Alice")
