-- Restore base prices for 23 Jewelcrafting recipes imported at 90% of cost.
-- Match the original trainer spell and price so reruns preserve corrected prices.
UPDATE `npc_trainer_template`
SET `spellcost` = `spellcost` * 10 / 9
WHERE `entry` IN (3, 4, 5, 6, 7)
  AND `reqskill` = 755
  AND (`spell`, `spellcost`) IN (
      (41000, 45), (41002, 45), (41004, 45), (41006, 45),
      (41008, 90), (41010, 90), (41012, 90), (41014, 90),
      (41016, 270), (41018, 180), (41020, 180), (41022, 180),
      (41024, 180), (41026, 180), (41028, 225), (41030, 180),
      (41032, 180), (41034, 180), (41036, 180), (41042, 450),
      (41066, 450), (41204, 1350), (41270, 22500)
  );
