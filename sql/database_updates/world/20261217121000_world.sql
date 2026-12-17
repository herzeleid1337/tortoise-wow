-- Regular hunter and shaman trainers teach Mail at level 40 for 1g 80s.
UPDATE `npc_trainer`
SET `reqlevel` = 40,
    `spellcost` = 18000
WHERE `spell` = 8738 AND `entry` IN (
    987, 1231, 1404, 3038, 3039, 3040, 3065, 3171, 3352, 3406,
    3407, 3601, 3963, 4138, 4146, 4205, 5115, 5116, 5117, 5501,
    5515, 5516, 5517, 8308, 10930, 60483, 60484, 60485, 60486, 60487,
    61624, 61625, 61626, 61628, 80105, 80245, 80458, 80855, 80856, 81050,
    986, 3030, 3031, 3032, 3066, 3173, 3344, 3403, 13417, 62801, 62803, 62805
);

-- Regular warrior and paladin trainers teach Plate Mail at the same level and price.
UPDATE `npc_trainer`
SET `reqlevel` = 40,
    `spellcost` = 18000
WHERE `spell` = 7109 AND `entry` IN (
    913, 914, 985, 1229, 1901, 2131, 3041, 3042, 3043, 3063, 3169, 3353, 3354,
    3408, 3598, 4087, 4089, 4593, 4594, 4595, 5113, 5114, 5479, 5480, 7315, 8141,
    62428, 80247,
    927, 928, 1232, 5147, 5148, 5149, 5491, 5492, 8140, 80244
);

-- Grizzie the Enforcer is missing the Plate Mail lesson.
INSERT INTO `npc_trainer` (`entry`, `spell`, `spellcost`, `reqskill`, `reqskillvalue`, `reqlevel`)
VALUES (80104, 7109, 18000, 0, 0, 40)
ON DUPLICATE KEY UPDATE `spellcost` = VALUES(`spellcost`), `reqlevel` = VALUES(`reqlevel`);
