-- Use a different Priest Smite set selector to avoid bit 42, which is already
-- used by the family-independent Blood Frenzy proc event.
UPDATE `spell_template`
SET `spellFamilyFlags` = (`spellFamilyFlags` & ~4398046511104) | 281474976710656
WHERE `entry` IN (585, 591, 598, 984, 1004, 6060, 10933, 10934, 45968);

REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(24482, 0, 290271069732864),
(52887, 0, 281474976710656),
(52887, 1, 281474976710656),
(52966, 1, 290271069732864),
(52978, 0, 290408508686336);

UPDATE `spell_proc_event` SET `SpellFamilyMask0` = 281474976710656
WHERE `entry` = 52882;
