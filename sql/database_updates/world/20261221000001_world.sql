-- Nemesis Attire (5 pieces): retain the client duration modifier for both
-- Corruption and Siphon Life. The server applies it directly to aura duration.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 107, `effectMiscValue1` = 1,
    `effectBasePoints1` = 2999, `effectBaseDice1` = 1, `effectDieSides1` = 1,
    `effectItemType1` = 2
WHERE `entry` = 52601;
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(52601, 0, 4294967298);

-- Nemesis Attire (8 pieces): the Drain Soul script rolls the proc only on
-- damage dealt. The Corruption script consumes its buff when the DoT is
-- successfully applied or refreshed, modifying the full damage snapshot.
UPDATE `spell_template` SET `procFlags` = 0, `procChance` = 8 WHERE `entry` = 52626;
UPDATE `spell_template` SET `procFlags` = 0 WHERE `entry` = 52627;
DELETE FROM `spell_proc_event` WHERE `entry` IN (52626, 52627);

-- Doomcaller's Attire (3 pieces): keep the client modifier for Curse of Agony.
-- The server now applies the percentage to the complete ramped tick.
UPDATE `spell_template`
SET `effectBasePoints1` = 4, `effectBaseDice1` = 1, `effectDieSides1` = 1,
    `effectMiscValue1` = 22, `effectItemType1` = 1024
WHERE `entry` = 52655;

-- Felheart Attire (5 pieces): Phantom Pain receives 8% spell power per proc.
UPDATE `spell_template`
SET `effectBonusCoefficient1` = 0.08
WHERE `entry` = 52610;

-- Nathrezim Raiment (5 pieces): each Shadow and Fire component of Felfire
-- receives 8.5% of the corresponding spell power per tick.
UPDATE `spell_template`
SET `effectBonusCoefficient1` = 0.085
WHERE `entry` IN (52631, 52632);
