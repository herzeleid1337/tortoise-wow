-- Give Drowned Soul, Captain Faelon and Hydrox separate ranged spell lists.
-- Check all three IDs before writing to MyISAM tables, including unassigned references.
SET @caster_conflict = CASE
    WHEN (SELECT COUNT(*) FROM `creature_template`
          WHERE `entry` IN (92164, 92167, 92939) AND `spell_list_id` = 0
            AND `ai_name` = 'EventAI' AND `script_name` = '') <> 3
        THEN 'Missing caster or unexpected AI or spell list'
    WHEN EXISTS (SELECT 1 FROM `creature_spells` WHERE `entry` IN (921640, 921670, 929390))
      OR EXISTS (SELECT 1 FROM `creature_template`
                 WHERE `spell_list_id` IN (921640, 921670, 929390)
                    OR `pet_spell_list_id` IN (921640, 921670, 929390))
        THEN 'Caster spell list ID already in use'
END;

EXECUTE IMMEDIATE IF(@caster_conflict IS NULL, 'DO 0',
    'SIGNAL SQLSTATE ''45000'' SET MESSAGE_TEXT = @caster_conflict');

-- Target 1 is the current victim. Flag 8 makes this the main ranged attack. Timers are in seconds.
INSERT INTO `creature_spells`
    (`entry`, `name`, `spellId_1`, `castTarget_1`, `castFlags_1`, `delayInitialMin_1`, `delayInitialMax_1`, `delayRepeatMin_1`, `delayRepeatMax_1`)
VALUES
    (921640, 'Drowned Soul', 9672, 1, 8, 0, 0, 2, 3),
    (921670, 'Captain Faelon', 20823, 1, 8, 0, 0, 3, 4),
    (929390, 'Hydrox', 20822, 1, 8, 0, 0, 2, 3);

-- Link each caster to its own list (template entry x 10).
UPDATE `creature_template`
SET `spell_list_id` = `entry` * 10
WHERE `entry` IN (92164, 92167, 92939) AND `spell_list_id` = 0;
