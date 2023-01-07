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

createMummy :: Mob
createMummy = Mummy

createArcher :: Mob
createArcher = Skeleton Bow

createKnight :: Mob
createKnight = Skeleton Sword

createWitch :: Mob
createWitch = Witch Nothing

createSorceress :: Mob
createSorceress = Witch (Just MagicWand)

create :: String -> Maybe Mob
create "mummy" = Just createMummy
create "doomed archer" = Just createArcher
create "dead knight" = Just createKnight
create "witch" = Just createWitch
create "sorceress" = Just createSorceress
create other = Nothing

equip :: Item -> Mob -> Maybe Mob
equip Sword (Skeleton _) = Just createKnight
equip Bow (Skeleton _) = Just createArcher
equip Sword (Witch _) = Just (Witch (Just Sword))
equip Bow (Witch _) = Just (Witch (Just Bow))
equip MagicWand (Witch _) = Just createSorceress
equip _ _ = Nothing
