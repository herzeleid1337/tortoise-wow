-- Restore the missing page links for the six books sold by Trevor Melain (issue #689).
UPDATE `page_text`
SET `next_page` = CASE
    WHEN `entry` IN (50762, 50771, 50786, 50819, 50837, 50854) THEN 0
    ELSE `entry` + 1
END
WHERE `entry` BETWEEN 50758 AND 50762 -- The Nobles of Northwind
   OR `entry` BETWEEN 50763 AND 50771 -- The Greatest Minds of Azeroth - Gnomish Inventors
   OR `entry` BETWEEN 50772 AND 50786 -- The Hag of the Woods
   OR `entry` BETWEEN 50809 AND 50819 -- Sir Edrin Vellas - Beginnings
   OR `entry` BETWEEN 50820 AND 50837 -- Sir Edrin Vellas - Trials
   OR `entry` BETWEEN 50838 AND 50854; -- Sir Edrin Vellas - Legacy
