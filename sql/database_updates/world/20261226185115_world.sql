-- Allow either shaman introduction to unlock Spirit Totem, but only one per character.
UPDATE `quest_template` SET `ExclusiveGroup` = 8410 WHERE `entry` IN (8410, 8411);
UPDATE `quest_template` SET `NextQuestId` = 8412 WHERE `entry` = 8411;

-- Sagorne offers The Darkreaver Menace through 7667 and 8258 only.
DELETE FROM `creature_questrelation` WHERE `id` = 13417 AND `quest` = 7668;

-- Allow shamans to replace the Divination Scryer repeatedly after completing 8258.
UPDATE `quest_template` SET `SpecialFlags` = `SpecialFlags` | 1 WHERE `entry` = 41715;
