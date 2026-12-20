-- Increase the Bloodfang Armor (8-piece) proc rate from 0.6 to 1.1 PPM.
UPDATE `spell_proc_event` SET `ppmRate` = 1.1 WHERE `entry` = 23581;
