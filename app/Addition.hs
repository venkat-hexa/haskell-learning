module Addition where

    add :: Int -> Int -> Int
    add x y = x + y

    main :: IO ()
    main = do
        let a = 5
        let b = 10
        print(add a b)
        putStrLn $ "The sum of " ++ show a ++ " and " ++ show b ++ " is: " ++ show (add a b)
        -- currying example
        let addFive = add 5
        putStrLn $ "Adding 5 to 10 gives: " ++ show (addFive 10)
        -- map to add function
        print(map (add 10) [1..5])
        -- foldr example
        print(foldr (+) 0 [1..6])
        print(foldr max 0 [3, 1, 4, 1, 5, 9, 2, 6])
        -- cons operator example
        print(foldr (:) [] [1, 2, 3])

