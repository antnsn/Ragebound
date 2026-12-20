-- The stats a warrior gears for, per spec, for the panel beside the character sheet (LibBound Stats).
-- tree: the talent tree in the game's order; the tree with the most points picks the preset, the
-- Stats options page can pick another and tick rows on or off. Row ids: lib.STAT_ROWS in LibBound.
local _, ns = ...
if ns.disabled then return end

local function Damage() return { "hit", "crit", "str", "ap", "expertise" } end
ns.StatPresets({
	{ key = "arms", name = "Arms", tree = 1, default = true, rows = Damage() },
	{ key = "fury", name = "Fury", tree = 2, rows = Damage() },
	{ key = "prot", name = "Protection", tree = 3, rows = { "sta", "armor", "def", "block", "hit" } },
})
