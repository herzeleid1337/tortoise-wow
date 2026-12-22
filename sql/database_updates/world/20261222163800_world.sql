-- Moonfire: rank 1 lasts 9 seconds; ranks 2 through 10 last 18 seconds.
-- SpellDuration.dbc entries 105 and 85 contain those durations.
UPDATE `spell_template` SET `durationIndex` = 105
WHERE `entry` = 8921;

UPDATE `spell_template` SET `durationIndex` = 85
WHERE `entry` IN (8924, 8925, 8926, 8927, 8928, 8929, 9833, 9834, 9835);

-- spell_mod is loaded after spell_template. Clear any legacy duration
-- override for these ranks while preserving their other modifiers.
UPDATE `spell_mod` SET `DurationIndex` = -1
WHERE `Id` IN (8921, 8924, 8925, 8926, 8927, 8928, 8929, 9833, 9834, 9835);
