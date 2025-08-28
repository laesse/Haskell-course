-- Exercise 2 (Medium)
-- statistics class is calling
-- you are given a list of unordered numbers find the average and the median values
--
-- a) avg
-- Examples:
--   myAvg []       == 0
--   myAvg [7,5,18]  == 10
--
-- b) median
-- Examples:
--   myMedian []       == 0
--   myMedian [7,5,20]  == 7
--   myMedian [10,7,5,20]  == 8.5
--
-- c) extra (optional)
-- try to understand the middle helper and rewrite it in typescript

-- helper
intToFloat :: (Integral a) => a -> Float
intToFloat = fromIntegral

-- helper
middle :: [a] -> [a]
middle [] = []
middle [x] = [x]
middle [x, y] = [x, y]
middle xs = middle (init $ tail xs)

myAvg :: [Float] -> Float
myAvg list = error "todo"

myMedian :: [Float] -> Float
myMedian list = error "todo"
