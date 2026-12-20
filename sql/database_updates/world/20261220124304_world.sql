-- Mage raid set bonuses. Only set auras, their triggered spells and script
-- bindings for the corresponding base spells are changed.

-- Arcanist's Regalia: spell threat only, handled by the set aura script.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `script_name` = 'spell_mage_subtlety'
WHERE `entry` = 23545;

-- Arcanist's Vestments: Revitalize may proc from damaging Arcane spells.
UPDATE `spell_template`
SET `effectItemType1` = 0, `script_name` = 'spell_mage_arcane_damage_set_proc'
WHERE `entry` = 52568;

-- Arcane Rupture has a separate set-only buff. The ordinary 52502 modifiers
-- remain as they are. Damage and mana cost need different Missiles flags.
UPDATE `spell_template`
SET `script_name` = 'spell_mage_improved_arcane_rupture'
WHERE `entry` = 52587;
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(52588, 0, 12887003136), -- Arcane Missiles damage, Explosion, Surge, Rupture
(52588, 1, 12884908032); -- Arcane Missiles channel, Explosion, Surge, Rupture

-- Netherwind Regalia: roll once on a successful Fireball/Frostbolt cast or
-- completed Arcane Missiles channel (its existing script gains this hook).
UPDATE `spell_template` SET `procFlags` = 0, `effectApplyAuraName1` = 4 WHERE `entry` = 22007;
UPDATE `spell_mod` SET `procFlags` = 0 WHERE `Id` = 22007;
DELETE FROM `spell_proc_event` WHERE `entry` = 22007;
UPDATE `spell_template`
SET `script_name` = 'spell_mage_netherwind_focus'
WHERE `entry` IN (116, 205, 837, 7322, 8406, 8407, 8408, 10179, 10180, 10181, 25304,
                  133, 143, 145, 3140, 8400, 8401, 8402, 10148, 10149, 10150, 10151, 25306);
-- Use the standard instant-cast percentage modifier so casts of at least
-- ten seconds and already-instant spells do not consume Netherwind Focus.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 108, `effectBasePoints1` = -101
WHERE `entry` = 22008;

-- Netherwind Vestments: keep the extra resistances and casting regeneration
-- on the set aura itself, active only while Mage Armor is applied.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 22, `effectMiscValue1` = 126, `effectItemType1` = 0,
    `effect2` = 6, `effectApplyAuraName2` = 134, `effectMiscValue2` = 0,
    `effectBasePoints2` = 14, `effectBaseDice2` = 1, `effectDieSides2` = 1,
    `effectImplicitTargetA2` = 1, `effectItemType2` = 0,
    `script_name` = 'spell_mage_improved_mage_armor'
WHERE `entry` = 52579;
DELETE FROM `spell_affect` WHERE `entry` = 52579;
UPDATE `spell_template` SET `script_name` = 'spell_mage_mage_armor'
WHERE `entry` IN (6117, 22782, 22783);

-- Cosmic Residue uses the critical-hit requirement in spell_proc_event.
UPDATE `spell_template`
SET `effectItemType1` = 0, `script_name` = 'spell_mage_arcane_damage_set_proc'
WHERE `entry` = 52570;
-- Oversurge is granted by the existing Arcane Surge finish script.
UPDATE `spell_template`
SET `procFlags` = 0, `effectApplyAuraName1` = 4
WHERE `entry` = 52572;
DELETE FROM `spell_proc_event` WHERE `entry` = 52572;

-- Enigma Regalia: the Blizzard-specific protection is rolled once per channel.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectBasePoints1` = 29, `effectMiscValue1` = 0, `effectItemType1` = 0
WHERE `entry` = 26127;
DELETE FROM `spell_affect` WHERE `entry` = 26127;

-- Evocation Mastery stacks are consumed by the Evocation cast after the
-- cooldown is assigned. They must not be consumed by an ordinary proc.
UPDATE `spell_template` SET `script_name` = 'spell_mage_evocation_mastery' WHERE `entry` = 52586;
UPDATE `spell_template` SET `procFlags` = 0, `procCharges` = 0 WHERE `entry` = 52591;
DELETE FROM `spell_proc_event` WHERE `entry` = 52591;

-- Frostfire Regalia: Not There belongs to a single subsequent cast. It is
-- no longer a global school threat multiplier with a hit-triggered charge.
UPDATE `spell_template` SET `effectApplyAuraName1` = 4, `procFlags` = 0, `procCharges` = 0
WHERE `entry` = 28762;
DELETE FROM `spell_proc_event` WHERE `entry` = 28762;

-- Frostfire Vestments: Erupting Shield has an Arcane (6) damage school.
UPDATE `spell_template` SET `school` = 6 WHERE `entry` = 52583;

-- Coalesced Mana calculates three percent of maximum mana in its set script.
UPDATE `spell_template`
SET `effectItemType1` = 0, `script_name` = 'spell_mage_coalesced_mana'
WHERE `entry` = 52580;

-- Rift Feedback is restricted to damage spells on the resisted-hit side and
-- snapshots a charge on the next directly damaging cast on the buff side.
UPDATE `spell_template` SET `effectItemType1` = 0, `script_name` = 'spell_mage_rift_feedback'
WHERE `entry` = 52589;
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(52590, 0, 81617097335);

-- Explicit proc event requirements: Arcane school = 64, Mage family = 3,
-- harmful spell/ability and periodic events as appropriate; crit = 2,
-- normal/crit = 3, full/partial resist = 1048584.
REPLACE INTO `spell_proc_event`
(`entry`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`,
 `procFlags`, `procEx`, `ppmRate`, `CustomChance`, `Cooldown`) VALUES
(52568, 64, 3, 0, 0, 0, 331776, 3, 0, 0, 0),
(52570, 64, 3, 0, 0, 0, 331776, 2, 0, 0, 0),
(52580, 64, 3, 0, 0, 0, 331776, 2, 0, 0, 0),
(52586, 64, 3, 0, 0, 0, 331776, 1048584, 0, 0, 0),
(52589, 64, 3, 0, 0, 0, 331776, 1048584, 0, 0, 0),
(52592, 0, 3, 12884901888, 0, 0, 65536, 2, 0, 0, 0), -- Reality Fracture: Surge/Rupture crits
(52584, 0, 0, 0, 0, 0, 344064, 2, 0, 0, 0); -- Guardian's Barrier: spell critical strikes

-- Regalia of the Guardian: calculate Mirror Magic damage from the original
-- direct hit. The three set-only echoes cannot crit or trigger caster procs.
UPDATE `spell_template` SET `script_name` = 'spell_mage_mirror_magic' WHERE `entry` = 52596;
REPLACE INTO `spell_proc_event`
(`entry`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`,
 `procFlags`, `procEx`, `ppmRate`, `CustomChance`, `Cooldown`) VALUES
(52596, 0, 3, 4096, 8388612, 576, 65536, 3, 0, 0, 0);
UPDATE `spell_template`
SET `effectBonusCoefficient1` = 0, `attributesEx2` = (`attributesEx2` | 536870912),
    `attributesEx3` = (`attributesEx3` | 65536),
    `attributesEx4` = (`attributesEx4` | 1)
WHERE `entry` IN (52597, 52733, 52734);

-- Trappings of Vaulted Secrets: only successfully used Mana Gems activate
-- Crystal Infusion. Keep the actual gem energize effects and cooldowns intact.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4 WHERE `entry` = 52690;
DELETE FROM `spell_affect` WHERE `entry` = 52690;
UPDATE `spell_template` SET `script_name` = 'spell_mage_crystal_infusion'
WHERE `entry` IN (5405, 10052, 10057, 10058);
