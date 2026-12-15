-- Haskell - Easy

main :: IO ()
main = do
    putStr "Enter a number: "
    input <- getLine
    let number = read input :: Integer

    if number < 0
        then putStrLn "Factorial is not defined for negative numbers."
        else putStrLn ("Factorial of " ++ show number ++ " is " ++ show (factorial number))

factorial :: Integer -> Integer
factorial 0 = 1
factorial n = n * factorial (n - 1)
