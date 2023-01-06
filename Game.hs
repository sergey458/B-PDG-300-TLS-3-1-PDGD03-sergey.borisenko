{-  
-- EPITECH PROJECT, 2023
-- Haskell Pool Day 3
-- File description:
-- Haskell Pool Day 3
-} 

data Item = Sword | Bow | MagicWand deriving (Eq)

instance Show Item where
   show Sword = "sword"
   show Bow = "bow"
   show MagicWand = "magic wand"

data Mob = Mummy | Skeleton Item | Witch (Maybe Item) deriving (Eq, Show)

--data Skeleton Item | Witch Maybe Item
--instance Show Mob where
--   show Mummy = "mummy"
--   show Skeleton = "skeleton"
--   show Witch = "witch"
