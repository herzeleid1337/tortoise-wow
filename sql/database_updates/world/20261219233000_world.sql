-- Lawbringer Armor (8): Healing Circle is an instant Holy group heal.
-- Use the standard area-heal coefficient and allow Holy healing bonuses.
UPDATE `spell_template`
SET `school` = 1, `effectBonusCoefficient1` = 0.214
WHERE `entry` = 23544;

-- Judgement Battleplate and Battlegear (3): Divine Strike is triggered by
-- normal melee swings and actual paladin weapon strikes (Holy Strike and Crusader Strike).
-- Autoattacks have no proc spell, so the family mask only limits abilities.
REPLACE INTO `spell_proc_event` (`entry`, `SpellFamilyName`, `SpellFamilyMask0`)
VALUES (51811, 10, 38654705664);

-- Redemption Armor (8): the heal triggered by Cleanse uses the standard
-- single-target instant-heal coefficient.
UPDATE `spell_template` SET `effectBonusCoefficient1` = 0.429 WHERE `entry` = 28788;
