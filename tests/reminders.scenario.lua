--@moods: shout stone page
-- "Show when" per reminder (LibBound 98): Always, Only in a group, Hide in raid. It gates the card, its
-- warning and what the buff key casts; the Reminders page has a row per reminder.
local T = dofile(wb.dir .. "/tests/_warrior.lua")
local R = dofile(wb.dir .. "/Libs/LibBound/tests/reminders.lua")
local m = wb.mood
T.warrior({ 6673 })
T.weapon(1000, 7) -- a sword
wb.state.bags[2862] = 3 -- and a stone for it
if m == "stone" then wb.state.auras.player = { wb.aura("Battle Shout", 6673, 180) } end
wb.login({ saved = { RageboundDB = { battleShoutCombat = false, stone = m == "stone" } } })
local ns = wb.ns
wb.advance(7)
if m == "shout" then
	R.Card(ns, "battleShout", "RageboundBattleShoutFrame", { spell = "Battle Shout", key = "RageboundBuffKey" })
elseif m == "stone" then
	R.Card(ns, "stone", "RageboundStoneFrame", { spell = "/use item:2862", key = "RageboundBuffKey", fight = false })
elseif m == "page" then
	R.Rows(ns, { "Battle Shout", "Weapon stone", "Well-Rested", "Well Fed", "Camp Benefits" })
	R.Sliders(ns, { "Battle Shout" })
end
