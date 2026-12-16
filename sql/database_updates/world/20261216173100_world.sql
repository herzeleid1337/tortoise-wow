-- Armor of Wrath (3): limit Overpowering Rage to the warrior Overpower family mask.
REPLACE INTO `spell_proc_event` (`entry`, `SpellFamilyName`, `SpellFamilyMask0`)
VALUES (53203, 4, 4);

-- Armor of Wrath (5): -1 applies the existing +5 aura to all combat weapon skills.
UPDATE `spell_template`
SET `effectMiscValue1` = -1
WHERE `entry` = 52322;
