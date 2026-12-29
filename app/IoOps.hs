module IOOps where

    main :: IO()
    main = do
        putStrLn "What is your name?"
        name <- getLine
        putStrLn "What is your age?"
        ageStr <- getLine
        let age = read ageStr :: Int
        let yearsLeft = 100 - age
        let message = "Hello, "++ name ++ "! You are " ++ show age ++ " years old. You have " ++ show yearsLeft ++ " years left until you turn 100."
        
        putStrLn message
        
