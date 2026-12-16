-- Restore Anna Lacroix's Syndicate reputation stock. The item templates enforce the purchase ranks.
INSERT IGNORE INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `itemflags`, `condition_id`)
VALUES
    -- Friendly, after the Syndicate Mask already in slot 0.
    (80946, 1, 55018, 0, 0, 0, 0),
    (80946, 2, 55019, 0, 0, 0, 0),
    (80946, 3, 55020, 0, 0, 0, 0),
    -- Honored.
    (80946, 4, 55021, 0, 0, 0, 0),
    (80946, 5, 55022, 0, 0, 0, 0),
    -- Revered.
    (80946, 6, 55023, 0, 0, 0, 0),
    (80946, 7, 55024, 0, 0, 0, 0),
    (80946, 8, 55025, 0, 0, 0, 0),
    -- Exalted.
    (80946, 9, 55028, 0, 0, 0, 0),
    (80946, 10, 55029, 0, 0, 0, 0),
    (80946, 11, 55030, 0, 0, 0, 0),
    (80946, 12, 55031, 0, 0, 0, 0);
