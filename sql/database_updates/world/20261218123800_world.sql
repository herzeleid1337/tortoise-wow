-- Raise the outdoor Naxxramas model above Plaguewood (issue #522).
UPDATE `gameobject`
SET `position_z` = 250
WHERE `guid` = 45843 AND `id` = 181056 AND `map` = 0 AND `position_z` = 139;
