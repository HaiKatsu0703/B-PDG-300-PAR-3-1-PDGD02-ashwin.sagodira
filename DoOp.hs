myLength :: [a] -> Int
myLength (_:a) = 1 + myLength a
myLength [] = 0

myElem :: Eq a => a -> [a] -> Bool
myElem c [] = False
myElem c k@(z : zs)
  | c == z = True
  | otherwise = myElem c zs