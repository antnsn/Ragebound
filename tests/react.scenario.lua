--@moods: usable nopower unknown off cooldown sound unlock secret options painted plain lateevent
-- Revenge, Overpower, Execute (Procs.lua, LibBound ReactiveWatch): shown while the game says the
-- spell can be used (C_Spell.IsSpellUsable is not secret on Forever)
local T = dofile(wb.dir .. "/tests/_warrior.lua")
local m = wb.mood
T.warrior({})
if m ~= "unknown" then wb.state.spells[6574] = "Revenge" end -- rank 2 known
wb.login(m == "off" and { saved = { RageboundDB = { revengeReact = false } } } or nil)
local answer = { usable = false, noPower = false }
local asked
local secret = false
wb.G.C_Spell.IsSpellUsable = function(id)
	asked = id
	if secret then return wb.SECRET, wb.SECRET end
	return answer.usable, answer.noPower
end
local played = 0
rawset(wb.G, "PlaySound", function() played = played + 1 end)
wb.fire("SPELL_UPDATE_USABLE")
wb.advance(2)
secret = m == "secret"
local ns = wb.ns
local name = "RageboundRevengeReact"
wb.check(not wb.shown(name), "nothing to press yet: hidden")
local function light(u, n) answer.usable, answer.noPower = u, n; wb.fire("SPELL_UPDATE_USABLE"); wb.advance(0.1) end
if m == "usable" then
	light(true, false)
	wb.check(wb.shown(name), "usable: shown")
	wb.expect("the highest known rank is asked", asked, 6574)
	light(false, false)
	wb.check(not wb.shown(name), "no longer usable: hidden")
elseif m == "nopower" then
	light(false, true)
	local w = ns.reactiveWatches[1]
	wb.check(wb.shown(name) and not w.border:IsShown(), "rage short: shown, dimmed, no lit border")
elseif m == "unknown" then
	light(true, false)
	wb.check(not wb.shown(name), "Revenge not learned: hidden")
elseif m == "off" then
	light(true, false)
	wb.check(not wb.shown(name), "switched off: hidden")
elseif m == "cooldown" then
	light(true, false)
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "player", "cast-1", 6574)
	wb.advance(0.1)
	wb.check(not wb.shown(name), "just cast: hidden for its cooldown")
	wb.advance(5.2)
	wb.check(wb.shown(name), "cooldown over and still usable: shown again")
	wb.fire("UNIT_SPELLCAST_SUCCEEDED", "party1", "cast-2", 6574)
	wb.advance(0.1)
	wb.check(wb.shown(name), "someone else's cast does not count")
elseif m == "sound" then
	wb.expect("sound off by default", ns.db.revengeReactSound, false)
	light(true, false)
	wb.expect("off: no sound", played, 0)
	light(false, false)
	ns.db.revengeReactSound = true
	light(true, false)
	wb.expect("on: one sound when it lights up", played, 1)
	wb.fire("UNIT_POWER_FREQUENT", "player"); wb.advance(0.1)
	wb.expect("still lit: no second sound", played, 1)
	light(false, true)
	light(true, false)
	wb.expect("lit again after rage was short: one more", played, 2)
elseif m == "unlock" then
	wb.slash("/rage unlock")
	wb.advance(0.1)
	wb.check(wb.shown(name), "unlocked: shown to place it")
	local w = ns.reactiveWatches[1]
	wb.expect("unlocked: the painting's still, not the sheet", w.paintTex:GetTexture(), ns.MEDIA .. "Revenge")
	wb.check(not (w.loop and w.loop:IsPlaying()), "and no flipbook running")
elseif m == "secret" then
	light(true, false)
	wb.check(not wb.shown(name), "a secret answer: hidden, not guessed")
elseif m == "painted" then
	-- the painting by default: the flipbook plays while it shows, stops when it hides
	local w = ns.reactiveWatches[1]
	light(true, false)
	wb.check(w.painted:IsShown() and not w.classic:IsShown(), "painted by default")
	wb.expect("the painted frame is 64 px", (wb.frame(name):GetWidth()), 64)
	wb.check(w.loop and w.loop:IsPlaying(), "the loop plays while it shows")
	wb.expect("on the sheet", w.paintTex:GetTexture(), ns.MEDIA .. "RevengeLoop")
	light(false, false)
	wb.check(not w.loop:IsPlaying(), "and stops when it hides")
	wb.expect("back on the still", w.paintTex:GetTexture(), ns.MEDIA .. "Revenge")
elseif m == "plain" then
	ns.db.revengeReactArt = false
	light(true, false)
	local w = ns.reactiveWatches[1]
	wb.check(w.classic:IsShown() and not w.painted:IsShown(), "Painted off: the game's icon")
	wb.expect("the plain frame is 44 px", (wb.frame(name):GetWidth()), 44)
elseif m == "lateevent" then
	-- no event at all: out of combat it waits for one, in combat it asks again by itself
	answer.usable = true
	wb.advance(0.5)
	wb.check(not wb.shown(name), "out of combat, no event: not asked again")
	wb.combat(true)
	wb.advance(0.15)
	wb.check(wb.shown(name), "in combat: shown within a tenth of a second, without the event")
	answer.usable = false
	wb.advance(0.15)
	wb.check(not wb.shown(name), "and gone as fast")
elseif m == "options" then
	wb.slash("/rage")
	for i, p in ipairs(ns.optionsState.pages) do if p.title == "Procs" then ns.optionsState.Select(i) end end
	local found = {}
	for _, f in ipairs(wb.frames()) do
		for _, r in ipairs(f.__regions or {}) do
			if r.__text and r:IsVisible() then found[r.__text] = true end
		end
	end
	wb.check(found["Show Revenge"] and found["Show Overpower"] and found["Show Execute"], "the Procs page has a switch for each")
	wb.check(found["Sound when Revenge is ready"], "and the sound switch")
	wb.check(found["Painted Revenge"] and found["Painted Overpower"] and found["Painted Execute"], "a Painted switch for each")
end
