-- Restore missing vendors in Alah'Thalas and The Farstride.
-- Let creature.guid AUTO_INCREMENT allocate unused GUIDs and skip existing nearby spawns.
INSERT INTO `creature`
    (`id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`,
     `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `movement_type`)
SELECT spawn.`id`, 0, spawn.`position_x`, spawn.`position_y`, spawn.`position_z`, spawn.`orientation`,
       120, 120, 0, 0
FROM (
    SELECT 62084 AS `id`, 4277.657227 AS `position_x`, -2741.560059 AS `position_y`, 9.473106 AS `position_z`, 2.680064 AS `orientation`
    UNION ALL SELECT 62091, 4282.185547, -2803.347656, 4.924598, 4.231215
    UNION ALL SELECT 62088, 4241.930176, -2767.730225, 6.801790, 4.326289
    UNION ALL SELECT 62086, 4262.073730, -2810.831543, 5.031239, 1.760394
    UNION ALL SELECT 62090, 4450.018066, -2830.361084, 10.401117, 2.987170
    UNION ALL SELECT 62092, 4389.085449, -2949.722168, 8.418400, 0.920778
    UNION ALL SELECT 62085, 4447.567383, -3075.190430, 13.065517, 4.250852
    UNION ALL SELECT 62083, 4094.518066, -2813.617188, 23.974136, 1.372348
    UNION ALL SELECT 62089, 4083.729736, -2802.793213, 24.025187, 5.725810
    UNION ALL SELECT 62082, 4460.867676, -2838.543213, 10.379260, 2.647482
    UNION ALL SELECT 62087, 4250.123047, -2793.401123, 6.605964, 2.278338
    UNION ALL SELECT 62095, 4155.173828, -2697.663086, 20.097916, 4.941613
    UNION ALL SELECT 62097, 4251.360352, -2791.475342, 6.671968, 2.620772
    UNION ALL SELECT 62093, 4067.536865, -2412.791992, 6.374719, 1.349104
    UNION ALL SELECT 62096, 4131.614746, -2752.915283, 20.614750, 1.790468
) AS spawn
WHERE NOT EXISTS (
    SELECT 1 FROM `creature` AS existing
    WHERE existing.`id` = spawn.`id` AND existing.`map` = 0
      AND ABS(existing.`position_x` - spawn.`position_x`) < 1
      AND ABS(existing.`position_y` - spawn.`position_y`) < 1
      AND ABS(existing.`position_z` - spawn.`position_z`) < 1
);
