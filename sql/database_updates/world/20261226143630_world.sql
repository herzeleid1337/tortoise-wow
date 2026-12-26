-- Master of Arms: restrict each weapon passive to the two-handed subclass.
-- Polearm Master already uses only the polearm mask (64).
UPDATE `spell_template`
SET `equippedItemSubClassMask` = 2
WHERE `entry` BETWEEN 51659 AND 51663 AND `equippedItemClass` = 2; -- Axe Master

UPDATE `spell_template`
SET `equippedItemSubClassMask` = 32
WHERE `entry` BETWEEN 51645 AND 51649 AND `equippedItemClass` = 2; -- Mace Master

UPDATE `spell_template`
SET `equippedItemSubClassMask` = 256
WHERE `entry` BETWEEN 51664 AND 51668 AND `equippedItemClass` = 2; -- Sword Master
