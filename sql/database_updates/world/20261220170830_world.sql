-- Pet Trainers received the ordinary Hunter lessons in the trainer import.
-- Remove only those lessons from the 18 Hunter pet trainers.
DELETE nt FROM `npc_trainer` AS nt
JOIN `creature_template` AS ct ON ct.`entry` = nt.`entry`
WHERE ct.`entry` IN (
    543, 2878, 2879, 3306, 3545, 3620, 3622, 3624, 3688, 3698, 4320,
    10086, 10088, 10089, 10090, 60488, 61629, 62949
)
  AND ct.`trainer_type` = 3
  AND ct.`trainer_class` = 3
  AND nt.`spell` IN (
    1563,                         -- Trueshot Aura
    20931, 20932, 20933, 20934, 20935, -- Aimed Shot ranks 2-6
    47296, 51502, 51503, 51504, 51505, 51506, -- Aspect of the Wolf ranks 1-6
    47319, 47320, 47321, 47322, 47323, -- Steady Shot ranks 1-5
    47338,                        -- Aspect of the Viper
    52417, 52418                   -- Carve ranks 2-3
  );

-- Heartclaw (spawn GUID 2578430, template 61630) is a quest NPC, not a trainer.
-- Clear only the trainer flag and remove its now-unused trainer catalog.
UPDATE `creature_template`
SET `npc_flags` = `npc_flags` & ~16
WHERE `entry` = 61630;

DELETE FROM `npc_trainer` WHERE `entry` = 61630;
