module FunctionCompz where
    import Data.Char (toUpper)

    -- Function composition example
   
    main :: IO ()
    main = do
        print( (+1) . (*2) $ 5 ) -- Output: 11
        print( map ((*2) . (+1)) $ [1, 2, 3, 4, 5])
        
        -- String operation
        let shout = map toUpper . filter (/= ' ')
        putStrLn $ shout "hello world" -- Output: "HELLOWORLD"