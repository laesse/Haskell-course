data Shape
  = Circle Double
  | Rectangle Double Double
  | Triangle Double Double
  | Smth Double Double
  deriving (Show)

area :: Shape -> Double
area (Circle r) = pi * r * r
area (Rectangle w h) = w * h
area (Triangle base height) = 0.5 * base * height

describe :: Shape -> String
describe s = "Area is " ++ show (area s)

main :: IO ()
main = do
  print $ describe (Circle 3)
  print $ describe (Rectangle 4 5)
  print $ describe (Triangle 3 6)
  print $ describe (Smth 3 6)

myFunction :: t -> t
myFunction param1 = param1

myFunc = id

-- useing tuples as argument lists :-(
add :: (Integer, Integer) -> Integer
add (a, b) = a + b

add2 :: Integer -> Integer
add2 a = a + 2

add2Alt :: Integer -> Integer
add2Alt a = add (2, a)

-- what a haskel programmer realy does
addC :: Integer -> Integer -> Integer
addC a b = a + b

add2C :: Integer -> Integer
add2C = addC 2

-- for all numeric types ;-)
addNum :: (Num a) => a -> a -> a
addNum a b = a + b

-- sidenote + is also a function
myAdd = (+)

-- sidenote2 I can define my own operators
(&) a b = a + b

--
-- ####
-- lists
-- ####

myList :: [Integer]
myList = [1, 2, 3, 4]

-- or
myList2 = [1 .. 4]

sum_ :: [Integer] -> Integer
sum_ [] = 0
sum_ (a : rest) = a + sum_ rest

sumTco :: Integer -> [Integer] -> Integer
sumTco acc [] = acc
sumTco acc (a : rest) = sumTco (acc + a) rest

sumTco0 = sumTco 0

sumFoldr :: [Integer] -> Integer
sumFoldr = foldr addC 0

add2List :: [Integer] -> [Integer]
add2List list = map (2 +) list
