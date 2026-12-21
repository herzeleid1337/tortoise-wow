-- Warlock PvE set bonuses. Changes are restricted to the set auras and
-- their exclusive trigger spells, except for attaching the set-aware scripts.

-- Implements of Unspoken Names: all damage from the summoned pet is increased
-- by 5%. The old modifiers only affected its physical damage passive.
UPDATE `spell_template`
SET `effect1` = 134, `effectApplyAuraName1` = 79,
    `effectMiscValue1` = 127, `effectItemType1` = 0,
    `effectRadiusIndex1` = 28, `effectImplicitTargetA1` = 1,
    `effect2` = 0, `effectApplyAuraName2` = 0, `effectItemType2` = 0,
    `effectMiscValue2` = 0, `effectBasePoints2` = 0, `effectBaseDice2` = 0,
    `effectDieSides2` = 0, `script_name` = 'spell_warlock_unspoken_pet_damage'
WHERE `entry` = 26118;
DELETE FROM `spell_affect` WHERE `entry` = 26118;

-- Demoniac's Threads: trigger half a Corruption tick on successful application.
-- The trigger already has the snapshotted caster bonuses in its custom damage.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectTriggerSpell1` = 0, `procFlags` = 0
WHERE `entry` = 24486;
DELETE FROM `spell_proc_event` WHERE `entry` = 24486;

UPDATE `spell_template`
SET `effectBonusCoefficient1` = 0, `customFlags` = (`customFlags` | 16),
    `attributesEx2` = (`attributesEx2` | 536870912),
    `attributesEx3` = (`attributesEx3` | 65536)
WHERE `entry` = 51769;

UPDATE `spell_template` SET `script_name` = 'spell_warlock_demoniac_corruption'
WHERE `entry` IN (172, 6222, 6223, 7648, 11671, 11672, 25311);

-- Demonic Ally: maintain the original pet stats through the pet aura lifecycle,
-- so they are restored on summon and removed immediately on unequip.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectAmplitude1` = 0, `effectTriggerSpell1` = 0
WHERE `entry` IN (21741, 21922);

UPDATE `spell_template`
SET `attributes` = (`attributes` | 64), `durationIndex` = 21,
    `effectImplicitTargetA1` = 1, `effectImplicitTargetA2` = 1
WHERE `entry` IN (21740, 21921);
UPDATE `spell_effect_mod` SET `EffectImplicitTargetA` = 1
WHERE `Id` IN (21740, 21921) AND `EffectIndex` = 1;

REPLACE INTO `spell_pet_auras` (`spell`, `pet`, `aura`) VALUES
(21741, 0, 21740),
(21922, 0, 21921);

-- Doomcaller's Raiment: modify direct and periodic Immolate damage after
-- spell power is included, instead of modifying the base effect values.
UPDATE `spell_template`
SET `effectMiscValue1` = 0,
    `effect2` = 6, `effectApplyAuraName2` = 108,
    `effectBasePoints2` = 4, `effectBaseDice2` = 1, `effectDieSides2` = 1,
    `effectImplicitTargetA2` = 1, `effectMiscValue2` = 22, `effectItemType2` = 4
WHERE `entry` = 26116;

-- Plagueheart Raiment: the threat modifier covers Corruption, Immolate,
-- Curse of Agony and Siphon Life (the latter uses bit 32).
UPDATE `spell_template` SET `effectItemType2` = 1030 WHERE `entry` = 28746;
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(28746, 1, 4294968326);

-- Life Tap's 12% discount must apply to the complete health cost. The Life
-- Tap script reads this dummy aura and retains the undiscounted mana gain.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectMiscValue1` = 0, `effectItemType1` = 0
WHERE `entry` = 28830;
DELETE FROM `spell_affect` WHERE `entry` = 28830;

-- Lifeforce: allow the Warlock family through bit 39, excluding Life Tap.
-- Apply the buff after a successful Life Tap and consume it through the normal
-- cost modifier, instead of using two independent proc events.
UPDATE `spell_template` SET `procFlags` = 0 WHERE `entry` IN (52607, 52608);
DELETE FROM `spell_proc_event` WHERE `entry` IN (52607, 52608);
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(52608, 0, 1099511365631);

-- Nathrezim Attire: Siphon Life is periodic leech. Restore the mana after
-- actual leech damage and separately attempt to drain it from the target.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectTriggerSpell1` = 0, `procFlags` = 0,
    `effectMiscValue2` = 22
WHERE `entry` = 52628;
DELETE FROM `spell_proc_event` WHERE `entry` = 52628;
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(52628, 1, 4294967296);

UPDATE `spell_template` SET `script_name` = 'spell_warlock_nathrezim_siphon_life'
WHERE `entry` IN (18265, 18879, 18880, 18881);

-- Subjugation: retain the player Shadow Bolt/Searing Pain modifier, and
-- expose the pet critical damage bonus on the owner for both pet and charm.
UPDATE `spell_template`
SET `effect2` = 6, `effectApplyAuraName2` = 4, `effectMiscValue2` = 0,
    `effectImplicitTargetA2` = 1, `effectRadiusIndex2` = 0
WHERE `entry` = 52624;

-- Felfire: all successful direct Fire and Shadow damage may proc the debuff.
-- Its periodic script casts both dedicated damage spells once per tick.
UPDATE `spell_template`
SET `effectItemType1` = 0, `procFlags` = 69632, `script_name` = 'spell_warlock_felfire_proc'
WHERE `entry` = 52630;

REPLACE INTO `spell_proc_event`
(`entry`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`,
 `SpellFamilyMask2`, `procFlags`, `procEx`, `ppmRate`, `CustomChance`, `Cooldown`) VALUES
(52630, 36, 0, 0, 0, 0, 69632, 3, 0, 0, 0);

UPDATE `spell_template` SET `script_name` = 'spell_warlock_felfire'
WHERE `entry` = 52633;

UPDATE `spell_template`
SET `effectBonusCoefficient1` = 0, `attributesEx3` = (`attributesEx3` | 65536)
WHERE `entry` IN (52631, 52632);
