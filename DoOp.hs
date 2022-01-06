main = do
    return []

myLength :: [a] -> Int
myLength (_:a) = 1 + myLength a
myLength [] = 0

myElem :: Eq a => a -> [a] -> Bool
myElem c [] = False
myElem c k@(z : zs)
  | c == z = True
  | otherwise = myElem c zs

safeDiv :: Int -> Int -> Maybe Int
safeDiv 0 _ = Nothing
safeDiv _ 0 = Nothing
safeDiv i k = Just (i `div` k)