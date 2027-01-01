-- Haskell - Medium

fibonacci :: Integer -> [Integer]
fibonacci limit = takeWhile (<= limit) fibs
  where
    fibs = 0 : 1 : zipWith (+) fibs (tail fibs)

main :: IO ()
main = do
  putStrLn "Enter the limit for Fibonacci numbers:"
  limit <- readLn
  putStrLn "Fibonacci numbers:"
  print (fibonacci limit)
