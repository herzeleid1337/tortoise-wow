-- Restore trainer services for the existing class and riding trainers.
UPDATE `creature_template`
SET `npc_flags` = `npc_flags` | 16
WHERE `entry` IN (62428, 62863, 62976, 63075, 63084, 63097);

UPDATE `creature_template`
SET `npc_flags` = `npc_flags` | 16,
    `trainer_id` = 1
WHERE `entry` = 62183;

-- Give Elder Krasheen and Leyti Quicktongue the missing lessons from full class trainers.
INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
SELECT 62863, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`
FROM `npc_trainer`
WHERE `entry` = 3047;

INSERT IGNORE INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
SELECT 80106, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`
FROM `npc_trainer`
WHERE `entry` = 3401;

-- Mayten Boomrifle teaches Mail at the regular hunter level and price.
INSERT INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
VALUES (80105, 8738, 18000, 0, 0, 40)
ON DUPLICATE KEY UPDATE `spellcost` = VALUES(`spellcost`), `reqlevel` = VALUES(`reqlevel`);

-- Reshift is available at level 60 wherever it is already taught.
UPDATE `npc_trainer`
SET `reqlevel` = 60,
    `spellcost` = 40000
WHERE `spell` = 47380;

-- Set both lessons for the druid trainers with the full class curriculum.
INSERT INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
SELECT `trainer`.`entry`, `lesson`.`spell`, `lesson`.`spellcost`, 0, 0, `lesson`.`reqlevel`
FROM `creature_template` AS `trainer`
CROSS JOIN (
    SELECT 47325 AS `spell`, 28000 AS `spellcost`, 54 AS `reqlevel` -- Savage Bite
    UNION ALL SELECT 47329, 5000, 28 -- Faerie Fire (Feral), rank 1
) AS `lesson`
WHERE `trainer`.`entry` IN (
    3033, 3034, 3036, 3602, 4217, 4218, 4219, 5504, 5505, 5506, 8142, 9465, 12042, 63075, 63084
)
ON DUPLICATE KEY UPDATE `spellcost` = VALUES(`spellcost`), `reqlevel` = VALUES(`reqlevel`);

-- Teach Slam ranks 1–5 and Intervene at regular warrior trainers, including Ragnaz.
INSERT INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
SELECT `trainer`.`entry`, `lesson`.`spell`, `lesson`.`spellcost`, 0, 0, `lesson`.`reqlevel`
FROM `creature_template` AS `trainer`
CROSS JOIN (
    SELECT 1482 AS `spell`, 3000 AS `spellcost`, 18 AS `reqlevel` -- Slam, rank 1
    UNION ALL SELECT 8821, 11000, 28 -- Slam, rank 2
    UNION ALL SELECT 11606, 20000, 38 -- Slam, rank 3
    UNION ALL SELECT 11607, 36000, 46 -- Slam, rank 4
    UNION ALL SELECT 47294, 56000, 54 -- Slam, rank 5
    UNION ALL SELECT 47277, 14000, 32 -- Intervene
) AS `lesson`
WHERE `trainer`.`entry` IN (
    913, 914, 985, 1229, 1901, 2131, 3041, 3042, 3043, 3063, 3169, 3353, 3354, 3408, 3598,
    4087, 4089, 4593, 4594, 4595, 5113, 5114, 5479, 5480, 7315, 8141, 62428, 80104, 80247, 92198
)
ON DUPLICATE KEY UPDATE `spellcost` = VALUES(`spellcost`), `reqlevel` = VALUES(`reqlevel`);

-- Ragnaz now offers training, so match the regular warrior Dual Wield lesson.
INSERT INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
VALUES (62428, 1424, 4000, 0, 0, 20)
ON DUPLICATE KEY UPDATE `spellcost` = VALUES(`spellcost`), `reqlevel` = VALUES(`reqlevel`);
