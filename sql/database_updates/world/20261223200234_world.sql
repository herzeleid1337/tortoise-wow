-- The Final Cut (41282) must cast Artisan Gemologist to teach Gemology.
UPDATE `quest_template`
SET `RewSpellCast` = 57550
WHERE `entry` = 41282;

-- Renewed Teachings (41552) belongs to Thegren (73102), not The Artificer (73101).
INSERT IGNORE INTO `creature_questrelation` (`id`, `quest`) VALUES (73102, 41552);
INSERT IGNORE INTO `creature_involvedrelation` (`id`, `quest`) VALUES (73102, 41552);

DELETE FROM `creature_questrelation` WHERE `id` = 73101 AND `quest` = 41552;
DELETE FROM `creature_involvedrelation` WHERE `id` = 73101 AND `quest` = 41552;
