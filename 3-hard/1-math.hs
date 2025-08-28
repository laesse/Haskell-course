-- Exercise 1 (Hard)
-- We have a type Expr that represents a Math Expression it can be:
--   - A number
--   - Addition of two expressions
--   - Multiplication of two expressions
--
-- a) Write an "eval" function to compute its value.
-- Example:
--   eval (Add (Num 2) (Mul (Num 3) (Num 4))) == 14
--
-- b) extend the Expr type with subtraction and division (handle the division by zero by returning 0)

data Expr = Num Float | Add Expr Expr | Mul Expr Expr

eval :: Expr -> Float
eval expr = error "todo"
