# Local booleans and numbers in The Sith Lords (TSL)

This is the table the save files call `SWVarTable`. Scripts reach it with four commands:

| Command | Number |
|---|---:|
| `GetLocalBoolean(object, slot)` | 679 |
| `SetLocalBoolean(object, slot, value)` | 680 |
| `GetLocalNumber(object, slot)` | 681 |
| `SetLocalNumber(object, slot, value)` | 682 |

The table is separate from global variables and from the named `VarTable`. The K1 version is in [local-variables-k1.md](local-variables-k1.md); the slot layouts are not the same.

## Short version

| | Slots that exist | Never used in the shipped game | Safest to claim |
|---|---|---|---|
| Booleans | 0–159 (160) | 1–4, 6–7, 9, 23–24, 64, 66–70, 74–83, 88, 93, 110–159 | **110–159** |
| Numbers | 0–31 (32) | 6, 28 | **28**, then 6 |

- Every object has its own table, and so do the area and the module. Slot 5 on a door has nothing to do with slot 5 on a creature.
- A number slot holds one byte. A script can store **-128 to 127** and reads back **0 to 255**.
- All slots start at 0. No shipped template, area or module file fills any of them in.

## Rules

### Slot range

| | Range | Stored as |
|---|---|---|
| Booleans | 0–159 | 5 32-bit words |
| Numbers | 0–31 | 32 bytes |

Reading a slot outside the range gives 0. Writing one does nothing. Neither reports an error.

The comments in the game's own `nwscript.nss` are wrong. They say booleans run 20–63, numbers 12–28, and values 0–255.

### Values

- **`SetLocalNumber` ignores any value outside -128 to 127.** It does not clamp or wrap: the old value stays.
- **`GetLocalNumber` never returns a negative.** Store -1 and you read 255; store -128 and you read 128. Values 128–255 can only be reached this way.
- For a plain counter, treat the usable range as **0 to 127**.
- `GetLocalBoolean` returns zero or non-zero, and non-zero is not always 1. Test `if (GetLocalBoolean(...))` or `!= FALSE`, not `== TRUE`.

### Which objects keep them

Creatures, doors, placeables, triggers, encounters, waypoints, stores, items, area effects, the area and the module all save the table and load it back. Sound objects write it to the save, but it does not appear to be loaded back, so don't rely on slots on a sound. No shipped script uses them there.

In the save, `SWVarTable` holds two lists: `BitArray` (one 32-bit `Variable` per 32 booleans) and `ByteArray` (one byte `Variable` per number). A shorter list is accepted; entries past the limit are ignored.

## What the game itself uses

| Slot | On | What the game does |
|---|---|---|
| Boolean 94 | Items | "This datapad has already been shown." Set when a datapad is displayed. When a container is closed after datapads were taken from it, any not yet marked is shown and marked. If the container is tagged `LockerTSFINV` (202TEL), they are marked without being shown. |
| Boolean 52 | The creature tagged `darthnihilus` | While on, the player's orders to attack him are refused. |
| Number 8 | Creatures | Set back to 0 on party members when they leave combat. It can also happen when they were not fighting, because the game clears the combat state at other times too. |
| Boolean 62 | Creatures | Shown in a debug readout as "AI off". That was its K1 meaning; the TSL slot is 87. |

## Why the layout differs from K1

A note in the shipped scripts explains it. Designers were told the wrong slots were free and used 30–64 for story flags, where they clashed with the AI. The fix was to leave 30–64 to the designers, move the AI flags up, and make the table bigger. So:

| Booleans | Owner |
|---|---|
| 0–29 | Same as K1 |
| 30–64 | Designers: dialogue and module scripts |
| 65–109 | AI and walking flags, moved up from 30–72 |
| 110–159 | Nobody |

For numbers, 0–11 belong to the walking code and AI, and 12–31 to designers. The exceptions are 15, which the AI also reads, and 29, which holds the waypoint animation.

**Porting a K1 script:** a K1 slot from 30 to 72 means something else here. K1's "AI off" is 62; TSL's is 87.

## Booleans

A story flag's meaning belongs to the object it sits on; the appendix lists where each one is used. "Set" and "Read" count the shipped scripts that do so, by name. A shared script such as `a_local_set` counts once for each slot a dialogue gives it. "Dialogue lines" counts the conversation lines that reach the slot through a script parameter or through `a_local_resetall`. The shared AI is built into many scripts, so AI slots show high counts.

| Slot | Name | What it means | Set | Read | Dialogue lines |
|---:|---|---|---:|---:|---:|
| 0 | SW_PLOT_BOOLEAN_01 | Mostly wiped by accident: see "Avoid boolean 0" below. Most used on: `npc_bralor`, `npc_davrel`, `xarga`, `circlemandalorian`. | 10 | 6 | 111 |
| 1 | SW_PLOT_BOOLEAN_02 | Named, unused. | 0 | 0 | 0 |
| 2 | SW_PLOT_BOOLEAN_03 | Named, unused. | 0 | 0 | 0 |
| 3 | SW_PLOT_BOOLEAN_04 | Named, unused. | 0 | 0 | 0 |
| 4 | SW_PLOT_BOOLEAN_05 | Named, unused. | 0 | 0 | 0 |
| 5 | SW_PLOT_BOOLEAN_06 | General story flag carried over from K1. **Written but never read.** | 1 | 0 | 0 |
| 6 | SW_PLOT_BOOLEAN_07 | Named, unused. | 0 | 0 | 0 |
| 7 | SW_PLOT_BOOLEAN_08 | Named, unused. | 0 | 0 | 0 |
| 8 | SW_PLOT_BOOLEAN_09 | General story flag carried over from K1. | 1 | 1 | 0 |
| 9 | SW_PLOT_BOOLEAN_10 | Named, unused. | 0 | 0 | 0 |
| 10 | SW_PLOT_HAS_TALKED_TO | "Has already spoken" or "this trigger has already fired". | 20 | 19 | 6 |
| 11 | SW_PLOT_COMPUTER_OPEN_DOORS | Computer option used: open doors. Normally on the module. | 4 | 2 | 0 |
| 12 | SW_PLOT_COMPUTER_USE_GAS | Computer option used: release gas. Normally on the module. | 1 | 1 | 0 |
| 13 | SW_PLOT_COMPUTER_DEACTIVATE_TURRETS | Computer option used: turrets off. Normally on the module. | 1 | 1 | 0 |
| 14 | SW_PLOT_COMPUTER_DEACTIVATE_DROIDS | Computer option used: droids off. Normally on the module. Only scripts that nothing in the game refers to. | 1 | 2 | 0 |
| 15 | SW_PLOT_COMPUTER_MODIFY_DROID | Computer option used: droid modified. Normally on the module. | 1 | 2 | 0 |
| 16 | SW_PLOT_REPAIR_WEAPONS | Droid repair option done: weapons. | 2 | 1 | 0 |
| 17 | SW_PLOT_REPAIR_TARGETING_COMPUTER | Droid repair option done: targeting computer. | 1 | 1 | 0 |
| 18 | SW_PLOT_REPAIR_SHIELDS | Droid repair option done: shields. | 2 | 1 | 0 |
| 19 | SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE | Droid repair option done: patrol started. | 3 | 6 | 0 |
| 20 | SW_FLAG_EVENT_ON_PERCEPTION | When on, the default AI script also sends user-defined event 1002 to the creature. On the module: computer option used (camera/other). | 20 | 11 | 9 |
| 21 | SW_FLAG_EVENT_ON_ATTACKED | When on, the default AI script also sends user-defined event 1005 to the creature. On the module: computer option used. | 8 | 8 | 0 |
| 22 | SW_FLAG_EVENT_ON_DAMAGED | When on, the default AI script also sends user-defined event 1006 to the creature. | 30 | 1 | 0 |
| 23 | SW_FLAG_EVENT_ON_FORCE_AFFECTED | Named, unused. | 0 | 0 | 0 |
| 24 | SW_FLAG_EVENT_ON_DISTURBED | Named, unused. | 0 | 0 | 0 |
| 25 | SW_FLAG_EVENT_ON_COMBAT_ROUND_END | When on, the default AI script also sends user-defined event 1003 to the creature. | 15 | 5 | 17 |
| 26 | SW_FLAG_EVENT_ON_DIALOGUE | When on, the default AI script also sends user-defined event 1004 to the creature. On party members: also part of the sparring scenes. | 17 | 17 | 2 |
| 27 | SW_FLAG_EVENT_ON_DEATH | When on, the default AI script also sends user-defined event 1007 to the creature. | 50 | 3 | 3 |
| 28 | SW_FLAG_EVENT_ON_HEARTBEAT | When on, the default AI script also sends user-defined event 1001 to the creature. On party members: also part of the sparring scenes. | 75 | 3 | 9 |
| 29 | SW_FLAG_AMBIENT_ANIMATIONS | Creature plays idle animations. On party members: also part of the sparring scenes. | 308 | 301 | 22 |
| 30 | designer range | Story flag. Most used on: `turboconsole`, `drd_hk50`, `drocon`, `hk50`. | 141 | 128 | 481 |
| 31 | designer range | Story flag. Most used on: `drd_hk50`, `hk50`, `csd1`, `perim_sensor`. | 51 | 44 | 346 |
| 32 | designer range | Story flag. Most used on: `hangarter`, `drd_hk50`, `hk50`, `csd1`. | 15 | 14 | 210 |
| 33 | designer range | Story flag. Most used on: `drd_hk50`, `hk50`, `csd1`, `salvage`. | 12 | 11 | 202 |
| 34 | designer range | Story flag. Most used on: `csd1`, `salvage`, `hk50`, `tr_kavar_enter`. | 22 | 25 | 87 |
| 35 | designer range | Story flag. Most used on: `csd1`, `salvage`, `baodur`, `computerpanel`. | 15 | 14 | 144 |
| 36 | designer range | Story flag. Most used on: `atton`, `csd1`, `salvage`, `smug_plant`. | 49 | 36 | 108 |
| 37 | designer range | Story flag. Most used on: `csd1`, `salvage`, `203_slusk`, `destroytu`. | 15 | 6 | 116 |
| 38 | designer range | Story flag. Most used on: `csd1`, `salvage`, `destroytu`, `door_meeting`. | 12 | 5 | 51 |
| 39 | designer range | Story flag. Most used on: `csd1`, `salvage`, `atton`, `drd_hk50`. | 9 | 3 | 38 |
| 40 | designer range | Story flag. Most used on: `bostuco`, `va_officer`, `doorguard`, `modo`. | 174 | 172 | 314 |
| 41 | designer range | Story flag. Most used on: `drdplay`, `ictiz_f1`, `ond_soldier`, `to_504`. | 42 | 29 | 313 |
| 42 | designer range | Story flag. Also used by the floating mine creature. Most used on: `ictiz_f1`, `g_floatingmine`, `ond_soldier`, `to_504`. | 25 | 21 | 204 |
| 43 | designer range | Story flag. Most used on: `ictiz_f1`, `ond_soldier`, `fatcomm`, `g_floatingmine`. | 8 | 10 | 90 |
| 44 | designer range | Story flag. Most used on: `ictiz_f1`, `fatcomm`, `mandalorian`, `ond_soldier`. | 7 | 7 | 72 |
| 45 | designer range | Story flag. Most used on: `drdplay`, `dahnis`, `ictiz_f1`, `exit_door`. | 32 | 26 | 199 |
| 46 | designer range | Story flag. Most used on: `borna`, `ictiz_f1`, `dahnis`, `exit_door`. | 14 | 14 | 67 |
| 47 | designer range | Story flag. Most used on: `dahnis`, `ictiz_f1`, `mandalorian`, `to_401`. | 4 | 5 | 57 |
| 48 | designer range | Story flag. Most used on: `ictiz_f1`, `doorguard`, `mandalorian`, `npc_davrel`. | 8 | 5 | 35 |
| 49 | designer range | Story flag. Most used on: `qimtiq`, `doorguard`, `g_assassindrd01`, `mandalorian`. | 13 | 8 | 50 |
| 50 | designer range | Story flag. Most used on: `yima`, `fake_kumus`, `kumus`, `npc_mandy_sarge`. | 62 | 64 | 605 |
| 51 | designer range | Story flag. Most used on: `to_502`, `npc_mandy_sarge`, `g_riiken`, `npc_sakarie`. | 31 | 22 | 422 |
| 52 | designer range | Story flag. **The game also reads it:** while it is on for the creature tagged `darthnihilus`, the player's attack orders on him are refused. Most used on: `to_502`, `npc_sakarie`, `npc_mandy_sarge`, `qimtiq`. | 27 | 28 | 244 |
| 53 | designer range | Story flag. Most used on: `npc_sakarie`, `g_riiken`, `npc_saedhe`, `commf`. | 18 | 16 | 141 |
| 54 | designer range | Story flag. Most used on: `from_402dxn`, `xarga`, `bostuco`, `g_mandalore`. | 7 | 6 | 109 |
| 55 | designer range | Story flag. Also used by the shared container unlock/bash scripts. Most used on: `tr_stealth`, `g_repsold_capt`, `hotsteam`, `kreia_invis`. | 51 | 43 | 102 |
| 56 | designer range | Story flag. Most used on: `g_anda`, `g_riiken`, `to_402`, `bostuco`. | 9 | 9 | 67 |
| 57 | designer range | Story flag. Mainly "loot already generated" on containers, and follow/ambient behaviour on party members. Most used on: `lowcorpse`, `millowplstccylin`, `g_assassindrd01`, `locker_nihlus`. | 75 | 77 | 30 |
| 58 | designer range | Story flag. Also follow/ambient behaviour on party members. Most used on: `atton`, `128`, `203_chano`, `atris`. | 19 | 19 | 36 |
| 59 | designer range | Story flag. Most used on: `boma_frenzy`, `drexl_boss`, `npc_v_malak`, `samhan`. | 7 | 6 | 20 |
| 60 | designer range | Story flag. Most used on: `g_floatingmine`, `tr_port`, `tr_star`, `cont_sensor_drds`. | 29 | 20 | 53 |
| 61 | designer range | Story flag. Most used on: `tr_port`, `tr_star`, `npc_v_malak`, `xarga`. | 7 | 3 | 5 |
| 62 | designer range | Story flag. The game's debug readout still shows it as "AI off", its K1 meaning. Most used on: `npc_v_malak`, `xarga`. | 2 | 2 | 2 |
| 63 | designer range | Story flag. Most used on: `cont_sensor_drds`, `hssiss`, `sith_ass_405`, `sith_ass_406`. | 5 | 5 | 3 |
| 64 | designer range | Reserved for designers, unused. | 0 | 0 | 0 |
| 65 | SW_FLAG_AMBIENT_ANIMATIONS_MOBILE | Creature wanders as well as playing idle animations. | 19 | 1 | 0 |
| 66 | SW_FLAG_FAST_BUFF | Named, unused. | 0 | 0 | 0 |
| 67 | SW_FLAG_ASC_IS_BUSY | Named, unused. | 0 | 0 | 0 |
| 68 | SW_FLAG_ASC_AGGRESSIVE_MODE | Named, unused. | 0 | 0 | 0 |
| 69 | SW_FLAG_AMBIENT_DAY_ONLY | Named, unused. | 0 | 0 | 0 |
| 70 | SW_FLAG_AMBIENT_NIGHT_ONLY | Named, unused. | 0 | 0 | 0 |
| 71 | SW_FLAG_EVENT_ON_SPELL_CAST_AT | When on, the default AI script also sends user-defined event 1010 to the creature. **Read but never set.** | 0 | 1 | 0 |
| 72 | SW_FLAG_EVENT_ON_BLOCKED | When on, the default AI script also sends user-defined event 1009 to the creature. **Read but never set.** | 0 | 1 | 0 |
| 73 | SW_FLAG_ON_DIALOGUE_COMPUTER | Conversation opens in the computer screen style. **Read but never set.** | 0 | 1 | 0 |
| 74 | SW_FLAG_FORMATION_POSITION_0 | Named, unused. | 0 | 0 | 0 |
| 75 | SW_FLAG_FORMATION_POSITION_1 | Named, unused. | 0 | 0 | 0 |
| 76 | SW_FLAG_FORMATION_POSITION_2 | Named, unused. | 0 | 0 | 0 |
| 77 | SW_FLAG_FORMATION_POSITION_3 | Named, unused. | 0 | 0 | 0 |
| 78 | SW_FLAG_FORMATION_POSITION_4 | Named, unused. | 0 | 0 | 0 |
| 79 | SW_FLAG_FORMATION_POSITION_5 | Named, unused. | 0 | 0 | 0 |
| 80 | SW_FLAG_FORMATION_POSITION_6 | Named, unused. | 0 | 0 | 0 |
| 81 | SW_FLAG_FORMATION_POSITION_7 | Named, unused. | 0 | 0 | 0 |
| 82 | SW_FLAG_FORMATION_POSITION_8 | Named, unused. | 0 | 0 | 0 |
| 83 | SW_FLAG_FORMATION_POSITION_9 | Named, unused. | 0 | 0 | 0 |
| 84 | SW_FLAG_TARGET_FRIEND | Combat AI scratch flag: this round's action is aimed at a friend. | 63 | 63 | 0 |
| 85 | SW_FLAG_COMMONER_BEHAVIOR | Civilian: runs from combat instead of fighting. | 13 | 63 | 0 |
| 86 | SW_FLAG_SPECTATOR_STATE | Bystander: does not join combat. | 1 | 64 | 0 |
| 87 | SW_FLAG_AI_OFF | Default AI is off for this creature. | 47 | 64 | 0 |
| 88 | SW_CANDEROUS_COMBAT_REGEN | Named, unused. | 0 | 0 | 0 |
| 89 | SW_FLAG_BOSS_AI | Uses the boss combat routine. **Read but never set.** | 0 | 63 | 0 |
| 90 | SW_FLAG_SHIELD_USED | Has already used its energy shield. | 64 | 64 | 0 |
| 91 | SW_FLAG_EVENT_ON_DIALOGUE_END | Meant to ask for an event when a conversation ends. | 28 | 1 | 0 |
| 92 | SW_FLAG_RESISTANCES_APPLIED | Resistance effects already applied. | 63 | 63 | 0 |
| 93 | SW_FLAG_EVENT_DIALOGUE_END | Named, unused. | 0 | 0 | 0 |
| 94 | SW_FLAG_STATE_AGITATED | Creature has been provoked. **On items the game uses it itself:** "this datapad has already been shown". | 1 | 2 | 0 |
| 95 | SW_FLAG_MALAK_AI_ON | Uses the final Malak fight AI. **Read but never set.** | 0 | 63 | 0 |
| 96 | SW_FLAG_DYNAMIC_COMBAT_ZONE | Creature takes part in a combat zone (see number 7). **Read but never set.** | 0 | 233 | 0 |
| 97 | SW_FLAG_EVENT_ON_DIALOGUE_INTERRUPT | Being spoken to only sends user-defined event 1004; the normal conversation start is skipped. **Read but never set.** | 0 | 1 | 0 |
| 98 | SW_FLAG_WAYPOINT_START_AT_NEAREST | Start at the nearest waypoint instead of the first. | 18 | 284 | 0 |
| 99 | SW_FLAG_WAYPOINT_WALK_ONCE | Walk the waypoints once, then stop. | 1 | 284 | 0 |
| 100 | SW_FLAG_WAYPOINT_WALK_CIRCULAR | At the last waypoint go back to the first. | 14 | 284 | 0 |
| 101 | SW_FLAG_WAYPOINT_WALK_PATH | Walk to the end and back. This is already the default, so nothing checks it. **Written but never read.** | 11 | 0 | 0 |
| 102 | SW_FLAG_WAYPOINT_PAUSE_SHORT | Pause 3 seconds at each waypoint. | 12 | 284 | 0 |
| 103 | SW_FLAG_WAYPOINT_WALK_RANDOM | Pick waypoints at random. | 18 | 284 | 0 |
| 104 | SW_FLAG_WAYPOINT_WALK_RUN | Run between waypoints. | 2 | 284 | 0 |
| 105 | SW_FLAG_WAYPOINT_DIRECTION | Kept by the walking code: on while heading back towards the first waypoint. | 284 | 284 | 0 |
| 106 | SW_FLAG_WAYPOINT_DEACTIVATE | Waypoint walking is off. | 291 | 284 | 0 |
| 107 | SW_FLAG_WAYPOINT_PAUSE_LONG | Pause 4–6 seconds at each waypoint. | 7 | 284 | 0 |
| 108 | SW_FLAG_WAYPOINT_PAUSE_RANDOM | Pause 1–10 seconds at each waypoint. | 16 | 284 | 0 |
| 109 | SW_FLAG_USE_WAYPOINT_ANIMATION | Play an animation at each waypoint (see number 29). | 8 | 284 | 0 |

Slots 110–159 do not appear in any script, dialogue or include file.

### Avoid boolean 0

`a_local_reset5` clears five slots given as dialogue parameters. Any parameter left blank counts as 0, so the script also clears boolean 0 on that object. That is where most of the dialogue lines on slot 0 come from.

`a_local_resetall` clears 30–40 in one go.

## Numbers

| Slot | Name | What it means | Set | Read | Dialogue lines |
|---:|---|---|---:|---:|---:|
| 0 | WALKWAYS_CURRENT_POSITION | Waypoint the creature is heading for. Also a plain counter on a few objects. | 286 | 286 | 3 |
| 1 | WALKWAYS_END_POINT | Number of the last waypoint in its route. | 235 | 285 | 2 |
| 2 | WALKWAYS_SERIES_NUMBER | Which waypoint set (1–99) to walk instead of the one matching the creature's tag. | 16 | 306 | 2 |
| 3 | SW_NUMBER_COMBO_ROUTINE | Combat routine in progress (list below). | 64 | 65 | 0 |
| 4 | SW_NUMBER_COMBO_INDEX | Step within that routine; 0 means none. | 65 | 66 | 0 |
| 5 | SW_NUMBER_LAST_COMBO | Only ever copied onto itself, so it stays 0. The shared AI compares a shouting ally's combat zone with this slot where it looks like number 7 was meant. | 1 | 15 | 0 |
| 6 | SW_NUMBER_ROUND_COUNTER | Named, unused. | 0 | 0 | 0 |
| 7 | SW_NUMBER_COMBAT_ZONE | Combat zone the creature belongs to, taken from the end of the zone trigger's tag. | 234 | 15 | 0 |
| 8 | SW_NUMBER_HEALERAI_THRESHOLD | Healer AI threshold. Also reused for hit counters, race health and party-leader handling. **The game sets it to 0 when a party member leaves combat.** | 73 | 70 | 0 |
| 9 | SW_NUMBER_HEALERAI_PERCENTAGE | Healer AI percentage. Also a counter, and party-leader facing. | 67 | 67 | 0 |
| 10 | SW_NUMBER_COOLDOWN | Turret: rounds since it last fired. | 64 | 64 | 0 |
| 11 | SW_NUMBER_COOLDOWN_FIRE | Turret: rounds needed before it fires. | 154 | 63 | 0 |
| 12 | designer range | Jedi master duels, form-learning talks, the race dialogue, Onderon reporters and alibi. | 9 | 12 | 87 |
| 13 | designer range | Master duel setup, Pato's pazaak game, Nikko and Qimtiq, Sion's phases (1–4). | 4 | 8 | 53 |
| 14 | designer range | Master duel setup and Pato's pazaak game. | 4 | 5 | 9 |
| 15 | designer range | **Read by the shared combat AI** as damage taken (a special attack fires above 30). Also dialogue counters, Pato's pazaak game and the Drexl boss. | 74 | 74 | 59 |
| 16 | designer range | Drexl boss health, form-learning talks, a random answer picker. | 3 | 4 | 23 |
| 17 | designer range | Bao-Dur's dialogue, a random answer picker. | 2 | 2 | 5 |
| 18 | designer range | Kreia's Korriban history talks. Also the Drexl boss and a random answer picker. | 3 | 8 | 7 |
| 19 | designer range | Kreia's Korriban history talks. | 1 | 2 | 19 |
| 20 | designer range | Sign speaker, Korriban computer quiz and training, the Onderon crowd, a countdown in 610DAN. | 13 | 12 | 45 |
| 21 | designer range | Kreia's Korriban history talks. | 2 | 3 | 2 |
| 22 | designer range | Kreia's Korriban history talks. | 2 | 3 | 2 |
| 23 | designer range | Kreia's Korriban history talks. | 2 | 3 | 2 |
| 24 | designer range | Kreia's Korriban history talks. | 2 | 3 | 2 |
| 25 | designer range | Kreia's Korriban history talks. On the 403DXN area: Sith left to defeat, starting from 20. | 5 | 4 | 2 |
| 26 | designer range | Kreia's Korriban history talks. | 2 | 3 | 2 |
| 27 | designer range | The protection droid in 610DAN. | 1 | 2 | 2 |
| 28 | designer range | Unused. | 0 | 0 | 0 |
| 29 | – | Which animation to play at a waypoint, with boolean 109. | 9 | 285 | 42 |
| 30 | designer range | Ebon Hawk sensors, Nar Shaddaa pazaak players, Telos guards, Mandalore. | 2 | 3 | 65 |
| 31 | designer range | Samhan and Dendis on Telos. | 1 | 3 | 2 |

### Combat routine values (number 3)

1–27 are the same as K1. The rest moved:

| Value | Routine |
|---:|---|
| 28 | Sith fury |
| 29 | Jedi focus |
| 30 | Droid utilities |
| 31 | Droid utilities 2 |
| 32 | None valid (30 in K1) |

### Mistakes in the shipped game

- `c_big_win` and `c_big_win_d` (Dahnis) read number **40**, which doesn't exist, so they always see 0.
- Dialogues `200tsff` and `geredi` set numbers **39** and **49**, which don't exist, so nothing is stored.
- The Drexl boss script stores its health minus 100 in number 16. Above 227 health the value is refused. Below 100 it goes in as a negative and comes back as a large positive, so its damage tally in number 15 comes out wrong.

## Free slots

| Slots | Kind | How free |
|---|---|---|
| 110–159 | Boolean | Completely free: never used and never named. Use these first. |
| 74–83 | Boolean | Never used. Named for a cut formation feature. |
| 66–70 | Boolean | Never used. Named for cut buff, AI and day/night features. |
| 88, 93 | Boolean | Never used. Named for Canderous's healing and an event that was switched off. |
| 64 | Boolean | Never used. The one free slot in the designers' range. |
| 23, 24 | Boolean | Never used. Named for the "force affected" and "disturbed" events. |
| 1–4, 6, 7, 9 | Boolean | Never used here. K1 story flags. |
| 5, 101 | Boolean | Set by a few scripts, never read. Usable, but expect stray values. |
| 28 | Number | Never used, in the designers' range. **Best free number.** |
| 6 | Number | Never used. Named as a round counter. |

If two free numbers are not enough, 17, 19, 21–24, 26, 27, 30 and 31 are each used on only a few objects (see the appendix), so they are safe on any other object. Avoid 8 and 15 on creatures: the game resets 8 on party members, and the AI reads and clears 15.

Because each object has its own table, the AI slots are also free on objects that don't run the AI, such as doors, triggers, the area and the module. A new object that runs only your own scripts has the whole table free. The one built-in exception is boolean 94 on datapads.

### Ready-made dialogue scripts

These take slots and values as dialogue parameters, so a conversation can use local variables without a new script.

| Script | Does |
|---|---|
| `a_local_set`, `a_local_reset` | Turn a boolean on or off |
| `a_local_reset5`, `a_local_resetall` | Turn off five, or 30–40 |
| `a_localn_set`, `a_localn_inc`, `a_localn_dec` | Set, raise or lower a number |
| `a_other_set` | Set a boolean on another object, by tag |
| `c_local_set`, `c_local_notset` | Check a boolean |
| `c_localn_eq`, `c_localn_noteq`, `c_localn_gt`, `c_localn_lt` | Compare a number |

## How this was worked out

- **Scripts:** all 5,118 compiled scripts in the shipped game (3,730 different ones) were checked to find each local variable call, its slot and its value. 1,288 of them use local variables, and every call was reached.
- **Dialogues:** 23,970 script links in dialogues were matched to their parameters, because TSL passes slots and values that way.
- **Versions:** the disc and Steam copies were both scanned. They use the same set of slots.
- **Built-in behaviour:** the limits, value rules and built-in uses were checked against how the original PC version works.
- **Names:** from the game's own script include files.

What to be careful about:

- "Free" means free in the shipped game. Other mods may use the same slots.
- The game may have a built-in use that is not listed here.
- Two scripts (`a_atrend2`, `k_fm_die_custom`) have code the scan could not follow perfectly. Their details may be slightly off.
- "Nothing refers to it" means the script's name was not found in any game file. A script whose name was found may still never run.

## Appendix: where the story slots are used

One table per slot, by module. "Any module" means the script is in the shared game files. "Object running the script" means the script's owner is not known. The large shared AI scripts are left out, and so are the pure AI and walking slots.

### Booleans

#### Boolean 0

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 105per | `turboconsole`, `mincon` | `a_desholologs`, `a_local_reset5` | `c_chkturbocode` | `mincon`, `turbocon` |
| 201tel | the object running the script | `k_ptar_bith_ud`, `k_ptar_dancer_ud` | `k_ptar_bith_ud`, `k_ptar_dancer_ud` | – |
| 202tel | the object running the script | `k_ptar_bith_ud`, `k_ptar_dancer_ud` | `k_ptar_bith_ud`, `k_ptar_dancer_ud` | – |
| 203tel | the object running the script | `k_ptar_dancer_ud` | `k_ptar_dancer_ud` | – |
| 207tel | `207tel_bith1`, `207tel_bith3`, `207tel_bith4`, `musicroomt021`, `ramana`, `swoopmc` | `a_czerka`, `a_local_reset5`, `k_ptar_bith_ud`, `k_ptar_dancer_ud` | `k_ptar_bith_ud`, `k_ptar_dancer_ud` | `207swpmc` |
| 208tel | the object running the script | `k_ptar_dancer_ud` | `k_ptar_dancer_ud` | – |
| 209tel | the object running the script | `k_ptar_dancer_ud` | `k_ptar_dancer_ud` | – |
| 403dxn | `npc_bralor`, `npc_davrel`, `xarga`, `circlemandalorian`, `gateguardpace`, `guardpatrol1` +12 more | `a_local_reset5` | `c_post_403` | `bralor`, `davrel`, `gategrd`, `gen_mand`, `kelborn` +5 more |
| 410dxn | `sec_terminal`, object found at run time, `holo_captain` | `a_holo_message` | – | `holo_cap` |
| 502ond | `g_riiken`, `g_anda`, `sec_term` | `a_local_reset5`, `a_turret_cs` | – | `mp_anda`, `mp_riike`, `term_so` |
| 503ond | `qimtiq` | `a_local_reset5` | – | `qimtiq` |

#### Boolean 5

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 303nar | area, `computerpanel` | `k_303nar_enter` | – | – |

#### Boolean 8

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| any module | area | `k_amb_predator01` | `k_amb_predator01` | – |

#### Boolean 10

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 101per | `kreiaprisonwarn` | `a_kreiaspch2` | `a_kreiaspch2` | – |
| 103per | the object running the script | `k_ptar_startcon` | `k_ptar_startcon` | – |
| 105per | the object running the script | `a_give_treas` | `a_give_treas` | – |
| 152har | the object running the script | `k_fab_compart` | – | – |
| 153har | `workbench` | `k_ptar_startcon` | `k_ptar_startcon` | – |
| 221tel | `workbench` | `k_ptar_startcon` | `k_ptar_startcon` | – |
| 301nar | `workbench`, `duros`, `tt32`, the object running the script | `a_talkdrunk`, `k_ptar_startcon` | `c_talkedto_other`, `k_ptar_startcon` | `tt32` |
| 306nar | `drunk`, the object running the script | `a_talkdrunk` | `a_306onenter`, `c_talkedto_other` | – |
| 351nar | the object running the script | `k_fab_compart` | – | – |
| 402dxn | `fake_kumus`, `kumus`, `mandalorian_sentry` | `a_kumus_found`, `a_sentry_act` | – | – |
| 403dxn | `g_mandalore`, `tele_comp`, `bwire` | `a_mandtalktrue`, `a_ts_repairwires`, `a_ts_telecomp` | `c_mand_checks` | – |
| 411dxn | `g_assassindrd01`, object found at run time | `k_411_hb`, `k_fab_compart` | – | – |
| 501ond | the object running the script, `beast_rider` | `a_mandtalktrue` | `tr_boma_attack` | – |
| 502ond | `g_anda`, `bostuco`, `cp_replace`, `gelesi` | `a_sky_runpc`, `a_star_runpc` | `c_anda` | – |
| 503ond | the object running the script | `a_star_runpc` | – | – |
| 506ond | `kadron`, `kavar`, `g_riiken` | `a_end_game` | `c_other_set` | `mp_riike` |
| 601dan | `npc_berun`, `npc_gerevick` | – | `c_zher_check` | – |
| 602dan | `npc_gerevick`, `npc_berun`, `medic_droid`, the object running the script | `a_activate_drd`, `a_gere_talked` | `c_nottalkedto`, `c_zher_check` | – |
| 605dan | `npc_jorran` | – | `c_nottalkedto` | – |
| any module | `workbench`, `g_zoncata`, `tdroid`, `tdroid2`, `tdroid3`, `defense_droid` +163 more | `a_talktrue`, `k_com_compart`, `k_ptar_startcon`, `k_zon_catalog` | `c_talkedto`, `k_con_comactive`, `k_plc_tresrakat`, `k_plc_tressndppl`, `k_ptar_startcon`, `k_zon_catalog` | – |

#### Boolean 11

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 102per | module | `a_fixbug` | – | – |
| 305nar | module | `k_act_com31_305n` | `k_con_comver31n` | – |
| 401dxn | module | `k_fab_com31` | – | – |
| 610dan | module | `k_fab_com31` | – | – |
| any module | module | `k_act_com31` | `k_con_comver31` | – |

#### Boolean 12

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| any module | module | `k_act_com32` | `k_con_comver32` | – |

#### Boolean 13

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| any module | module | `k_act_com33` | `k_con_comver33` | – |

#### Boolean 14

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| any module | module | `k_act_com33a` | `k_con_comver33a`, `k_con_comver34` | – |

#### Boolean 15

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| any module | module | `k_act_com34` | `k_con_comver33a`, `k_con_comver34` | – |

#### Boolean 16

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 401dxn | `tdroid`, `tdroid2`, `tdroid3` | `k_fab_com42` | – | – |
| 602dan | the object running the script | `k_fab_com42` | – | – |
| 610dan | the object running the script | `k_fab_com42` | – | – |
| any module | `deccon`, `tdroid`, `defense_droid`, `g_assassindrd01`, `bwire`, `tdroid2` +3 more | `k_act_com42` | `k_con_comver42` | – |

#### Boolean 17

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| any module | `tdroid`, `tdroid2`, `tdroid3`, `defense_droid` | `k_act_com43` | `k_con_comver43` | – |

#### Boolean 18

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 102per | the object running the script | `k_pend_droid13` | – | – |
| any module | `tdroid`, `tdroid2`, `tdroid3`, `defense_droid` | `k_act_com44` | `k_con_comver44` | – |

#### Boolean 19

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 102per | the object running the script | `k_pend_droid12` | – | – |
| 152har | the object running the script | `k_fab_compart` | – | – |
| 351nar | the object running the script | `k_fab_compart` | – | – |
| 401dxn | `tdroid`, `tdroid2`, `tdroid3` | – | `a_zhugtalk` | – |
| 411dxn | `g_assassindrd01` | `k_fab_compart` | – | – |
| any module | `tdroid`, `tdroid2`, `tdroid3`, `protdroid1`, `medic_droid`, `g_assassindrd01` | `k_act_com45` | `k_con_comrep`, `k_con_comver45` | – |

#### Boolean 20

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `cont_sensor_drds`, party member, the object running the script | `a_give_grenade`, `a_rumble` | `a_give_grenade`, `a_rumble` | – |
| 003ebo | area, `kreia`, `kreiaevil`, `visascut`, `visasmarr`, speaker in `003atton` +37 more | `a_next_scene`, `k_003ebo_enter` | – | – |
| 101per | the object running the script | `k_atton_os`, `k_kreia_os` | – | – |
| 102per | module | `k_act_com37` | `k_con_comver37` | – |
| 103per | `hk50` | `k_hk50_os` | – | – |
| 305nar | module | `k_act_com37` | `k_con_comver37` | – |
| 351nar | module | `k_act_com37` | `k_con_comver37` | – |
| 402dxn | `mand_sentry2`, `mandalorian_fr`, `mandalorian_sentry`, `kelborn`, `npc_kelborn` | `a_kel_wpend`, `k_cloak_user` | `k_cloak_user` | – |
| 403dxn | `kelborn`, `npc_kelborn` | – | `c_post_403` | `kelborn` |
| 410dxn | `wardroid`, `sec_terminal`, `g_turretbl006`, `g_turretbl008`, `power_gen`, `power_gen_backup` | `k_droid_user`, `k_turret_user` | `k_droid_user`, `k_turret_user` | – |
| 503ond | `commf`, `fatcomm`, `kiph`, `npc_gormo`, `npc_nikko`, `npc_sakarie` +1 more | `k_cantina_user` | `k_cantina_user` | – |
| 602dan | `to_601`, module | `k_act_com37`, `k_enter_601` | `k_con_comver37`, `k_enter_601` | – |
| 701kor | `tr_cave_banter` | `tr_cave_banter` | `tr_cave_banter` | – |
| any module | module, party member, `door_thorium` | `a_rumble`, `k_act_com37` | `a_rumble`, `k_con_comver37` | – |

#### Boolean 21

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | `drdparts` | `k_hkprone` | `k_hkprone` | – |
| 102per | module | `k_act_com36` | `k_con_comver36` | – |
| 305nar | module | `k_act_com36` | `k_con_comver36` | – |
| 351nar | module | `k_act_com36` | `k_con_comver36` | – |
| 402dxn | `mand_sentry2`, `mandalorian_fr`, `mandalorian_sentry` | `k_cloak_user` | `k_cloak_user` | – |
| 410dxn | `wardroid`, `g_turretbl006`, `g_turretbl008` | `k_droid_user`, `k_turret_user` | `k_droid_user`, `k_turret_user` | – |
| 506ond | `drexl_boss` | `k_drexl_os` | – | – |
| 601dan | `npc_azkul` | `a_spawn_mines` | `a_spawn_mines` | – |
| 602dan | module | `k_act_com36` | `k_con_comver36` | – |
| 603dan | the object running the script | `a_spawn_mines` | `a_spawn_mines` | – |
| any module | module | `k_act_com36` | `k_con_comver36` | – |

#### Boolean 22

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `sensor_droid` | `k_fab_fade_sp` | – | – |
| 003ebo | area, `kreia`, `kreiaevil`, `visascut`, `visasmarr`, speaker in `003atton` +37 more | `a_next_scene`, `k_003ebo_enter` | – | – |
| 101per | `hk50` | `k_hen_spawn01_hk` | – | – |
| 262tel | `atris`, `dojo`, `sisterdojo` | `k_dojo_spawn`, `k_traya2_os`, `k_traya_os` | – | – |
| 303nar | `zezkaiel` | `k_zez_si` | – | – |
| 402dxn | `zakkeg` | `k_zak_spawnin` | – | – |
| 403dxn | `npc_bralor`, `npc_davrel`, `npc_kelborn`, `npc_kex`, `npc_mandy_sarge`, `npc_tagren` | `k_fab_duelspawn` | – | – |
| 506ond | `drexl_boss`, `kavar`, `vaklu` | `k_drexl_os`, `k_fab_kavar_si`, `k_fab_vaklu_si` | – | – |
| 601dan | `npc_vrook` | `k_fab_vrook_si` | – | – |
| 602dan | `npc_vrook` | `k_fab_vrook_si` | – | – |
| 604dan | `g_merc`, `g_merc_capt`, `npc_vrook` | `k_fab_spawn01`, `k_fab_spawn01_m`, `k_fab_vrook_si` | – | – |
| 610dan | `protdroid1` | `k_fab_prot_spawn` | – | – |
| 650dan | the object running the script | `k_fab_vrook_si` | – | – |
| 702kor | `darthsion` | `k_sion_os` | – | – |
| 711kor | `g_mand_first`, `kreiaevil`, `g_darkpc`, `g_jedi1`, `g_jedi2`, `g_jedi3` +6 more | `k_fab_fade_sp`, `k_fab_revan_spwn`, `k_mand_fade_sp` | – | – |
| 852nih | `darthnihilus` | `k_def_spawn01_ni` | – | – |
| 902mal | `hanharr2` | `k_hanharr_os` | – | – |
| 903mal | `darthsion` | `k_def_spawn01_si` | – | – |
| 904mal | `kreia` | `k_kreia_spawn` | – | – |
| 905mal | `darthsion` | `k_def_spawn01_si` | – | – |
| 906mal | `darthsion` | `k_def_spawn01_si` | – | – |

#### Boolean 30

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `tr_sign_cargo`, `tr_sign_cockpit`, `tr_sign_engine`, `tr_sign_garage`, `tr_sign_lift`, `tr_sign_main` +3 more | `a_bet3m4`, `tr_sign_enter`, `tr_sign_exit` | `a_bet3m4`, `tr_sign_enter` | – |
| 002ebo | `tr_sign_port`, `tr_sign_starboard`, `lift_to_001`, `tr_sign_other` | `k_on_enter`, `tr_sign_enter`, `tr_sign_exit`, `tr_sign_other` | `k_on_enter`, `tr_sign_enter`, `tr_sign_other` | – |
| 003ebo | speaker in `003atton`, speaker in `attontmp`, speaker in `003kreia`, `visascut` | `a_local_resetall`, `k_visas_damage` | `c_kretlk003_4`, `c_kretlk003_5`, `c_kretlk003_6`, `c_local_set_aw` | `003atton`, `003kreia`, `attontmp` |
| 004ebo | `reattack` | `k_reattack` | `k_reattack` | – |
| 006ebo | `attonend` | `k_attonend` | `k_attonend` | – |
| 101per | `prisonroomdr`, speaker in `101atton`, `sithspawn`, `kreiagrdrmwarn`, `koltank`, `aligntrigger` +3 more | `a_hk50spycam`, `a_kreiaspch1`, `a_local_resetall`, `a_sithspawn`, `c_chkt3end2fem`, `c_chkt3end2male` +4 more | `a_hk50spycam`, `a_kreiaspch1`, `a_sithspawn`, `a_spawndlg`, `c_chkdroids`, `c_chkt3end2fem` +4 more | `101atton`, `hk50` |
| 102per | `millowplstccylin`, `attoncomsteam`, `attoncomvent`, `attoncom`, `attoncomwarn`, `droidambush` +3 more | `a_102drdambush`, `a_attspch1`, `a_attspch2`, `a_attspch4`, `a_attspch5`, `a_attspch6` +2 more | `a_102drdambush`, `a_attspch1`, `a_attspch2`, `a_attspch4`, `a_attspch5`, `a_attspch6` +2 more | – |
| 103per | `drocon`, `hangarter`, `hk50`, `drd_hk50`, `103pipeenter`, `droidambush` | `a_102drdambush`, `a_drocondlg_fir2`, `a_local_set30`, `a_setxpbool30`, `a_usespksetboo`, `k_103enter` | `a_102drdambush`, `a_setxpbool30`, `c_ic_skilcomboo`, `c_ic_skilcomboo1`, `c_local_notset30`, `c_local_set30` +1 more | – |
| 105per | `turboconsole`, `mincon` | `a_desholologs` | `c_chkturbocode`, `c_local4false` | `mincon`, `turbocon` |
| 106per | `droidambush`, `attonhint`, `ebonhawkcam`, `hangarter`, `firstpersontutorial` | `a_setxpbool30`, `k_attonhint`, `k_firstprsnhint`, `k_setambush`, `k_startebocam` | `a_setxpbool30`, `k_attonhint`, `k_firstprsnhint`, `k_setambush`, `k_startebocam` | – |
| 152har | the object running the script, `playerroom` | `a_setxpbool30`, `a_usespksetboo`, `k_pcroomfordlg` | `a_setxpbool30`, `c_ic_skilcomboo`, `c_ic_skilcomboo1`, `k_pcroomfordlg` | – |
| 201tel | `termairlock1`, `termairlock3`, `termairlock2`, the object running the script, `201enter`, `201return` | `a_201enter`, `a_201return`, `a_grenn_enter`, `k_ptel_doorsa`, `k_terma1`, `k_terma2` +2 more | `a_201enter`, `a_201return`, `k_ptel_doorsa`, `k_terma1`, `k_terma2`, `k_terma3` | – |
| 203tel | `tr_window`, `203_batono`, `203_moza`, `tr_attonfire`, `203_bed`, `tr_veteran` +4 more | `a_attonfire`, `a_attonwindow`, `a_batono`, `a_ith_rec_door`, `a_moza_talk`, `a_setmozavisit` +6 more | `a_attonfire`, `a_moza_talk`, `a_veteran`, `a_veteranfire`, `a_wallt_ring`, `c_attonwindow` +2 more | – |
| 204tel | `204_ith_rec`, `ith_plant` | `a_ith_rec_door`, `a_plantstolen` | – | – |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 208tel | `tr_window`, `203_moza`, `tr_attonfire`, `203_bed`, `moza_talk`, `atton` +2 more | `a_attonfire`, `a_attonwindow`, `a_ith_rec_door`, `a_moza_talk`, `a_setmozavisit`, `a_veteran` +3 more | `a_attonfire`, `a_moza_talk`, `a_veteran`, `a_veteranfire`, `a_wallt_ring`, `c_attonwindow` +1 more | – |
| 209tel | `tr_window`, `203_moza`, `tr_attonfire`, `203_bed`, `czerka_enter`, `moza_talk` +3 more | `a_attonfire`, `a_attonwindow`, `a_ith_rec_door`, `a_moza_talk`, `a_setmozavisit`, `a_veteran` +4 more | `a_attonfire`, `a_moza_talk`, `a_veteran`, `a_veteranfire`, `a_wallt_ring`, `c_attonwindow` +2 more | – |
| 231tel | `231enter`, `hint_mercs2`, `hint_sentry2`, `hint_cache`, `hint_mines`, `hint_sentry` +4 more | `a_231denter`, `a_231enter`, `a_mercctalk`, `a_mercdmtalk`, `tr_hint_cache`, `tr_hint_mercs` +4 more | `a_231denter`, `a_231enter`, `a_mercctalk`, `a_mercdmtalk`, `tr_hint_cache`, `tr_hint_mercs` +4 more | – |
| 232tel | `salvage`, `termda`, `termdb`, `termdc`, `csd1`, `destroy_hk50` +2 more | `a_destroyhk50`, `a_local_resetall`, `a_salvage`, `k_baodur_talk`, `k_ptel_doorsa`, `k_ptel_doorsb` +1 more | `a_destroyhk50`, `a_salvage`, `k_baodur_talk`, `k_ptel_doorsa`, `k_ptel_doorsb`, `k_ptel_doorsc` +1 more | `czerka` |
| 233tel | `233_mercc_talk`, `233_mercdm_talk` | `a_mercctalk`, `a_mercdmtalk` | `a_mercctalk`, `a_mercdmtalk` | – |
| 261tel | `261dlgtrigger` | `a_261forcedlg` | `a_261forcedlg` | – |
| 262tel | `262enter`, `262prisonenter`, `prisondoor`, `t3enter`, `sisterdojo`, `atton` +1 more | `a_262enter`, `a_262enter_1`, `a_262prisonenter`, `a_t3enter` | `a_262enter`, `a_262prisonenter`, `a_t3enter`, `tr_dojo_out` | – |
| 301nar | speaker in `attontmp`, `redeclipseattack`, `voggathug1`, `voggathug2`, `301attonwarn2`, `301arrival` +16 more | `a_local_resetall`, `a_resetstealth`, `a_setreatt`, `k_301_attoncheat`, `k_301_attonhelp`, `k_301_attonwarn2` +13 more | `c_local_set_aw`, `k_301_attonhelp`, `k_301_attonwarn2`, `k_301_enter`, `k_301_mug`, `k_301_ratrin` +9 more | `arrival`, `attontmp` |
| 302nar | `veteranm` | `a_local_reset5` | – | `veteranm` |
| 303nar | `voggathief1`, `voggathief2`, `chano`, `sneakvoggathieves`, `tr_chanocut`, `btststjournal` +5 more | `a_btststdead`, `a_chanocut`, `a_local_reset5`, `a_setkathpoison`, `k_chkvoggathv`, `k_enforcer_death` +2 more | `a_btststdead`, `a_chanocut`, `k_chkvoggathv`, `k_gand_spawn`, `k_zhugspawn` | `redcrew2`, `voggathg` |
| 304nar | `aquathug`, `barpatronrod`, `tranthug` | `a_local_reset5` | – | `aquabar`, `barpatron`, `tranthug` |
| 305nar | the object running the script, `disablemap`, speaker in `305han`, `enablemap`, `genodead`, `genodisc` +4 more | `a_local_reset5`, `k_disablemap`, `k_enablemap`, `k_tlkdess`, `k_tlkvis` | `k_disablemap`, `k_enablemap`, `k_tlkdess`, `k_tlkvis` | `genodisc` |
| 306nar | `voggathug1`, `voggathug2`, `twik` | `a_resetstealth`, `k_301_twikt`, `k_chkvoggathg` | `k_301_twikt` | – |
| 351nar | area, `351_enter_dlg`, `351_mine_dlg`, `351_mine_dlg2`, `351_hub_dlg`, `351_miraend_dlg` +4 more | `k_351_enter`, `k_351_enterdlg`, `k_351_hubdlgfire`, `k_351_mindlgfire`, `k_351_miraend`, `k_bhspawn` +1 more | `k_351_enter`, `k_351_enterdlg`, `k_351_hubdlgfire`, `k_351_mindlgfire`, `k_351_miraend`, `k_bhspawn` +1 more | – |
| 352nar | `351_enter` | `k_351_enter` | `k_351_enter` | – |
| 402dxn | `to_403`, `kelborn`, `npc_kelborn` | `a_kel_wpwalk`, `k_davrel_user` | `tr_sentryblock` | – |
| 403dxn | `xarga` | `k_403_enter` | `k_403_enter` | – |
| 410dxn | the object running the script | `a_kel_wpwalk` | – | – |
| 506ond | `tr_no_exit` | `k_drexl_ud`, `tr_last_tobin` | `tr_no_exit` | – |
| 602dan | `g_militia_a`, `g_militia_b`, `g_militia_c`, `g_militia_d` | `a_wound_cs` | – | – |
| 610dan | module, `tr_gere_talk`, `npc_jorran` | `k_get_item`, `tr_gere_spawn` | `k_dth_givels_rct`, `k_get_item`, `tr_gere_spawn` | – |
| 650dan | `kreiaarrive`, `jediarrive`, `kreia`, `kreiaarriveparty`, `dancourt` | `a_jediarrive`, `k_jediarrive`, `k_kreiaspawn`, `k_pcarrive` | `k_jediarrive`, `k_kreiaspawn`, `k_pcarrive` | – |
| 851nih | `tr_851dem`, `tr_852mand` | `tr_851dem`, `tr_851demfour`, `tr_851demone`, `tr_851demthree`, `tr_851demtwo`, `tr_852mand` | `tr_851dem`, `tr_851demfour`, `tr_851demone`, `tr_851demthree`, `tr_851demtwo`, `tr_852mand` | – |
| 852nih | `852nih`, `852visas` | `k_852nih`, `k_852visas` | `k_852nih`, `k_852visas` | – |
| 902mal | `sealdoors` | `k902boss` | `k902boss` | – |
| 903mal | `tr_sionenter` | `tr_sionenter` | `tr_sionenter` | – |
| 904mal | `attonend`, `compatt` | `k_attonend`, `k_compatt` | `k_attonend`, `k_compatt` | – |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +2 more | `a_local_reset5`, `a_local_resetall` | – | `hk47` |

#### Boolean 31

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia`, `visasbed`, `visascut` | `a_local_resetall`, `k_visas_damage` | `c_kretlk003_4`, `c_kretlk003_5`, `c_kretlk003_6`, `k_visas_damage` | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50`, the object running the script | `a_local_resetall` | `c_attonmain` | `hk50` |
| 102per | `atton` | `a_attspch1` | – | – |
| 103per | `hk50`, `drd_hk50`, `hangarter`, `drocon` | `a_local_set31`, `a_set103voice`, `a_setxpbool31` | `a_setxpbool31`, `c_local_notset31`, `c_local_set31` | – |
| 105per | `mincon`, `turboconsole` | `a_desholologs`, `a_local_reset5` | `c_local4false`, `c_local4true` | `mincon`, `turbocon` |
| 106per | `hangarter` | `a_setxpbool31` | `a_setxpbool31` | – |
| 152har | `drocon` | `a_set103voice` | – | – |
| 201tel | `camera_switch` | `k_orb_shuttle`, `k_orb_shuttle2` | `c_chk_shuttle` | – |
| 202tel | `sullustan` | – | `k_death_sullust` | – |
| 203tel | `atton` | `a_attonfire` | – | – |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 208tel | `atton` | `a_attonfire` | – | – |
| 209tel | `czerka_enter`, `atton` | `a_attonfire`, `tr_b4d4_start` | `tr_b4d4_start` | – |
| 232tel | `salvage`, `csd1`, `turretsa`, `drd_hk50` | `a_local_resetall`, `k_ptel_sectrta` | `k_hk50_user`, `k_ptel_sectrta` | `czerka` |
| 262tel | `sisterdojo` | `k_262_ud`, `k_dojo_ud`, `tr_dojo_out` | – | – |
| 301nar | speaker in `arrival`, `tr_domoconv`, `modo`, `refugee` | `a_domoconv`, `a_local_resetall`, `k_301_mapenter` | `a_domoconv`, `tr_spawn_enter` | `arrival` |
| 302nar | `veteranm` | `a_local_reset5` | – | `veteranm` |
| 303nar | `tr_voggaservant`, `tr_miraapt_conv`, `tr_miraconv`, `tr_hanharrconv`, `tr_303mira_conv`, `tr_t3m4exit` +24 more | `a_303hanconv`, `a_303miraattconv`, `a_303miraconv`, `a_351zezconv`, `a_b4d4conv`, `a_b4r5conv` +18 more | `a_303hanconv`, `a_303miraattconv`, `a_303miraconv`, `a_351zezconv`, `a_b4d4conv`, `a_b4r5conv` +12 more | `redcrew2` |
| 304nar | `aquathug`, `barpatronrod`, `tranthug`, `tr_visquisconv`, `tr_visleaveconv` | `a_local_reset5`, `a_visleaveconv`, `a_visquisconv` | `a_visleaveconv`, `a_visquisconv` | `aquabar`, `barpatron`, `tranthug` |
| 305nar | `305precog`, `switchoffmap`, `genodead`, `genodisc`, `ubh305alarm1`, `ubh305alarm2` +2 more | `a_local_reset5`, `k_forceprecog` | `k_forceprecog` | `genodisc` |
| 306nar | `tr_domoconv` | `a_domoconv` | `a_domoconv` | – |
| 410dxn | `perim_sensor` | `a_other_set` | `c_other_set` | `gen`, `gensml`, `sec_term` |
| 501ond | `beast_rider` | `k_boma_ud` | – | – |
| 610dan | module | `k_get_item` | `k_get_item` | – |
| any module | `disciple`, `g0t0`, `mand`, `mira`, `t3m4`, `hk50` +7 more | `a_local_reset5`, `a_local_resetall` | `a_item_gen`, `c_item_gen` | `hk47` |

#### Boolean 32

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | `c_kretlk003_4`, `c_kretlk003_5`, `c_kretlk003_6` | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50`, the object running the script | `a_local_resetall` | `c_attonmain` | `hk50` |
| 102per | `atton` | `a_attspch2` | – | – |
| 103per | `hangarter`, `hk50`, `drd_hk50` | `a_local_set32` | `c_ic_skilcomboo2`, `c_ic_skildemboo2`, `c_local_notset32`, `c_local_set32` | `hangterm` |
| 105per | `mincon`, `turboconsole` | `a_desholologs`, `a_local_reset5` | `c_local4false`, `c_local4true` | `mincon`, `turbocon` |
| 106per | `hangarter`, `gasvents` | `a_gas_dmg2`, `k_cargodropen` | `a_gas_dmg2`, `c_ic_skilcomboo2`, `c_ic_skildemboo2` | `hangterm` |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 232tel | `salvage`, `csd1`, object found at run time | `a_destroyhk50`, `a_local_resetall` | – | `czerka` |
| 301nar | speaker in `arrival`, `modo` | `a_local_resetall`, `k_301_mapenter` | – | `arrival` |
| 302nar | `veteranm` | `a_local_reset5` | – | `veteranm` |
| 303nar | `tr_303miraatt_conv`, `b5d8`, `redeclipsecrew2`, `redeclipsecrew3`, `voggathug1`, `c7e3` | `a_303miraattconv`, `a_innerdoorfail`, `a_local_reset5`, `a_t3m4exit` | `a_303miraattconv` | `redcrew2`, `voggathg` |
| 304nar | `aquathug`, `barpatronrod`, `tranthug` | `a_local_reset5` | – | `aquabar`, `barpatron`, `tranthug` |
| 305nar | `genodead`, `genodisc`, `ubh305alarm1`, `ubh305alarm2`, `ubh305alarm3`, `ubh305alarm4` | `a_local_reset5` | – | `genodisc` |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +1 more | `a_local_resetall` | – | – |

#### Boolean 33

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | `c_kretlk003_4`, `c_kretlk003_5` | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50` | `a_local_resetall` | – | `hk50` |
| 102per | `atton` | `a_attspch3` | – | – |
| 103per | `hk50`, `drd_hk50`, `hangarter` | `a_local_set33` | `c_ic_skilcomboo2`, `c_local_notset33`, `c_local_set33` | `hangterm` |
| 105per | `turboconsole`, `mincon`, `destroytu` | `a_desholologs`, `a_local_reset5`, `a_turbocon_cheat` | `c_local4false`, `c_local4true` | `destroytu`, `mincon`, `turbocon` |
| 106per | `hangarter` | – | `c_ic_skilcomboo2` | `hangterm` |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 209tel | `tr_czerkam1return` | `k_czerkam1return` | `k_czerkam1return` | – |
| 232tel | `salvage`, `csd1` | `a_local_resetall` | – | `czerka` |
| 301nar | speaker in `arrival` | `a_local_resetall` | – | `arrival` |
| 302nar | `veteranm` | `a_local_reset5` | – | `veteranm` |
| 303nar | `redeclipsecrew2`, `redeclipsecrew3`, `voggathug1`, `c6e3` | `a_c6e3conv`, `a_local_reset5` | – | `redcrew2`, `voggathg` |
| 304nar | `aquathug`, `barpatronrod`, `tranthug` | `a_local_reset5` | – | `aquabar`, `barpatron`, `tranthug` |
| 305nar | `genodead`, `genodisc`, `ubh305alarm1`, `ubh305alarm2`, `ubh305alarm3`, `ubh305alarm4` | `a_local_reset5` | – | `genodisc` |
| 711kor | `g_t_trap005` | `a_mine_killnpc` | `a_mine_killnpc` | – |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +1 more | `a_local_resetall` | – | – |

#### Boolean 34

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | `c_kretlk003_4`, `c_kretlk003_5`, `c_kretlk003_6` | `003atton`, `003kreia` |
| 101per | `hk50`, `tr_atton_see_hk`, `drd_hk50` | `a_local_resetall`, `k_hk50_user`, `tr_atton_see_hk` | `k_hk50_user`, `tr_atton_see_hk` | `hk50` |
| 102per | `atton`, speaker in `102atton` | `a_attspch4` | `a_attspch3`, `c_local_set2` | `102atton` |
| 103per | the object running the script, `hangarter` | `a_local_set34` | `c_ic_skilcomboo2`, `c_local_notset34` | `hangterm` |
| 105per | `turboconsole` | `a_local_reset5` | `c_local4true` | `turbocon` |
| 106per | `hangarter` | – | `c_ic_skilcomboo2` | `hangterm` |
| 153har | `tr_atton_precog` | `tr_atton_precog` | `tr_atton_precog` | – |
| 203tel | `computerpanel` | `c_firesleep1` | `c_firesleep1` | – |
| 208tel | `computerpanel` | `c_firesleep1` | `c_firesleep1` | – |
| 209tel | `computerpanel` | `c_firesleep1` | `c_firesleep1` | – |
| 232tel | `salvage`, `csd1`, `tr_czerka_escape` | `a_local_resetall`, `tr_czerka_escape` | `tr_czerka_escape` | `czerka` |
| 301nar | speaker in `arrival` | `a_local_resetall` | – | `arrival` |
| 302nar | `veteranm` | `a_local_reset5` | – | `veteranm` |
| 303nar | `tr_post305conv`, `voggathug1`, `redeclipsecrew2`, `redeclipsecrew3`, `c6e3` | `a_innerdoorfail`, `a_local_reset5`, `a_post305conv` | `a_post305conv` | `redcrew2`, `voggathg` |
| 304nar | `aquathug`, `barpatronrod`, `tranthug`, `tr_talk_devthug` | `a_local_reset5`, `tr_talk_devthug` | `tr_talk_devthug` | `aquabar`, `barpatron`, `tranthug` |
| 305nar | `genodead`, `genodisc`, `ubh305alarm1`, `ubh305alarm2`, `ubh305alarm3`, `ubh305alarm4` | `a_local_reset5` | – | `genodisc` |
| 506ond | `tr_kavar_enter` | `k_fab_kavar_ud`, `tr_kavar_enter` | `k_fab_kavar_ud`, `tr_kavar_prevent` | – |
| 610dan | `tr_jorran_scream` | `tr_jorran_scream` | `tr_jorran_scream` | – |
| 701kor | `tr_exit702_end` | `tr_exit702_end` | `tr_exit702_end` | – |
| 711kor | `tr_last_vision`, `tr_first_enter` | `tr_first_enter`, `tr_last_vision` | `tr_first_enter`, `tr_last_vision` | – |
| 901mal | `tr_mira_han` | `tr_mira_han` | `tr_mira_han` | – |
| 902mal | `tr_london_bridge` | `tr_london_bridge` | `tr_london_bridge` | – |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +1 more | `a_local_resetall` | – | – |

#### Boolean 35

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | `c_kretlk003_4`, `c_kretlk003_5`, `c_kretlk003_6` | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50` | `a_local_resetall` | – | `hk50` |
| 102per | `atton` | `a_attspch5` | – | – |
| 103per | the object running the script | `a_local_set35` | `c_local_notset35`, `c_local_set35` | – |
| 105per | `turboconsole` | `a_local_reset5` | – | `turbocon` |
| 201tel | `tr_doboambush` | `a_spawnthugs` | – | – |
| 202tel | `tr_doboambush`, `202_tsf_pc` | `a_spawnthugs`, `tr_doboambush` | `c_local_set_term`, `tr_doboambush` | `202drdt` |
| 203tel | `computerpanel` | `a_firesleep2`, `c_firesleep2` | `c_firesleep2` | – |
| 204tel | `computerpanel` | `a_firesleep2` | – | – |
| 207tel | `tr_doboambush` | `a_spawnthugs` | – | – |
| 208tel | `computerpanel` | `a_firesleep2`, `c_firesleep2` | `c_firesleep2` | – |
| 209tel | `computerpanel` | `a_firesleep2`, `c_firesleep2` | `c_firesleep2` | – |
| 232tel | `salvage`, `csd1` | `a_local_resetall` | – | `czerka` |
| 262tel | `sisterdojo` | `k_dojo_ud`, `tr_dojo_out` | – | – |
| 301nar | speaker in `arrival` | `a_local_resetall` | – | `arrival` |
| 302nar | `narshaddaadoor01`, `serthugs02`, `serthugs01` | `tr_ser_thugs_01`, `tr_ser_thugs_02` | `tr_ser_thugs_01`, `tr_ser_thugs_02` | – |
| 303nar | `voggathug1` | `a_local_reset5` | – | `voggathg` |
| 410dxn | `perim_sensor` | `a_baodur_code` | – | – |
| any module | `baodur`, `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia` +2 more | `a_local_resetall` | `c_bao_dk_jedi`, `c_bao_lt_jedi` | – |

#### Boolean 36

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | – | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50` | `a_local_resetall` | – | `hk50` |
| 102per | `atton` | `a_attspch6` | – | – |
| 105per | `destroytu`, `turboconsole` | `a_turbocon_cheat` | `c_local4true` | `destroytu`, `turbocon` |
| 106per | `hangarter` | `a_usespksetboo` | `c_ic_skilcomboo`, `c_ic_skilcomboo1` | – |
| 201tel | `tr_czerkaintercept`, `tr_samhan`, `tr_droidint`, `samhan`, `czerka_bay`, `201_ith_drd` | `a_droidint`, `k_tsf_death`, `tr_czerkaint`, `tr_samhan` | `a_droidint`, `tr_czerkaint`, `tr_samhan` | – |
| 202tel | `tr_samhan_jail`, `tr_samhan`, `tr_mercs`, `202_gren`, `tr_batonoambush`, `sullustan` | `a_batono`, `c_batudead`, `tr_mercs`, `tr_samhan`, `tr_samhan_jail` | `c_batudead`, `tr_mercs`, `tr_samhan`, `tr_samhan_jail` | – |
| 203tel | `atton`, `tr_batonoambush`, `tr_czerka_fp`, `203_luxa`, `tr_from207tel`, `tr_partybreakin` +10 more | `a_batono`, `a_batonodoor`, `a_civilian_enter`, `a_czerka_fp`, `a_czerkaattack`, `a_meetingdoor` +11 more | `a_civilian_enter`, `a_czerka_fp`, `a_meetingdoor`, `k_def_user_tsf`, `tr_batonoambush`, `tr_from207tel` +3 more | – |
| 204tel | `smug_plant`, `tr_czerka_fp`, `chodo_m_return`, `tr_smuggling`, area, `204_habat` +2 more | `a_clear_plant`, `a_czerka_fp`, `a_setsecurity`, `k_204tel_enter`, `k_chodo_m_return`, `k_compounddoor` +2 more | `a_clear_plant`, `a_czerka_fp`, `c_vivsec`, `k_chodo_m_return`, `k_plant_heart`, `tr_smuggling` | – |
| 207tel | `tr_soldconv`, `rep_sold` | `tr_soldconv` | `tr_soldconv` | – |
| 208tel | `atton`, the object running the script, `tr_batonoambush`, `tr_czerka_fp`, `203_luxa`, `tr_partybreakin` +13 more | `a_batono`, `a_batonodoor`, `a_civilian_enter`, `a_czerka_fp`, `a_czerkaattack`, `a_luxa` +13 more | `a_civilian_enter`, `a_czerka_fp`, `a_luxa`, `a_meetingdoor`, `k_def_user_tsf`, `tr_batonoambush` +4 more | – |
| 209tel | the object running the script, `atton`, `tr_batonoambush`, `tr_czerka_fp`, `203_luxa`, `tr_partybreakin` +12 more | `a_batono`, `a_batonodoor`, `a_civilian_enter`, `a_czerka_fp`, `a_czerkaattack`, `a_luxa` +13 more | `a_civilian_enter`, `a_czerka_fp`, `a_luxa`, `a_meetingdoor`, `k_def_user_tsf`, `tr_batonoambush` +4 more | – |
| 221tel | `tr_dantooine`, `tr_mandalore` | `a_dantooine`, `tr_mandalore` | `a_dantooine`, `tr_mandalore` | – |
| 222tel | `tr_tsfoffice`, `tr_tsfstation`, `wound_sold`, `ond_wound`, `ond_door` | `a_tsfdoor`, `k_fuelsith_death`, `tr_tsfoffice` | `a_tsfdoor`, `k_wound_userdef`, `tr_tsfoffice` | – |
| 231tel | `tr_lightside`, `baodur` | `tr_checknetwork`, `tr_lightside` | `tr_lightside` | – |
| 232tel | `salvage`, `csd1`, `tr_shuttle`, `baodur` | `a_local_resetall`, `tr_shuttle_scene` | `tr_shuttle_scene` | `czerka` |
| 233tel | `baodur` | `tr_checknetwork` | – | – |
| 301nar | speaker in `arrival` | `a_local_resetall` | – | `arrival` |
| 302nar | `exchthugs01` | `tr_exch_thugs_01` | `tr_exch_thugs_01` | – |
| 351nar | `deletegoto` | `tr_delgoto` | `tr_delgoto` | – |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +1 more | `a_local_resetall` | – | – |

#### Boolean 37

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | – | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50` | `a_local_resetall` | – | `hk50` |
| 105per | `destroytu`, `turboconsole` | `a_turbocon_cheat` | `c_local4true` | `destroytu`, `turbocon` |
| 201tel | `samhan` | `k_samhan_damage` | – | – |
| 202tel | `merc2_batono`, `merc1_batono`, `sullustan` | `k_batono_death`, `k_merc_death` | – | – |
| 203tel | `203_slusk`, `tr_merc_warning`, `merc1_batono`, `merc2_batono`, `atton`, `kreia` +3 more | `a_batonodoor`, `a_meetingdoor`, `k_batono_death`, `k_gamluxa_death`, `k_luxa_death`, `tr_merc_warning` +1 more | `a_givecreditsm1c`, `tr_merc_warning` | – |
| 204tel | `tr_smuggling`, `203_moza` | `tr_chodomozaconv`, `tr_smuggling` | `tr_smuggling` | – |
| 208tel | `203_slusk`, `tr_merc_warning`, `merc2_batono`, `merc1_batono`, `atton`, `kreia` +3 more | `a_batonodoor`, `a_meetingdoor`, `k_batono_death`, `k_gamluxa_death`, `k_luxa_death`, `tr_merc_warning` +1 more | `a_givecreditsm1c`, `tr_merc_warning` | – |
| 209tel | `203_slusk`, `tr_merc_warning`, `merc2_batono`, `merc1_batono`, `atton`, `kreia` +3 more | `a_batonodoor`, `a_meetingdoor`, `k_batono_death`, `k_gamluxa_death`, `k_luxa_death`, `tr_merc_warning` +1 more | `a_givecreditsm1c`, `tr_merc_warning` | – |
| 232tel | `salvage`, `csd1` | `a_local_resetall` | – | `czerka` |
| 301nar | speaker in `arrival` | `a_local_resetall` | – | `arrival` |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +1 more | `a_local_resetall` | – | – |

#### Boolean 38

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | – | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50` | `a_local_resetall` | – | `hk50` |
| 105per | `destroytu`, `turboconsole` | `a_turbocon_cheat` | `c_local4true` | `destroytu`, `turbocon` |
| 203tel | `door_meeting`, `203_lorso`, `203_batono`, `atton` | `a_firesleep1`, `a_meetingopen`, `k_mercbat_death`, `k_mercl_death` | `a_meetinginside` | – |
| 208tel | `door_meeting`, `203_lorso`, `203_batono`, `atton` | `a_firesleep1`, `a_meetingopen`, `k_mercbat_death`, `k_mercl_death` | `a_meetinginside` | – |
| 209tel | `door_meeting`, `203_lorso`, `203_batono`, `atton` | `a_firesleep1`, `a_meetingopen`, `k_mercbat_death`, `k_mercl_death` | `a_meetinginside` | – |
| 222tel | `ond_wound` | `k_fuelsith_death` | – | – |
| 232tel | `salvage`, `csd1` | `a_local_resetall` | – | `czerka` |
| 301nar | speaker in `arrival` | `a_local_resetall` | – | `arrival` |
| 511ond | `to_504`, `ds_vak_soldier`, `ds_vak_soldier_melee`, `ds_roy_soldier`, `ond_soldier_nter` | `k_511_enter`, `k_fab_dark_si`, `k_fab_drkally_si` | `k_511_enter` | – |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +1 more | `a_local_resetall` | – | – |

#### Boolean 39

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | – | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50` | `a_local_resetall` | – | `hk50` |
| 203tel | `atton` | `a_reset_atton`, `a_wallt_ring` | `a_wallt_ring` | – |
| 208tel | `atton` | `a_reset_atton`, `a_wallt_ring` | `a_wallt_ring` | – |
| 209tel | `atton` | `a_reset_atton`, `a_wallt_ring` | `a_wallt_ring` | – |
| 232tel | `salvage`, `csd1` | `a_local_resetall` | – | `czerka` |
| 301nar | speaker in `arrival` | `a_local_resetall` | – | `arrival` |
| 403dxn | `zuka`, speaker in `sith_att` | `a_to_iziz`, `k_zuka_ud` | `k_zuka_ud` | – |
| 511ond | the object running the script, `ond_soldier_nter`, `vak_soldier`, `vak_soldier_melee` | `k_fab_sold_si`, `k_fab_sold_si_m` | – | – |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +1 more | `a_local_resetall` | – | – |

#### Boolean 40

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `tr_workbench`, `sensor_droid`, `med_bin`, `workbench`, `tr_medic`, `tr_target` +9 more | `a_fl_bashed`, `a_set_unlocked`, `k_fab_sensor_ud`, `k_getitem`, `tr_3cfd_int`, `tr_garage` +5 more | `a_give_grenade`, `a_skip_tutorial`, `k_activate_med`, `k_fab_sensor_ud`, `k_getitem`, `tr_3cfd_int` +7 more | – |
| 002ebo | `lift_to_001`, `hintdem`, `openhatch` | `a_hintdem` | `a_hatchdlg`, `a_hintdem`, `tr_sign_enter`, `tr_sign_other` | – |
| 003ebo | speaker in `003atton`, speaker in `003kreia` | `a_local_resetall` | – | `003atton`, `003kreia` |
| 101per | `hk50`, `drd_hk50` | `a_local_resetall` | – | `hk50` |
| 102per | `atton`, speaker in `102atton` | – | `a_attspch2`, `a_attspch3`, `a_attspch4`, `a_attspch5`, `c_local_set2` | `102atton` |
| 105per | `spacesuitoff` | `a_spacesuitoff` | `a_spacesuitoff` | – |
| 202tel | the object running the script, `tr_sluskbodyguards`, `tr_gren_prison`, `d_tsfarmory` | `a_pato_pazaak`, `a_setarmoryopen`, `c_pato_finalchk`, `tr_gren_prison`, `tr_sluskbdyguard` | `a_kodin_payment`, `c_armoryopen`, `c_pato_finalchk`, `c_pato_winlose`, `tr_gren_prison`, `tr_sluskbdyguard` | – |
| 203tel | `tr_chodomoza`, `walltex`, `fakeatton`, `chodo_m_return`, `tr_grenn_start`, `tr_t1n1_talk` +2 more | `a_setchdomozdone`, `a_setchodomoza`, `a_setsleepcomm`, `a_setthugwall`, `a_sleepfire`, `a_thgconv` +5 more | `a_kodin_payment`, `c_chkchodomoza`, `c_chodomoza`, `c_sleepcomment`, `c_thugwall`, `k_chodo_m_return` +4 more | – |
| 204tel | `tr_chodomoza`, `chodo_m_return` | `a_setchdomozdone`, `a_setchodomoza`, `k_chodo_m_return`, `tr_chodomozaconv` | `c_chkchodomoza`, `k_chodo_m_return`, `tr_chodomozaconv` | – |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 208tel | `tr_chodomoza`, `walltex`, `fakeatton`, `chodo_m_return`, `tr_t1n1_talk`, `tr_grenn_start` +2 more | `a_setchdomozdone`, `a_setchodomoza`, `a_setsleepcomm`, `a_setthugwall`, `a_sleepfire`, `a_thgconv` +5 more | `a_kodin_payment`, `c_chkchodomoza`, `c_chodomoza`, `c_sleepcomment`, `c_thugwall`, `k_chodo_m_return` +4 more | – |
| 209tel | `tr_chodomoza`, `walltex`, `fakeatton`, `chodo_m_return`, `tr_t1n1_talk`, `tr_grenn_start` +2 more | `a_setchdomozdone`, `a_setchodomoza`, `a_setsleepcomm`, `a_setthugwall`, `a_sleepfire`, `a_thgconv` +5 more | `a_kodin_payment`, `c_chkchodomoza`, `c_chodomoza`, `c_sleepcomment`, `c_thugwall`, `k_chodo_m_return` +4 more | – |
| 232tel | `salvage`, `csd1` | `a_local_resetall`, `tr_czerka_escape` | – | `czerka` |
| 262tel | `sisterdojo` | `k_dojo_ud`, `tr_dojo_out` | – | – |
| 301nar | `modo`, speaker in `arrival`, `lupo`, `kodin`, `quello` | `a_local_resetall`, `a_other_set` | `a_kodin_payment`, `a_quello_payment`, `k_301_mapenter`, `k_lupo_ud` | `arrival`, `c9t9` |
| 303nar | `champ`, the object running the script | – | `a_kodin_payment`, `c_double_local` | `champ` |
| 306nar | `doorguard`, `kaalanah`, `dahnis`, `twik`, `champ`, `geredi` | – | `c_chkdoorgrd`, `c_chkkalaah`, `c_chktwik`, `c_double_local`, `tr_doorguard`, `tr_doorguard2` | `champ`, `dahnis`, `doorgrd`, `geredi`, `kaalanah` |
| 401dxn | `tr_att_rep1`, `tr_att_rep2`, `tr_mira_demo`, `tr_zhug_cv`, `tdroid`, `tdroid2` +1 more | `k_fab_com31`, `tr_att_rep`, `tr_mira_demo`, `tr_zhug_cv` | `tr_att_rep`, `tr_mira_demo`, `tr_zhug_cv` | – |
| 402dxn | `tr_dav_zakkeg`, `tr_kumustalk`, `tr_mandy_body` | `tr_dav_zakkeg`, `tr_kumustalk`, `tr_mandy_body` | `tr_dav_zakkeg`, `tr_kumustalk`, `tr_mandy_body` | – |
| 403dxn | `zuka`, `npc_mandy_sarge`, `to_402`, `tr_sith_att_1`, `tr_sith_att_2`, `tr_sith_att_3` +5 more | `a_local_reset5`, `a_mand_cs1`, `k_403_enter`, `k_403_user`, `k_fab_dueluser`, `k_zuka_os` +3 more | `k_403_enter`, `k_zuka_ud`, `tr_sith_att` | `sarge` |
| 410dxn | `tr_wave_right`, `tr_wave_left`, `tr_wave1`, `tr_wave2`, `tr_wave3`, `tr_wave4` +6 more | `a_holo_message`, `tr_relay_conv`, `tr_sensor_cv`, `tr_sith_camp`, `tr_spawnfirst`, `tr_spawnleft` +1 more | `tr_relay_conv`, `tr_sensor_cv`, `tr_sith_camp`, `tr_spawnfirst`, `tr_spawnleft`, `tr_spawnright` | `sec_term` |
| 411dxn | `tr_reinforce_west`, `anc_terminal_se`, `anc_terminal_sw`, `tr_reinforce_east`, `tr_leave_411`, `exit_door` +5 more | `a_term_open`, `k_411_enter`, `tr_beast_tamer`, `tr_intro_dlg`, `tr_leave_411`, `tr_reinforce_eas` +3 more | `a_term_open`, `c_term`, `k_411_enter`, `tr_beast_tamer`, `tr_intro_dlg`, `tr_leave_411` +7 more | – |
| 501ond | `cp_guard`, `tr_mand_intro`, `tr_boma_attack`, `tr_hanharr`, `tr_boma_cv`, `port_master` | `tr_boma_attack`, `tr_boma_cv`, `tr_cp_guard`, `tr_hanharr`, `tr_port_master`, `tr_talia_intro` | `tr_boma_attack`, `tr_boma_cv`, `tr_cp_guard`, `tr_hanharr`, `tr_port_master`, `tr_talia_intro` | – |
| 502ond | `mp_crowd`, `mp_crowd_vaklu`, object found at run time, `tr_anda_mess`, `tr_star_port`, `tr_end_check1` +11 more | `a_journ_cs`, `a_matter_leader`, `k_502_enter`, `k_bhunt1_spwn`, `k_crowd_os`, `tr_alien_politic` +9 more | `k_502_enter`, `k_bhunt1_spwn`, `k_crowd_ud`, `tr_alien_politic`, `tr_anda_mess`, `tr_bh1_talk` +7 more | – |
| 503ond | `qimtiq`, object found at run time, `tr_end_kavar`, `bahima` | `a_alibi_motive`, `a_reset_swoop`, `k_503_enter`, `tr_end_kavar` | `k_503_enter`, `tr_end_kavar` | – |
| 504ond | `bostuco`, `va_officer`, `tr_trooper1`, `tr_trooper2`, `roy_sold_pc`, `tr_bost_2` +13 more | `a_bash_ff`, `a_dark_actions`, `a_royal_play`, `k_504_enter`, `k_barrack_open`, `k_def_dkoffic_si` +13 more | `a_bash_ff`, `a_dark_actions`, `a_kill_barrier`, `k_drexl_ud`, `k_fab_bos_ud`, `tr_boom` +9 more | – |
| 506ond | `kavar`, `kiph`, `sec_term_boom`, `vaklu`, `drexl_boss`, `to_504` +20 more | `a_end_game`, `a_kavar`, `a_kavar_cs`, `a_other_set`, `a_rd_termset`, `k_506_enter` +15 more | `c_other_set`, `k_506_enter`, `k_drexl_ud`, `k_fab_kavar_ud`, `k_fab_kiph_ud`, `k_fab_vaklu_ud` +14 more | `term_bom` |
| 511ond | `to_504`, `tr_cs_tal_3` | `k_511_enter`, `tr_cs_tal_3` | `k_fab_dark_si`, `k_fab_drkally_si`, `tr_cs_tal_3` | – |
| 512ond | `tr_bh1_talk`, `g_riiken`, `ws_salvager`, `to_502`, `tr_dhagon_office`, `tr_bh_cv` +3 more | `a_matter_leader`, `k_512_enter`, `k_bhunt1_spwn`, `k_salv_ud`, `tr_bh1_talk`, `tr_bh_cv` +4 more | `k_512_enter`, `k_bhunt1_spwn`, `k_rik_ud`, `k_salv_ud`, `tr_bh1_talk`, `tr_bh_cv` +2 more | – |
| 601dan | `npc_pato`, `npc_vrook`, `tr_dan_greetings`, `khoonda_turret1`, `khoonda_turret2`, `khoonda_turret3` +2 more | `a_pato_pazaak`, `c_pato_finalchk`, `k_fab_vrook_ud`, `tr_dan_greetings` | `c_pato_finalchk`, `c_pato_winlose`, `c_sc_awa_gt_drd`, `c_tere_check`, `k_fab_vrook_ud`, `k_tur_com_round` +1 more | – |
| 602dan | `npc_vrook`, `tr_khoonda_talk`, `tr_jedi_rum`, `npc_berun`, `npc_terena`, the object running the script | `a_gere_talked`, `a_pato_pazaak`, `k_fab_vrook_ud`, `tr_jedi_rum`, `tr_khoonda_talk` | `c_tere_check`, `k_fab_vrook_ud`, `tr_jedi_rum`, `tr_khoonda_talk` | – |
| 604dan | `tr_cont_cv`, `npc_vrook`, module, `g_merc_capt`, `npc_terena` | `a_cv_off`, `k_fab_enter`, `k_fab_vrook_ud`, `tr_cont_cv` | `c_tere_check`, `k_fab_enter`, `k_fab_vrook_ud`, `tr_cont_cv`, `tr_merc_cave` | – |
| 605dan | `tr_enclave_cam`, `tr_taep_conv`, `mand_merc` | `k_esok_user`, `tr_enclave_cam`, `tr_taep_conv` | `tr_enclave_cam`, `tr_taep_conv` | – |
| 610dan | the object running the script, `tr_boom_1`, `tr_disciple`, `tr_gere_talk`, `tr_dead_mercs`, `tdroid` +2 more | `k_fab_com31`, `k_fab_tokens`, `tr_boom`, `tr_dead_mercs`, `tr_disciple`, `tr_gere_talk` | `k_fab_tokens`, `tr_boom`, `tr_dead_mercs`, `tr_disciple`, `tr_gere_talk` | – |
| 650dan | the object running the script | `k_fab_vrook_ud` | `k_fab_vrook_ud` | – |
| 701kor | `corpse_tr_hss001`, `corpse_tr_hss002`, `corpse_tr_hss003`, `corpse_tr_hss004`, `corpse_tr_hss005`, `corpse_tr_hss006` +1 more | `corpse_tr_hssiss` | `corpse_tr_hssiss` | – |
| 702kor | `tr_gas_trap`, `tr_sith_ass_end`, `tr_sith_ass_end2`, `cage_jedi`, `tr_enter`, `tr_sith_ass_bed` +7 more | `a_open_vash_cage`, `k_getitem`, `tr_enter`, `tr_gas_trap`, `tr_gas_trap_off`, `tr_sith_ass` +1 more | `a_open_vash_cage`, `k_getitem`, `tr_enter`, `tr_gas_trap`, `tr_gas_trap_off`, `tr_sith_ass` +1 more | – |
| 710kor | `tr_sith_ass` | `a_sith_att` | `a_sith_att` | – |
| 711kor | `check_mines`, `npc_v_malak`, `kreiaevil`, `g_darkpc`, `g_jedi1`, `g_jedi2` +7 more | `k_fab_fade2_ud`, `k_fab_fade_ud`, `k_fab_malak_ud`, `k_fab_revan_ud`, `k_hb_check_mines`, `tr_revan_appears` | `k_fab_fade2_ud`, `k_fab_fade_ud`, `k_fab_malak_ud`, `k_fab_revan_ud`, `k_hb_check_mines`, `tr_revan_appears` | – |
| 902mal | `hanharr2` | `k_hanharr_ud` | `k_hanharr_ud` | – |
| any module | `hk50`, `salvage`, `csd1`, speaker in `003atton`, speaker in `003kreia`, speaker in `arrival` +1 more | `a_local_resetall` | – | – |

#### Boolean 41

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `tr_journal`, `workbench` | `a_give_quest`, `tr_repair_kit` | `a_give_quest`, `tr_repair_kit` | – |
| 202tel | the object running the script, `samhan` | `tr_samhan` | `a_kodin_payment` | – |
| 203tel | `walltex`, the object running the script | `a_setvulawall` | `a_kodin_payment`, `c_vulaterm` | – |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 208tel | `walltex`, the object running the script | `a_setvulawall`, `a_vulaconvfire` | `a_kodin_payment`, `c_vulaterm` | – |
| 209tel | `walltex`, the object running the script | `a_setvulawall`, `a_vulaconvfire` | `a_kodin_payment`, `c_vulaterm` | – |
| 301nar | `kodin`, `quello` | – | `a_kodin_payment`, `a_quello_payment` | – |
| 303nar | `zezkaiel`, the object running the script, `bithstst` | `k_zez_ud` | `a_kill_bith`, `a_kodin_payment`, `k_zez_ud` | – |
| 306nar | `drdplay` | – | `c_double_local` | `drdplay` |
| 401dxn | `to_402`, `comp_port` | `a_tdroid_patrol`, `k_401enter` | `k_401enter` | – |
| 403dxn | `mandalorian`, `npc_bralor`, `npc_davrel`, `npc_kelborn`, `npc_kex`, `npc_tagren` | `a_other_set`, `k_fab_dueluser`, `tr_circle` | `c_other_set` | `gen_mand` |
| 410dxn | `sec_terminal`, object found at run time, `holo_captain`, `xarga` | `a_holo_message`, `tr_sensor_cv` | – | `sec_term` |
| 411dxn | `tr_sar_cv`, `anc_terminal_se`, `anc_terminal_sw`, speaker in `term_nw`, `sarc_door`, `fake_mira` | `a_introdlg`, `a_mira_talk`, `a_term_open`, `tr_sar_cv` | `tr_sar_cv` | – |
| 501ond | `ictiz_f1`, `ond_soldier`, `worker`, `xarga` | `a_other_set`, `tr_boma_cv` | `c_other_set` | `gen_citf`, `gen_citi`, `gen_sold`, `gen_work` |
| 502ond | `ictiz_f1`, `wp_ponlar`, `tr_star_port`, `ond_soldier`, `g_anda`, `tr_market_mob` | `a_matter_leader`, `a_other_set`, `tr_market_mob`, `tr_star_port` | `c_other_set`, `k_crowd_roy_ud`, `k_crowd_ud`, `tr_star_port` | `gen_citf`, `gen_citi`, `gen_sold` |
| 503ond | `fatcomm`, `npc_bthug`, `qimtiq`, `npc_panar`, `npc_nikko` | `a_local_reset5`, `a_other_set`, `c_droidcheck`, `k_503_enter` | `c_droidcheck`, `c_other_set` | `gen_patr`, `gen_thug`, `qimtiq` |
| 506ond | `kavar`, `tr_gas_room`, `to_504` | `k_506_heart`, `k_fab_kavar_ud`, `tr_gas_room` | `k_506_heart`, `k_fab_kavar_ud`, `tr_gas_room` | – |
| 511ond | `to_504` | `k_511_enter` | `k_fab_sold_si_m` | – |
| 512ond | `thug`, `to_502`, `g_anda` | `a_matter_leader`, `a_other_set`, `k_512_enter` | `c_other_set`, `k_512_enter` | `gen_thug` |
| 604dan | `tr_kreia_crystal` | `tr_kreia_crystal` | `tr_kreia_crystal` | – |
| 605dan | `to_601`, `tr_enclave_cam` | `k_enter_605`, `tr_enclave_cam` | `k_enter_605`, `tr_enclave_cam` | – |
| 610dan | `to_605`, `comp_port` | `a_tdroid_patrol`, `tr_enter_610` | `tr_enter_610` | – |
| 702kor | `tr_enter`, `tr_gas_trap` | `a_open_door_ente`, `a_open_frontdoor`, `tr_exit`, `tr_gas_trap`, `tr_gas_trap_off` | `tr_exit`, `tr_gas_trap`, `tr_gas_trap_off` | – |

#### Boolean 42

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 101per | `g_floatingmine` | `k_fm_cust_hbeat` | `k_fm_cust_hbeat` | – |
| 202tel | `samhan`, the object running the script | `tr_samhan_jail` | `a_kodin_payment` | – |
| 203tel | the object running the script | – | `a_kodin_payment` | – |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 208tel | the object running the script | – | `a_kodin_payment` | – |
| 209tel | the object running the script | – | `a_kodin_payment` | – |
| 301nar | `kodin`, `quello` | – | `a_kodin_payment`, `a_quello_payment` | – |
| 303nar | the object running the script | – | `a_kodin_payment` | – |
| 401dxn | `comp_port` | `a_tdroid_patrol` | – | – |
| 403dxn | `mandalorian`, `g_mandalore`, `npc_mandy_sarge` | `a_other_set`, `c_pp_check` | `c_gen_flavor`, `c_other_set`, `c_pp_check` | `gen_mand` |
| 410dxn | `sec_terminal`, object found at run time, `holo_captain` | `a_holo_message` | – | `sec_term` |
| 411dxn | `fake_mira` | `a_mira_talk` | – | – |
| 501ond | `ictiz_f1`, `ond_soldier`, `worker`, the object running the script | `a_other_set`, `c_pp_check` | `c_other_set`, `c_pp_check` | `gen_citf`, `gen_citi`, `gen_sold`, `gen_work` |
| 502ond | `ictiz_f1`, `ond_soldier`, `g_anda` | `a_matter_leader`, `a_other_set` | `c_other_set` | `gen_citf`, `gen_citi`, `gen_sold` |
| 503ond | `fatcomm`, `npc_bthug` | `a_other_set` | `c_other_set` | `gen_patr`, `gen_thug` |
| 511ond | `to_504` | `k_511_hb` | `k_511_hb`, `k_fab_drkally_si`, `tr_cs_tal_3` | – |
| 512ond | `thug`, `to_502`, `g_anda` | `a_matter_leader`, `a_other_set`, `k_512_enter` | `c_other_set`, `k_512_enter` | `gen_thug` |
| 602dan | `to_601` | `k_enter_601` | `k_enter_601` | – |
| 604dan | `npc_vrook`, the object running the script | `a_vroo_actions`, `k_fab_userdef01`, `k_fab_vrook_dlg` | – | – |
| 610dan | `comp_port` | `a_tdroid_patrol` | – | – |
| 650dan | the object running the script | `a_vroo_actions` | `k_fab_vrook_ud` | – |
| 711kor | `npc_v_malak`, `kreiaevil`, `g_darkpc`, `g_jedi1`, `g_jedi2`, `g_jedi3` +5 more | `k_fab_fade2_ud`, `k_fab_fade_ud`, `k_fab_malak_ud`, `k_fab_revan_ud` | `k_fab_fade2_ud`, `k_fab_fade_ud`, `k_fab_malak_ud`, `k_fab_revan_ud` | – |
| 901mal | area | `k_901mal_enter` | `k_901mal_enter` | – |
| any module | `g_floatingmine` | `k_fmine_hbeat`, `k_fmine_onper` | `k_fmine_hbeat` | – |

#### Boolean 43

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 101per | `g_floatingmine` | – | `k_fm_cust_hbeat` | – |
| 202tel | the object running the script | – | `a_kodin_payment` | – |
| 203tel | the object running the script | – | `a_kodin_payment` | – |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 208tel | the object running the script | – | `a_kodin_payment` | – |
| 209tel | the object running the script | – | `a_kodin_payment` | – |
| 301nar | `kodin`, `borna` | – | `a_kodin_payment`, `c_code_known` | – |
| 303nar | the object running the script | – | `a_kodin_payment` | – |
| 401dxn | `comp_port` | `a_tdroid_patrol` | – | – |
| 403dxn | `mandalorian`, `g_mandalore` | `a_other_set`, `c_pp_check` | `c_other_set`, `c_pp_check` | `gen_mand` |
| 411dxn | `fake_mira` | `a_mira_talk` | – | – |
| 501ond | `ictiz_f1`, `ond_soldier`, `worker`, the object running the script | `a_other_set`, `c_pp_check` | `c_other_set`, `c_pp_check` | `gen_citf`, `gen_citi`, `gen_sold`, `gen_work` |
| 502ond | `ictiz_f1`, `ond_soldier` | `a_other_set` | `c_other_set` | `gen_citf`, `gen_citi`, `gen_sold` |
| 503ond | `fatcomm`, `npc_bthug` | `a_other_set` | `c_other_set` | `gen_patr`, `gen_thug` |
| 506ond | `to_504` | `k_506_enter` | `k_506_enter` | – |
| 512ond | `thug` | `a_other_set` | `c_other_set` | `gen_thug` |
| 610dan | `comp_port` | `a_tdroid_patrol` | – | – |
| 901mal | area | `k_901mal_enter` | `k_901mal_enter` | – |
| any module | `g_floatingmine` | – | `k_fmine_hbeat` | – |

#### Boolean 44

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 202tel | the object running the script | – | `a_kodin_payment`, `c_pato_winlose` | – |
| 203tel | the object running the script | – | `a_kodin_payment` | – |
| 208tel | the object running the script | – | `a_kodin_payment` | – |
| 209tel | the object running the script | – | `a_kodin_payment` | – |
| 301nar | `kodin` | – | `a_kodin_payment` | – |
| 303nar | the object running the script | – | `a_kodin_payment` | – |
| 403dxn | `mandalorian`, `g_mandalore` | `a_other_set`, `c_pp_check` | `c_other_set`, `c_pp_check` | `gen_mand` |
| 411dxn | `fake_mira` | `a_mira_talk` | – | – |
| 501ond | the object running the script | `c_pp_check` | `c_pp_check` | – |
| 502ond | `ictiz_f1`, `ond_soldier`, `g_anda` | `a_other_set`, `k_502_enter` | `c_other_set` | `gen_citf`, `gen_citi`, `gen_sold` |
| 503ond | `fatcomm` | `a_other_set` | `c_other_set` | `gen_patr` |
| 601dan | `npc_pato` | – | `c_pato_winlose` | – |
| 602dan | `to_601` | `k_enter_601` | `k_enter_601` | – |

#### Boolean 45

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `cont_sensor_drds` | `k_fab_sensor_ud` | – | – |
| 104per | `flamedamagearea2`, `flamedamagearea3` | `a_flame_userdef` | `a_flame_enter2` | – |
| 202tel | the object running the script | `a_grennrefused`, `c_grennrefused` | `a_kodin_payment`, `c_grennrefused`, `c_pato_finalchk` | – |
| 203tel | the object running the script | – | `a_kodin_payment` | – |
| 204tel | `ithorian` | `k_chodo_m_return` | `k_compounddoor` | – |
| 208tel | the object running the script | – | `a_kodin_payment` | – |
| 209tel | the object running the script | – | `a_kodin_payment` | – |
| 262tel | `sisterdojo`, `dojo` | `k_dojo_ud`, `tr_dojo_out` | `k_dojo_ud` | – |
| 301nar | `kodin`, `dahnis` | – | `a_kodin_payment`, `tr_champ_enter` | – |
| 303nar | `champ`, the object running the script | – | `a_kodin_payment`, `c_double_local` | `champ` |
| 306nar | `drdplay`, `dahnis`, `champ`, `geredi` | – | `c_double_local`, `tr_champ_enter` | `champ`, `dahnis`, `drdplay`, `geredi` |
| 351nar | `twinsun2` | `k_def_heartbt_ts` | `k_def_heartbt_ts` | – |
| 402dxn | `to_401` | `k_402_enter` | `k_402_enter` | – |
| 403dxn | `zuka`, `mandalorian`, `npc_bralor`, `npc_davrel`, `npc_kelborn`, `npc_kex` +2 more | `a_other_set`, `a_sith_att`, `k_403_enter`, `k_fab_dueluser` | `c_other_set`, `k_fab_dueluser`, `k_zuka_ud` | `gen_mand` |
| 410dxn | `power_gen_backup`, `power_gen` | `a_setoff`, `tr_mine_trap`, `tr_stealth` | – | – |
| 411dxn | `exit_door`, `tr_mira_talk_4`, `sarc_door` | `a_unlock_door`, `tr_mira_talk`, `tr_ritual_sc_2` | `k_411_hb`, `tr_leave_411`, `tr_mira_talk` | – |
| 502ond | `ictiz_f1`, `g_anda`, `tr_sky_ramp` | `a_other_set`, `k_502_enter` | `c_other_set`, `tr_sky_ramp` | `gen_citf`, `gen_citi` |
| 503ond | `msadaar`, `panar` | `a_other_set` | – | `qimtiq` |
| 504ond | `va_troop_coward`, `tr_officer_2` | `a_coward_flee`, `tr_tower_door` | `k_coward_dmg`, `tr_officer_2` | – |
| 506ond | `kiph`, `tr_kavar_enter`, `va_officer` | `a_other_set`, `a_rd_termset`, `tr_kavar_enter` | `tr_kavar_enter` | `termeast` |
| 512ond | `tr_rik_start` | `tr_rik_start` | `tr_rik_start` | – |
| 601dan | `npc_pato` | `c_pato_finalchk` | `c_pato_finalchk` | – |
| 604dan | `crystal_cont` | `a_q_cryst_first` | `a_q_cryst_first` | – |
| any module | `mand` | – | `c_chk_mand` | `mandalore` |

#### Boolean 46

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 202tel | the object running the script | `a_interviewdone` | `c_interviewdone` | – |
| 262tel | `dojo`, `sisterdojo`, object found at run time | `k_dojo_ud`, `tr_dojo_out` | `k_dojo_ud`, `tr_dojo_out` | – |
| 301nar | `borna`, `guron`, `dhanis`, `dahnis` | `a_other_set`, `k_301_twikt` | `tr_champ_enter` | `c9t9` |
| 306nar | `dahnis`, `dhanis` | `a_other_set`, `k_301_twikt` | `tr_champ_enter` | `drdplay` |
| 402dxn | `to_401` | `k_402_enter` | `k_402_enter` | – |
| 403dxn | `mandalorian`, `npc_bralor`, `npc_davrel`, `npc_kelborn`, `npc_kex`, `npc_mandy_sarge` +2 more | `a_other_set`, `k_fab_dueluser`, `tr_circle` | `c_other_set`, `k_fab_dueluser` | `gen_mand` |
| 411dxn | `exit_door` | `k_411_hb` | `k_411_hb`, `tr_leave_411` | – |
| 502ond | `ictiz_f1` | `a_other_set` | `c_other_set` | `gen_citf`, `gen_citi` |
| 503ond | `panar` | `a_other_set` | – | `qimtiq` |
| 512ond | `tr_rik_start`, area | `k_512_enter`, `tr_rik_start` | `k_512_enter`, `tr_rik_start` | – |
| any module | `mand` | – | `c_chk_mand` | `mandalore` |

#### Boolean 47

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 301nar | `dahnis` | – | `tr_champ_enter` | – |
| 306nar | `dahnis` | `a_other_set` | `tr_champ_enter` | `geredi` |
| 402dxn | `to_401` | `k_402_enter` | `k_402_enter` | – |
| 403dxn | `mandalorian` | `a_other_set` | `c_other_set` | `gen_mand` |
| 502ond | `ictiz_f1` | `a_other_set` | `c_other_set` | `gen_citf`, `gen_citi` |

#### Boolean 48

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 201tel | area | `k_201tel_enter` | `k_201tel_enter` | – |
| 306nar | `doorguard` | `tr_doorgleave`, `tr_doorguard` | `tr_doorguard2` | – |
| 402dxn | `npc_davrel` | `k_zak_death` | – | – |
| 403dxn | `mandalorian` | `a_other_set` | `c_other_set` | `gen_mand` |
| 502ond | `ictiz_f1`, `ond_soldier_ster` | `a_other_set`, `tr_star_port` | `c_other_set` | `gen_citf`, `gen_citi` |

#### Boolean 49

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 202tel | the object running the script | `a_pato_pazaak` | – | – |
| 306nar | `doorguard` | `tr_doorgleave2`, `tr_doorguard2` | `tr_doorguard` | – |
| 403dxn | `mandalorian`, `npc_davrel` | `a_other_set`, `k_403_enter` | `c_other_set` | `gen_mand` |
| 410dxn | `xarga` | – | `c_sensor_check` | – |
| 411dxn | `g_assassindrd01` | `k_fab_userdef01` | `a_med_enable` | – |
| 502ond | `sec_term`, `ond_soldier_ster` | `a_turret_cs`, `tr_end_turret` | – | `term_so` |
| 503ond | `qimtiq` | `a_510race`, `a_local_reset5`, `a_reset_swoop` | `k_503_enter`, `tr_backfromswoop` | `qimtiq` |
| 601dan | `npc_pato` | `a_pato_pazaak` | – | – |
| 602dan | the object running the script | `a_pato_pazaak` | – | – |

#### Boolean 50

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `3cfd`, `cont_sensor_drds`, `cheat`, `npc_tempman` | `a_3cfdrepaired` | `a_give_grenade`, `k_3cfd_spawn01`, `k_3cfd_user` | – |
| 002ebo | the object running the script | `a_3cfdrepaired` | – | – |
| 201tel | `yima` | – | `c_chkshipid50` | `201yima` |
| 203tel | `203_bed` | `a_setwalltcall` | `c_callanswered` | – |
| 204tel | `203_bed` | `a_setwalltcall` | – | – |
| 207tel | `swoopmc` | `a_207race`, `a_local_reset5`, `tr_swoopreturn` | `k_207tel_enter`, `tr_swoopreturn` | `207swpmc` |
| 208tel | `203_bed` | `a_setwalltcall` | `c_callanswered` | – |
| 209tel | `203_bed` | `a_setwalltcall` | `c_callanswered` | – |
| 262tel | `atris`, `sisterdojo`, area | `k_262_enter`, `k_dojo_ud`, `k_traya2_ud`, `k_traya_ud`, `tr_dojo_out` | `k_262_enter`, `k_traya2_ud`, `k_traya_ud` | – |
| 301nar | `modo`, `kodin` | `a_371race`, `a_loc_droidquest` | `k_301_mapenter`, `tr_swoop_return` | `kodin` |
| 302nar | `serrocoleader` | – | `tr_ser_thug_lead` | – |
| 306nar | `doorguard` | – | `c_chkdoorgrd` | `kaalanah` |
| 402dxn | `fake_kumus`, `kumus`, `to_401`, `es_visible`, `tr_beast_control`, `mand_sentry2` | `a_kumus_nohelp`, `a_to_mandalore`, `k_check_item`, `tr_beast_control`, `tr_es_visible` | `a_kumus_nohelp`, `c_kumus_nohelp`, `c_kumusquestmean`, `c_kumusquestnice`, `k_check_item`, `tr_beast_control` +1 more | – |
| 403dxn | `npc_mandy_sarge`, `to_402`, `tr_mand_room` | `a_local_reset5`, `k_403_enter`, `k_fab_dueluser`, `tr_circle`, `tr_mand_room` | `k_403_enter`, `tr_circle`, `tr_circle_warn`, `tr_mand_room` | `sarge` |
| 410dxn | `to_403`, `xarga` | `k_410_enter` | `c_sensor_check`, `k_410_enter` | – |
| 411dxn | `g_assassindrd01`, `anc_terminal`, `tr_mira_talk_1`, `tr_mira_talk_2`, `tr_mira_talk_4`, `tr_run_nw2` +5 more | `a_med_enable`, `a_term_open`, `k_fab_userdef01`, `tr_eastrun`, `tr_mira_talk`, `tr_run_ne` +3 more | `k_fab_userdef01`, `tr_eastrun`, `tr_mira_talk`, `tr_run_ne`, `tr_run_nw`, `tr_run_nw2` +2 more | – |
| 501ond | `fake_mand` | `k_501_enter` | `k_501_enter` | – |
| 502ond | `to_501`, object found at run time, `ponlar`, `bostuco`, `sec_term_quest`, `sec_terminal` | `a_matter_leader`, `k_502_enter`, `tr_market_mob` | `c_bostuco`, `k_502_enter` | – |
| 503ond | `npc_sakarie`, `to_502`, `kiph` | `a_kiph_trigger`, `a_sak_reward`, `a_sak_reward2`, `k_fab_vak_ud` | `c_extra_visakiph`, `c_sak_goldcheck`, `k_fab_vak_ud` | – |
| 504ond | `bostuco`, `tr_boom_1`, `term_acc`, `tr_troopsenter`, `tr_troopsrun`, `va_officer` | `k_504_enter`, `tr_boom`, `tr_bost_1`, `tr_troopsenter`, `tr_troopsrun` | `a_bash_ff`, `tr_boom`, `tr_trooper2`, `tr_troopsenter`, `tr_troopsrun` | – |
| 506ond | `to_504`, `pl_termeast` | `k_506_enter` | `c_other_set`, `k_506_enter` | `mp_riike` |
| 511ond | `to_504`, `ond_soldier_nter` | `k_511_enter` | `k_fab_sold_ud` | – |
| 512ond | object found at run time, `sec_term_quest`, `sec_terminal` | `a_matter_leader` | `c_bostuco` | – |
| 601dan | `npc_zherron`, `npc_saedhe`, the object running the script | `a_khoondad` | `c_azku_persuade`, `c_ssen_qcheck` | – |
| 602dan | `tr_battle`, `npc_saedhe`, `npc_suulru`, `npc_azkul` | `a_suulru_thief`, `tr_battle` | `c_azku_persuade`, `c_ssen_qcheck`, `tr_battle` | – |
| 603dan | `npc_zherron` | `a_khoondad` | – | – |
| 604dan | `tr_kreia_crystal`, `npc_vrook` | `a_spawn_brood`, `a_vroo_rescue`, `k_fab_exit` | `a_spawn_brood`, `k_fab_exit` | – |
| 605dan | the object running the script | `a_jorr_state` | – | – |
| 610dan | `npc_jorran` | `a_jorr_state` | `a_jorr_samaritan` | – |
| 702kor | `darthsion`, `tr_sion_fight`, `computer_train` | `k_sion_ud`, `tr_sion_fight` | `k_fab_tukata`, `k_sion_ud`, `tr_sion_fight` | – |
| 852nih | `darthnihilus` | `k_nihilus_ud` | `k_nihilus_ud` | – |
| 903mal | `darthsion` | `k_sion_ud` | `k_sion_ud` | – |
| 904mal | `kreia`, `lightsaberfloat` | `k_def_death01_ls`, `k_kreia_userdef` | `k_def_death01_ls`, `k_kreia_userdef` | – |
| 905mal | `darthsion` | `k_sion_ud` | `k_sion_ud` | – |
| 906mal | `darthsion` | `k_sion_ud` | `k_sion_ud` | – |

#### Boolean 51

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 207tel | `swoopmc` | `tr_swoopreturn` | `k_207tel_enter`, `tr_swoopreturn` | – |
| 262tel | `sisterdojo` | `k_dojo_ud`, `tr_dojo_out` | – | – |
| 401dxn | area | `k_401enter` | `k_401enter` | – |
| 402dxn | `to_401` | `k_check_item` | `k_check_item` | – |
| 403dxn | `npc_mandy_sarge`, `to_402`, `zuka`, `kelborn`, `npc_kelborn` | `a_local_reset5`, `k_403_enter`, `k_fab_dueluser`, `tr_circle` | `c_battle_cond`, `c_other_set`, `c_repairs_done`, `k_403_enter` | `sarge`, `ts_wire` |
| 410dxn | `xarga` | – | `k_xarga_userd` | – |
| 501ond | `beast_rider` | `tr_boma_attack` | – | – |
| 502ond | `news_report`, `g_riiken`, `to_501`, `bostuco`, `g_anda`, `ponlar` +3 more | `a_local_reset5`, `a_matter_leader`, `a_other_set`, `k_502_enter` | `a_store_128`, `k_502_enter` | `mp_ponla`, `mp_riike` |
| 503ond | `to_502`, `npc_sakarie`, `bahima`, `gelesi`, `npc_panar` | `a_other_set`, `a_sak_reward`, `a_sak_reward2` | `a_sak_reward2`, `c_matter_leader`, `c_other_set`, `c_sak_goldcheck` | `bahima`, `gen_thug`, `gormo`, `jonra`, `kavar` +8 more |
| 504ond | `to_502`, `bostuco`, `va_officer` | `k_504_enter`, `tr_bost_2`, `tr_officer_1` | `k_504_enter` | – |
| 506ond | `g_riiken`, `to_504`, `pl_termeast`, `pl_termnorth`, `sec_term_gas` | `a_other_set`, `a_rd_termset`, `k_506_enter`, `tr_gas_room` | – | `termeast` |
| 512ond | `sec_term_quest`, `sec_terminal`, `128` | `a_matter_leader` | `a_store_128` | – |
| 601dan | `npc_zherron`, `npc_akkere` | `a_khoondad` | `a_akkere_store` | – |
| 602dan | `npc_suulru`, the object running the script | `a_suulru_thief` | `a_akkere_store` | – |
| 603dan | `npc_zherron` | `a_khoondad` | – | – |
| 604dan | `tr_kreia_crystal` | `a_spawn_brood` | `a_spawn_brood` | – |
| 605dan | `npc_ralon` | `a_ralo_dialogue` | – | – |
| 610dan | `npc_jorran` | – | `tr_jorr_speak` | – |
| 702kor | `computer_train` | `k_fab_tukata` | – | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |
| 852nih | `darthnihilus` | `a_nihilus` | `k_nihilus_ud` | – |

#### Boolean 52

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 222tel | the object running the script | `c_rumor_soldier` | `c_rumor_soldier` | – |
| 262tel | `sisterdojo` | `k_dojo_ud`, `tr_dojo_out` | – | – |
| 301nar | `modo` | `k_301_mapenter` | – | – |
| 402dxn | `to_401` | `k_check_item` | `k_check_item` | – |
| 403dxn | `to_402`, `npc_mandy_sarge` | `k_403_enter`, `k_fab_dueluser`, `tr_circle`, `tr_sith_att` | `c_battle_cond`, `k_403_enter`, `k_403_hb` | – |
| 410dxn | `xarga` | `tr_relay_conv` | – | – |
| 501ond | `ond_soldier`, `ond_soldier_nter`, `ond_soldier_riot`, `ond_soldier_ster`, `commf`, `ictiz_f1` +7 more | `c_rumor_citizen`, `c_rumor_soldier`, `c_rumor_worker` | `c_rumor_citizen`, `c_rumor_soldier`, `c_rumor_worker`, `k_fab_br_user` | – |
| 502ond | `ond_soldier`, `ond_soldier_nter`, `ond_soldier_riot`, `ond_soldier_ster`, `commf`, `ictiz_f1` +9 more | `a_local_reset5`, `a_other_set`, `c_rumor_citizen`, `c_rumor_soldier` | `a_tolas_reward`, `c_matter_leader`, `c_rumor_citizen`, `c_rumor_soldier` | `mp_anda`, `mp_ponla` |
| 503ond | `npc_sakarie`, `qimtiq`, `bahima`, `gelesi`, `npc_panar` | `a_sak_reward`, `a_sak_reward2` | `a_sak_reward2`, `c_matter_leader`, `c_other_set`, `c_sak_goldcheck` | `jonra` |
| 504ond | `to_502`, `va_officer` | `k_504_enter`, `tr_officer_2` | `k_504_enter`, `k_def_dark_si`, `k_def_dark_si_dr`, `k_def_dkoffic_si`, `k_def_dkturrt_si`, `k_def_ds_grenspn` | – |
| 506ond | speaker in `gn_rsold1`, `ds_v_troop`, `ds_v_troop_tob`, `ds_va_troop`, `ds_vak_soldier`, `ds_vak_soldier_melee` +5 more | `c_rumor_rsoldier` | `c_other_set`, `c_rumor_rsoldier` | `termeast` |
| 512ond | the object running the script, `g_riiken` | `c_rumor_soldier` | `c_matter_leader`, `c_rumor_soldier` | – |
| 601dan | `npc_saedhe` | – | `a_ssen_act`, `c_ssen_qcheck` | – |
| 602dan | `npc_saedhe`, `npc_suulru` | `a_suulru_thief` | `a_ssen_act`, `c_ssen_qcheck` | – |
| 603dan | the object running the script | – | `a_ssen_act` | – |
| 604dan | `tr_kreia_crystal` | `a_spawn_brood` | `a_spawn_brood` | – |
| 605dan | `npc_ralon` | `a_ralo_dialogue` | `c_ralo_check` | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |
| 852nih | `darthnihilus` | `k_nihilus_ud` | `k_nihilus_ud` | – |

#### Boolean 53

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 207tel | `swoopmc` | `k_207tel_enter` | `k_207tel_enter` | – |
| 222tel | the object running the script | `c_rumor_soldier` | `c_rumor_soldier` | – |
| 402dxn | `to_401` | `k_check_item` | `k_check_item` | – |
| 403dxn | `from_402dxn` | `k_403_enter` | `k_403_enter` | – |
| 501ond | `ond_soldier`, `ond_soldier_nter`, `ond_soldier_riot`, `ond_soldier_ster`, `commf`, `ictiz_f1` +6 more | `c_rumor_citizen`, `c_rumor_soldier`, `c_rumor_worker` | `c_rumor_citizen`, `c_rumor_soldier`, `c_rumor_worker` | – |
| 502ond | `ond_soldier`, `ond_soldier_nter`, `ond_soldier_riot`, `ond_soldier_ster`, `commf`, `ictiz_f1` +7 more | `a_local_reset5`, `a_tolas_reward`, `c_rumor_citizen`, `c_rumor_soldier` | `c_rumor_citizen`, `c_rumor_soldier` | `mp_anda` |
| 503ond | `npc_sakarie` | `a_sak_reward`, `a_sak_reward2` | `a_sak_reward2`, `c_sak_goldcheck` | – |
| 504ond | `to_502`, `va_officer` | `k_504_enter`, `tr_officer_3` | `k_504_enter` | – |
| 506ond | `g_riiken`, speaker in `gn_rsold1`, `ds_v_troop`, `ds_v_troop_tob`, `ds_va_troop`, `ds_vak_soldier` +5 more | `a_end_game`, `c_rumor_rsoldier` | `c_rumor_rsoldier`, `tr_end_riiken` | – |
| 512ond | the object running the script | `c_rumor_soldier` | `c_rumor_soldier` | – |
| 601dan | `npc_saedhe`, `npc_zherron` | `a_khoondad` | `a_ssen_act`, `c_ssen_qcheck` | – |
| 602dan | `npc_saedhe` | – | `a_ssen_act`, `c_ssen_qcheck` | – |
| 603dan | `npc_zherron`, the object running the script | `a_khoondad` | `a_ssen_act` | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |

#### Boolean 54

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 403dxn | `xarga`, `from_402dxn`, `g_mandalore` | `a_second_visit`, `k_403_enter`, `k_xarga_os`, `k_xarga_ud` | `c_mand_checks`, `k_403_enter`, `k_xarga_ud` | – |
| 501ond | the object running the script | – | `c_mand_checks` | – |
| 504ond | `va_officer`, `bostuco` | `tr_boom` | – | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |

#### Boolean 55

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 101per | the object running the script, `kreia` | `a_kreia_med` | `k_kreia_ud` | – |
| 102per | `hotsteam` | `tr_steamdam`, `tr_steamdexit` | `tr_steamdamhb` | – |
| 103per | area | `a_hk50_unspawn` | `a_hk50_unspawn` | – |
| 207tel | `swoopmc` | `k_207tel_enter` | – | – |
| 262tel | speaker in `ebonhawk`, `tr_atrend3` | `a_setup_ebo2`, `tr_atrend3` | `a_setup_ebo2`, `tr_atrend3` | – |
| 301nar | `lupo` | `a_lupo_con`, `k_lupo_spawn` | `a_lupo_con` | – |
| 302nar | `millowfootlkerlocked`, `millowmetalboxlocked`, `millowplstccylinlocked`, `milmidmetalbox`, `exchdooradana` | `a_chest_exch02`, `a_chest_exch03`, `a_door_exch03`, `k_contain_bash`, `k_contain_unlock` | `a_chest_exch02`, `a_chest_exch03`, `a_door_exch03`, `k_contain_bash`, `k_contain_unlock` | – |
| 303nar | area, `computerpanel` | – | `k_303nar_enter` | – |
| 351nar | `audiencedoor` | `k_pc_rescued` | `k_pc_rescued` | – |
| 402dxn | `to_401`, `tr_zakkeg_cv` | `a_to_mandalore`, `k_402_enter`, `tr_zakkeg_cv` | `k_402_enter`, `tr_zakkeg_cv` | – |
| 403dxn | `circlemandalorian`, `from_402dxn`, `zuka` | `k_403_enter`, `k_fab_dueluser`, `tr_circle` | `k_403_enter`, `k_fab_dueluser`, `tr_circle` | – |
| 410dxn | `tr_stealth`, `to_403` | `a_setoff`, `a_stealth_off`, `k_410_enter`, `tr_mine_trap`, `tr_stealth` | `a_setoff`, `k_410_enter`, `tr_mine_trap`, `tr_stealth` | – |
| 502ond | `g_anda`, `g_riiken`, `bostuco`, `ponlar`, `sec_term_quest`, `sec_terminal` | `a_matter_leader`, `c_matter_leader` | `a_matter_leader`, `c_matter_leader` | – |
| 503ond | `twilekf` | `k_dancer_ud` | `k_dancer_ud` | – |
| 504ond | the object running the script | `k_drexl_ud` | `k_drexl_ud` | – |
| 506ond | `drexl_boss`, `kavar` | `a_end_game`, `k_drexl_ud` | `k_drexl_ud` | – |
| 512ond | `g_riiken`, `ond_lead`, `tr_bh_cv` | `c_matter_leader`, `tr_dhagon_office` | `c_matter_leader`, `tr_bh_cv` | – |
| 601dan | `security_door` | `a_check_stealth` | – | – |
| 604dan | `tr_cont_cv` | `k_fab_enter` | `k_fab_enter`, `tr_cont_cv` | – |
| 702kor | `tr_sion_fight` | `a_open_frontdoor` | `tr_sion_fight` | – |
| 710kor | `kreia_invis` | `a_tomb` | `k_from_711`, `tr_secret_tomb` | – |
| 711kor | `wp_2nd_charge`, `g_repsold_capt`, `tr_1st_vision`, `tr_evil_kreia`, `npc_v_malak` | `a_2nd_act`, `a_mine_setoff`, `k_hb_check_mines`, `tr_1st_vision`, `tr_charge`, `tr_evil_kreia` | `a_mine_setoff`, `c_malak_darkside`, `tr_1st_vision`, `tr_evil_kreia` | – |
| 851nih | `tr_visas_med2`, `ravagerintro`, `tr_visas_med`, `tr_permature_det` | `851nih_enter`, `a_visas_cs1`, `tr_permature_det`, `tr_visas_med`, `tr_visas_med2` | `851nih_enter`, `tr_permature_det`, `tr_visas_med`, `tr_visas_med2` | – |
| 903mal | `tr_sion` | `tr_sion` | `tr_sion` | – |
| any module | `centercylinder`, `civilfootlker`, `cylinder1`, `cylinder2`, `locker_nihlus`, `millowfootlker` +8 more | `k_contain_bash`, `k_contain_unlock` | `k_contain_bash`, `k_contain_unlock` | – |

#### Boolean 56

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 103per | `hk50` | `a_tlkhk50` | – | – |
| 402dxn | `to_401` | `k_402_enter` | `k_402_enter` | – |
| 403dxn | `to_402` | `k_403_enter`, `temp` | `k_403_enter` | – |
| 502ond | `g_anda`, `g_riiken`, `bostuco`, `ponlar`, `sec_term_quest`, `sec_terminal` | `a_matter_leader`, `c_matter_leader` | `a_matter_leader`, `c_matter_leader` | – |
| 512ond | `g_riiken`, `ond_lead` | `c_matter_leader` | `c_matter_leader` | – |
| 601dan | `npc_saedhe` | – | `c_ssen_qcheck` | – |
| 602dan | `npc_saedhe` | – | `c_ssen_qcheck` | – |
| 710kor | `kreia_invis` | `k_from_711` | `k_from_711` | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |

#### Boolean 57

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 101per | the object running the script, `atton` | `a_atton_wlk` | `k_atton_ud` | – |
| 102per | `g_assassindrd01`, `droidopendoor` | `k_def_grenspn_dr`, `k_def_spawn_skir` | `k_def_grenspn_dr`, `k_def_spawn_skir` | – |
| 103per | `g_assassindrd01`, `hk50` | `a_pergren`, `a_ranwander`, `a_tlkhk50` | `a_pergren`, `a_ranwander`, `k_hk50_ud` | – |
| 105per | `g_assassindrd01`, `drdspyder` | `a_ranwander`, `k_def_grenspn_dr` | `a_ranwander`, `k_def_grenspn_dr` | – |
| 106per | the object running the script, `drdspyder` | `a_ranwander`, `k_def_spawn_pera` | `a_ranwander`, `k_def_spawn_pera` | – |
| 232tel | `drdreact` | `k_def_drdreact1` | `k_def_drdreact1` | – |
| 261tel | `hk501`, `hk502`, `hk503` | `k_def_spn_t_drdh` | `k_def_spn_t_drdh` | – |
| 302nar | `millowfootlkerlocked`, `millowmetalboxlocked`, `millowplstccylinlocked` | `k_contain_unlock` | `k_contain_unlock` | – |
| 304nar | `chemdispenser`, `chemdispenser2`, `miravoice`, `wp_elec_1`, `wp_elec_2`, `wp_elec_3` +1 more | `k_plc_it_chem` | `k_plc_it_chem` | – |
| 401dxn | `tdroid`, `tdroid2`, `tdroid3` | `k_def_repairsptr` | `k_def_repairsptr` | – |
| 402dxn | `lowskelcorpse` | `k_plc_treas_jedi` | `k_plc_treas_jedi` | – |
| 410dxn | `wardroid` | `k_droid_spawn` | `k_droid_spawn` | – |
| 411dxn | `g_assassindrd01`, `med_droid`, `g_wardroid_sith`, `tdroid` | `k_def_repairsp_t`, `k_fab_healer_si`, `k_fab_spawn01_dr` | `k_def_repairsp_t`, `k_fab_healer_si`, `k_fab_spawn01_dr` | – |
| 502ond | `g_anda`, `g_riiken`, `bostuco`, `ponlar`, `sec_term_quest`, `sec_terminal` | `a_matter_leader`, `c_matter_leader` | `a_matter_leader`, `c_matter_leader` | – |
| 504ond | `ds_mil_droid` | `k_def_dark_si_dr` | `k_def_dark_si_dr` | – |
| 506ond | the object running the script, `mil_droid_mk2`, `mil_droid_mk2_nr`, `ds_mil_droid_mk1` | `k_def_droid_si_m`, `k_dsgeneric_si_d`, `k_fab_healer_si` | `k_def_droid_si_m`, `k_dsgeneric_si_d`, `k_fab_healer_si` | – |
| 512ond | `g_riiken`, `ond_lead` | `c_matter_leader` | `c_matter_leader` | – |
| 601dan | `npc_akkere` | `k_fab_spawn01_ak` | `k_fab_spawn01_ak` | – |
| 602dan | `npc_akkere_milit` | `k_fab_spawn01_ak` | `k_fab_spawn01_ak` | – |
| 610dan | `npc_jorran` | `k_citz_sp_jorran` | `k_citz_sp_jorran` | – |
| 711kor | `711_2nd_door`, `tr_pc_god`, `npc_v_malak` | `tr_pc_god` | `c_malak_darkside`, `tr_pc_god` | – |
| 901mal | `highcorpse`, `lowcorpse` | `k_plc_it_up_l_ch`, `k_plc_it_up_l_co` | `k_plc_it_up_l_ch`, `k_plc_it_up_l_co` | – |
| any module | the object running the script, `millowplstccylin`, `lowcorpse`, `millowfootlker`, `locker_nihlus`, `millowlockerlg` +143 more | `k_contain_unlock`, `k_def_repairsptr`, `k_def_spn_t_drd`, `k_def_spn_t_per`, `k_plc_it_arm`, `k_plc_it_arm_h` +42 more | `k_contain_unlock`, `k_def_repairsptr`, `k_def_spn_t_drd`, `k_def_spn_t_per`, `k_oei_userdef`, `k_plc_it_arm` +43 more | – |

#### Boolean 58

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 101per | the object running the script, `atton` | `k_atton_de`, `k_atton_os`, `k_atton_ud` | `k_atton_ud` | – |
| 202tel | `samhan`, `dendis` | `a_stockstore_01`, `a_stockstore_03` | `a_stockstore_01`, `a_stockstore_03` | – |
| 203tel | `203_chano` | `a_stockstore` | `a_stockstore` | – |
| 208tel | the object running the script | `a_stockstore` | `a_stockstore` | – |
| 209tel | the object running the script | `a_stockstore` | `a_stockstore` | – |
| 301nar | `oondar`, `kodin`, `duros` | `a_stock_kodin`, `a_stock_oondar`, `a_stock_tienn` | `a_stock_kodin`, `a_stock_oondar`, `a_stock_tienn` | – |
| 403dxn | `kex_work`, `npc_kex`, `g_mandalore` | `a_stock_kex` | `a_stock_kex`, `c_mand_checks` | – |
| 501ond | `margar` | `a_stock_margar` | `a_stock_margar` | – |
| 502ond | `gegorran` | `a_stock_geg` | `a_stock_geg` | – |
| 512ond | `128` | `a_stock_128` | `a_stock_128` | – |
| 601dan | `npc_akkere` | `a_stock_akkere` | `a_stock_akkere` | – |
| 602dan | `npc_adum`, the object running the script | `a_stock_adum`, `a_stock_akkere` | `a_stock_adum`, `a_stock_akkere` | – |
| 603dan | the object running the script | `a_stock_akkere` | `a_stock_akkere` | – |
| 605dan | `npc_daraala` | `a_stock_daraala` | `a_stock_daraala` | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |
| any module | `atris`, `atristemp`, `atton`, `baodur`, `bastila`, `cand` +30 more | `k_oei_userdef` | `k_oei_userdef` | – |

#### Boolean 59

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 202tel | `samhan` | `a_stockstore_02` | `a_stockstore_02` | – |
| 501ond | `boma_frenzy` | `tr_hanharr` | `k_boma_ud` | – |
| 504ond | the object running the script | `k_drexl_ud` | `k_drexl_ud` | – |
| 506ond | `drexl_boss`, the object running the script | `k_drexl_ud` | `k_boma_ud`, `k_drexl_ud` | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |

#### Boolean 60

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `cont_sensor_drds`, `t3m4`, `prologue`, `sensor_droid` | `a_combat_tut`, `a_controls`, `a_give_grenade`, `k_activate_med` | `a_controls`, `k_activate_med` | – |
| 002ebo | `tr_star`, `tr_port`, `t3m4` | `a_port_in`, `a_port_out`, `a_star_in`, `a_star_out`, `k_activate_med` | `c_portstar_in`, `k_activate_med` | – |
| 101per | `g_floatingmine` | `k_fm_die_custom` | `k_fm_die_custom` | – |
| 103per | the object running the script, `g_floatingmine` | `k_fmine_die10`, `k_fmine_die20` | `k_fmine_die10`, `k_fmine_die20` | – |
| 302nar | `geriel`, object found at run time | – | `k_enter_302`, `k_geriel_ud` | – |
| 402dxn | `to_401` | `k_fab_cannok_ud` | `k_fab_cannok_ud` | – |
| 403dxn | `xarga`, `zuka` | `k_xarga_ud`, `k_zuka_ud` | – | – |
| 411dxn | object found at run time, `exit_door`, `g_darkjedi01_e3`, `ritual_follower`, `g_wardroid_sith`, `boma_train` +9 more | `k_fab_grenspn`, `k_fab_spawn01`, `k_fab_spawn01_dr`, `k_fab_spawn01_je`, `k_fab_spawn01_md`, `k_fab_spawn01_no` +2 more | `k_fab_userdef01`, `tr_eastrun`, `tr_westrun` | – |
| 501ond | `boma_frenzy` | `k_boma_ud` | `k_boma_ud` | – |
| 504ond | `to_502`, the object running the script | `k_504_enter` | `k_504_enter`, `k_drexl_ud` | – |
| 506ond | the object running the script, `drexl_boss` | `k_boma_ud` | `k_boma_ud`, `k_drexl_ud` | – |
| 711kor | `tr_charge`, `npc_v_malak` | `tr_charge` | `c_malak_darkside`, `tr_charge` | – |
| any module | `g_floatingmine` | `k_fmine_die` | `k_fmine_die` | – |

#### Boolean 61

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 002ebo | `tr_port`, `tr_star` | `a_port_in`, `a_port_out`, `a_star_in`, `a_star_out` | `c_portstar_in` | – |
| 403dxn | `xarga` | `k_xarga_ud` | – | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |

#### Boolean 62

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 403dxn | `xarga` | `k_xarga_ud` | – | – |
| 711kor | `npc_v_malak` | – | `c_malak_darkside` | – |

#### Boolean 63

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `cont_sensor_drds` | `a_give_grenade` | – | – |
| 151har | `sithassassin` | `k_sith_user` | `k_sith_user` | – |
| 152har | `sithassassin` | `k_sith_user` | `k_sith_user` | – |
| 403dxn | `sith_ass_405`, `sith_ass_406` | `k_sithcs_ud` | `k_sithcs_ud` | – |
| 701kor | `hssiss` | `k_hssiss_user` | `k_hssiss_user` | – |
| 702kor | `sith_ass` | `k_sith_user` | `k_sith_user` | – |
| 710kor | `hssiss`, `sith_ass` | `k_hssiss_user`, `k_sith_user` | `k_hssiss_user`, `k_sith_user` | – |
| 711kor | `hssiss` | `k_hssiss_user` | `k_hssiss_user` | – |

### Numbers

#### Number 8

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 101per | `g_floatingmine` | `k_fm_spawn_cust` | `k_fm_die_custom` | – |
| 102per | `g_assassindrd01` | `k_def_spawn_heal` | – | – |
| 103per | the object running the script, `g_floatingmine`, `g_assassindrd01` | `k_def_spawn_heal` | `k_fmine_die10`, `k_fmine_die20` | – |
| 105per | `g_assassindrd01` | `k_def_spawn_heal` | – | – |
| 152har | `g_assassindrd01` | `k_fab_healer_si` | – | – |
| 211tel | `racedialog` | `enemyhitfollower`, `heartbeat`, `mine`, `oncreate` | `heartbeat` | – |
| 351nar | `g_assassindrd01`, `g0t0droid` | `k_def_spawn_heal`, `k_fab_healer_si` | – | – |
| 371nar | `racedialog` | `enemyhitfollower`, `heartbeat`, `hitvehicle`, `mine`, `oncreate` | `heartbeat` | – |
| 411dxn | `g_assassindrd01`, `med_droid` | `k_def_spawn_heal`, `k_fab_healer_si` | – | – |
| 506ond | the object running the script | `k_fab_healer_si` | – | – |
| 510ond | `racedialog` | `enemyhitfollower`, `heartbeat`, `mine`, `oncreate` | `heartbeat` | – |
| any module | `g_floatingmine`, object found at run time, `atris`, `atristemp`, `atton`, `baodur` +32 more | `a_restorefacing`, `k_fmine_spawn` | `a_restorefacing`, `k_fmine_die`, `k_oei_userdef` | – |

#### Number 9

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 101per | `g_floatingmine` | `k_fm_spawn_cust` | `k_fm_cust_hbeat` | – |
| 102per | `g_assassindrd01` | `k_def_spawn_heal` | – | – |
| 103per | `g_assassindrd01` | `k_def_spawn_heal` | – | – |
| 105per | `g_assassindrd01` | `k_def_spawn_heal` | – | – |
| 152har | `g_assassindrd01` | `k_fab_healer_si` | – | – |
| 351nar | `g_assassindrd01`, `g0t0droid` | `k_def_spawn_heal`, `k_fab_healer_si` | – | – |
| 411dxn | `g_assassindrd01`, `med_droid` | `k_def_spawn_heal`, `k_fab_healer_si` | – | – |
| 506ond | the object running the script | `k_fab_healer_si` | – | – |
| any module | `g_floatingmine`, `atris`, `atristemp`, `atton`, `baodur`, `bastila` +32 more | `k_fmine_spawn` | `a_restorefacing`, `k_fmine_hbeat`, `k_oei_userdef` | – |

#### Number 12

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 207tel | `swoopmc` | `a_localn_set` | `c_localn_eq` | `207swpmc` |
| 211tel | `racedialog` | `heartbeat`, `oncreate` | `onjump` | – |
| 302nar | `kahranna` | `a_localn_inc` | `a_localn_inc`, `c_localn_gt` | `kahranna` |
| 303nar | `invisokreia`, `zezkaiel` | `a_localn_set`, `k_zez_ud` | – | `zezkaiel` |
| 371nar | `racedialog` | `heartbeat`, `oncreate` | `onjump` | – |
| 501ond | `news_report`, `reporter` | `a_localn_inc`, `a_localn_set` | `a_localn_inc`, `c_localn_eq` | `reporter` |
| 502ond | `news_report`, `reporter`, `al_twilek`, `g_riiken` | `a_alibi_gen`, `a_localn_inc`, `a_localn_set` | `a_alibi_gen`, `a_localn_inc`, `c_alibi_gen`, `c_localn_eq`, `c_localn_gt` | `al_poli`, `mp_riike`, `reporter` |
| 503ond | `qimtiq`, `npc_nikko` | `a_localn_inc` | `a_localn_inc`, `c_localn_eq`, `c_localn_gt`, `k_503_enter` | `nikko`, `qimtiq` |
| 506ond | `invisokreia`, `kavar` | `a_localn_set`, `k_fab_kavar_ud` | – | `kavar` |
| 510ond | `racedialog` | `heartbeat`, `oncreate` | `onjump` | – |
| 512ond | the object running the script | `a_alibi_gen` | `a_alibi_gen`, `c_alibi_gen` | – |
| 602dan | `invisokreia`, `npc_vrook` | `a_localn_set`, `k_fab_vrook_ud` | – | `vrook` |
| 650dan | `council`, `dancourt`, `deadjedi`, `kreia` | `a_localn_set`, `a_setkreiapos` | `c_localn_eq` | `650kreia` |
| any module | speaker in `lrn_form`, `invisokreia` | – | `a_master_anim`, `a_master_half`, `a_master_kill`, `a_master_setup`, `c_localn_eq`, `c_localn_gt` +1 more | `lrn_form` |

#### Number 13

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 503ond | `npc_nikko`, `qimtiq` | `a_localn_inc` | `a_localn_inc`, `c_localn_eq` | `nikko`, `qimtiq` |
| 601dan | `npc_pato` | `k_pato_donepzk` | `c_pato_betamnt`, `c_pato_winlose`, `k_pato_donepzk` | `pato` |
| 903mal | `darthsion` | `a_localn_set` | `c_localn_eq`, `k_sion_ud` | `903sion` |
| 905mal | `darthsion` | `a_localn_set` | `c_localn_eq`, `k_sion_ud` | `903sion` |
| 906mal | `darthsion` | `a_localn_set` | `c_localn_eq`, `k_sion_ud` | `903sion` |
| any module | `invisokreia` | `a_master_setup` | `a_master_kill`, `a_master_setup` | – |

#### Number 14

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 601dan | `npc_pato` | `a_local_nset`, `a_pato_pazaak`, `c_pato_winlose` | `a_pato_pazaak`, `c_pato_betamnt`, `k_pato_donepzk` | `pato` |
| any module | `invisokreia` | `a_master_setup` | `a_master_kill`, `a_master_setup` | – |

#### Number 15

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 262tel | `dojo`, `sisterdojo`, object found at run time, `tr_dojo_out`, area | – | `k_262_ud`, `k_dojo_ud`, `tr_dojo_out` | – |
| 301nar | `twindeadatton` | `k_twinsun_death` | `k_twinsun_death` | – |
| 303nar | `invisokreia` | `k_zez_ud` | – | – |
| 304nar | `weeqthug` | `a_random_answer` | `a_random_answer`, `c_localn_eq` | `weequay3` |
| 503ond | `g_blkvulkgang01` | `a_localn_inc`, `a_localn_set` | `a_localn_inc`, `c_localn_eq` | `pat_bith`, `pat_nik`, `pat_rod`, `pat_sul`, `pat_twif` +1 more |
| 504ond | the object running the script | `k_drexl_ud` | `k_drexl_ud` | – |
| 506ond | `drexl_boss`, `invisokreia` | `k_drexl_oa`, `k_drexl_ud`, `k_fab_kavar_ud` | `k_drexl_oa`, `k_drexl_ud` | – |
| 601dan | `npc_pato` | `a_pato_pazaak` | `a_pato_pazaak` | – |
| 602dan | `invisokreia` | `k_fab_vrook_ud` | – | – |
| 711kor | `wp_2nd_charge` | `a_mine_setoff` | `a_mine_setoff` | – |
| any module | `mand`, speaker in `lrn_form` | `a_localn_set` | `c_localn_eq` | `lrn_form`, `mandalore` |

#### Number 16

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 303nar | `zezkaiel`, `invisokreia` | `a_fire_learn` | `c_localn_eq` | `zezkaiel` |
| 304nar | `weeqthug` | `a_random_answer` | `a_random_answer`, `c_localn_eq` | `weequay3` |
| 504ond | the object running the script | `k_drexl_ud` | `k_drexl_ud` | – |
| 506ond | `drexl_boss`, `invisokreia` | `a_fire_learn`, `k_drexl_ud` | `k_drexl_ud` | `kavar` |
| 602dan | `invisokreia` | `a_fire_learn` | – | `vrook` |
| any module | speaker in `lrn_form`, `invisokreia` | – | `a_master_setup`, `c_localn_eq` | `lrn_form` |

#### Number 17

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 304nar | `weeqthug` | `a_random_answer` | `a_random_answer` | `weequay3` |
| any module | `baodur` | `a_localn_set` | `c_localn_eq` | `baodur` |

#### Number 18

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 304nar | `weeqthug` | `a_random_answer` | `a_random_answer` | `weequay3` |
| 504ond | the object running the script | `k_drexl_ud` | `k_drexl_ud` | – |
| 506ond | `drexl_boss` | `k_drexl_ud` | `k_drexl_ud` | – |
| 701kor | speaker in `kreia_kr`, `kreia_invis` | `a_localn_set` | `c_localn_eq`, `tr_hist_excav`, `tr_hist_hord`, `tr_hist_pall`, `tr_hist_ragnos`, `tr_hist_sadow` | `kreia_kr` |

#### Number 19

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 701kor | speaker in `kreia_kr` | `a_localn_inc` | `a_localn_inc`, `c_localn_gt` | `kreia_kr` |

#### Number 20

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `signspeaker`, speaker in `extra`, `cont_sensor_drds` | `a_localn_set`, `k_fab_sensor_ud`, `tr_sign_enter` | `c_localn_eq`, `k_fab_sensor_ud` | `combat`, `extra` |
| 002ebo | `signspeaker`, speaker in `sign`, `tr_star`, `tr_port` | `tr_sign_enter`, `tr_sign_other` | `a_print_trig`, `c_localn_eq` | `sign` |
| 502ond | `wp_ponlar` | `k_crowd_roy_ud`, `k_crowd_ud` | `k_crowd_roy_ud`, `k_crowd_ud` | – |
| 610dan | the object running the script, object found at run time | `a_countdown` | `a_countdown` | – |
| 701kor | `kreia_invis`, speaker in `kreia_kr`, `tr_acad_banter` | `a_localn_inc`, `tr_acad_banter`, `tr_hist_tombs`, `tr_intro` | `a_localn_inc`, `c_localn_eq`, `tr_acad_banter`, `tr_hist_tombs`, `tr_intro` | `kreia_kr` |
| 702kor | `computer_train`, `computer_quiz` | `a_localn_inc`, `a_localn_set`, `k_fab_tukata` | `a_localn_inc`, `c_localn_eq`, `k_fab_tukata` | `termquiz`, `termtrn` |
| 711kor | `kreia_invis` | `tr_kreia_tm` | `tr_kreia_tm` | – |

#### Number 21

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 701kor | speaker in `kreia_kr`, `kreia_invis` | `a_localn_inc`, `tr_hist_ragnos` | `a_localn_inc`, `c_localn_eq`, `tr_hist_ragnos` | `kreia_kr` |

#### Number 22

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 701kor | speaker in `kreia_kr`, `kreia_invis` | `a_localn_inc`, `tr_hist_pall` | `a_localn_inc`, `c_localn_eq`, `tr_hist_pall` | `kreia_kr` |

#### Number 23

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 701kor | speaker in `kreia_kr`, `kreia_invis` | `a_localn_inc`, `tr_hist_sadow` | `a_localn_inc`, `c_localn_eq`, `tr_hist_sadow` | `kreia_kr` |

#### Number 24

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 701kor | speaker in `kreia_kr`, `kreia_invis` | `a_localn_inc`, `tr_hist_hord` | `a_localn_inc`, `c_localn_eq`, `tr_hist_hord` | `kreia_kr` |

#### Number 25

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 403dxn | area | `a_sith_att`, `k_403_user`, `tr_sith_att` | `k_403_user` | – |
| 701kor | speaker in `kreia_kr`, `kreia_invis` | `a_localn_inc`, `tr_hist_excav` | `a_localn_inc`, `c_localn_eq`, `tr_hist_excav` | `kreia_kr` |

#### Number 26

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 701kor | speaker in `kreia_kr`, `kreia_invis` | `a_localn_inc`, `corpse_warn` | `a_localn_inc`, `c_localn_eq`, `corpse_warn` | `kreia_kr` |

#### Number 27

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 610dan | `protdroid1` | `a_localn_set` | `k_prot_dialogue` | `prot_drd` |

#### Number 30

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 001ebo | `cont_sensor_drds` | `a_localn_inc`, `a_localn_set` | `a_localn_inc`, `c_localn_eq`, `c_localn_lt` | `combat` |
| 303nar | `champ` | `a_localn_inc` | `a_localn_inc`, `c_localn_eq`, `c_localn_lt` | `champ` |
| 306nar | `champ`, `drdplay`, `dahnis`, `geredi` | `a_localn_inc`, `a_localn_set` | `a_localn_inc`, `c_localn_eq`, `c_localn_lt` | `champ`, `dahnis`, `drdplay`, `geredi` |
| 403dxn | `tr_mand_room`, `g_mandalore` | `a_localn_inc`, `a_localn_set` | `a_localn_inc`, `c_localn_eq` | `mandalor` |
| any module | `guard`, `202_tsf1`, `203_tsf1`, `202_tsf2`, `guard_standing` | `a_localn_set` | `c_localn_eq` | `200tsff`, `200tsfm` |

#### Number 31

| Module | On | Set by | Read by | Dialogues |
|---|---|---|---|---|
| 202tel | `samhan`, `dendis` | `a_localn_set` | `a_m_202_001`, `a_m_202_002`, `a_m_202_003` | `samhan` |
