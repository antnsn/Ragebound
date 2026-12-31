---
title: Reminders
parent: Features
nav_order: 15
description: Per buff, when its reminder may show (always, only in a group, not in a raid) and how early it warns.
---

# Reminders

Some buffs you only care about in a group, others not in a raid, where someone else gives them. The page **Reminders** in `/rage` has one row per reminder that says when it may show.

## Show when

| Choice | Alone | In a party | In a raid |
| --- | --- | --- | --- |
| Always (default) | Yes | Yes | Yes |
| Only in a group | No | Yes | Yes |
| Hide in raid | Yes | Yes | No |

The rows: **Battle Shout**, **Weapon stone**, **Well-Rested**, **Well Fed**, **Camp Benefits**.

While a reminder may not show, it is quiet: no card, no warning, and the [buff key](buff-key.html) doesn't cast it, in a fight neither. It comes back the moment you join or leave a group, or the party becomes a raid.

**Only in combat** on the **Buffs** page still counts: Battle Shout shows when both allow it.

## Warn with time left

Below the rows: a slider for Battle Shout: how long before it runs out the warning and the countdown card come. 0.5 (30 seconds) to 2 minutes, in half minutes; the default is 0.5 min (30 seconds). Click the number to type one. For no warning at all, turn off **Show** for that buff.

## Good to know

**I joined a raid in the middle of a fight and the buff key still casts the buff.**
The game locks the key's button in a fight. The new choice counts from the next one.
