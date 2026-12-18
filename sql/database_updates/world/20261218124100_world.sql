-- Arcane Rupture: use the original 20% damage modifier on missiles and 20% cost modifier on the channel.
-- The old aura script added duplicate damage modifiers and redirected the cost modifier to the damage spell.
UPDATE `spell_template`
SET `script_name` = ''
WHERE `entry` = 52502 AND `script_name` = 'spell_mage_arcane_rupture_buff';
