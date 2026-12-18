-- Restore Maris Granger's default greeting. Her event greetings use separate conditions.
INSERT INTO `gossip_menu` (`entry`, `text_id`, `script_id`, `condition_id`)
SELECT 9020, 1208, 0, 0
WHERE NOT EXISTS (
    SELECT 1 FROM `gossip_menu` WHERE `entry` = 9020 AND `text_id` = 1208
);
