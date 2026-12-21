-- Frostfire Vestments (8 pieces): Rift Feedback affects direct single-target
-- damage spells and Arcane Missiles. Match the client modifier mask to the server's target
-- restrictions (Fireball, Fire Blast, Scorch, Frostbolt, Pyroblast, Frostfire
-- Bolt, Arcane Surge, Arcane Rupture and Arcane Missiles).
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`)
VALUES (52590, 0, 12891195443);
