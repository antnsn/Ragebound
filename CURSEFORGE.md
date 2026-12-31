<!-- summary (CurseForge "Summary" field, at most 256 characters):
Warrior helper for WoW: Forever: a one-click Battle Shout card, a rage bar (horizontal or vertical), warnings for low or broken gear and low bandages, an optional card that puts your best stone on your weapon, and your Hearthstone beside the Escape menu.
-->

# Ragebound

**The warrior helper for World of Warcraft: Forever: your shout, gear and bandages, explained.**

Ragebound keeps Battle Shout up and your kit in order: a card when Battle Shout is missing or running out, a warning before your gear breaks, and a warning before your bandages run out.

**Full guide:** https://antnsn.github.io/Ragebound/

## Battle Shout
- A card when **Battle Shout** is missing or has 30 seconds left. Click it to cast the best rank you know.
- It costs 10 rage, so out of combat you may need to build rage first.
- **Three looks**: the card, the game's icon alone, or a painted roaring warrior that moves while you can shout.

## Gear
- **Durability**: a card when any equipped item drops to 25% or less (you pick the percentage). It names the worst item, and turns red once something is broken.
- **Weapon stone** (off by default): a card when your main hand has no stone on it. Click it to use your best **sharpening stone** (axes, swords, daggers, polearms, fist weapons) or **weighted stone** (maces, staves).

## Bandages
- Says when you carry fewer than 5 bandages (you pick the number), once you know First Aid. Every cloth bandage counts.

## Rage bar
- **Your rage in a bar of its own**, with the number on it and a glow at full rage. Shown while you have rage or are in combat.
- **Horizontal or vertical**, movable and resizable like the cards.
- **Painted or flat**: painted in the Rage skin, plain in Blizzard and Flat (20 thick, with a glow at the fill's end), or pick Painted or Flat whatever the skin.

## Travel
- **Press Escape**: beside the game menu you get your Hearthstone.

## Also in it
- **DoT timers** (DoTs page): your Rend, Sunder Armor and shouts on the target as bars, drawn by the game so they keep running in dungeons, and every mob you DoT in a frame of its own with a timer per DoT, your target framed.
- **Dismiss a card**: right-click it, and it stays away until the problem is fixed.
- **Riding or in town**: buff cards can wait while you're mounted or in a city or inn (Skin page, off by default).
- **Show when** (Reminders page): per buff reminder, always, only in a group, or not in a raid. How early it warns has a slider too.
- **Revenge, Overpower and Execute**: each shows while you can press it, in combat too, as a painted icon that moves (or the game's icon); dimmed while rage is short, and a sound if you like. One that procs again while it still cools down shows grey with the cooldown sweeping over it. Procs page.
- **Buff key** (Extras page): out of combat, each press casts the next thing a card asks for. In combat it casts Battle Shout.
- **Well Rested and Well Fed**: a countdown before they run out, with a sound if you like.
- **Camp Benefits**: a countdown before the campfire buff runs out, and which ticked camp features it lacks.
- **Stats** (Stats page): the stats your spec gears for in a panel beside the character sheet, hit shown as `5.0% / 8%` against the cap. Tick the rows you want, or turn it off.
- **Carrot on a Stick** (Extras page, off by default): worn while you ride, in the trinket slot you pick; your own trinket goes back on when you get off. Not in instances, and never in combat.
- **Explained**: hover over a card or button for a plain-word explanation of what it does and why (can be turned off).
- **Your layout**: every frame can be moved, snapped to a grid and scaled (`/rage unlock`).
- **Three skins**: the warrior look (dark iron and blood red), Blizzard and Flat.
- Loads on warriors only.

## Commands
- `/rage`: open the options
- `/rage help`: list every command
- `/rage unlock`: show every frame so you can drag it into place
- `/rage lock`: lock the frames again
- `/rage reset`: put every frame back where it started
- `/rage grid [size]`: snap to a grid while moving, or set its size
- `/rage minimap`: show or hide the minimap button
- `/rage explain`: turn the plain-word explanations in tooltips on or off

## Ideas and contributions
- **Missing something?** New features are added on request: leave a comment here.
- **Feel free to contribute**: the code is on GitHub, https://github.com/antnsn/Ragebound (issues and pull requests welcome).
- **Want a Bound addon for another class?** The shared core, LibBound, has a guide and API reference: https://antnsn.github.io/LibBound/

## The Bound family
Ragebound is one of the Bound addons, one per class, built on the same core: Lightbound (paladin), Chronobound (mage), Stormbound (shaman), Packbound (hunter), Spiritbound (priest), Felbound (warlock), Dreambound (druid), Ragebound (warrior) and Shadowbound (rogue). They look like their class but work the same way, so if you know one, you know them all.

## Changelog
<!-- changelog:start -->
### 0.4.0

- **Buff key in combat.** In a fight the key did nothing. Now each press casts Battle Shout on you. The card goes away when the cast lands. From LibBound 97.
- **Show when, per reminder** (new **Reminders** page): **Always** (default), **Only in a group** (party or raid) or **Hide in raid**. While it says no there is no card, no warning, and the buff key skips it. For Battle Shout, Weapon stone, Well-Rested, Well Fed and Camp Benefits. From LibBound 98.
- **Warn with time left** (**Reminders** page): a slider for Battle Shout, 0.5 (30 seconds) to 2 minutes. It was fixed at 0.5 min (30 seconds), which is still the default. From LibBound 98.

### 0.3.0

- **The rage bar keeps inside its box in the Blizzard and Flat skins.** The line at the fill's end was twice as thick as the bar: upright it stuck out left and right, and it lay as a pale band on the fill. Now it is as thick as the fill, and in Flat a thin line. The glow at full rage is a bright edge inside the bar instead of a rim round it. From LibBound 95.
- **A wider plain rage bar with a glow at the fill's end** (Blizzard and Flat skins): 20 thick instead of 14, so "100" fits on it upright, and the fill ends in a bright edge with a soft glow that fades back into the fill and a little ahead of it. From LibBound 95.
- **A new red for the rage bar** in the Blizzard and Flat skins (#BC4733). From LibBound 95.
- **A second proc right after the first shows at once.** When you block again while Revenge still cools down (or the target dodges again while Overpower does), the icon used to stay hidden until the cooldown was over, so it came late or not at all. Now it shows grey with the cooldown sweeping over it, and lights up (with the sound, if on) when you can press it. From LibBound 96.
- **Stats beside the character sheet** (new **Stats** page): a panel on the right of the character sheet with the stats your spec gears for (hit, crit, Strength, attack power and expertise for Arms and Fury; Stamina, armor, defense, block and hit for Protection). It picks the spec from your talent points; on the page you can pick another, and tick any row on or off. Hit reads `5.0% / 8%`: what you have and the cap, green once you reach it (the caps are settings). The first switch on the page, or `/rage stats`, turns the whole panel off. From LibBound 94.
- **Your Rend, Sunder Armor and shouts on the target, with timers** (**DoTs** page): a bar per debuff. The game draws the timers, so they keep running in dungeon fights where addons can't read the target's debuffs. A debuff you haven't put on shows dim; the last 3 seconds pulse. From LibBound 81-82.
- **No reminders while you're dead.** Cards stay hidden while you're dead or running back as a spirit, and come back once you're alive. From LibBound 67.
- **A shorter Procs page.** **Painted** and **Sound** sit side by side under each ability, with what they do said once below. With Revenge, Overpower and Execute it ran past its bottom. From LibBound 93.
- **Every mob you DoT, in a frame of its own.** Like DoTimer: a block per mob with a timer per DoT, your target framed, and a mob's raid mark and "focus" next to its name. Where Forever hides which mob is which (dungeons), it follows mobs by their nameplates: turn on enemy nameplates (V). `/rage dots` says for each DoT cast whether it was listed and why. Move it with the other frames; turn it off on the **DoTs** page. From LibBound 92-93.
- **A right-click doesn't minimize the DoT frames** unless you turn on **Can be minimized** on the **DoTs** page (off by default). From LibBound 93.
- **A tidier DoTs page.** The switch per debuff sits two to a row, only for debuffs you know. From LibBound 93.
- **Options pages fit.** The Camp page's Enchanted Lute switch fits on one line, and the Rage bar page's note is no longer cut off. From LibBound 93.

### 0.2.5

- **Options look clearer.** A choice with a few short values shows them side by side, a longer list opens as a dropdown. Sliders show their range, and a click on the number lets you type one. **Reset positions** asks for a second click. From LibBound 63-64.
- **Cards that need a click stand out; timers are quieter.** From LibBound 63.
- The minimap button no longer takes the place of EllesmereUI's minimap button collector. From LibBound 65.

### 0.2.4

- **Right-click a card to dismiss it** until it is fixed: it stays away through a fight or a ride, and comes back the next time it is needed. A right-click never casts. From LibBound 62.

### 0.2.3

- **Battle Shout lasts 3 minutes on Forever** (2 in Classic): the timer after a shout in combat and the texts now count 3 minutes.
- **/rage procs** prints what the proc watches set up, for bug reports. From LibBound.
- Option descriptions that wrap to a third line no longer run into the switch below. From LibBound.

### 0.2.2

- **Hide buff cards while mounted** and **in cities and inns** (Skin page, General; both off by default): the buff cards and their warnings wait until you get off or leave town. From LibBound.

### 0.2.1

- **Battle Shout looks** (**Look** on the Buffs page): the card, the game's icon alone, or a painting of a roaring warrior that moves while you can shout. From LibBound.
- Revenge, Overpower and Execute show sooner after a block, dodge or parry: in combat Ragebound asks the game ten times a second. From LibBound.
- **Rage bar look**: pick **Painted** or **Flat** for the rage bar whatever the skin (**Look** on the Rage bar page). From LibBound.
- **Revenge, Overpower and Execute** (new **Procs** page): each shows as an icon while you can press it, in combat too: Revenge after you block, dodge or parry, Overpower after your target dodges, Execute below 20% health. Dimmed while rage is short, hidden while on cooldown. **Sound when ... is ready** per ability, off by default. From LibBound 50.
- **Painted icons** for all three, on by default: Revenge an angry eye whose iris flares, Overpower a great sword with light running up the blade, Execute a blade in flames with a flash at its point. **Painted ...** on the Procs page switches each back to the game's icon.
- Also from 0.2.1 beta 1 below: **Unlock frames** in the options window steps the window aside while you drag.

### 0.2.1 beta 1

- **Unlock frames** in the options window steps the window aside so you can drag the frames; locking them brings it back. From LibBound.

### 0.2.0

- **Camp Benefits** (Forever's campfire buff, new **Camp** page): a warning before it runs out, and a chat line naming the camp features you ticked that the campfire lacks (Camp Chair, First Aid Kit, Mana Well, ...). From LibBound, the same in every Bound addon.

### 0.1.0

- The weapon stone card now comes from LibBound, so Lightbound has it too. Your settings stay as they are.

### 0.1.0 beta 5

- **Carrot on a Stick** (Extras page, off by default): put it on when you mount, in the trinket slot you pick, and your own trinket back when you get off. Not in instances; in combat it waits until the fight is over. From LibBound, the same as in Lightbound.
- The Extras page is tidier: the Well-Rested and Well Fed switches sit in one row each.

### 0.1.0 beta 4

- **Battle Shout in combat**: you shout in the fight, so the card now shows only in combat by default, says **Missing: 10 rage**, and glows once you have the rage. A shout cast mid-fight is seen through the cast (the game hides buffs in combat) and counted down from there. Untick **Only in combat** on the Buffs page for the old out-of-combat card.
- Built on the latest LibBound, the shared core of the Bound addons, with its small fixes. Published on CurseForge straight from GitHub now.

### 0.1.0 beta 3

- **Rage bar**: your rage in a bar of its own (Marius' painted bar with the axe head), the number on it, a glowing line at the fill's end and a glow at full rage. Horizontal or vertical, movable and resizable; settings on the new Rage bar page. The Blizzard and Flat skins get a plain bar.

### 0.1.0 beta 2

- The bandage card is called **Low on bandages** now: "Bandages running low" was cut off.
- The guide has screenshots now.

### 0.1.0 beta 1

- First test build: Battle Shout card (click to cast), durability warning that names the worst item (red when broken), optional weapon stone card (a click uses your best sharpening or weighted stone on the main hand), bandage count once you know First Aid, the Hearthstone beside the Escape menu, the buff key, Well-Rested and Well Fed, explanations, movable frames, Rage, Blizzard and Flat skins. Built on LibBound-1.0.
<!-- changelog:end -->
