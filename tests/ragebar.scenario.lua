--@moods: idle some full combat always off number vertical secret secretidle unlocked change flat blizzard flatvertical pickflat pickpainted lookoption blizzardvertical
-- the rage bar (LibBound): Marius' bar, filled to your rage, the number on it, a glowing line at
-- the fill's end and a glow round it at full; shown in combat or while you have rage.
-- Nothing of it is drawn outside the bar, in any look, lying or upright (LibBound 95)
local T = dofile(wb.dir .. "/tests/_warrior.lua")
local m = wb.mood
T.warrior({ 6673 })
local p = wb.state.player
p.powerType, p.powerMax = 1, 100
p.power = ({ idle = 0, some = 40, full = 100, combat = 0, always = 0, off = 40, number = 40, vertical = 40,
	secret = 40, secretidle = 40, unlocked = 0, change = 0, flat = 100, blizzard = 40, flatvertical = 40,
	pickflat = 40, pickpainted = 40, lookoption = 40, blizzardvertical = 40 })[m]
if m == "secret" or m == "secretidle" then p.secretPower = true end
local db = {}
if m == "always" then db.powerAlways = true end
if m == "off" then db.powerBar = false end
if m == "number" then db.powerNumber = false end
if m == "vertical" or m == "flatvertical" or m == "blizzardvertical" then db.powerVertical = true end
if m == "flat" or m == "flatvertical" then db.skin = "flat" end
if m == "blizzard" or m == "blizzardvertical" then db.skin = "blizzard" end
if m == "pickflat" then db.powerLook = "flat" end -- the bar's own pick, in the Rage skin
if m == "pickpainted" then db.skin = "flat"; db.powerLook = "painted" end
wb.login({ saved = { RageboundDB = db } })
if m == "combat" or m == "secret" then wb.combat(true) end
local function Rage(n) p.power = n; wb.fire("UNIT_POWER_FREQUENT", "player", "RAGE") end
wb.advance(1)

local bar = wb.frame("RageboundPowerBar")
wb.check(bar ~= nil, "the bar exists")
local shown = wb.shown("RageboundPowerBar")
local sb = bar.status
-- the layout helper (it needs the logged-in client): it also teaches the stand-in client
-- SetClipsChildren, so the bar is laid out once more for the fill box to say that it clips
local L = dofile(wb.dir .. "/Libs/LibBound/tests/layout.lua")
local function Relay()
	wb.ns.db.powerVertical = not wb.ns.db.powerVertical; wb.ns.Refresh()
	wb.ns.db.powerVertical = not wb.ns.db.powerVertical; wb.ns.Refresh()
end

-- The stand-in client does not size a status bar's fill: do it as the game does (from the left,
-- or from the bottom when upright), so the line at the fill's end can be placed and measured.
local function Fill()
	local fill, part = sb:GetStatusBarTexture(), sb:GetValue() / sb.__max
	local l, r, t, b = L.Rect(sb, bar)
	fill:ClearAllPoints()
	if bar.vertical then
		fill:SetPoint("BOTTOMLEFT", sb, "BOTTOMLEFT"); fill:SetPoint("BOTTOMRIGHT", sb, "BOTTOMRIGHT")
		fill:SetHeight((t - b) * part)
	else
		fill:SetPoint("TOPLEFT", sb, "TOPLEFT"); fill:SetPoint("BOTTOMLEFT", sb, "BOTTOMLEFT")
		fill:SetWidth((r - l) * part)
	end
end
-- nothing sticks out of the bar: almost empty, in between, almost full and full
local function Inside(what)
	for _, n in ipairs({ 1, 40, 99, 100 }) do
		Rage(n); Fill()
		local out = L.Outside(bar)
		wb.check(#out == 0, ("%s at %d rage: all of it inside the bar%s"):format(what, n, #out > 0 and (": " .. table.concat(out, "; ")) or ""))
	end
	Rage(40); Fill()
end
-- the plain looks: the line at the fill's end is no thicker than the fill, and in Flat it is
-- the last of the fill itself
local function PlainSpark()
	Relay()
	Rage(40); Fill()
	local l, r, t, b = L.Rect(sb, bar)
	local sl, sr, st, sbm = L.Rect(bar.spark, bar)
	local fl, fr, ft, fb = L.Rect(sb:GetStatusBarTexture(), bar)
	wb.expect("the line shows", bar.spark:IsShown(), true)
	if bar.vertical then
		wb.expect("the line: as wide as the fill", sr - sl, r - l)
		wb.check(sl >= l and sr <= r, "the line: inside the fill's width")
		if bar.look == "flat" then wb.check(st <= ft and sbm >= fb, "Flat: the line is the top of the fill") end
	else
		wb.expect("the line: as high as the fill", st - sbm, t - b)
		wb.check(st <= t and sbm >= b, "the line: inside the fill's height")
		if bar.look == "flat" then wb.check(sr <= fr and sl >= fl, "Flat: the line is the end of the fill") end
	end
	wb.expect("the fill box cuts off what would pass it", sb:DoesClipChildren(), true)
	-- the glow at the fill's end: a bloom back into the fill and a shorter one ahead, both as
	-- thick as the fill and touching its end
	local thick = bar.vertical and (r - l) or (t - b)
	for name, g in pairs({ bloom = bar.bloom, bloomAhead = bar.bloomAhead }) do
		wb.expect(name .. ": shows with the line", g:IsShown(), true)
		local gl, gr, gt, gb = L.Rect(g, bar)
		wb.expect(name .. ": as thick as the fill", bar.vertical and (gr - gl) or (gt - gb), thick)
		if bar.vertical then
			wb.check(gl >= l and gr <= r, name .. ": inside the fill's width")
			wb.expect(name .. ": at the fill's end", name == "bloom" and gt or gb, ft)
		else
			wb.check(gt <= t and gb >= b, name .. ": inside the fill's height")
			wb.expect(name .. ": at the fill's end", name == "bloom" and gr or gl, fr)
		end
	end
	wb.check(L.Rect(bar.bloom, bar) and (bar.bloom:GetWidth() + bar.bloom:GetHeight()) > (bar.bloomAhead:GetWidth() + bar.bloomAhead:GetHeight()), "the glow reaches further back than ahead")
	-- the plain bar is 20 thick: "100" fits on it upright
	wb.expect("the plain bar's thickness", math.min(bar:GetWidth(), bar:GetHeight()), 20)
	Rage(100)
	wb.expect("full: no glow at the end", bar.bloom:IsShown() or bar.bloomAhead:IsShown(), false)
	wb.check(L.NaturalWidth(bar.text) <= math.min(bar:GetWidth(), bar:GetHeight()), ("\"100\" (%d px) fits across the bar"):format(L.NaturalWidth(bar.text)))
	Rage(40); Fill()
end

if m == "idle" then
	wb.expect("no rage, out of combat: hidden", shown, false)
elseif m == "some" then
	wb.expect("shown with rage", shown, true)
	wb.expect("filled to the rage", sb:GetValue(), 40)
	wb.expect("out of 100", sb.__max, 100)
	wb.expect("the number on it", bar.text:GetText(), "40")
	wb.expect("the line at the fill's end", bar.spark:IsShown(), true)
	wb.expect("no full glow below 100", bar.full:IsShown(), false)
	wb.expect("horizontal by default", bar.vertical, false)
	wb.expect("the painted look in the Rage skin", bar.look, "painted")
	wb.check(bar:GetWidth() > bar:GetHeight(), "wider than tall")
	Inside("painted")
	wb.expect("the painted bar has no bloom (its spark is painted)", bar.bloom, nil)
elseif m == "full" then
	wb.expect("full: the glow", bar.full:IsShown(), true)
	wb.expect("full: no line (the fill reaches the end)", bar.spark:IsShown(), false)
elseif m == "combat" then
	wb.expect("in combat, even with no rage: shown", shown, true)
	wb.expect("empty: no line", bar.spark:IsShown(), false)
elseif m == "always" then
	wb.expect("shown always when picked", shown, true)
elseif m == "off" then
	wb.expect("hidden when the bar is off", shown, false)
elseif m == "number" then
	wb.expect("the number can be turned off", bar.text:IsShown(), false)
elseif m == "vertical" then
	wb.expect("vertical when picked", bar.vertical, true)
	wb.check(bar:GetHeight() > bar:GetWidth(), "taller than wide")
	Inside("painted, upright")
	wb.ns.db.powerVertical = false
	wb.ns.Refresh()
	wb.expect("switches back without a reload", bar.vertical, false)
	wb.check(bar:GetWidth() > bar:GetHeight(), "wider than tall again")
elseif m == "secret" then
	-- rage the addon can't read: the game still fills the bar and writes the number
	wb.expect("in combat: shown", shown, true)
	wb.expect("the bar gets the value as it is", sb:GetValue(), wb.SECRET)
	wb.expect("and the number too", bar.text:GetText(), wb.SECRET)
	wb.expect("no full glow (it can't tell)", bar.full:IsShown(), false)
	wb.expect("and no error", #wb.takeErrors(), 0)
elseif m == "secretidle" then
	wb.expect("out of combat, unreadable: hidden", shown, false)
elseif m == "unlocked" then
	wb.ns.ToggleMove()
	wb.expect("shown while unlocked, to place it", wb.shown("RageboundPowerBar"), true)
	local moved = false
	for _, mv in ipairs(wb.ns.movers) do if mv.frame == bar then moved = mv.key == "pbPoint" end end
	wb.check(moved, "it can be moved (saved as pbPoint)")
	wb.ns.ToggleMove()
	wb.expect("hidden again once locked", wb.shown("RageboundPowerBar"), false)
elseif m == "flat" or m == "blizzard" then
	-- the Blizzard and Flat skins: a plain bar instead of the painted one
	wb.expect("the plain look (" .. m .. ")", bar.look, m)
	wb.expect("shown, filled", sb:GetValue(), m == "flat" and 100 or 40)
	wb.check(bar:GetWidth() > bar:GetHeight(), "wider than tall")
	if m == "flat" then wb.expect("full: its edge lights up", bar.full:IsShown(), true) end
	PlainSpark()
	Inside(m)
elseif m == "flatvertical" or m == "blizzardvertical" then
	-- Marius' bug (2026-12-20): upright in Flat the line was twice as wide as the bar
	wb.expect("plain and vertical", bar.look == (m == "flatvertical" and "flat" or "blizzard") and bar.vertical, true)
	wb.check(bar:GetHeight() > bar:GetWidth(), "taller than wide")
	PlainSpark()
	Inside(m)
	wb.ns.db.powerVertical = false
	wb.ns.Refresh()
	PlainSpark()
	Inside(m .. ", laid down again")
elseif m == "change" then
	Rage(25)
	wb.expect("rage comes in: shown", wb.shown("RageboundPowerBar"), true)
	wb.expect("filled to it", sb:GetValue(), 25)
	Rage(100)
	wb.expect("full glow", bar.full:IsShown(), true)
	Rage(0)
	wb.expect("spent, out of combat: hidden", wb.shown("RageboundPowerBar"), false)
elseif m == "pickflat" then
	wb.expect("Flat picked for the bar: flat in the Rage skin", bar.look, "flat")
elseif m == "pickpainted" then
	wb.expect("Painted picked for the bar: painted in the Flat skin", bar.look, "painted")
elseif m == "lookoption" then
	wb.expect("by default the bar follows the skin", wb.ns.db.powerLook, "skin")
	wb.expect("painted in the Rage skin", bar.look, "painted")
	wb.slash("/rage")
	for i, pg in ipairs(wb.ns.optionsState.pages) do if pg.title == "Rage bar" then wb.ns.optionsState.Select(i) end end
	local found = {}
	for _, f in ipairs(wb.frames()) do
		for _, r in ipairs(f.__regions or {}) do
			if r.__text and r:IsVisible() then found[(r.__text:gsub("|c%x%x%x%x%x%x%x%x[<>]|r", ""):match("^%s*(.-)%s*$"))] = true end
		end
	end
	wb.check(found["Look"] and found["As the skin"], "the Rage bar page has the Look choice")
	wb.check(not found["Reload to switch the bar's look."], "no reload asked while nothing changed")
end

for _, bad in ipairs({ "AnimGroup:SetLoopType", "Anim:SetScale" }) do
	wb.check(not wb.gaps[bad], "no " .. bad .. " (not in the game)")
end
