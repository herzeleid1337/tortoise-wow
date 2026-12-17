-- Restore stable services in Ambershire, Dun Kithas, Narvalis Point, and Moonhoof Village.
UPDATE `creature_template`
SET `npc_flags` = `npc_flags` | 8192
WHERE `entry` IN (62161, 62401, 62909, 63058);
