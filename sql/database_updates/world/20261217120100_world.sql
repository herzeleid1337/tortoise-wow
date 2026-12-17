-- Earthfury Battlegear: use the client-visible family bits for the instant-spell
-- cost modifier. Purge shares bit 47 with Bloodlust and Calm Elements.
UPDATE `spell_template`
SET `spellFamilyFlags` = `spellFamilyFlags` & ~18014398509481984
WHERE `entry` IN (370, 8012);

REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`)
VALUES (51837, 0, 141840103765048);
