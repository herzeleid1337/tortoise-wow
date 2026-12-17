-- Restore the base Dual Wield level and price at regular warrior trainers.
UPDATE `npc_trainer`
SET `reqlevel` = 20, `spellcost` = 4000
WHERE `spell` = 1424 AND `entry` IN (
    913, 914, 985, 1229, 1901, 2131, 3041, 3042, 3043, 3063, 3169, 3353, 3354, 3408,
    3598, 4087, 4089, 4593, 4594, 4595, 5113, 5114, 5479, 5480, 7315, 8141, 80104, 80247
);

-- Restore the missing Dual Wield lesson at Grizzie the Enforcer.
INSERT INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
SELECT 80104, 1424, 4000, 0, 0, 20
WHERE NOT EXISTS (
    SELECT 1 FROM `npc_trainer` WHERE `entry` = 80104 AND `spell` = 1424
);

-- Restore the base Dual Wield level and price at regular rogue trainers.
UPDATE `npc_trainer`
SET `reqlevel` = 10, `spellcost` = 300
WHERE `spell` = 1424 AND `entry` IN (
    917, 918, 1234, 1411, 2130, 3170, 3327, 3328, 3401, 3599, 4163,
    4214, 4215, 4582, 4583, 4584, 5165, 5166, 5167, 13283, 80106, 80248
);

-- Give Twinkie Boomstick the standard hunter curriculum used by Ormak Grimshot.
INSERT INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
SELECT 80856, `source`.`spell`, `source`.`spellcost`, `source`.`reqskill`, `source`.`reqskillvalue`, `source`.`reqlevel`
FROM `npc_trainer` AS `source`
WHERE `source`.`entry` = 3352 AND NOT EXISTS (
    SELECT 1 FROM `npc_trainer` AS `target`
    WHERE `target`.`entry` = 80856 AND `target`.`spell` = `source`.`spell`
);
