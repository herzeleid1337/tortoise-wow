-- Gnome hunter quest 80341 uses the same Snow Leopard as dwarf quest 6084.
UPDATE `item_required_target`
SET `target_entry` = 1201
WHERE `entry` = 91774 AND `type` = 1 AND `target_entry` = 80332;
