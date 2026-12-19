-- Bloodvine Garb (3): accept melee-classified Judgement of Righteousness and
-- Judgement of Command in addition to the original harmful spell procs.
UPDATE `spell_template`
SET `procFlags` = `procFlags` | 16, `script_name` = 'spell_item_blood_plague'
WHERE `entry` = 45501;
