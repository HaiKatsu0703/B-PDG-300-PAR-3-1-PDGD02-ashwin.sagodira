import System.Posix.Internals (puts)
myLength :: [a] -> Int
myLength (_:a) = 1 + myLength a
myLength [] = 0

myHead :: [a] -> a
myHead (a:_) = a
myHead [] = error "The list is empty"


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


-------Task07-------
isDigit :: [Char] -> Bool
isDigit [] = False
isDigit (str:strx)  = case (myElem str ['1', '2', '3', '4', '5', '6', '7', '8', '9', '-'], strx) of
  (True, []) -> True
  (True, strx) -> isDigit strx
  (False, strx) -> False


readInt :: [Char] -> Maybe Int
readInt str = if isDigit str then Just (read str) else Nothing



-------Task08-------
--getLineLength :: IO Int
--getLineLength = do
--  str <- getLine
--  Just myLength str
