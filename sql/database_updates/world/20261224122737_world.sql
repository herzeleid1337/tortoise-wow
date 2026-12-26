-- Detach the timer-based Enrage list only from Raging Moonkin. Keep Rend (1016002) intact.
UPDATE `creature_template`
SET `spell_list_id` = 0
WHERE `entry` = 10160 AND `spell_list_id` = 101600;

-- Cast Enrage on self before broadcasting the emote. Abort the script if the cast fails.
DELETE FROM `creature_ai_scripts` WHERE `id` = 1016001;
INSERT INTO `creature_ai_scripts`
    (`id`, `delay`, `priority`, `command`, `datalong`, `data_flags`, `dataint`, `comments`)
VALUES
    (1016001, 0, 0, 15, 8599, 12, 0, 'Raging Moonkin - Cast Enrage on self'),
    (1016001, 0, 1, 0, 0, 0, 2384, 'Raging Moonkin - Enrage emote');

-- Trigger once per combat at 35% health or below. Retry if the cast fails.
DELETE FROM `creature_ai_events` WHERE `id` = 1016001 AND `creature_id` = 10160;
INSERT INTO `creature_ai_events`
    (`id`, `creature_id`, `event_type`, `event_chance`, `event_flags`,
     `event_param1`, `event_param2`, `action1_script`, `comment`)
VALUES
    (1016001, 10160, 2, 100, 12, 35, 0, 1016001, 'Raging Moonkin - Cast Enrage at 35% health');
