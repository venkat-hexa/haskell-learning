module DataColor where

    data Color = Red | Green | Blue 

    instance Show Color where
        show Red = "red"
        show Green = "green"
        show Blue = "blue"

    instance Eq Color where
        Red == Red = True
        Green == Green = True
        Blue == Blue = True
        _ == _ = False

    favoriteColor :: Color -> String
    favoriteColor c
        | c == Red = "Your favorite color is red!"
        | c == Green = "Your favorite color is green!"
        | otherwise = "Nice Choice!"

    main :: IO ()
    main = do
        print Red
        print Green
        putStrLn (favoriteColor Red)
        putStrLn (favoriteColor Blue)


