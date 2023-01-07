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

data Mob = Mummy | Skeleton Item | Witch (Maybe Item) deriving (Eq)

instance Show Mob where
   show Mummy = "mummy"
   show (Skeleton Bow) = "doomed archer"
   show (Skeleton Sword) = "dead knight"
   show (Skeleton x) = "skeleton holding a " ++ (show x)
   show (Witch (Just MagicWand)) = "sorceress"
   show (Witch Nothing) = "witch"
   show (Witch (Just x)) = "witch holding a " ++ (show x)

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

class HasItem a where
   getItem :: a -> Maybe Item
   hasItem :: a -> Bool
   hasItem mob = getItem mob /= Nothing

instance HasItem Mob where
   getItem (Skeleton aa) = Just aa
   getItem (Witch (Nothing)) = Nothing
   getItem (Witch (Just aa)) = Just aa
   getItem (Mummy) = Nothing