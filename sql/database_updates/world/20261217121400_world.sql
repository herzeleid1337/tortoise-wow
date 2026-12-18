-- Match Gennia Runetotem's Faerie Fire (Feral), rank 1, to the other druid trainers.
UPDATE `npc_trainer`
SET `reqlevel` = 28, `spellcost` = 5000
WHERE `entry` = 3064 AND `spell` = 47329;

-- Bring Pyroblast, rank 6, and Mortal Strike, rank 2, in line with comparable talent ranks.
UPDATE `npc_trainer` AS `lesson`
INNER JOIN `creature_template` AS `trainer` ON `trainer`.`entry` = `lesson`.`entry`
INNER JOIN (
    SELECT 13015 AS `spell`, 8 AS `trainer_class`, 1400 AS `spellcost` -- Pyroblast, rank 6
    UNION ALL SELECT 21555, 1, 2000 -- Mortal Strike, rank 2
) AS `price` ON `price`.`spell` = `lesson`.`spell`
    AND `price`.`trainer_class` = `trainer`.`trainer_class`
SET `lesson`.`spellcost` = `price`.`spellcost`
WHERE `trainer`.`trainer_type` = 0
  AND (`trainer`.`npc_flags` & 16) <> 0
  AND `lesson`.`spellcost` <> `price`.`spellcost`;
