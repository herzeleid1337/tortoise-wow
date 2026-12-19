-- Lawbringer Battlegear (3): apply the flat bonus to both damaging Judgements.
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`)
VALUES (51801, 0, 17179870208);

-- Judgement Armor (8): Surge of Light requires a critical heal.
-- Judgement Battlegear (8): Judgement Smite also triggers on melee ability crits.
-- Avenger's Armor (5): Spirit of Arathor is limited to Holy Light, Flash of Light and Holy Shock.
REPLACE INTO `spell_proc_event`
    (`entry`, `SpellFamilyName`, `SpellFamilyMask0`, `procFlags`, `procEx`)
VALUES
    (51809, 0, 0,          0,     2),
    (21882, 0, 0,          20,    2),
    (51817, 10, 3223347200, 81920, 0);

-- Judgement Battleplate (8): only blocks can grant or consume Iron Shield.
-- The buff lasts until the next block and fresh procs are applied after the current hit.
UPDATE `spell_template` SET `script_name` = 'spell_paladin_iron_shield' WHERE `entry` = 51815;
UPDATE `spell_template` SET `durationIndex` = 21 WHERE `entry` = 51814;
UPDATE `spell_template` SET `attributesEx3` = `attributesEx3` | 67108864 WHERE `entry` IN (51814, 51815);
REPLACE INTO `spell_proc_event` (`entry`, `procEx`)
VALUES (51814, 64), (51815, 64);

-- Battlegear of Eternal Justice (2): roll once when the Judgement cast completes,
-- regardless of the released seal or whether it subsequently hits the target.
UPDATE `spell_template` SET `procFlags` = 4096 WHERE `entry` = 26135;
REPLACE INTO `spell_proc_event`
    (`entry`, `SpellFamilyName`, `SpellFamilyMask0`, `procEx`)
VALUES (26135, 10, 8388608, 524288);

-- Freethinker's Armor (5): use a dedicated family bit for actual Blessings, including
-- Greater Blessing of Sacrifice. The old bit is shared with the separately classified Hands.
UPDATE `spell_template`
SET `spellFamilyFlags` = `spellFamilyFlags` | 8796093022208
WHERE `spellFamilyName` = 10
  AND (`name` LIKE 'Blessing of %' OR `name` LIKE 'Greater Blessing of %');
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`)
VALUES (24460, 0, 8796093022208);

-- Redemption Armor (8): Cleanse has its own family bit; Purify shares only the other one.
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`)
VALUES (28787, 0, 4096);

-- Lionheart Armor (3): the Holy Shock healing bonus must not modify the damage effect.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectItemType1` = 0, `effectMiscValue1` = 0
WHERE `entry` = 51826;
DELETE FROM `spell_affect` WHERE `entry` = 51826;
UPDATE `spell_template` SET `script_name` = 'spell_paladin_holy_shock_heal'
WHERE `entry` IN (25914, 25913, 25903, 51787);

-- Lionheart Armor (5): Holy Strike's actual heal is cast by Mending Light.
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`)
VALUES (46000, 0, 137438953472);

-- Lionheart Battleplate (3): the threat modifier must have the paladin spell family.
UPDATE `spell_template` SET `spellFamilyName` = 10 WHERE `entry` = 51836;
