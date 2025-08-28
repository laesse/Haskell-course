------------------------------------------------------------
-- 1. Hello World
------------------------------------------------------------

------------------------------------------------------------
-- 2. Values & Immutability
------------------------------------------------------------
-- In TS:
--   let x = 5;
--   // ...
--   // 200 lines of createFeedEntryConversation function
--   // ...
--   x = 6; // mutation of x :-(
--   // ...
--   // 500 more lines of createFeedEntryConversation function
--   // ...
--   foo = 74 + x - 2; // x can be whatever because of mutability
-- In Haskell, values are immutable by default.

------------------------------------------------------------
-- 3. Functions
------------------------------------------------------------
-- TS: const add = (a: number, b: number): number => a + b;
-- Haskell:

------------------------------------------------------------
-- 4. Types
------------------------------------------------------------
-- Type annotations (similar to TS).
-- Fill in the type for "add":

-- was folgt daraus?
-- partial accplication

------------------------------------------------------------
-- 5. Lists
------------------------------------------------------------
-- TS: let numbers = [1,2,3];
-- Haskell:

-- Try a few operations:
-- head numbers
-- tail numbers
-- numbers ++ [4,5]

------------------------------------------------------------
-- 6. Higher-Order Functions
------------------------------------------------------------
-- TS: numbers.map(x => x * 2)
-- Haskell:

-- TS: numbers.filter(x => x % 2 === 0)
-- Haskell:

------------------------------------------------------------
-- 7. Maybe (Optional values)
------------------------------------------------------------
-- In TS we might have "number | null".
-- In Haskell, we use "Maybe".

------------------------------------------------------------
-- 8. Defining Data Types
------------------------------------------------------------
-- TS:
--   type Shape = { kind: "circle", r: number }
--              | { kind: "rect", w: number, h: number }
--
-- Haskell:

data Shape
  = Circle {radius :: Float}
  | Rect {w :: Float, h :: Float}
  deriving (Show)

-- Now write a function to compute area:

------------------------------------------------------------
-- 9. Simple recursion
------------------------------------------------------------
-- sum up the areas of all the shapes in this array
-- TS:
--    myShapes.map(area).reduce((a, b) => a + b, 0); // or Math.sum when it will be added to the standard.
--
-- imperative
--    let sum = 0;
--    for (const myShape in myShapes) {
--       sum += area(myShape);
--    }
-- Haskell:

myShapes = [(Circle 12), (Rect 10 20), (Circle 12)]

-- 9.1 use the std libarary sum and map

-- 9.2 implement your own sum and map

------------------------------------------------------------
-- 10. IO & Putting It Together
------------------------------------------------------------
-- Let's write a small interactive program:
-- Ask the user for their name and greet them.
-- Hint: use getLine and putStrLn.

-- greet

-- main
