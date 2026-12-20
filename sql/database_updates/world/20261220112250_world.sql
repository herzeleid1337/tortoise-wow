-- Restore the original family of Magma Totem's periodic triggers.
-- The Earthshatterer's Garb activation-time modifier now selects these ranks by ID.
UPDATE `spell_template`
SET `spellFamilyName` = 0, `spellFamilyFlags` = 0
WHERE `entry` IN (8188, 10582, 10583, 10584)
  AND `spellFamilyName` = 11 AND `spellFamilyFlags` = 4;
