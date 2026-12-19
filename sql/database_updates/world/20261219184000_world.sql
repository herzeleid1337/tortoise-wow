-- Judgement Battlegear (8): Judgement Smite scales with Holy spell power
-- using the standard single-target instant spell coefficient.
UPDATE `spell_template` SET `effectBonusCoefficient1` = 0.429 WHERE `entry` = 21889;
