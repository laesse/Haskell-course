-- Exercise 1 (Medium)
-- Write a function safeLast that returns the last element of a list
-- but safely, using Maybe (like "number | null" in TypeScript).
--
-- Examples:
--   safeLast []       == Nothing
--   safeLast [1,2,3]  == Just 3
--
--
-- tip: there is a way to reverse the order of the list

safeLast :: [a] -> Maybe a
safeLast list = error "todo"
