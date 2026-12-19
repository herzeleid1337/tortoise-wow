-- Castigation: five base ticks of 90 Holy damage, plus 20% spell power each.
UPDATE `spell_template` SET `effectBonusCoefficient1` = 0.20
WHERE `entry` = 52883;

-- Oracle (3): apply the duration bonus directly to Chastise's separate auras.
-- This covers normal and critical haste and the hostile disorient.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectMiscValue1` = 0, `effectItemType1` = 0
WHERE `entry` = 51789;

DELETE FROM `spell_affect` WHERE `entry` = 51789;

UPDATE `spell_template`
SET `script_name` = 'spell_priest_chastise_duration',
    `spellFamilyFlags` = `spellFamilyFlags` & ~274877906944
WHERE `entry` IN (51481, 51482, 51483, 51569, 52658, 52659, 52660);

-- Attire of Faith (8): the Chastise script shortens the final server cooldown
-- and synchronizes the client category timer after the spell is completed.
UPDATE `spell_template`
SET `effectApplyAuraName2` = 4, `effectMiscValue2` = 0, `effectItemType2` = 0
WHERE `entry` = 52940;

DELETE FROM `spell_affect` WHERE `entry` = 52940;
