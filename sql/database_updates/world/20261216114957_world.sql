-- Move Timberling 49499 away from the nearby spawn and enable random movement.
UPDATE `creature`
SET `position_x` = 9549.59,
    `position_y` = 690.513,
    `position_z` = 1264.92,
    `orientation` = 2.11989,
    `wander_distance` = 5,
    `movement_type` = 1
WHERE `guid` = 49499 AND `id` = 2022;
