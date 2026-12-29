module Main where
    import DataObject
    
    main :: IO ()
    main = do
        let alice = Person{
            personName = "Alice",
            personEmail = "alice@gmail.com",
            personAge = 25
        }

        print alice
        putStrLn (personName alice)
        print (personAge alice)
        let olderAlice = birthday alice
        print (personAge olderAlice)

        let venkat = Person{
            personName = "Venkat",
            personEmail = "venkat@gmail.com",
            personAge = 30
        }

        putStrLn (greetPerson venkat)

      