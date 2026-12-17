-- Set the base trainer price of Expert Survival to 20 silver.
UPDATE `npc_trainer`
SET `spellcost` = 2000
WHERE `spell` = 46055;

-- Restore character-level requirements for ranks already taught by trainers.
-- Apprentice Survival follows the same level requirement as the other Apprentice ranks.
UPDATE `npc_trainer`
SET `reqlevel` = 5
WHERE `spell` IN (2020, 2155, 2275, 2372, 2551, 2581, 3279, 3911, 4039, 7414, 7733, 8615, 46051);

UPDATE `npc_trainer`
SET `reqlevel` = 10
WHERE `spell` IN (2021, 2154, 2280, 2373, 2582, 3280, 3412, 3912, 4040, 7415, 7734, 8619);

-- Expert and Artisan ranks learned from books or quests are outside the trainer lists.
UPDATE `npc_trainer`
SET `reqlevel` = 20
WHERE `spell` IN (3465, 3539, 3568, 3571, 3812, 3913, 4041, 7416, 8620);

UPDATE `npc_trainer`
SET `reqlevel` = 35
WHERE `spell` IN (9786, 10249, 10663, 10769, 11612, 11994, 12181, 12657, 13921);

-- Sylvan Gemcrafter uses a personal list instead of the shared Jewelcrafting templates.
UPDATE `npc_trainer`
SET `reqlevel` = CASE `spell`
    WHEN 30219 THEN 5
    WHEN 30223 THEN 10
    WHEN 30225 THEN 20
    WHEN 30227 THEN 35
END
WHERE `entry` = 22220 AND `spell` IN (30219, 30223, 30225, 30227);

-- Store undiscounted Classic trainer prices. The core applies reputation discounts.
UPDATE `npc_trainer`
SET `spellcost` = 10
WHERE `spell` = 2020 AND `spellcost` = 9;

UPDATE `npc_trainer`
SET `spellcost` = 500
WHERE `spell` IN (2021, 2280, 3912, 4040) AND `spellcost` = 450;

UPDATE `npc_trainer`
SET `spellcost` = 5000
WHERE `spell` IN (3539, 3568, 3913, 4041) AND `spellcost` = 4500;

UPDATE `npc_trainer`
SET `spellcost` = 50000
WHERE `spell` IN (11612, 12657) AND `spellcost` = 45000;
