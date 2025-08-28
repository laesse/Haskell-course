-- Exercise 2 (Hard)
-- We now have created our own linked list and want to reimplement some std functions

data MyList a = Node a (MyList a) | Empty deriving (Show)

toList :: MyList a -> [a]
toList = error "todo"

prepend :: a -> MyList a -> MyList a
prepend = error "todo"

myHead :: MyList a -> Maybe a
myHead = error "todo"

myTail :: MyList a -> Maybe (MyList a)
myTail = error "todo"

myReverse :: MyList a -> MyList a
myReverse = error "todo"

myFilter :: (a -> Bool) -> MyList a -> MyList a
myFilter = error "todo"

myMap :: (a -> b) -> MyList a -> MyList b
myMap = error "todo"
