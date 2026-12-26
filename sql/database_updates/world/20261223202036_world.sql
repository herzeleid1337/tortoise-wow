-- Normalize profession rank and recipe training prices in personal trainer lists.
UPDATE `npc_trainer`
SET `spellcost` = CASE `spell`
    WHEN 30223 THEN 500  -- Journeyman Jewelcrafting
    WHEN 30225 THEN 5000 -- Expert Jewelcrafting
    WHEN 10629 THEN 4000 -- Wolfshead Helm
    WHEN 10648 THEN 5500 -- Feathered Breastplate
    WHEN 13623 THEN 2250 -- Enchant Bracer - Lesser Intellect
    WHEN 41769 THEN 5000 -- Dense Gemstone Cluster
END
WHERE `spell` IN (30223, 30225, 10629, 10648, 13623, 41769);

-- Apply the same prices to shared trainer templates.
UPDATE `npc_trainer_template`
SET `spellcost` = CASE `spell`
    WHEN 30223 THEN 500
    WHEN 30225 THEN 5000
    WHEN 10629 THEN 4000
    WHEN 10648 THEN 5500
    WHEN 13623 THEN 2250
    WHEN 41769 THEN 5000
END
WHERE `spell` IN (30223, 30225, 10629, 10648, 13623, 41769);

-- Minor Trollblood Ring is learned from Plans: Minor Trollblood Ring (50298).
DELETE FROM `npc_trainer` WHERE `spell` = 41230;
DELETE FROM `npc_trainer_template` WHERE `spell` = 41230;
