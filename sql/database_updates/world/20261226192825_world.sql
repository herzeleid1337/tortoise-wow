-- Hazzuri Darkcaller: reserve a private list before changing the shared Hex assignment.
SET @darkcaller_conflict = CASE
    WHEN NOT EXISTS (SELECT 1 FROM `creature_template`
                     WHERE `entry` = 91812 AND `spell_list_id` = 79950
                       AND `ai_name` = 'EventAI' AND `script_name` = '')
        THEN 'Unexpected Hazzuri Darkcaller template'
    WHEN EXISTS (SELECT 1 FROM `creature_spells` WHERE `entry` = 918120)
      OR EXISTS (SELECT 1 FROM `creature_template` WHERE 918120 IN (`spell_list_id`, `pet_spell_list_id`))
        THEN 'Hazzuri Darkcaller spell list ID in use'
END;

EXECUTE IMMEDIATE IF(@darkcaller_conflict IS NULL, 'DO 0',
    'SIGNAL SQLSTATE ''45000'' SET MESSAGE_TEXT = @darkcaller_conflict');

-- Timers in seconds. Pain targets the victim, Hex skips top threat, Heal requires more than 50% missing HP.
INSERT INTO `creature_spells`
    (`entry`, `name`,
     `spellId_1`, `castTarget_1`, `delayInitialMin_1`, `delayInitialMax_1`, `delayRepeatMin_1`, `delayRepeatMax_1`,
     `spellId_2`, `castTarget_2`, `delayInitialMin_2`, `delayInitialMax_2`, `delayRepeatMin_2`, `delayRepeatMax_2`,
     `spellId_3`, `castTarget_3`, `delayInitialMin_3`, `delayInitialMax_3`, `delayRepeatMin_3`, `delayRepeatMax_3`)
VALUES
    (918120, 'Hazzuri Darkcaller',
     11639,  1, 1, 3, 18, 22,
     11641,  5, 5, 9, 20, 25,
     11642, 15, 0, 0, 12, 16);

-- Only Darkcaller leaves the shared list.
UPDATE `creature_template`
SET `spell_list_id` = 918120
WHERE `entry` = 91812 AND `spell_list_id` = 79950;
