-- Battlegear of Wrath (5): give the player-cast Master Strike its own family bit.
-- Its weapon-specific triggered effects must not roll a second proc.
UPDATE `spell_template`
SET `spellFamilyFlags` = `spellFamilyFlags` | 36028797018963968
WHERE `entry` = 54023;

-- The set aura rolls the proc on hit. The triggered aura discounts the next ability.
UPDATE `spell_proc_event`
SET `SpellFamilyMask0` = `SpellFamilyMask0` | 36028797018963968
WHERE `entry` = 21890;

UPDATE `spell_affect`
SET `SpellFamilyMask` = `SpellFamilyMask` | 36028797018963968
WHERE `entry` = 21887 AND `effectId` = 0;
