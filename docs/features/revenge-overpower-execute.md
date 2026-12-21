---
title: Revenge, Overpower, Execute
parent: Features
nav_order: 5.5
description: Revenge, Overpower and Execute shown while you can press them, in combat too.
---

# Revenge, Overpower and Execute

Some warrior attacks only work for a moment: **Revenge** after you block, dodge or parry,
**Overpower** after your target dodges, **Execute** while the target is below 20% health. Ragebound
shows each one while you can press it, **in combat too**.

## What it shows

- **A painted icon** (on by default) while you can use it: Revenge an angry eye whose iris flares, Overpower a great sword with light running up the blade, Execute a blade in flames with a flash at its point.
- **The plain look** (untick **Painted <ability>**): the game's icon with a lit border.
- **Dimmed blue** while it is up but your rage is short.
- **Grey, with the cooldown sweeping over it**, when it procs again while it still cools down after you used it (a second block right after Revenge). It lights up when you can press it.
- Nothing while you are in the wrong stance.

Forever hides your buffs from addons in combat, but not whether a spell can be used: Ragebound asks the game the same way your action bars do.
{: .note }

Each icon shows only once you have learned the ability. Move them with `/rage unlock`.

## Settings

In `/rage`, page **Procs**, for each of the three: **Show <ability>** and **Painted <ability>**
(both on by default), and **Sound when <ability> is ready** (off by default; once each time it lights up).

The icons are Ragebound paintings; their light, sparks and glow are laid on in `tools/react_art`.
