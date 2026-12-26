-- Remove only the nine direct cloth drops reported in vmangos/core#2416.
DELETE FROM `creature_loot_template`
WHERE `groupid` = 0 AND `mincountOrRef` > 0
  AND (
      (`entry` IN (3713, 3715, 3819, 3823) AND `item` = 2592)  -- Wool Cloth
      OR (`entry` IN (3715, 3819, 3823) AND `item` = 4306)       -- Silk Cloth
      OR (`entry` IN (10419, 11456) AND `item` = 14227)          -- Ironweb Spider Silk
  );

-- Disable item and coin drops on Vengeful Phantom without editing shared loot pools.
UPDATE `creature_template`
SET `loot_id` = 0, `gold_min` = 0, `gold_max` = 0
WHERE `entry` = 10387;
