-- Match other starting areas by awarding no exploration XP at the goblin spawn.
UPDATE `area_template`
SET `area_level` = 0
WHERE `entry` = 5538; -- Black Ash Coalpits
