-- Druid raid set bonuses. Keep the original ability effects and family flags;
-- only the set modifiers, their triggered spells and script bindings change.

-- Stormrage Regalia 3p and Dreamwalker Harness 6p: use the custom modifier
-- on the mana regeneration and Bear Form health effects respectively.
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(52326, 0, 549755813888),
(52364, 0, 8796093022208);

UPDATE `spell_template`
SET `script_name` = 'spell_druid_owlkin_frenzy_regen'
WHERE `entry` IN (45735, 51428, 51429);

-- Cenarion Harness: roll on successfully spent Ferocious Bite combo points.
-- Rip shares the old target-trigger mask. The frenzy lasts for five attacks.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `effectItemType1` = 0,
    `effectTriggerSpell1` = 0, `attributesEx` = (`attributesEx` & ~1048576),
    `attributesEx4` = (`attributesEx4` & ~2),
    `script_name` = 'spell_druid_set_cleanup'
WHERE `entry` = 52352;

UPDATE `spell_template` SET `durationIndex` = 21 WHERE `entry` = 52353;

-- Frenzied Defense is synchronized with the actual regeneration aura.
-- Astral Shower is granted at the end of each successful Moonfire cast.
-- Aviana's Torrent is calculated from Hurricane's actual periodic damage.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 4, `procFlags` = 0, `effectTriggerSpell1` = 0
WHERE `entry` IN (52330, 52341, 52357);

UPDATE `spell_template` SET `script_name` = 'spell_druid_frenzied_defense'
WHERE `entry` = 52357;

UPDATE `spell_template` SET `script_name` = 'spell_druid_moonfire_set_bonus'
WHERE `entry` IN (8921, 8924, 8925, 8926, 8927, 8928, 8929, 9833, 9834, 9835);

UPDATE `spell_template` SET `script_name` = 'spell_druid_thorned_bulwark'
WHERE `entry` = 52328;

UPDATE `spell_template` SET `script_name` = 'spell_druid_cenarion_blessing'
WHERE `entry` = 52325;

UPDATE `spell_template` SET `script_name` = 'spell_druid_lesser_innervate'
WHERE `entry` = 52333;

UPDATE `spell_template` SET `script_name` = 'spell_druid_equilibrium_bonus'
WHERE `entry` = 52335;

-- Blooming Bud spends a charge only when direct damage actually reaches the
-- bearer. The two fixed set heals have no bonus-healing coefficient.
UPDATE `spell_template` SET `script_name` = 'spell_druid_blooming_bud'
WHERE `entry` = 52348;

UPDATE `spell_template` SET `effectBonusCoefficient1` = 0
WHERE `entry` IN (52324, 52347);

UPDATE `spell_template` SET `script_name` = 'spell_druid_improved_attacks', `procChance` = 100
WHERE `entry` = 52360;

UPDATE `spell_template` SET `script_name` = 'spell_druid_sharpened_claws'
WHERE `entry` = 52368;

UPDATE `spell_template` SET `script_name` = 'spell_druid_set_cleanup'
WHERE `entry` = 52372;

-- Improved Attacks adds 15 percentage points of critical strike chance.
UPDATE `spell_template` SET `effectApplyAuraName2` = 107 WHERE `entry` = 52359;

-- Genesis Raiment uses the normal total healing multiplier for Healing Touch.
UPDATE `spell_template`
SET `effectApplyAuraName1` = 112, `effectMiscValue1` = 52345,
    `effectItemType1` = 32, `effectBasePoints1` = 9
WHERE `entry` = 52345;

-- The Healing Touch script refunds 30% of the actual paid mana cost after
-- a critical heal. Remove the obsolete base-mana-cost proc.
UPDATE `spell_template` SET `procFlags` = 0, `script_name` = ''
WHERE `entry` = 28719;

DELETE FROM `spell_proc_event` WHERE `entry` IN (28719, 52330, 52341, 52352, 52357);

-- Explicit proc conditions for the remaining set auras. Balance skill-line
-- checks and the separate bleed chances are evaluated in their aura scripts.
REPLACE INTO `spell_proc_event`
(`entry`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`,
 `procFlags`, `procEx`, `ppmRate`, `CustomChance`, `Cooldown`) VALUES
(52325, 0, 0, 0, 0, 0, 87040, 65536, 0, 0, 0),          -- Cenarion Blessing: landed Balance casts
(52328, 0, 0, 0, 0, 0, 349184, 65536, 0, 0, 0),         -- Thorned Bulwark: Balance crits checked by script
(52333, 0, 7, 0, 0, 0, 17408, 65536, 0, 0, 0),          -- Lesser Innervate: successful ally cast
(52335, 0, 7, 2097154, 0, 0, 327680, 3, 0, 0, 0),        -- Equilibrium: Moonfire / Insect Swarm damage
(52349, 0, 7, 8589934592, 0, 0, 16384, 3, 0, 0, 0),     -- Blooming Bud: Swiftmend
(52353, 0, 0, 0, 0, 0, 4, 65536, 0, 0, 0),               -- Frenzy: consume a charge on each auto attack
(52360, 0, 7, 0, 0, 0, 262160, 3, 0, 0, 0),             -- Improved Attacks: Rake / Rip damage
(52366, 0, 7, 137438953472, 0, 0, 16, 589824, 0, 0, 0),  -- Grizzled Hide: Savage Bite cast end
(52368, 0, 7, 0, 0, 0, 262160, 3, 0, 0, 0);             -- Sharpened Claws: Claw / Rake / Shred

-- Aviana's Torrent: bind each learned Hurricane rank to the accumulator.
-- Use the existing bonus spell as a per-caster Nature DoT with a ten-second
-- damage pool. The triggering damage has already been scaled; avoid applying
-- damage modifiers a second time, but retain normal Nature immunity/absorbs.
UPDATE `spell_template` SET `script_name` = 'spell_druid_hurricane_set_bonus'
WHERE `entry` IN (16914, 17401, 17402);

UPDATE `spell_template`
SET `script_name` = 'spell_druid_avianas_torrent_damage',
    `effect1` = 6, `effectImplicitTargetA1` = 6, `effectImplicitTargetB1` = 0,
    `effectRadiusIndex1` = 0, `effectApplyAuraName1` = 3,
    `effectAmplitude1` = 1000, `effectRealPointsPerLevel1` = 0,
    `effectBonusCoefficient1` = 0, `effectBasePoints1` = 0,
    `durationIndex` = 1, `rangeIndex` = 13, `channelInterruptFlags` = 0,
    `attributesEx3` = (`attributesEx3` | 536870912 | 262144 | 128 | 65536),
    `attributesEx4` = (`attributesEx4` | 256)
WHERE `entry` = 52338;
