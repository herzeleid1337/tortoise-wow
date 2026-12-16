-- Restore Zalsu the Wanderer's greeting when players open his gossip menu.
INSERT IGNORE INTO `broadcast_text` (`entry`, `male_text`, `female_text`)
VALUES
    (6272601,
     'Something strange be hanging on the wind... Take a moment, and listen, you can hear it too, should you focus yourself.',
     'Something strange be hanging on the wind... Take a moment, and listen, you can hear it too, should you focus yourself.');

INSERT IGNORE INTO `npc_text` (`ID`, `BroadcastTextID0`, `Probability0`)
VALUES (6272601, 6272601, 1);

INSERT IGNORE INTO `gossip_menu` (`entry`, `text_id`)
VALUES (62726, 6272601);

UPDATE `creature_template`
SET `gossip_menu_id` = 62726
WHERE `entry` = 62726;
