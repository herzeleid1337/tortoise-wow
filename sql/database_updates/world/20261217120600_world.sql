-- Restore Moonfeather (61789) in The Farstride with random movement around its spawn.
-- Use the same respawn range as the nearby rare Arcandir.
INSERT INTO `creature`
    (`id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`,
     `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `movement_type`)
SELECT 61789, 0, 3919.982422, -2016.841675, 5.244212, 0.018766,
       43200, 86400, 10, 1
WHERE NOT EXISTS (
    SELECT 1 FROM `creature` WHERE 61789 IN (`id`, `id2`, `id3`, `id4`)
);
