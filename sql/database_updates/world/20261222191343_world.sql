-- Define missing fishing skill requirements for Balor, Northwind, Grim Reaches and Gilneas.
REPLACE INTO `skill_fishing_base_level` (`entry`, `skill`) VALUES
(5561, 130), -- Balor
(5581, 130), -- Northwind
(5602, 130), -- Grim Reaches
(5179, 205); -- Gilneas

-- Use level-appropriate vanilla fishing loot as a temporary replacement for the missing TurtleWoW tables.
-- Copy regular catches and preserve their chances, counts and conditions.
DELETE FROM `fishing_loot_template` WHERE `entry` IN (5561, 5581, 5602, 5179);

INSERT INTO `fishing_loot_template` (`entry`, `item`, `ChanceOrQuestChance`, `groupid`, `mincountOrRef`, `maxcount`, `condition_id`)
SELECT `z`.`entry`, `f`.`item`, `f`.`ChanceOrQuestChance`, `f`.`groupid`, `f`.`mincountOrRef`, `f`.`maxcount`, `f`.`condition_id`
FROM `fishing_loot_template` `f`
JOIN (
    SELECT 5561 AS `entry`, 405 AS `source_entry` -- Balor: Desolace
    UNION ALL SELECT 5581, 45                     -- Northwind: Arathi Highlands
    UNION ALL SELECT 5602, 15                     -- Grim Reaches: Dustwallow Marsh
    UNION ALL SELECT 5179, 47                     -- Gilneas: The Hinterlands
) `z` ON `f`.`entry` = `z`.`source_entry`
WHERE `f`.`ChanceOrQuestChance` >= 0;
