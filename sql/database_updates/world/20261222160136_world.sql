-- Cenarion Regalia 8p: retain the base 150 heal and add a modest
-- 10% bonus-healing coefficient to Cenarion Blessing.
UPDATE `spell_template` SET `effectBonusCoefficient1` = 0.10
WHERE `entry` = 52324;

-- Dreamwalker Regalia 2p: award Lesser Innervate after Innervate has
-- actually been applied (or refreshed) on a different friendly target.
UPDATE `spell_template` SET `script_name` = 'spell_druid_lesser_innervate'
WHERE `entry` = 29166;

UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `procFlags` = 0,
    `effectTriggerSpell1` = 0, `script_name` = ''
WHERE `entry` = 52333;

DELETE FROM `spell_proc_event` WHERE `entry` = 52333;
