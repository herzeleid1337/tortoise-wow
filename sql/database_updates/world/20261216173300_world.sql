-- Restore Zalsu the Wanderer, the quest giver and turn-in for The Farraki Ancient (41811).
INSERT IGNORE INTO `creature`
(
    `guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`,
    `spawntimesecsmin`, `spawntimesecsmax`, `wander_distance`, `movement_type`
)
VALUES
    (2806640, 62726, 1, -7433.459961, -2845.467529, 8.881819, 3.455438, 300, 300, 0, 2);

-- Walk between the two waypoints and pause at each end for quest interaction.
INSERT IGNORE INTO `creature_movement`
(
    `id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `waittime`
)
VALUES
    (2806640, 1, -7433.459961, -2845.467529, 8.881819, 100, 2500),
    (2806640, 2, -7478.520020, -2860.092773, 9.209409, 100, 2500);
