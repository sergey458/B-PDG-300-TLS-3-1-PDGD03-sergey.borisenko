{-  
-- EPITECH PROJECT, 2023
-- Haskell Pool Day 3
-- File description:
-- Haskell Pool Day 3
-}  

data Tree a = Empty | Node (Tree a) a (Tree a) deriving (Show)

--addInTree :: Ord a => a -> Tree a -> Tree a
--addInTree a Empty = Node Empty a Empty
--addInTree a (Node l val r) = 