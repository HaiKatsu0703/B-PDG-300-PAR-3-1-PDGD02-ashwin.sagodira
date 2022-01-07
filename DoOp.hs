myLength :: [a] -> Int
myLength (_:a) = 1 + myLength a
myLength [] = 0


-------Task01-------
myElem :: Eq a => a -> [a] -> Bool
myElem c [] = False
myElem c (z:zs)
  | c == z = True
  | otherwise = myElem c zs


-------Task02-------
safeDiv :: Int -> Int -> Maybe Int
safeDiv 0 _ = Nothing
safeDiv _ 0 = Nothing
safeDiv i k = Just (i `div` k)


-------Task03-------
safeNth :: [a] -> Int -> Maybe a
safeNth  k@(z:zs) n
    | n >= myLength k = Nothing
    | n < 0 = Nothing
    | n > 0 = safeNth zs (n - 1)
    | otherwise = Just z


-------Task04-------
safeSucc :: Maybe Int -> Maybe Int
safeSucc (Just a) = Just (a + 1)


-------Task05-------
myLookup :: Eq a => a -> [(a, b)] -> Maybe b
myLookup x ((a, b):zs)
  | a == x = Just b
  | otherwise = myLookup x zs
myLookup x [] = Nothing


-------Task06-------
maybeDo :: (a -> b -> c) -> Maybe a -> Maybe b -> Maybe c
maybeDo test  Nothing a = Nothing
maybeDo test a Nothing = Nothing

--isitDigit :: [Char] -> Bool
--isitDigit str

--readInt :: [Char] -> Maybe Int
--readInt x
--  | x < 0 = Nothing
--  | x > 9 = Nothing
--  | otherwise = Just x