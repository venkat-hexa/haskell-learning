
safeDevide  :: Int -> Int -> Maybe Int
safeDevide _ 0 = Nothing
safeDevide x y = Just (x `div` y)

safeHead :: [a] -> Maybe a
safeHead [] = Nothing
safeHead (x:_) = Just x

describeResult :: Maybe Int -> String
describeResult Nothing = "The operation failed"
describeResult (Just n) = "The result is "++ show n

main :: IO ()
main = do
    print(safeDevide 10 2) -- Just 5
    print(safeDevide 10 0) -- Nothing
    
    putStrLn(describeResult (safeDevide 10 2)) -- "Just a value"
    putStrLn(describeResult (safeDevide 10 0)) -- "Nothing"

    print(safeHead ([1,2,3]))
    print (safeHead ([] :: [Int]))