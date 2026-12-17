-- Link the goblin warlock breadcrumb Dabbling in Darkness to Creature of the Void.
UPDATE `quest_template`
SET `NextQuestId` = 1501,
    `NextQuestInChain` = 1501
WHERE `entry` = 41201;
