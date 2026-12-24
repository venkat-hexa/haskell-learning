import Data.Char
import Data.List(group, sort)
import qualified Data.Text as T
import qualified Data.Text.IO as TIO
import System.Environment


type Entry = (T.Text, Int)
type Vocabulary = [Entry]

extractVocab :: T.Text -> Vocabulary
extractVocab text = map buildEntry $ group $ sort ws
    where
        ws = map T.toCaseFold $ filter (not . T.null) $ map cleanWord $ T.words text
        buildEntry xs@(x:_) = (x, length xs)
        cleanWord = T.dropAround(not . isLetter)

printAllWords :: Vocabulary -> IO ()
printAllWords vocab = do
    putStrLn "All words:"
    TIO.putStrLn $ T.unlines $ map fst vocab

processTextFile :: FilePath -> IO ()
processTextFile fname = do
    text <- TIO.readFile fname
    let vocab = extractVocab text
    printAllWords vocab
    putStrLn $ "Total unique words: " ++ show (length vocab)

main :: IO ()
main = do
    args <- getArgs
    case args of 
        [fname] -> processTextFile fname
        _       -> putStrLn "Usage: vocab2 <filename>"






