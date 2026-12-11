-- Your Rend, Sunder Armor and shouts on your target, with the time left drawn by the game (LibBound DotWatch).
-- Spell IDs and durations are Classic values, placeholders until checked in game (bead); every known
-- rank is also found by name in your spellbook.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallDotWatch(ns, {
	{ key = "rend", name = "Rend", icon = 132155,
		duration = { [772] = 9, [6546] = 12, [6547] = 15, [6548] = 18, [11572] = 21, [11573] = 21, [11574] = 21 },
		ids = { 772, 6546, 6547, 6548, 11572, 11573, 11574 } },
	{ key = "sunder", name = "Sunder Armor", icon = 132363, duration = 30, ids = { 7386, 7405, 8380, 11596, 11597 } },
	{ key = "demo", name = "Demoralizing Shout", icon = 132366, duration = 30, ids = { 1160, 6190, 11554, 11555, 11556 } },
	{ key = "clap", name = "Thunder Clap", icon = 136105,
		duration = { [6343] = 10, [8198] = 14, [8204] = 18, [8205] = 22, [11580] = 26, [11581] = 30 },
		ids = { 6343, 8198, 8204, 8205, 11580, 11581 } },
})
