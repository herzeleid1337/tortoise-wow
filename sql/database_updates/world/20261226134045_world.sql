-- Combat abilities adapted from Thorsten42/vmangos 504a6fc6bc67c80fffa4d6bdd572a3146f94b3fe.
-- Stage private spell lists (entry * 10) before writing to MyISAM tables.
-- Timers are estimates in seconds. Target 15 heals a friendly unit below 50% health.
DROP TEMPORARY TABLE IF EXISTS `npc_spells_20261226134045`;
CREATE TEMPORARY TABLE `npc_spells_20261226134045` LIKE `creature_spells`;

INSERT INTO `npc_spells_20261226134045`
    (`entry`, `name`, `spellId_1`, `castTarget_1`, `castFlags_1`,
     `delayInitialMin_1`, `delayInitialMax_1`, `delayRepeatMin_1`, `delayRepeatMax_1`,
     `spellId_2`, `castTarget_2`, `castFlags_2`,
     `delayInitialMin_2`, `delayInitialMax_2`, `delayRepeatMin_2`, `delayRepeatMax_2`)
VALUES
    (   190, 'Undermarket Mercenary', 8242, 1, 0, 6, 10, 20, 30, 0, 0, 0, 0, 0, 0, 0),
    (   510, 'Frostmane Slave', 7159, 1, 0, 3, 4, 2, 9, 0, 0, 0, 0, 0, 0, 0),
    (  1080, 'Frostmane Warrior', 11976, 1, 0, 5, 10, 5, 11, 0, 0, 0, 0, 0, 0, 0),
    (604320, 'Tide Lord Naszharr', 15663, 1, 0, 4, 7, 9, 13, 0, 0, 0, 0, 0, 0, 0),
    (604330, 'Laszan', 25710, 1, 0, 6, 8, 9, 13, 0, 0, 0, 0, 0, 0, 0),
    (604420, 'Bael Modan Golem', 56, 1, 0, 5, 10, 60, 70, 0, 0, 0, 0, 0, 0, 0),
    (604680, 'Twisted Water Elemental', 25304, 1, 0, 1, 5, 8, 13, 0, 0, 0, 0, 0, 0, 0),
    (606160, 'Citadel Preacher', 6064, 15, 0, 0, 0, 13, 19, 0, 0, 0, 0, 0, 0, 0),
    (802590, 'Mist Fox', 16460, 1, 32, 4, 9, 20, 30, 0, 0, 0, 0, 0, 0, 0),
    (917660, 'Captain Barlgruf', 11975, 0, 0, 9, 14, 14, 18, 8814, 1, 0, 5, 9, 12, 15),
    (917910, 'Heketh', 744, 1, 0, 9, 20, 25, 26, 745, 1, 0, 5, 8, 7, 16),
    (918150, 'Hazzuri Stalker', 7159, 1, 0, 5, 8, 6, 9, 0, 0, 0, 0, 0, 0, 0),
    (918160, 'Hazzuri Headhunter', 8242, 1, 0, 6, 10, 20, 30, 0, 0, 0, 0, 0, 0, 0),
    (918240, 'Hazzuri Scavenger', 3604, 1, 0, 6, 6, 20, 20, 17230, 4, 32, 3, 5, 12, 18),
    (918350, 'Deepsnap Viceclaw', 3604, 1, 0, 6, 6, 20, 20, 0, 0, 0, 0, 0, 0, 0),
    (918400, 'Deeptide Myrmidon', 11976, 1, 0, 5, 7, 6, 9, 0, 0, 0, 0, 0, 0, 0),
    (918410, 'Deeptide Siren', 11976, 1, 0, 5, 7, 6, 9, 0, 0, 0, 0, 0, 0, 0),
    (918420, 'Deeptide Tidehunter', 11976, 1, 0, 5, 7, 6, 9, 0, 0, 0, 0, 0, 0, 0),
    (918430, 'Deeptide Serpent Guard', 11976, 1, 0, 5, 7, 6, 9, 0, 0, 0, 0, 0, 0, 0),
    (918610, 'Wallowfin Shorerunner', 13443, 1, 0, 8, 8, 20, 20, 0, 0, 0, 0, 0, 0, 0),
    (919120, 'Possessed Axe', 28334, 0, 0, 4, 4, 15, 15, 24408, 1, 0, 0, 5, 5, 20),
    (921570, 'Seer Jang''zo', 10413, 1, 0, 7, 7, 7, 7, 0, 0, 0, 0, 0, 0, 0),
    (921620, 'Princess Shasza', 10605, 1, 0, 5, 9, 6, 9, 0, 0, 0, 0, 0, 0, 0);

-- Report the first conflict before inserting any spells or linking any templates.
SET @npc_conflict = CASE
    WHEN (SELECT COUNT(*) FROM `npc_spells_20261226134045` s
          JOIN `creature_template` c ON s.`entry` = c.`entry` * 10
          WHERE c.`ai_name` IN ('', 'EventAI') AND c.`script_name` = '') <> 23
      OR NOT EXISTS (SELECT 1 FROM `creature_template`
                     WHERE `entry` = 91987 AND `ai_name` = 'EventAI' AND `script_name` = '')
        THEN 'Missing creature or unexpected AI'
    WHEN EXISTS (SELECT 1 FROM `creature_template` c
                 LEFT JOIN `npc_spells_20261226134045` s ON s.`entry` = c.`entry` * 10
                 WHERE (s.`entry` IS NOT NULL OR c.`entry` = 91987) AND c.`spell_list_id` <> 0)
        THEN 'Creature already has a spell list'
    WHEN EXISTS (SELECT 1 FROM `creature_ai_events` e
                 LEFT JOIN `npc_spells_20261226134045` s ON s.`entry` = e.`creature_id` * 10
                 WHERE s.`entry` IS NOT NULL OR e.`creature_id` = 91987)
        THEN 'Existing AI event'
    WHEN EXISTS (SELECT 1 FROM `npc_spells_20261226134045` s JOIN `creature_spells` USING (`entry`))
        THEN 'Spell list ID in use'
    WHEN EXISTS (SELECT 1 FROM `npc_spells_20261226134045` s
                 JOIN `creature_template` c ON c.`spell_list_id` = s.`entry`)
        THEN 'Another creature references the spell list ID'
    WHEN EXISTS (SELECT 1 FROM `creature_ai_scripts` WHERE `id` = 9198701)
      OR EXISTS (SELECT 1 FROM `creature_ai_events`
                 WHERE 9198701 IN (`id`, `action1_script`, `action2_script`, `action3_script`))
        THEN 'Boar event or script ID in use'
END;

-- Keep the conditional error in a single statement for AutoUpdater.
EXECUTE IMMEDIATE IF(@npc_conflict IS NULL, 'DO 0',
    'SIGNAL SQLSTATE ''45000'' SET MESSAGE_TEXT = @npc_conflict');

INSERT INTO `creature_spells` SELECT * FROM `npc_spells_20261226134045`;

UPDATE `creature_template` c
JOIN `npc_spells_20261226134045` s ON s.`entry` = c.`entry` * 10
SET c.`spell_list_id` = s.`entry`
WHERE c.`spell_list_id` = 0;

DROP TEMPORARY TABLE `npc_spells_20261226134045`;

-- Cragtusk Boar rolls once on aggro, like Mountain Boar (1190).
INSERT INTO `creature_ai_scripts` (`id`, `command`, `datalong`, `data_flags`, `comments`)
VALUES (9198701, 15, 6268, 4, 'Cragtusk Boar - Cast Rushing Charge on self');

INSERT INTO `creature_ai_events` (`id`, `creature_id`, `event_type`, `event_chance`, `action1_script`, `comment`)
VALUES (9198701, 91987, 4, 30, 9198701, 'Cragtusk Boar - Cast Rushing Charge on aggro');
