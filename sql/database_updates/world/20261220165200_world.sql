-- Hunter talents: restore the proc conditions lost during redundant proc cleanup.
-- Their aura scripts select the named shots, including the two legacy Steady Shot
-- entries without a family mask. Normal spell family flags remain unchanged.
UPDATE `spell_template`
SET `script_name` = 'spell_hunter_endless_quiver', `effectItemType1` = 0
WHERE `entry` IN (51517, 51518);

-- Higher talent ranks inherit the first rank's proc event via Talent.dbc.
-- Use each rank's existing proc flags and chance from spell_template.
DELETE FROM `spell_proc_event` WHERE `entry` IN (51518, 51513);
REPLACE INTO `spell_proc_event`
(`entry`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`,
 `procFlags`, `procEx`, `ppmRate`, `CustomChance`, `Cooldown`) VALUES
(51517, 0, 9, 0, 0, 0, 0, 3, 0, 0, 0), -- Endless Quiver: ranged auto/ability hits
(51512, 0, 9, 0, 0, 0, 0, 2, 0, 0, 0); -- Piercing Shots: ranged ability critical hits

-- The bleed is calculated from damage already dealt by the triggering hit.
-- Ignore caster/taken damage modifiers and the extra miss roll; bleed immunity,
-- mechanic resistance and absorbs still use their normal checks.
-- Its script spreads the remaining damage pool over the actual periodic ticks.
UPDATE `spell_template`
SET `script_name` = 'spell_hunter_piercing_shots_damage',
    `attributesEx3` = (`attributesEx3` | 536870912 | 262144),
    `attributesEx4` = (`attributesEx4` | 256)
WHERE `entry` = 51514;
