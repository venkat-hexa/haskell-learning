module Sumlist where

    describeList :: [Int] -> String
    describeList [] = "The lis is empty."
    describeList [x] = "The list has one element: " ++ show x
    describeList [x, y] = "The list has two elements: " ++ show x ++ " and " ++ show y
    describeList _ = "The list has many elements."

    sumList :: [Int] -> Int
    sumList [] = 0
    sumList (x:xs) = x + sumList xs

    main :: IO ()
    main = do
        let numbers = [1, 2, 3, 4, 5]
        putStrLn $ describeList numbers
        putStrLn $ "The sum of the list is: " ++ show (sumList numbers)