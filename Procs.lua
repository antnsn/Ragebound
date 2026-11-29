-- Abilities that light up when you can use them, in combat too (LibBound ReactiveWatch: the game
-- says whether a spell is usable without hiding it). Revenge after you block, dodge or parry;
-- Overpower after the target dodges; Execute below 20% health.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

-- the maintainer's paintings with their life laid on (tools/react_art): a still and a 4 s loop
local function Art(name, explain)
	return { size = 64, file = ns.MEDIA .. name, explain = explain,
		loop = { file = ns.MEDIA .. name .. "Loop", cols = 16, rows = 8, frames = 96, duration = 4 } }
end

Bound.InstallReactiveWatch(ns, {
	{ key = "revenge", ranks = ns.DATA.revenge, name = "Revenge", cooldown = 5,
		icon = "Interface\\Icons\\Ability_Warrior_Revenge",
		explain = "After you block, dodge or parry, Revenge can be used for a few seconds (Defensive Stance). The icon shows while you can press it, dimmed while rage is short.",
		point = { "CENTER", "UIParent", "CENTER", -70, -170 },
		art = Art("Revenge", "A painted angry eye: rage smoulders round it and its iris flares. Untick for the game's icon.") },
	{ key = "overpower", ranks = ns.DATA.overpower, name = "Overpower", cooldown = 5,
		icon = "Interface\\Icons\\Ability_MeleeDamage",
		explain = "After your target dodges, Overpower can be used for a few seconds (Battle Stance). The icon shows while you can press it, dimmed while rage is short.",
		point = { "CENTER", "UIParent", "CENTER", 0, -170 },
		art = Art("Overpower", "A painted great sword: light runs up the blade and sparks fly off it. Untick for the game's icon.") },
	{ key = "execute", ranks = ns.DATA.execute, name = "Execute",
		icon = "Interface\\Icons\\INV_Sword_48",
		explain = "Execute works on a target below 20% health. The icon shows while you can press it, dimmed while rage is short.",
		point = { "CENTER", "UIParent", "CENTER", 70, -170 },
		art = Art("Execute", "A painted blade in flames: light runs to its point and flashes there. Untick for the game's icon.") },
})
