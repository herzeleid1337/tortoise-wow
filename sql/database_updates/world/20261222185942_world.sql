-- Define missing fishing skill requirements for these eight areas.
-- Adapted from Thorsten42/vmangos commit 2fa978c14b1215adf6c02e6e06969d20fbf9d6c0.
REPLACE INTO `skill_fishing_base_level` (`entry`, `skill`) VALUES
(25, 205),   -- Blackrock Mountain
(408, 205),  -- Gillijim's Isle
(409, 205),  -- Lapidis Isle
(5121, 330), -- Tel'Abim
(214, 330),  -- The Great Sea
(5027, 330), -- North Sea
(5642, 330), -- Moonwhisper Coast
(5650, 330); -- Shimmerstar Lake

-- Use Azshara's sea fishing loot for The Great Sea, North Sea and Moonwhisper Coast.
-- Use Winterspring's freshwater fishing loot for the separate Shimmerstar Lake subzone.
-- These are provisional loot tables until the original TurtleWoW data is available.
DELETE FROM `fishing_loot_template` WHERE `entry` IN (214, 5027, 5642, 5650);

INSERT INTO `fishing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`)
SELECT `z`.`entry`, `f`.`item`, `f`.`ChanceOrQuestChance`, `f`.`groupid`, `f`.`mincountOrRef`, `f`.`maxcount`, `f`.`condition_id`
FROM `fishing_loot_template` `f`
CROSS JOIN (SELECT 214 AS `entry` UNION ALL SELECT 5027 UNION ALL SELECT 5642) `z`
WHERE `f`.`entry` = 16 AND `f`.`ChanceOrQuestChance` >= 0;

INSERT INTO `fishing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`)
SELECT 5650, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`
FROM `fishing_loot_template`
WHERE `entry` = 618 AND `ChanceOrQuestChance` >= 0;
