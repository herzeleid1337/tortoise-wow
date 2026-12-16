-- Restore the Withered Cross turn-in for After All This Time (41859) in Elwynn Forest.
-- Place a decorative cross beside it and one bouquet in front of each cross.
INSERT IGNORE INTO `gameobject`
(
    `guid`, `id`, `map`, `position_x`, `position_y`, `position_z`, `orientation`,
    `rotation0`, `rotation1`, `rotation2`, `rotation3`,
    `spawntimesecsmin`, `spawntimesecsmax`, `animprogress`, `state`, `spawn_flags`, `visibility_mod`
)
VALUES
    (5039001, 2020241, 0, -10050.358398, 182.596298, 28.061079, 2.244070, 0, 0, 0.9009852, 0.4338498, 300, 300, 100, 1, 0, 0),
    (5039002, 2001790, 0, -10051.091797, 181.866867, 28.034426, 2.267641, 0, 0, 0.9060356, 0.4232014, 300, 300, 100, 1, 0, 0),
    (5039003, 2003313, 0, -10050.545463, 182.830833, 28.061079, 2.244070, 0, 0, 0.9009852, 0.4338498, 300, 300, 100, 1, 0, 0),
    (5039004, 2003313, 0, -10051.284337, 182.096928, 28.034426, 2.267641, 0, 0, 0.9060356, 0.4232014, 300, 300, 100, 1, 0, 0);
