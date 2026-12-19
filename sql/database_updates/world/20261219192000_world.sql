-- Regalia of Faith (4): reduce the running cooldown after a critical Mind Blast.
-- The cast script has the actual hit result and can synchronize the client category cooldown.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectTriggerSpell1` = 0, `procFlags` = 0,
    `script_name` = ''
WHERE `entry` = 51780;

DELETE FROM `spell_proc_event` WHERE `entry` = 51780;
UPDATE `spell_template` SET `script_name` = 'spell_priest_rapid_mind_blasting'
WHERE `entry` IN (8092, 8102, 8103, 8104, 8105, 8106, 10945, 10946, 10947);

-- Vestments of Faith (6): reduce actual healing threat independently of spell family.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectItemType1` = 0, `effectMiscValue1` = 0
WHERE `entry` = 28808;

DELETE FROM `spell_affect` WHERE `entry` = 28808;

-- Attire of Faith (2): both interval and duration are halved so the tick count
-- and total periodic damage remain the same. Apply both modifiers only to Holy Fire.
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(52889, 0, 8796093022208),
(52889, 1, 8796093022208);
