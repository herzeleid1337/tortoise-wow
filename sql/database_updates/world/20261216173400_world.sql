-- Adrift Strikes has a five-second proc cooldown. This column uses seconds.
UPDATE `spell_proc_event`
SET `Cooldown` = 5
WHERE `entry` = 51068 AND `Cooldown` = 5000;
