-- Keep the requested wording local to Shylamiir and Borgus Steelhand.
INSERT IGNORE INTO `broadcast_text` (`entry`, `male_text`, `female_text`, `language_id`)
VALUES
    (550201, 'I hope that your interruption is for a good cause. I was in the middle of some important work.',
             'I hope that your interruption is for a good cause. I was in the middle of some important work.', 7),
    (723201, 'Can''t ya see I''m busy? This had better be good.', '', 7);

INSERT IGNORE INTO `npc_text` (`ID`, `BroadcastTextID0`, `Probability0`)
VALUES (550201, 550201, 1), (723201, 723201, 1);

-- Show the learned-skill greetings only when the holiday greetings cannot match.
-- Conditions 441 and 442 check the holiday auras. The reverse flag negates their OR.
INSERT IGNORE INTO `conditions` (`condition_entry`, `type`, `value1`, `value2`, `flags`)
VALUES
    (19201, 7, 182, 1, 0),        -- Herbalism learned
    (19202, -2, 441, 442, 1),     -- Neither holiday aura
    (19203, -1, 10217, 19202, 0), -- Fishing learned and neither holiday aura
    -- Herbalism learned and neither holiday aura.
    (19204, -1, 19201, 19202, 0);

-- Restore the ordinary greetings and keep the existing trainer options and holiday rows.
INSERT IGNORE INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`)
VALUES
    (9026, 5416, 0, 0),     -- Lawrence Schneider
    (9377, 1206, 0, 0),     -- Arnold Leland without Fishing
    (9377, 1205, 0, 19203), -- Arnold Leland with Fishing
    (9380, 550201, 0, 0),   -- Shylamiir without Herbalism
    (9380, 1203, 0, 19204), -- Shylamiir with Herbalism
    -- Borgus Steelhand.
    (9486, 723201, 0, 0);
