-- Restore negative quest reputation rewards whose signs were lost in
-- 20260507165648_world.sql. Match the imported faction and positive value
-- so the correction is safe to apply to an already corrected database.

-- Bloodsail Buccaneers (87).
UPDATE `quest_template`
SET `RewRepValue1` = -`RewRepValue1`
WHERE `RewRepFaction1` = 87 AND (`entry`, `RewRepValue1`) IN (
    (9266, 500), (9267, 500), (9268, 500)
);

UPDATE `quest_template`
SET `RewRepValue2` = -`RewRepValue2`
WHERE `RewRepFaction2` = 87 AND (`entry`, `RewRepValue2`) IN (
    (599, 125), (606, 125), (663, 125),
    (201, 250), (210, 250), (603, 250), (668, 250), (8552, 250),
    (595, 375), (597, 375), (607, 375), (614, 375), (627, 375), (703, 375), (8551, 375),
    (189, 500), (209, 500), (213, 500), (351, 500), (485, 500), (575, 500), (577, 500),
    (578, 500), (580, 500), (587, 500), (600, 500), (601, 500), (604, 500), (605, 500),
    (609, 500), (610, 500), (617, 500), (621, 500), (628, 500), (662, 500), (664, 500),
    (665, 500), (669, 500), (670, 500), (1182, 500), (2766, 500), (4981, 500), (9259, 500),
    (576, 750), (608, 750), (611, 750), (613, 750), (623, 750), (648, 750), (666, 750),
    (667, 750), (705, 750), (836, 750), (2418, 750), (2767, 750), (3601, 750), (5534, 750),
    (348, 1000), (618, 1000), (3721, 1000), (8554, 1000)
);

UPDATE `quest_template`
SET `RewRepValue3` = -`RewRepValue3`
WHERE `RewRepFaction3` = 87 AND (`entry`, `RewRepValue3`) IN ((1180, 125));

-- Gelkis Clan Centaur (92).
UPDATE `quest_template`
SET `RewRepValue1` = -`RewRepValue1`
WHERE `RewRepFaction1` = 92 AND (`entry`, `RewRepValue1`) IN ((1367, 500));

UPDATE `quest_template`
SET `RewRepValue2` = -`RewRepValue2`
WHERE `RewRepFaction2` = 92 AND (`entry`, `RewRepValue2`) IN (
    (1385, 500), (40633, 1000),
    (40610, 2000), (40611, 2000), (40612, 2000), (40613, 2000),
    (40609, 2500), (40614, 2500), (40615, 7500), (40616, 7500)
);

-- Magram Clan Centaur (93).
UPDATE `quest_template`
SET `RewRepValue1` = -`RewRepValue1`
WHERE `RewRepFaction1` = 93 AND (`entry`, `RewRepValue1`) IN ((1368, 500), (1382, 500));

UPDATE `quest_template`
SET `RewRepValue2` = -`RewRepValue2`
WHERE `RewRepFaction2` = 93 AND (`entry`, `RewRepValue2`) IN (
    (40621, 1000), (40622, 2000), (40623, 2000), (40624, 2000), (40625, 2000), (40626, 2000),
    (40620, 2500), (40627, 2500), (40628, 7500), (40629, 7500)
);

-- Booty Bay (21).
UPDATE `quest_template`
SET `RewRepValue2` = -`RewRepValue2`
WHERE `RewRepFaction2` = 21 AND (`entry`, `RewRepValue2`) IN (
    (40225, 50), (40222, 100), (40223, 100), (40330, 100), (40333, 100), (40198, 300)
);

-- Syndicate (70).
UPDATE `quest_template`
SET `RewRepValue2` = -`RewRepValue2`
WHERE `RewRepFaction2` = 70 AND (`entry`, `RewRepValue2`) IN ((40226, 200), (8249, 250));

-- Steamwheedle Cartel (169).
UPDATE `quest_template`
SET `RewRepValue2` = -`RewRepValue2`
WHERE `RewRepFaction2` = 169 AND (`entry`, `RewRepValue2`) IN ((9272, 125));

-- Ratchet (470).
UPDATE `quest_template`
SET `RewRepValue2` = -`RewRepValue2`
WHERE `RewRepFaction2` = 470 AND (`entry`, `RewRepValue2`) IN ((40224, 50));

-- Argent Dawn (529).
UPDATE `quest_template`
SET `RewRepValue1` = -`RewRepValue1`
WHERE `RewRepFaction1` = 529 AND (`entry`, `RewRepValue1`) IN ((40259, 500));

-- Shen'dralar (809).
UPDATE `quest_template`
SET `RewRepValue1` = -`RewRepValue1`
WHERE `RewRepFaction1` = 809 AND (`entry`, `RewRepValue1`) IN ((40184, 100));
