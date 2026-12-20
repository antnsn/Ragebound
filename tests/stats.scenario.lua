--@moods: presets off
-- the stats panel beside the character sheet (LibBound Stats, tests/stats.lua): each spec shows
-- its rows in order and is never empty, rows are switched on the Stats page, hit reads "x% / cap",
-- the master switch turns it all off, and the text stays inside the box
local T = dofile(wb.dir .. "/tests/_warrior.lua")
T.warrior({ 6673 })
if wb.mood == "off" then
	wb.login({ saved = { RageboundDB = { stats = false } } })
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Off(wb.ns)
else
	wb.login()
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Fake()
	local damage = { "hit", "crit", "str", "ap", "expertise" }
	S.Run(wb.ns, {
		{ trees = { 0, 0, 0 }, name = "Arms", rows = damage }, -- no talent point yet
		{ trees = { 31, 0, 20 }, name = "Arms", rows = damage },
		{ trees = { 20, 31, 0 }, name = "Fury", rows = damage },
		{ trees = { 5, 10, 36 }, name = "Protection", rows = { "sta", "armor", "def", "block", "hit" } },
	})
	wb.ns.db.statsSpec = "prot"
	wb.expect("defense reads against 440", S.Value(wb.ns, "def"), "312 / 440")
end
