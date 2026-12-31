# Ragebound: code map

Made by LibBound's `tools/codemap.py`; don't edit. Refresh: `python3 ../LibBound/tools/codemap.py`. Functions other files can call, with their line; names built at run time are not in it.

## Files (load order)

### Core.lua (54 lines)

Ragebound: the Warrior addon of the Bound family, built on LibBound-1.0 (the shared core)

### Skin.lua (87 lines)

Ragebound's look, "Rage": dark iron panels with a blood-red edge, smoke and embers drifting over them, rivets in the corners, a slow ember-red rim...

### Help.lua (10 lines)

Every plain-word explanation in one place (tooltips show them while "Explain things" is on)

### Buffs.lua (42 lines)

Self-buff card (LibBound buff timer)

### Gear.lua (64 lines)

Durability card: an equipped item at or below the warning percentage, urgent once one is broken (0%)

- Gear.lua:13 `ns.WorstDurability()`
- Events: PLAYER_ENTERING_WORLD, PLAYER_EQUIPMENT_CHANGED, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, UPDATE_INVENTORY_DURABILITY

### Stone.lua (5 lines)

Weapon stone card

### Bandages.lua (49 lines)

Bandage card: fewer bandages in your bags than the warning count, once you know First Aid

- Bandages.lua:13 `ns.BandageCount()`
- Events: BAG_UPDATE_DELAYED, PLAYER_ENTERING_WORLD, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, SPELLS_CHANGED

### Procs.lua (30 lines)

Abilities that light up when you can use them, in combat too (LibBound ReactiveWatch: the game says whether a spell is usable without hiding it)

### Dots.lua (17 lines)

Your Rend, Sunder Armor and shouts on your target, with the time left drawn by the game (LibBound DotWatch)

### Stats.lua (12 lines)

The stats a warrior gears for, per spec, for the panel beside the character sheet (LibBound Stats). tree: the talent tree in the game's order; the...

### Options.lua (50 lines)

Ragebound's option pages; LibBound adds Extras and Skin, and builds the window

- Options pages: Buffs (:7), Gear (:24), Bandages (:33), Travel (:40)

## Slash commands

- `/rage`, `/ragebound`, with LibBound's sub-commands (its own code map).

## Saved settings (RageboundDB)

Defaults: bandageLow, bandages, battleShoutCombat, battleShoutMinutes, bdPoint, duPoint, durability, durabilityLow, skin, wfPoint, wrPoint.

More are made in a loop: Core.lua:39.

## LibBound parts used

- Core.lua: `LibBound.NewAddon`, `ns.ApplyPoint`, `ns.BestRank`, `ns.InCombat`, `ns.IsSecret`, `ns.MEDIA`, `ns.MakeMovable`, `ns.SpellName`, `ns.db`, `ns.disabled`, `ns.modules`, `ns.optionPages`, `ns.unlocked`
- Skin.lua: `LibBound.FONTS`, `LibBound.InstallSkin`, `LibBound.STOCK_TEX`
- Card.lua: `ns.MakeCard`
- Options.lua: `LibBound.InstallOptions`
- Minimap.lua: `LibBound.InstallMinimap`
- PowerBar.lua: `LibBound.InstallPowerBar`
- WeaponStone.lua: `ns.WeaponStoneOptions`
- ReactiveWatch.lua: `LibBound.InstallReactiveWatch`
- DotWatch.lua: `LibBound.InstallDotWatch`
- Stats.lua: `ns.StatPresets`
- BuffTimer.lua: `LibBound.InstallBuffTimers`, `ns.BuffLookOption`, `ns.MakeBuffTimer`, `ns.UpdateBuffTimers`
