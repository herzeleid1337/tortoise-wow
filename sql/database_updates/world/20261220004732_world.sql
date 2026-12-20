-- Bonescythe: include Noxious Assault in Head Rush and Revealed Flaw.
-- Reduced Threat covers the same four builders and Eviscerate, excluding Ambush.
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(28811, 0, 549789499398), -- 0x8002020006
(28815, 0, 549789368326); -- 0x8002000006

-- Trickster: include Envenom in Dispatch's finishing moves and Noxious Assault in Nightblade.
REPLACE INTO `spell_affect` (`entry`, `effectId`, `SpellFamilyMask`) VALUES
(52562, 1, 68723539968),   -- 0x10003E0000
(52564, 0, 549789368326);  -- 0x8002000006

-- Head Rush still requires a critical melee ability; Nightblade retains its original
-- combo generators and also procs from Noxious Assault, Surprise Attack and Mark for Death.
REPLACE INTO `spell_proc_event`
(`entry`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `procFlags`, `procEx`, `ppmRate`, `CustomChance`, `Cooldown`) VALUES
(28812, 0, 8, 549789368326, 0, 0, 0, 2, 0, 0, 0),    -- 0x8002000006
(52563, 0, 8, 592806151950, 0, 0, 4112, 0, 0, 0, 0); -- 0x8A0600070E
