-- Tower of Karazhan: require the Upper Karazhan Tower Key (61234) on entry.
-- CONDITION_ITEM also checks the player's keyring.
DELETE FROM `conditions` WHERE `condition_entry` = 61234;
INSERT INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `value3`, `value4`, `flags`) VALUES
(61234, 2, 61234, 1, 0, 0, 0);

-- Link the missing entrance and exit teleports for Tower of Karazhan (map 814).
-- The exit lands on the bridge outside the upper door, clear of the entrance trigger.
DELETE FROM `areatrigger_teleport` WHERE `id` IN (5340, 5341);
INSERT INTO `areatrigger_teleport` (`id`, `name`, `message`, `required_level`, `required_condition`, `required_phase`, `target_map`, `target_position_x`, `target_position_y`, `target_position_z`, `target_orientation`) VALUES
(5340, 'Tower of Karazhan - Entrance', 'You must be part of a Raid group, at least level 60 and have the Upper Karazhan Tower Key to enter.', 60, 61234, 0, 814, -11048.2, -1985.84, 101.574, 2.1964),
(5341, 'Tower of Karazhan - Exit', '', 0, 0, 0, 0, -11033.6, -2005.54, 93.417, 5.4835);
