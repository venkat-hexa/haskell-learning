module DataObject where

    data Person = Person {
        personName :: String,
        personEmail :: String,
        personAge :: Int
    } deriving (Show, Eq)

    defaultPerson :: Person
    defaultPerson = Person {
        personName = "John Doe",
        personEmail = "john.doe@example.com",
        personAge = 30
    }

    birthday :: Person -> Person
    birthday p = p {
        personAge = personAge p + 1
    }    

    greetPerson :: Person -> String
    greetPerson p = "Hi, I'm"++ personName p ++ " and I'm " ++ show (personAge p) ++ " years old."
    

        

