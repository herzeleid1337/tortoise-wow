-- Hunter raid sets: correct the set auras and their exclusive triggered spells.

-- Predator's Armor: one cooldown modifier for Concussive Shot and Wing Clip.
-- The second effect was an unrelated -1000 damage modifier.
UPDATE `spell_template`
SET `effect2` = 0, `effectApplyAuraName2` = 0,
    `effectBasePoints2` = 0, `effectBaseDice2` = 0, `effectDieSides2` = 0,
    `effectImplicitTargetA2` = 0, `effectMiscValue2` = 0, `effectItemType2` = 0
WHERE `entry` = 24465;
DELETE FROM `spell_affect` WHERE `entry` = 24465 AND `effectId` = 1;

-- Dragonstalker Armor: 10% on successful melee/ranged swings and abilities
-- (340), normal hits or crits (3), no PPM restriction or internal cooldown.
UPDATE `spell_template`
SET `procChance` = 10, `script_name` = 'spell_hunter_damaging_set_proc'
WHERE `entry` = 23578;

-- Striker's Garb: Qiraji Venom may only proc from Serpent Sting damage.
-- Keep the existing 20% chance and the damage/mana values of its trigger.
UPDATE `spell_template`
SET `script_name` = 'spell_hunter_damaging_set_proc'
WHERE `entry` = 26173;
REPLACE INTO `spell_proc_event`
(`entry`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`,
 `procFlags`, `procEx`, `ppmRate`, `CustomChance`, `Cooldown`) VALUES
(23578, 0, 0, 0, 0, 0, 340, 3, 0, 0, 0),
(26173, 0, 9, 16384, 0, 0, 262144, 3, 0, 0, 0);

-- Cryptstalker Armor: the flat mana discount covers Raptor Strike, Mongoose
-- Bite, Carve, Multi-Shot, Aimed Shot and Steady Shot.
-- Ravenstalker Armor: the flat haste bonus applies to the Quick Shots and
-- Quick Strikes buffs triggered by Swift Aspects.
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(28751, 0, 77309546498),
(52603, 0, 17179869184);

-- Permanent pet bonuses use the existing spell_pet_auras lifecycle, applying
-- on equip/summon and being removed immediately when the set aura is lost.
-- Keep the original child spells and their values; Cryptstalker's pet AP is 50.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectAmplitude1` = 0, `effectTriggerSpell1` = 0
WHERE `entry` IN (21926, 21928, 26176, 28756);

UPDATE `spell_template`
SET `attributes` = (`attributes` | 64), `durationIndex` = 21,
    `effectImplicitTargetA1` = 1
WHERE `entry` IN (21925, 21927, 29233, 28757);

UPDATE `spell_template` SET `effectImplicitTargetA2` = 1 WHERE `entry` IN (21925, 21927);
UPDATE `spell_template` SET `effectBasePoints1` = 49 WHERE `entry` = 28757;

-- The legacy effect override is applied after spell_template at startup.
UPDATE `spell_effect_mod`
SET `EffectBasePoints` = 49, `EffectImplicitTargetA` = 1
WHERE `Id` = 28757 AND `EffectIndex` = 0;

REPLACE INTO `spell_pet_auras` (`spell`, `pet`, `aura`) VALUES
(21926, 0, 21925), -- Giantstalker: stamina and resistances
(21928, 0, 21927), -- Dragonstalker: stamina and resistances
(26176, 0, 29233), -- Unseen Path: pet damage
(28756, 0, 28757); -- Cryptstalker: pet attack power
