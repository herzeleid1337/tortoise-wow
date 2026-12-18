-- Accelerated Arcana: update the talent's cooldown and Arcane Missiles modifiers with spell haste.
UPDATE `spell_template`
SET `script_name` = 'spell_mage_accelerated_arcana'
WHERE `entry` IN (51979, 51981);

-- Affect Presence of Mind, Evocation, Arcane Power, Arcane Surge and Arcane Rupture.
UPDATE `spell_affect`
SET `SpellFamilyMask` = 167570833408
WHERE `entry` = 51979 AND `effectId` = 0;
