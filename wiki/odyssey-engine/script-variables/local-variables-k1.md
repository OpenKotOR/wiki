# Local booleans and numbers in Knights of the Old Republic (K1)

This is the table the save files call `SWVarTable`. Scripts reach it with four commands:

| Command | Number |
|---|---:|
| `GetLocalBoolean(object, slot)` | 679 |
| `SetLocalBoolean(object, slot, value)` | 680 |
| `GetLocalNumber(object, slot)` | 681 |
| `SetLocalNumber(object, slot, value)` | 682 |

The table is separate from global variables and from the named `VarTable`. The TSL version is in [local-variables-k2.md](local-variables-k2.md); the slot layouts are not the same.

## Short version

| | Slots that exist | Never used in the shipped game | Safest to claim |
|---|---|---|---|
| Booleans | 0–95 (96) | 24, 31–33, 49–58, 73–95 | **73–95** |
| Numbers | 0–7 (8) | 6 | **6** (the only one) |

- Every object has its own table, and so do the area and the module. Slot 5 on a door has nothing to do with slot 5 on a creature.
- A number slot holds one byte. A script can store **-128 to 127** and reads back **0 to 255**.
- All slots start at 0. No shipped template, area or module file fills any of them in.

## Rules

### Slot range

| | Range | Stored as |
|---|---|---|
| Booleans | 0–95 | 3 32-bit words |
| Numbers | 0–7 | 8 bytes |

Reading a slot outside the range gives 0. Writing one does nothing. Neither reports an error.

The comments in the game's own `nwscript.nss` are wrong. They say booleans run 0–63 and that only number 0 exists.

### Values

- **`SetLocalNumber` ignores any value outside -128 to 127.** It does not clamp or wrap: the old value stays.
- **`GetLocalNumber` never returns a negative.** Store -1 and you read 255; store -128 and you read 128. Values 128–255 can only be reached this way.
- For a plain counter, treat the usable range as **0 to 127**.
- `GetLocalBoolean` returns zero or non-zero, and non-zero is not always 1. Test `if (GetLocalBoolean(...))` or `!= FALSE`, not `== TRUE`.

### Which objects keep them

Creatures, doors, placeables, triggers, encounters, waypoints, stores, items, area effects, the area and the module all save the table and load it back. Sound objects write it to the save, but it does not appear to be loaded back, so don't rely on slots on a sound. No shipped script uses them there.

In the save, `SWVarTable` holds two lists: `BitArray` (one 32-bit `Variable` per 32 booleans) and `ByteArray` (one byte `Variable` per number). A shorter list is accepted; entries past the limit are ignored.

## What the game itself uses

Almost nothing. The only known built-in use is a debug readout that shows boolean 62 (AI off) on creatures. Every other meaning below comes from scripts.

## Booleans

A general story flag's meaning belongs to the object it sits on; the appendix lists where each one is used. "Set" and "Read" count the different shipped scripts that do so. The shared AI is built into many scripts, so AI slots show high counts.

| Slot | Name | What it means | Set | Read |
|---:|---|---|---:|---:|
| 0 | SW_PLOT_BOOLEAN_01 | General story flag. Most used on: `man26_swpreg`, area, `kas22_xxpazaa_01`, `tat17_0xpazaa_01`. | 378 | 360 |
| 1 | SW_PLOT_BOOLEAN_02 | General story flag. Most used on: `kas22_xxpazaa_01`, `tat17_0xpazaa_01`, `sta_plc_captive1`, `sta_plc_captive2`. | 106 | 121 |
| 2 | SW_PLOT_BOOLEAN_03 | General story flag. Most used on: area kas_m24aa, area tat_m17ae, area, `kas22_janos_01`. | 58 | 70 |
| 3 | SW_PLOT_BOOLEAN_04 | General story flag. Most used on: area tat_m18aa, area tat_m18ac, area kas_m24aa, `man26_queedle`. | 40 | 47 |
| 4 | SW_PLOT_BOOLEAN_05 | General story flag. Most used on: `tat17_07furko_01`, area tat_m18aa, area tat_m18ac, area kas_m23ad. | 40 | 42 |
| 5 | SW_PLOT_BOOLEAN_06 | General story flag. Most used on: area tat_m18aa, area kas_m24aa, area kas_m22aa, area tat_m18ac. | 32 | 42 |
| 6 | SW_PLOT_BOOLEAN_07 | General story flag. Most used on: area tat_m18aa, `tat17_08yuka_01`, `tat18_10tanis_01`, area kas_m22aa. | 18 | 29 |
| 7 | SW_PLOT_BOOLEAN_08 | General story flag. Most used on: area tat_m18aa, `kor35_yuthura`, `pebn_swoopdrd`, `man26d_pada`. | 13 | 19 |
| 8 | SW_PLOT_BOOLEAN_09 | General story flag. Most used on: area tat_m18aa, area, `pebn_swoopdrd`, `unk41_rakfan`. | 12 | 17 |
| 9 | SW_PLOT_BOOLEAN_10 | General story flag. Most used on: `bulliedmer021`, `sarna021`, `templecomp1`, `templecomp3`. | 131 | 94 |
| 10 | SW_PLOT_HAS_TALKED_TO | "Has already spoken" or "this trigger has already fired". | 248 | 268 |
| 11 | SW_PLOT_COMPUTER_OPEN_DOORS | Computer option used: open doors. Normally on the module. | 10 | 1 |
| 12 | SW_PLOT_COMPUTER_USE_GAS | Computer option used: release gas. Normally on the module. | 2 | 3 |
| 13 | SW_PLOT_COMPUTER_DEACTIVATE_TURRETS | Computer option used: turrets off. Normally on the module. | 8 | 1 |
| 14 | SW_PLOT_COMPUTER_DEACTIVATE_DROIDS | Computer option used: droids off. Normally on the module. | 7 | 2 |
| 15 | SW_PLOT_COMPUTER_MODIFY_DROID | Computer option used: droid modified. Normally on the module. | 5 | 2 |
| 16 | SW_PLOT_REPAIR_WEAPONS | Droid repair option done: weapons. | 2 | 3 |
| 17 | SW_PLOT_REPAIR_TARGETING_COMPUTER | Droid repair option done: targeting computer. | 3 | 3 |
| 18 | SW_PLOT_REPAIR_SHIELDS | Droid repair option done: shields. | 3 | 3 |
| 19 | SW_PLOT_REPAIR_ACTIVATE_PATROL_ROUTE | Droid repair option done: patrol started. | 4 | 5 |
| 20 | SW_FLAG_EVENT_ON_PERCEPTION | When on, the default AI script also sends user-defined event 1002 to the creature. | 12 | 1 |
| 21 | SW_FLAG_EVENT_ON_ATTACKED | When on, the default AI script also sends user-defined event 1005 to the creature. | 4 | 2 |
| 22 | SW_FLAG_EVENT_ON_DAMAGED | When on, the default AI script also sends user-defined event 1006 to the creature. | 24 | 1 |
| 23 | SW_FLAG_EVENT_ON_FORCE_AFFECTED | Named, but the AI script never looks at it. **Written but never read.** Only scripts that nothing in the game refers to. | 1 | 0 |
| 24 | SW_FLAG_EVENT_ON_DISTURBED | Named, unused. | 0 | 0 |
| 25 | SW_FLAG_EVENT_ON_COMBAT_ROUND_END | When on, the default AI script also sends user-defined event 1003 to the creature. | 11 | 1 |
| 26 | SW_FLAG_EVENT_ON_DIALOGUE | When on, the default AI script also sends user-defined event 1004 to the creature. | 12 | 9 |
| 27 | SW_FLAG_EVENT_ON_DEATH | When on, the default AI script also sends user-defined event 1007 to the creature. | 128 | 5 |
| 28 | SW_FLAG_EVENT_ON_HEARTBEAT | When on, the default AI script also sends user-defined event 1001 to the creature. | 108 | 1 |
| 29 | SW_FLAG_AMBIENT_ANIMATIONS | Creature plays idle animations. | 626 | 626 |
| 30 | SW_FLAG_AMBIENT_ANIMATIONS_MOBILE | Creature wanders as well as playing idle animations. | 29 | 1 |
| 31 | SW_FLAG_FAST_BUFF | Named, unused. | 0 | 0 |
| 32 | SW_FLAG_ASC_IS_BUSY | Named, unused. | 0 | 0 |
| 33 | SW_FLAG_ASC_AGGRESSIVE_MODE | Named, unused. | 0 | 0 |
| 34 | SW_FLAG_WAYPOINT_WALK_ONCE | Walk the waypoints once, then stop. | 6 | 630 |
| 35 | SW_FLAG_WAYPOINT_WALK_CIRCULAR | At the last waypoint go back to the first. | 13 | 630 |
| 36 | SW_FLAG_WAYPOINT_WALK_PATH | Walk to the end and back. This is already the default, so nothing checks it. **Written but never read.** | 19 | 0 |
| 37 | SW_FLAG_WAYPOINT_WALK_STOP | Pause 1–3 seconds at each waypoint. In almost every script, a mistake skips the pause, so this has no effect. | 3 | 630 |
| 38 | SW_FLAG_WAYPOINT_WALK_RANDOM | Pick waypoints at random. | 30 | 630 |
| 39 | SW_FLAG_WAYPOINT_WALK_RUN | Run between waypoints. | 1 | 630 |
| 40 | SW_FLAG_AMBIENT_DAY_ONLY | Cut day-only behaviour. **Written but never read.** | 3 | 0 |
| 41 | SW_FLAG_WAYPOINT_DIRECTION | Kept by the walking code: on while heading back towards the first waypoint. | 630 | 630 |
| 42 | SW_FLAG_WAYPOINT_DEACTIVATE | Waypoint walking is off. | 630 | 630 |
| 43 | SW_FLAG_AMBIENT_NIGHT_ONLY | Cut night-only behaviour. **Written but never read.** | 3 | 0 |
| 44 | SW_FLAG_EVENT_ON_SPELL_CAST_AT | When on, the default AI script also sends user-defined event 1010 to the creature. | 1 | 1 |
| 45 | SW_FLAG_EVENT_ON_BLOCKED | When on, the default AI script also sends user-defined event 1009 to the creature. **Read but never set.** | 0 | 1 |
| 46 | SW_FLAG_WAYPOINT_WALK_STOP_LONG | Pause 7–12 seconds at each waypoint. In almost every script, a mistake skips the pause, so this has no effect. | 3 | 630 |
| 47 | SW_FLAG_WAYPOINT_WALK_STOP_RANDOM | Pause 1–12 seconds at each waypoint. In almost every script, a mistake skips the pause, so this has no effect. | 19 | 630 |
| 48 | SW_FLAG_ON_DIALOGUE_COMPUTER | Conversation opens in the computer screen style. | 1 | 2 |
| 49 | SW_FLAG_FORMATION_POSITION_0 | Named, unused. | 0 | 0 |
| 50 | SW_FLAG_FORMATION_POSITION_1 | Named, unused. | 0 | 0 |
| 51 | SW_FLAG_FORMATION_POSITION_2 | Named, unused. | 0 | 0 |
| 52 | SW_FLAG_FORMATION_POSITION_3 | Named, unused. | 0 | 0 |
| 53 | SW_FLAG_FORMATION_POSITION_4 | Named, unused. | 0 | 0 |
| 54 | SW_FLAG_FORMATION_POSITION_5 | Named, unused. | 0 | 0 |
| 55 | SW_FLAG_FORMATION_POSITION_6 | Named, unused. | 0 | 0 |
| 56 | SW_FLAG_FORMATION_POSITION_7 | Named, unused. | 0 | 0 |
| 57 | SW_FLAG_FORMATION_POSITION_8 | Named, unused. | 0 | 0 |
| 58 | SW_FLAG_FORMATION_POSITION_9 | Named, unused. | 0 | 0 |
| 59 | SW_FLAG_TARGET_FRIEND | Combat AI scratch flag: this round's action is aimed at a friend. | 201 | 201 |
| 60 | SW_FLAG_COMMONER_BEHAVIOR | Civilian: runs from combat instead of fighting. | 15 | 202 |
| 61 | SW_FLAG_SPECTATOR_STATE | Bystander: does not join combat. **Read but never set.** | 0 | 202 |
| 62 | SW_FLAG_AI_OFF | Default AI is off for this creature. | 47 | 204 |
| 63 | SW_CANDEROUS_COMBAT_REGEN | Canderous's combat healing is running. | 1 | 1 |
| 64 | SW_FLAG_BOSS_AI | Uses the boss combat routine. | 80 | 199 |
| 65 | SW_FLAG_SHIELD_USED | Has already used its energy shield. | 199 | 199 |
| 66 | SW_FLAG_EVENT_ON_DIALOGUE_END | Meant to ask for an event when a conversation ends. **Written but never read.** | 7 | 0 |
| 67 | SW_FLAG_RESISTANCES_APPLIED | Resistance effects already applied. | 202 | 199 |
| 68 | SW_FLAG_EVENT_DIALOGUE_END | When on, the default AI script also sends user-defined event 1011 to the creature. This is the slot the AI really checks when a conversation ends; 66 is a near-duplicate. **Read but never set.** | 0 | 1 |
| 69 | SW_FLAG_STATE_AGITATED | Creature has been provoked. | 1 | 1 |
| 70 | SW_FLAG_MALAK_AI_ON | Uses the final Malak fight AI. | 1 | 198 |
| 71 | SW_FLAG_DYNAMIC_COMBAT_ZONE | Creature takes part in a combat zone (see number 7). | 22 | 413 |
| 72 | SW_FLAG_EVENT_ON_DIALOGUE_INTERRUPT | Being spoken to only sends user-defined event 1004; the normal conversation start is skipped. | 11 | 1 |

Slots 73–95 do not appear in any script or include file.

### Things to know

- **0–19 have shared helpers.** `UT_GetPlotBooleanFlag` and `UT_SetPlotBooleanFlag` only accept 0–19.
- **Some of those slots give XP.** Setting one through `UT_SetPlotBooleanFlag` awards the player's level times: 10 for slots 13 and 14; 15 for 11, 16, 17 and 18; 20 for 12, 15 and 19. Setting the slot directly with `SetLocalBoolean` awards nothing.
- **0–9 can be wiped together.** `UT_ResetPlotBooleanFlags` clears them all. The shipped game does this to the swoop droid and to the three Manaan landing pads.
- **20–72 belong to the AI and walking code** on any creature that runs the default scripts.

## Numbers

| Slot | Name | What it means | Set | Read |
|---:|---|---|---:|---:|
| 0 | WALKWAYS_CURRENT_POSITION | Waypoint the creature is heading for. | 630 | 631 |
| 1 | WALKWAYS_END_POINT | Number of the last waypoint in its route. | 422 | 631 |
| 2 | WALKWAYS_SERIES_NUMBER | Which waypoint set (1–99) to walk instead of the one matching the creature's tag. | 41 | 665 |
| 3 | SW_NUMBER_COMBO_ROUTINE | Combat routine in progress (list below). | 201 | 201 |
| 4 | SW_NUMBER_COMBO_INDEX | Step within that routine; 0 means none. | 201 | 201 |
| 5 | SW_NUMBER_LAST_COMBO | Only ever copied onto itself, so it stays 0. The shared AI compares a shouting ally's combat zone with this slot where it looks like number 7 was meant. | 2 | 10 |
| 6 | SW_NUMBER_ROUND_COUNTER | Named, unused. | 0 | 0 |
| 7 | SW_NUMBER_COMBAT_ZONE | Combat zone the creature belongs to, taken from the end of the zone trigger's tag. | 414 | 9 |

### Combat routine values (number 3)

| Value | Routine | Value | Routine | Value | Routine |
|---:|---|---:|---|---:|---|
| 1 | Ranged ferocious | 11 | Buff, damage | 21 | Jedi crush |
| 2 | Ranged aggressive | 12 | Buff, debilitate, destroy | 22 | Sith brutalize |
| 3 | Ranged disciplined | 13 | Suppress, debilitate, destroy | 23 | Sith drain |
| 4 | Ranged cautious | 14 | Sith attack | 24 | Sith escape |
| 5 | Melee ferocious | 15 | Buff, attack | 25 | Jedi blitz |
| 6 | Melee aggressive | 16 | Sith confound | 26 | Sith spike |
| 7 | Melee disciplined | 17 | Jedi smite | 27 | Sith scythe |
| 8 | Melee cautious | 18 | Sith taunt | 28 | Droid utilities |
| 9 | Buff party | 19 | Sith blade | 29 | Droid utilities 2 |
| 10 | Buff, debilitate | 20 | Sith crush | 30 | None valid |

## Free slots

| Slots | Kind | How free |
|---|---|---|
| 73–95 | Boolean | Completely free: never used and never named. Use these first. |
| 49–58 | Boolean | Never used. Named for a cut formation feature. |
| 31–33 | Boolean | Never used. Named for cut buff and AI features. |
| 24 | Boolean | Never used. Named for the "disturbed" event. |
| 23 | Boolean | One script sets it, nothing reads it, and nothing refers to that script. |
| 36, 40, 43, 66 | Boolean | Set by a few scripts, never read. Usable, but expect stray values. |
| 6 | Number | Never used. The only free number in the game. |

**Numbers are the tight resource.** With one free slot, a mod that needs more on a creature should use global numbers, or build a small number out of booleans: seven slots from 73–95 hold 0–127.

Because each object has its own table, the AI slots are also free on objects that don't run the AI, such as doors, placeables, triggers, the area and the module. A new object that runs only your own scripts has the whole table free.

## How this was worked out

- **Scripts:** all 13,139 compiled scripts in the shipped game (8,666 different ones) were checked to find each local variable call, its slot and its value. 1,778 of them use local variables, and every call was reached.
- **Built-in behaviour:** the limits, value rules and built-in uses were checked against how the original PC version works.
- **Names:** from the game's own script include files.

What to be careful about:

- "Free" means free in the shipped game. Other mods may use the same slots.
- The game may have a built-in use that is not listed here.
- Three scripts (`k_ptar_drunk_ud`, `k_pkas_banthwalk`, `k_plev_fpush2_ud`) have code the scan could not follow perfectly. Their details may be slightly off.
- "Nothing refers to it" means the script's name was not found in any game file. A script whose name was found may still never run.

## Appendix: where the story slots are used

One table per slot, by module. "Any module" means the script is in the shared game files. "Object running the script" means the script's owner is not known. The large shared AI scripts are left out, and so are the pure AI and walking slots.

### Booleans

#### Boolean 0

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | the object running the script, area, `man26_swpreg`, `man28_trigb`, `end_trig_expld01`, `man26_sithac` +40 more | `k_pend_explode`, `k_pkas_freyyuser`, `k_pman_26d_area`, `k_pman_27_area`, `k_pman_28ac_init`, `k_pman_28d_cmp01` +45 more | `k_hjol_userdef01`, `k_pend_explode`, `k_pkas_freyyuser`, `k_pman_27_area`, `k_pman_28ac_init`, `k_pman_28d_triga` +42 more |
| danm13 | `dan13_trig01`, `dan13_trig03`, `dan13_belinit2`, `dan13_auto` | `k_pdan_autodr01`, `k_pdan_belaya10`, `k_pdan_trig1301`, `k_pdan_trig1303` | `k_pdan_autodr01`, `k_pdan_belaya10`, `k_pdan_trig1301`, `k_pdan_trig1303` |
| danm14aa | `dan14aa_joninit`, `dan14aa_npcint01`, the object running the script, `dan14_tombtrig`, `dan14_bay` | `k_pdan_jon01`, `k_pdan_npcint01`, `k_pdan_npcint02`, `k_pdan_tomb02`, `k_pman_bay02` | `k_pdan_jon01`, `k_pdan_npcint01`, `k_pdan_npcint02`, `k_pdan_tomb02`, `k_pman_bay02` |
| danm14ab | area, `dan_mandtrig01`, the object running the script | `k_pdan_14b_area`, `k_pdan_cut06`, `k_pdan_mdrd01` | `k_pdan_14b_area`, `k_pdan_cut06`, `k_pdan_mdrd01` |
| danm14ac | `dan14_juhan_cbt`, `dan14_murder02`, area | `k_pdan_14c_area2`, `k_pdan_14juh_02`, `k_pdan_trigmurd2` | `k_pdan_14juh_02`, `k_pdan_trigmurd2` |
| danm14ad | `dan14ad_cutscene01` | `k_pman_scene01` | `k_pman_scene01` |
| danm14ae | the object running the script, `sabercrystalred`, `sabercrystalpurple`, `sabercrystalblue`, `sabercrystalyellow`, `sabercrystalgreen` | `k_pdan_cryst01`, `k_pdan_cryst02`, `k_pdan_cryst03`, `k_pdan_cryst04`, `k_pdan_cryst05`, `k_pdan_cryst06` +12 more | `k_pdan_cryst01`, `k_pdan_cryst02`, `k_pdan_cryst03`, `k_pdan_cryst04`, `k_pdan_cryst05`, `k_pdan_cryst06` +12 more |
| danm15 | `man15_door03`, `dan15_trig05`, `dan15_trig01`, `man15_door04`, `dan15_bastinit01`, `dan15_guarda` +1 more | `k_pdan_15_init01`, `k_pdan_comp04`, `k_pdan_door02`, `k_pdan_door1505`, `k_pdan_guard_d`, `k_pdan_starmap` | `k_pdan_15_init01`, `k_pdan_comp03`, `k_pdan_door02`, `k_pdan_door1505`, `k_pdan_guard_d`, `k_pdan_starmap` |
| danm16 | `dan16_nurikinit`, the object running the script, `dan16_trig01`, `dan16_door06` | `k_pdan_16_trig01`, `k_pdan_init16`, `k_pdan_stealth`, `kpdan_init17` | `k_pdan_16_trig01`, `k_pdan_init16`, `k_pdan_stealth`, `kpdan_init17` |
| end_m01aa | the object running the script, `end_trig_expld01`, `end_trig04`, `end_trig03` | `k_pend_chest01`, `k_pend_explodrd`, `k_pend_trig03`, `k_pend_trig04` | `k_pend_chest01`, `k_pend_comp08`, `k_pend_explodrd`, `k_pend_trig03`, `k_pend_trig04` |
| end_m01ab | the object running the script, `footlker`, `end_comp01` | `k_pend_chest01`, `k_pend_comp02`, `k_pend_comp03`, `k_pend_comp04`, `k_pend_trig02`, `k_pend_trig03` +1 more | `k_pend_chest01`, `k_pend_comp08`, `k_pend_trig02`, `k_pend_trig03`, `k_pend_trig05` |
| kas_m22aa | `kas22_xxpazaa_01`, `kas22_janos_01`, area, `kas22_dasol_01`, the object running the script, speaker in `tempin0001` +2 more | `k_pkas_aliepaz_1`, `k_pkas_aliepaz_2`, `k_pkas_aliepaz_3`, `k_pkas_dasolatck`, `k_pkas_eligone`, `k_pkas_fodo03` +7 more | `k_pkas22aa_enter`, `k_pkas_aliepaz_c`, `k_pkas_aliepaz_l`, `k_pkas_aliepaz_w`, `k_pkas_customs`, `k_pkas_elidead` +6 more |
| kas_m22ab | area, `kas22_dehno_01`, `kas22_stealthtr1`, `kas22_droid1_01`, `kas22_chorraw_01`, the object running the script | `k_pkas_chormad`, `k_pkas_dehnoinfo`, `k_pkas_droidtoff`, `k_pkas_droidton`, `k_pkas_stealth`, `k_pkas_zaaldone2` | `k_pkas_askdehno`, `k_pkas_chorismad`, `k_pkas_dehnotalk`, `k_pkas_droidon`, `k_pkas_parttalk2`, `k_pkas_stealth` +1 more |
| kas_m23ab | area, `kas23_woorwil_01` | `k_pkas_confron_s`, `k_pkas_jaaraccus` | `k_pkas_confron_y`, `k_pkas_jaardidit` |
| kas_m23ac | area, `kas23_worrroz_01` | `k_pkas_jaarakdie`, `k_pkas_jaarakfre`, `k_pkas_trial`, `k_pkas_worrozre2`, `k_pkas_worrozrew` | `k_pkas_jaartrial`, `k_pkas_worrozask` |
| kas_m23ad | area, `kas23_freyyr_01` | `k_pkas22ad_enter`, `k_pkas_freymad` | `k_pkas22ad_enter`, `k_pkas_freyyrew1` |
| kas_m24aa | object found at run time, the object running the script, `kas24_emitter_01`, `kas24_droid`, `kas24_droid_01`, `kas24_pgener_01` +2 more | `k_pkas_droidnrth`, `k_pkas_joleehome`, `k_pkas_noalarm`, `k_pkas_pthreaten`, `k_pkas_shutdown`, `k_pkas_takeberry` | `k_pkas_didthreat`, `k_pkas_droidmove`, `k_pkas_emitcod_n`, `k_pkas_emitcode`, `k_pkas_emitting`, `k_pkas_gaveberry` +3 more |
| kas_m25aa | area, the object running the script, `kas25_freyyr_01` | `k_pkas_freyyrsur`, `k_pkas_healwook` | `k_pkas_freyyrfgt`, `k_pkas_grrrtrig2`, `k_pkas_hashealed`, `k_pkas_nothealed` |
| korr_m33aa | `kor33_mechanic`, `kor33_informwlk`, `kor33_freightwlk`, `bith`, `k33b_trg_initmrd`, `k33b_trg_initthg` +9 more | `k33_las_initconv`, `k33_sha_initconv`, `k33_thug_spawn`, `k33b_murder_init`, `k33b_murder_spwn`, `k33b_thug_init` +7 more | `k33_las_initconv`, `k33_sha_initconv`, `k33_thug_spawn`, `k33b_murder_init`, `k33b_murder_spwn`, `k33b_thug_init` +5 more |
| korr_m33ab | `k33b_trg_initbel`, area, `k33b_trg_belaya`, `kor33_mekfight1` | `k33_mek_setfail`, `k33b_openacademy`, `k_pkor_init_bela`, `k_pkor_trgspnbly` | `k33_mek_fghtfail`, `k33b_openacademy`, `k_pkor_init_bela`, `k_pkor_trgspnbly` |
| korr_m34aa | the object running the script, `k34_trg_shywest1`, `k34_trg_shywyrm3`, `k34_trg_shywest2`, `k34_trg_shywyrm4`, `k34_enc_shyracnw` +17 more | `k_pkor_areaenter`, `k_pkor_eastactiv`, `k_pkor_init_thal`, `k_pkor_shyneact`, `k_pkor_shynwact`, `k_pkor_shyseact` +19 more | `k_pkor_areaenter`, `k_pkor_eastactiv`, `k_pkor_init_thal`, `k_pkor_shyneact`, `k_pkor_shynwact`, `k_pkor_shyseact` +19 more |
| korr_m35aa | `kor35_utharwynn`, `kor35_sithsitf`, `kor35_sithsitm`, `k35_init_grdhost`, `kor35_shaardan`, `kor35_kelalgwinn` +32 more | `k35_init_duel`, `k35_init_torture`, `k35_init_yuthura`, `k35_trg_shaakill`, `k35_trg_shaaswrd`, `k35_ud_uthar` +17 more | `k35_init_duel`, `k35_init_torture`, `k35_init_yuthura`, `k35_trg_shaakill`, `k35_trg_shaaswrd`, `k35_ud_uthar` +14 more |
| korr_m36aa | `kor36_sithstudm`, `kor36_sithstudf`, `kor36_dakvesser`, `kor36_sitharchef`, `kor36_sitharcheo`, `kor36_lashowe` +9 more | `k36_ass_leave`, `k36_init_tukata`, `k36_pkor_enter`, `k36_ud_lashowe`, `k_pkor_endacadem`, `k_pkor_init_end` +8 more | `k36_init_tukata`, `k36_pkor_enter`, `k36_ud_lashowe`, `k_pkor_endacadem`, `k_pkor_init_end`, `k_pkor_init_lash` +7 more |
| korr_m37aa | `k37_trg_ajunta`, `k37_inv_statue`, `k37_trg_droidact`, `kor37_droidlever`, `k37_trg_shaardan`, `k37_trg_dest_tuk` +4 more | `k37_init_shaardn`, `k37_opensarc`, `k37_plc_strtconv`, `k37_sta_takefak1`, `k37_sta_takefak2`, `k37_sta_taketrue` +7 more | `k37_frd_rightswo`, `k37_frd_wrongswd`, `k37_init_shaardn`, `k37_opensarc`, `k37_plc_strtconv`, `k37_ud_freedon` +6 more |
| korr_m38aa | `k38a_door_locked`, `k38a_init_assdrd`, `k38a_init_wardrd` | `k38a_init_assdrd`, `k38a_init_wardrd`, `k_pkor_open_door` | `k38a_init_assdrd`, `k38a_init_wardrd`, `k_pkor_open_door` |
| korr_m38ab | `k38b_init_jorak`, `k38b_init_jorak1`, `k38b_trg_shywyrm`, `k38b_trg_dire1`, `k38b_trg_dire2` | `k38b_init_jorak`, `k38b_init_jorak1`, `k_pkor_diretuka1`, `k_pkor_diretuka2`, `k_pkor_shyrawyrm` | `k38b_init_jorak`, `k38b_init_jorak1`, `k_pkor_diretuka1`, `k_pkor_diretuka2`, `k_pkor_shyrawyrm` |
| korr_m39aa | `k39_init_endmod`, `k_kor_utharcut`, `k39_trg_sithinit`, `k39_trg_trap`, `k39_trg_terentat`, `k_kor_uthar_move` +1 more | `k39_init_uthar`, `k39_mod_enter`, `k39_trg_trap`, `k_pkor_grentrap`, `k_pkor_trg_teren`, `k_pkor_utharcut` +1 more | `k39_init_uthar`, `k39_mod_enter`, `k39_trg_trap`, `k_pkor_grentrap`, `k_pkor_trg_teren`, `k_pkor_utharcut` +1 more |
| lev_m40aa | `plev_consm0`, `plev_consm1` | `k_plev_consmall` | `k_plev_consmall` |
| lev_m40ab | `plev_consm0`, `plev_consm1`, `plev_contsm2` | `k_plev_consmall` | `k_plev_consmall` |
| lev_m40ac | `lev40_airlockcntl`, `darthmalak400`, `lev40_forcepush2`, `plev_consm0`, `plev_consm1`, `plev_contsm2` +1 more | `k_plev_airlockcl`, `k_plev_airlocks2`, `k_plev_consmall`, `k_plev_malak_ud` | `k_plev_airlockc1`, `k_plev_consmall`, `k_plev_fpush2_ud`, `k_plev_malak_ud` |
| lev_m40ad | `saulkarath402` | `k_plev_saulcs_ud` | `k_plev_saulcs_ud` |
| manm26aa | the object running the script, `man26ab_jail` | `k_pman_drinkv`, `k_pman_jail02` | `k_pman_drinkv` |
| manm26ab | `man26ab_sithinit`, `man26_swpreg` | `k_pman_26b_area`, `k_pman_26b_init1` | `k_pman_26b_init1` |
| manm26ac | `man26aa_myst01_trig` | `k_pman_myst01` | `k_pman_myst01` |
| manm26ad | `man26ad_trig01` | `k_pman_26d_trig1` | `k_pman_26d_trig1` |
| manm26ae | `man26_repsolshp`, `man26aa_myst01_trig`, `man26ac_door04` | `k_pman_area_26e`, `k_pman_door88`, `k_pman_myst01`, `k_pman_shop01` | `k_pman_door88`, `k_pman_myst01`, `k_pman_shop01` |
| manm28ab | `man28ad_cutscene01`, `test001`, `to28aw` | `k_pman_cutscene1`, `test001` | `k_pman_cutscene1`, `test001` |
| manm28ac | `man28ac_init` | `k_pman_28c_init` | `k_pman_28c_init` |
| sta_m45aa | `sta_trg_hostcut3`, `sta_trgcutscene3`, `sta_trgcutscene2`, `sta_trg_lockwest`, `sta_trg_lockeast`, `sta_trg_hostcut2` +7 more | `k_psta_cutscene1`, `k_psta_cutscene2`, `k_psta_cutscene3`, `k_psta_hostscn2`, `k_psta_hostscn3`, `k_psta_init_bast` +7 more | `k_psta_cutscene1`, `k_psta_cutscene2`, `k_psta_cutscene3`, `k_psta_hostscn2`, `k_psta_hostscn3`, `k_psta_init_bast` +7 more |
| sta_m45ab | `sta_trg_cutscne2`, `sta_trg_cutscne1`, `sta_trg_lockwest`, `sta_trg_lockeast` | `k_psta_cutscene1`, `k_psta_cutscene2`, `k_psta_lockeast`, `k_psta_lockwest` | `k_psta_cutscene1`, `k_psta_cutscene2`, `k_psta_lockeast`, `k_psta_lockwest` |
| sta_m45ac | `k45_plc_assdroid`, `k45_plc_mk2droid`, `k45_plc_mk4droid`, `k45_plc_prbdroid`, `k45_plc_excharge`, `k45_plc_wardroid` +8 more | `k_psta_cutscene1`, `k_psta_genassdrd`, `k_psta_gendeath`, `k_psta_genmk2drd`, `k_psta_genmk4drd`, `k_psta_genoff` +8 more | `k_psta_cutscene1`, `k_psta_genactive`, `k_psta_genassdrd`, `k_psta_genmk2drd`, `k_psta_genmk4drd`, `k_psta_genprbdrd` +7 more |
| sta_m45ad | `k45_init_malak` | `k_psta_init_mala` | `k_psta_init_mala` |
| tar_m02aa | the object running the script, `tar02_partytoggle`, `tar02_maintdrd` | `k_ptar_conttr0`, `k_ptar_maindr_ud`, `k_ptar_outcasttr`, `k_ptar_partyset1`, `k_ptar_partyset2`, `k_ptar_partytogg` +1 more | `k_ptar_conttr0`, `k_ptar_maindr_ud`, `k_ptar_outcasttr`, `k_ptar_partytogg`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp` +4 more |
| tar_m02ab | the object running the script, `gortoncolu021`, `tar02_lowdoor`, `drunk021`, `drunk022`, `drunk023` +5 more | `k_ptar_autoclose`, `k_ptar_bulmer_ud`, `k_ptar_drunk_ud`, `k_ptar_drunks2`, `k_ptar_gorton_ud`, `k_ptar_incdrd_hb` +3 more | `k_ptar_autoclose`, `k_ptar_bulmer_ud`, `k_ptar_drunk_ud`, `k_ptar_drunks2`, `k_ptar_gorton_ud`, `k_ptar_incdrd_hb` +8 more |
| tar_m02ac | the object running the script, `tar02_cantdoor`, `bulliedmer021` | `k_ptar_autoclose`, `k_ptar_bulmer_ud`, `k_ptar_tstfl1_sp` | `k_ptar_autoclose`, `k_ptar_bulmer_ud`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp` +2 more |
| tar_m02ad | the object running the script, `tar02_alienprisoner`, object found at run time, `tar02_maintdrd`, `tar02_sartlk`, `tar02_yuntlk` +2 more | `k_ptar_alien_ud`, `k_ptar_conttr0`, `k_ptar_crtpty_en`, `k_ptar_dosearch`, `k_ptar_maindr_ud`, `k_ptar_partyover` +2 more | `k_ptar_alien_ud`, `k_ptar_conttr0`, `k_ptar_maindr_ud`, `k_ptar_playmusic`, `k_ptar_sartlk_en`, `k_ptar_tstfl1_sp` +6 more |
| tar_m02ae | `twitch021`, `marl021`, the object running the script, `ice021`, `bendakstar021`, `gerlontwof021` +6 more | `k_ptar_bith_ud`, `k_ptar_chrdlg_en`, `k_ptar_dancer_ud`, `k_ptar_dueler_ud`, `k_ptar_duelfight`, `k_ptar_dueply_en` +1 more | `k_ptar_bith_ud`, `k_ptar_chrdlg_en`, `k_ptar_dancer_ud`, `k_ptar_dueler_ud`, `k_ptar_dueply_en`, `k_ptar_tstfl1_sp` +5 more |
| tar_m03aa | `tar03_bekdoor`, `tar03_javydoor`, `canderous032`, `tar03_vulkcut0`, `blackvulka034`, `blackvulka035` | `k_ptar_autoclose`, `k_ptar_davagt_ud`, `k_ptar_vulcan_ud`, `k_ptar_vulkld_ud` | `k_ptar_autoclose`, `k_ptar_davagt_ud`, `k_ptar_vulcan_ud`, `k_ptar_vulkld_ud` |
| tar_m03ab | `tar03_calotalker`, `calo032`, `ptar_contbox0`, `ptar_contcyl0`, `ptar_contbox1` | `k_ptar_calo_ud`, `k_ptar_conttr0`, `k_ptar_conttr1`, `k_ptar_talker_ud` | `k_ptar_calo_ud`, `k_ptar_conttr0`, `k_ptar_conttr1`, `k_ptar_talker_ud` |
| tar_m03ad | the object running the script | `k_ptar_conttr0`, `k_ptar_conttr1` | `k_ptar_conttr0`, `k_ptar_conttr1` |
| tar_m03ae | `musicroomt021`, `bithmusic`, the object running the script | `k_ptar_bith_ud`, `k_ptar_calo_ce`, `k_ptar_dancer_ud` | `k_ptar_bith_ud`, `k_ptar_calo_ce`, `k_ptar_dancer_ud` |
| tar_m04aa | the object running the script, `tar04_maingate`, `tar04_respawn`, `tar04_tpparty`, `tar04_miscrt`, `canderous043` +3 more | `k_ptar04_cand_ud`, `k_ptar_candpy_ud`, `k_ptar_closegate`, `k_ptar_conttr0`, `k_ptar_conttr1`, `k_ptar_conttr2` +7 more | `k_ptar04_cand_ud`, `k_ptar_candpy_ud`, `k_ptar_conttr0`, `k_ptar_conttr1`, `k_ptar_conttr2`, `k_ptar_gate_op` +4 more |
| tar_m05aa | `ptar_contbox0`, `ptar_contcyl0`, the object running the script | `k_ptar_conttr0`, `k_ptar_conttr2` | `k_ptar_conttr0`, `k_ptar_conttr2` |
| tar_m05ab | the object running the script, `tar05_corpsepile` | `k_ptar_conttr2`, `k_ptar_pile_hb` | `k_ptar_conttr2` |
| tar_m08aa | the object running the script, `ptar_contbox1`, `davik081`, `davik082` | `k_ptar_conttr0`, `k_ptar_conttr1`, `k_ptar_davik01`, `k_ptar_killdavik` | `k_ptar_conttr0`, `k_ptar_conttr1`, `k_ptar_davtour2` |
| tar_m09aa | `tar09_wardrd` | `k_ptar_sendrd_ud` | `k_ptar_sendrd_ud` |
| tar_m10aa | `tar10_vulkcoward2`, `tar10_waitress`, `ptar_contbox0`, `ptar_contcyl0`, `ptar_contbox1`, the object running the script +3 more | `k_ptar10_wait_ud`, `k_ptar_conttr0`, `k_ptar_conttr1`, `k_ptar_spwnkand2`, `k_ptar_vulcow_ud`, `k_ptar_waitre_ud` | `k_ptar10_wait_ud`, `k_ptar_conttr0`, `k_ptar_conttr1`, `k_ptar_kandoncs0`, `k_ptar_vulcow_ud`, `k_ptar_waitre_ud` |
| tar_m10ab | `ptar_contbox0`, `ptar_contcyl0`, `ptar_contbox1` | `k_ptar_conttr0`, `k_ptar_conttr1` | `k_ptar_conttr0`, `k_ptar_conttr1` |
| tar_m10ac | `ptar_contbox0`, `ptar_contcyl0`, the object running the script | `k_ptar_conttr0`, `k_ptar_conttr1` | `k_ptar_conttr0`, `k_ptar_conttr1` |
| tar_m11aa | the object running the script | `k_ptar_conttr0`, `k_ptar_conttr1` | `k_ptar_conttr0`, `k_ptar_conttr1` |
| tar_m11ab | the object running the script | `k_ptar_conttr1` | `k_ptar_conttr1` |
| tat_m17aa | `tat17_05mecha_01`, `tat17_11guard_01`, area, `tat17_11iziz_01` | `k_ptat_askedsm_s`, `k_ptat_gatemad_s`, `k_ptat_mech_set`, `k_ptat_mechmad_s` | `k_ptat_gatemad_c`, `k_ptat_mechmad_c`, `k_ptat_shariask` |
| tat_m17ab | area, `tat17_twohead`, `tat17_01cust_01`, the object running the script | `k_ptat17ab_enter`, `k_ptat_docknopay`, `k_ptat_twoswoop` | `k_ptat17ab_enter`, `k_ptat_customs`, `k_ptat_grifftlkm`, `k_ptat_twoswoop` |
| tat_m17ac | `tat17_08yuka_01`, `tat17_08hk47_01` | `k_ptat_toldofhk` | `k_ptat_nohkinfo`, `k_ptat_told_y` |
| tat_m17ad | `tat17_0xpazaa_01`, `tat17_03gurke_01`, area, `tat17_03dorak_01`, `tat17_03komad_01` | `k_ptat17ad_enter`, `k_ptat_fazzpaz_1`, `k_ptat_fazzpaz_2`, `k_ptat_fazzpaz_3`, `k_ptat_grkname_s`, `k_ptat_paz_rese2` +1 more | `k_ptat17ad_enter`, `k_ptat_dorakwho2`, `k_ptat_fazzpaz_c`, `k_ptat_fazzpaz_l`, `k_ptat_fazzpaz_w`, `k_ptat_grkname_n` +2 more |
| tat_m17ae | area, `tat17_04garm_01`, `tat17_04nico_01`, `tat17_04yuka_01`, `tat17_04zorii_01`, the object running the script | `k_ptat_garmname`, `k_ptat_nicohappy`, `k_ptat_nicoinfo`, `k_ptat_yukarname`, `k_ptat_zoriiname` | `k_ptat_garmwho`, `k_ptat_happynico`, `k_ptat_niconews`, `k_ptat_nicotalk`, `k_ptat_nicotalk3`, `k_ptat_nicowait` +3 more |
| tat_m17af | `tat17_07furko_01`, module, `tat17_07offic_01` | `k_ptat17af_enter`, `k_ptat_loss_pay`, `k_ptat_officema2`, `k_ptat_win_pay` | `k_ptat17af_enter` |
| tat_m17ag | module, `tat17_10greet_01` | `k_ptat17ag_enter`, `k_ptat_vapodrop` | `k_ptat17ag_enter`, `k_ptat_vapocheck` |
| tat_m18aa | area, the object running the script, `tat18_10tanis_01`, `kas18_ambush_drd` | `k_ptat_gammamb`, `k_ptat_huntset_n`, `k_ptat_sandamben`, `k_ptat_tan_ign_s`, `k_ptat_tuskamb` | `k_ptat_ambushrdy`, `k_ptat_huntche_n`, `k_ptat_sandamben`, `k_ptat_tan_ign_c` |
| tat_m18ab | area | `k_ptat18ab_enter` | `k_ptat18ab_enter` |
| tat_m18ac | area, `tat18_11komad_01` | `k_ptat_banthcut1`, `k_ptat_huntset_n`, `k_ptat_spwnkray3`, `k_ptat_spwnkrayt` | `k_pkas_banthwalk`, `k_ptat_ambushed`, `k_ptat_huntche_n`, `k_ptat_kraytramp`, `k_ptat_noambush` |
| tat_m20aa | area, `tat20_griff`, `tat20_xstory_01`, the object running the script | `k_ptat20aa_enter`, `k_ptat_griffmiss`, `k_ptat_sandwarns`, `k_ptat_trysteal` | `k_ptat20aa_enter`, `k_ptat_grifftlkm`, `k_ptat_sandsteal`, `k_ptat_sandwarny`, `qa_griff` |
| unk_m42aa | the object running the script, `gong` | `gonging`, `k_plev_consmall`, `k_punk_treasm` | `gonging`, `k_plev_consmall`, `k_punk_treasm` |
| unk_m43aa | the object running the script | `k_punk_treasm` | `k_punk_treasm` |
| unk_m44aa | the object running the script, `unk44_shielddrd` | `k_punk_rakdrd_ud`, `k_punk_treasm`, `k_punk_treasm2` | `k_punk_treasm`, `k_punk_treasm2` |
| unk_m44ab | `punk_treasm1`, `punk_treas3`, `punk_treasm3` | `k_punk_treasm`, `k_punk_treasm2` | `k_punk_treasm`, `k_punk_treasm2` |
| unk_m44ac | `punk_treasm3` | `k_punk_treasm2` | `k_punk_treasm2` |

#### Boolean 1

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | area, `man26d_padb`, `man26d_padc`, `pebn_swoopdrd`, `man26d_pada`, `man26_swpreg` +9 more | `k_pebn_loc01`, `k_pebn_swoop`, `k_pman_26d_area`, `k_pman_26d_triga`, `k_pman_26d_trigb`, `k_pman_26d_trigc` +10 more | `k_pebn_swoop`, `k_pman_26d_triga`, `k_pman_26d_trigb`, `k_pman_26d_trigc`, `k_pman_casname_n`, `k_pman_persuad_f` +14 more |
| danm13 | `dan13_dorak`, `dan13_trig01` | `k_pdan_dorak_d`, `k_pdan_histforce`, `k_pdan_trig1301` | `k_pdan_histforce`, `k_pdan_trig1301` |
| danm14ad | area | `k_pdan_14d_area` | `k_pdan_14d_area` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc01`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc01`, `k_pebn_swoop` | `k_pebn_swoop` |
| kas_m22aa | `kas22_xxpazaa_01`, `kas22_janos_01`, area, `kas22_eli_01`, `kas22_dasol_01` | `k_pkas_eli_kolto`, `k_pkas_janosface`, `k_pkas_mattowner`, `k_pkas_partdone1`, `k_pkas_paz_rese2`, `k_pkas_paz_reset` | `k_pkas22aa_enter`, `k_pkas_eli_kolto`, `k_pkas_game_1st`, `k_pkas_game_2nd`, `k_pkas_game_3rd`, `k_pkas_game_4th` +5 more |
| kas_m22ab | area, `kas22_dehno_01`, `kas22_wookg1_01` | `k_pkas_dehnopaid`, `k_pkas_partdone2`, `k_pkas_zaalhere1` | `k_pkas_dehnonpay`, `k_pkas_parttalk2`, `k_pkas_zaalhere2` |
| kas_m23ab | `kas23_woorwil_01` | `k_pkas_ror_who_s` | `k_pkas_ror_who_n`, `k_pkas_ror_who_y` |
| kas_m23ad | area | `k_pkas_zaalmad` | `k_pkas_freyyrew1` |
| kas_m24aa | `kas24_poffice_01`, object found at run time, `kas24_pgener_01`, `kas24_emitter_01`, area, `kas24_droid` +4 more | `k_pkas_droidsoth`, `k_pkas_joleetold`, `k_pkas_killpoach`, `k_pkas_phostile`, `k_pkas_pleave`, `k_pkas_shutdown` | `k_pkas_desert_y`, `k_pkas_droidmove`, `k_pkas_emitbroke`, `k_pkas_joleeinfo`, `k_pkas_killpoach` |
| kas_m25aa | area, `kas24_computer`, `kas25_hurt_01` | `k_pkas25aa_enter`, `k_pkas_hurtevil`, `k_pkas_revan_rec` | `k_pkas25aa_enter`, `k_pkas_hurtevil`, `k_pkas_revan_ch2`, `k_pkas_revan_che` |
| korr_m33aa | `bith`, `kor33_czerkarep` | `k_pkor_czerka01` | `k_pkor_czerka01` |
| korr_m33ab | `kor33_mekfight1`, `kor33_mekfight3`, `kor33_mekfight2` | `k33_mek_attackgu`, `k33_mek_fightdie`, `k33_mek_succeed` | `k_pkor_ud_mekel1`, `k_pkor_ud_mekel3` |
| korr_m35aa | `kor35_lashowe`, `kor35_mekel`, `kor35_shaardan`, `k35_init_tortur2`, `kor35_yuthura` | `k_pkor_init2tort`, `k_pkor_joinsith`, `k_pkor_yuthtalk2` | `k35_ud_lashowe`, `k_pkor_init2tort`, `k_pkor_ud_mekel`, `k_pkor_ud_shaard`, `k_pkor_yuthtalk1` |
| korr_m36aa | area, `kor36_sithfreed2` | `k36_pkor_enter`, `k_pkor_galonstay` | `k36_pkor_enter`, `k_pkor_galonlied` |
| korr_m37aa | `k37_inv_statue`, the object running the script | `k37_sta_takefak1`, `k37_sta_takefak2`, `k37_sta_taketrue`, `k37_statue_sword`, `k_pkor_deactivat` | `k37_plc_strtconv`, `k37_sta_takefak1`, `k37_sta_takefak2`, `k37_sta_taketrue`, `k37_statue_sword`, `k_pkor_deactivat` |
| korr_m38aa | `k38a_door_locked`, `k38a_assassindrd` | `k_pkor_asshint`, `k_pkor_open_door` | `k38a_drd_dampen`, `k_pkor_asshint1` |
| lev_m40ac | `lev40_airlockcntl`, `darthmalak400` | `k_plev_airlockcl`, `k_plev_airlocks2`, `k_plev_malak_ud` | `k_plev_airlockc2`, `k_plev_malak_ud` |
| lev_m40ad | `saulkarath402` | `k_plev_saulcs_ud` | `k_plev_saulcs_ud` |
| liv_m99aa | area | `k_def_gizka02` | `k_def_gizka02` |
| manm26ab | area, `man26_yortal`, `man26_swpreg` | `k_pman_26b_area`, `k_pman_persua_s2`, `k_pman_swoop_y_1` | `k_pman_26b_area`, `k_pman_swoop_y_1` |
| manm26ae | `man26_repsolshp`, `man26_rolandinit`, `man26aa_myst01_trig` | `k_pman_roland03`, `k_pman_shop01`, `k_pman_shop02`, `k_pman_shop03`, `k_pman_shop04` | `k_pman_myst01`, `k_pman_roland03`, `k_pman_shop02`, `k_pman_shop03`, `k_pman_shop04` |
| sta_m45ad | `sta_plc_captive1`, `sta_plc_captive2`, `sta_plc_captive3`, `sta_plc_captive4`, `sta_plc_captive5`, `sta_plc_captive6` +2 more | `k_psta_atkplace`, `k_psta_castat`, `k_psta_malcast`, `k_psta_malcast3` | `mal_chk_drain` |
| tar_m02aa | the object running the script, `tar02_partytoggle`, `tar02_maintdrd` | `k_pebn_loc01`, `k_ptar_maindr_ud`, `k_ptar_partyset1`, `k_ptar_partyset2`, `k_ptar_partytogg`, `k_ptar_tstfl2_sp` | `k_ptar_maindr_ud`, `k_ptar_partytogg`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp` +2 more |
| tar_m02ab | the object running the script, `gortoncolu021`, `tar02_drunks2` | `k_ptar_drunks2`, `k_ptar_gorton_ud`, `k_ptar_tstfl2_sp` | `k_ptar_drunks2`, `k_ptar_gorton_ud`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp` +2 more |
| tar_m02ac | the object running the script | `k_ptar_tstfl2_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ad | the object running the script, `tar02_alienprisoner`, `tar02_sithtrooper` | `k_ptar_alien_ud`, `k_ptar_dosearch`, `k_ptar_sithat_en`, `k_ptar_tstfl2_sp` | `k_ptar_alien_ud`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp` +1 more |
| tar_m02ae | the object running the script | `k_ptar_tstfl2_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m03aa | `tar03_vulkcut0` | `k_ptar_vulkld_ud` | `k_ptar_vulkld_ud` |
| tar_m03ae | the object running the script | `k_ptar_calo_ce` | `k_ptar_calo_ce` |
| tar_m04aa | `canderous043`, `daviktroop041`, `daviktroop042`, `daviktroop043`, the object running the script | `k_ptar04_cand_ud`, `k_ptar_candpy_ud` | `k_ptar04_cand_ud`, `k_ptar_candpy_ud` |
| tar_m08aa | `davik081`, the object running the script | `k_ptar_davik02` | `k_ptar_davtour3` |
| tat_m17aa | `tat17_05mecha_01`, `tat17_11iziz_01` | `k_ptat_izizmad_s`, `k_ptat_mech_set` | `k_ptat_izizmad_y`, `k_ptat_mech_chec` |
| tat_m17ab | `tat17_twohead` | `k_ptat_twokorrib` | `k_ptat_twokorrib` |
| tat_m17ac | `tat17_08yuka_01` | `k_ptat_soldhk` | `k_ptat_hkfree`, `k_ptat_nosalehk`, `k_ptat_salehk` |
| tat_m17ad | `tat17_0xpazaa_01`, `tat17_03tanis_01`, `tat17_03fazza_01`, `tat17_03komad_01` | `k_ptat_fazzswoop`, `k_ptat_kom_mad_s`, `k_ptat_paz_rese2`, `k_ptat_paz_reset`, `k_ptat_tan_mar_s` | `k_ptat_fazzswoop`, `k_ptat_game_1st`, `k_ptat_game_2nd`, `k_ptat_game_3rd`, `k_ptat_game_4th`, `k_ptat_kom_mad_y` +3 more |
| tat_m17ae | area, `tat17_04celis_01`, `tat17_04nico_01`, `tat17_04yuka_01` | `k_ptat_baddeal`, `k_ptat_motpaid_s`, `k_ptat_nicotalk2`, `k_ptat_yukamad_s` | `k_ptat_bullynico`, `k_ptat_motpaid_y`, `k_ptat_nicenico`, `k_ptat_nicofree`, `k_ptat_nicotalk3`, `k_ptat_nicowait` +1 more |
| tat_m17af | `tat17_07furko_01`, `tat17_07junix_01`, `tat17_07offic_01` | `k_ptat_czername`, `k_ptat_junixswoo`, `k_ptat_win_pay` | `k_ptat_czercheck`, `k_ptat_junixswoo`, `k_ptat_loss_pay`, `k_ptat_win_pay` |
| tat_m18aa | the object running the script, `tat18_10tanis_01` | `k_ptat_huntset_y`, `k_ptat_tan_pay_s` | `k_ptat_huntche_y`, `k_ptat_tan_pay_c` |
| tat_m18ac | `tat18_11komad_01`, area, `tat_test` | `k_ptat18ac_acqui`, `k_ptat_huntset_y`, `tat_test` | `k_ptat18ac_acqui`, `k_ptat_huntche_n`, `k_ptat_huntche_y`, `tat_test` |

#### Boolean 2

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `man26d_pada`, `man26d_padb`, area, `pebn_swoopdrd`, `man26d_padc`, `man26_queedle` +3 more | `k_pebn_loc02`, `k_pebn_swoop`, `k_pman_26d_area`, `k_pman_26d_triga`, `k_pman_26d_trigb`, `k_pman_26d_trigc` +4 more | `k_pebn_swoop`, `k_pman_26d_triga`, `k_pman_26d_trigb`, `k_pman_26d_trigc`, `k_pman_quleave_y`, `k_ptat_2gamewon` +4 more |
| danm13 | `dan13_cort` | `k_pdan_zhar09` | `k_pdan_zhar09` |
| danm14ac | area | `k_pdan_14c_area` | `k_pdan_14c_area` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc02`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc02`, `k_pebn_swoop` | `k_pebn_swoop` |
| end_m01aa | object found at run time | `k_pend_chest02`, `k_pend_door16`, `k_pend_time01`, `k_pend_time02`, `k_pend_trask_d` | `k_pend_chest02`, `k_pend_time01`, `k_pend_time02`, `k_pend_trask_d` |
| kas_m22aa | `kas22_janos_01`, `kas22_xxpazaa_01`, area, `kas22_eli_01`, `kas22_dasol_01`, the object running the script | `k_pkas22aa_enter`, `k_pkas_aliepaz_s`, `k_pkas_askslave1`, `k_pkas_eli_korri`, `k_pkas_janosattk`, `k_pkas_mattpaid1` | `k_pkas22aa_enter`, `k_pkas_aliepaz_n`, `k_pkas_aliepaz_y`, `k_pkas_askslave2`, `k_pkas_askslave3`, `k_pkas_eli_korri` +1 more |
| kas_m22ab | module | `k_pkas22ab_enter` | `k_pkas22ab_enter` |
| kas_m23ab | `kas23_woorwil_01` | `k_pkas_ror_whe_s` | `k_pkas_ror_whe_n`, `k_pkas_ror_whe_y` |
| kas_m23ad | area | `k_pkas_askedfrey` | `k_pkas_freyyrcom` |
| kas_m24aa | area | `k_pkas_shutdown` | `k_pkas_poachgone`, `k_pkas_poachove2`, `k_pkas_poachover`, `k_pkas_poachrun` |
| kas_m25aa | `kas24_computer`, area | `k_pkas_compattk`, `k_pkas_freyyrjob` | `k_pkas_compudone`, `k_pkas_freyysent` |
| korr_m33aa | `kor33_czerkarep` | `k_pkor_czerka02` | `k_pkor_czerka02` |
| korr_m35aa | `kor35_yuthura` | `k_pkor_yuthtalk4` | `k_pkor_yuthtalk3` |
| korr_m36aa | `kor36_sithassass`, `kor36_sithfreed2` | `k_pkor_ud_galon` | `k_pkor_ud_galon` |
| lev_m40ac | `darthmalak400` | `k_ptar_doorf_op` | `k_plev_malak_ud` |
| lev_m40ad | `saulkarath402` | `k_plev_saulcs_ud` | `k_plev_saulcs_ud` |
| manm26ab | area | `k_pman_26b_area` | `k_pman_26b_area` |
| manm26ae | `man26_rolandinit` | `k_pman_roland03` | `k_pman_roland03` |
| sta_m45ad | `sta_plc_captive1`, `sta_plc_captive2`, `sta_plc_captive3`, `sta_plc_captive4`, `sta_plc_captive5`, `sta_plc_captive6` +2 more | `k_psta_atkplace`, `k_psta_castat` | `mal_chk_free` |
| tar_m02aa | the object running the script | `k_pebn_loc02`, `k_ptar_tstfl3_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ab | the object running the script, `gortoncolu021`, `tar02_drunks2` | `k_ptar_drunks2`, `k_ptar_gorton_ud`, `k_ptar_tstfl3_sp` | `k_ptar_drunks2`, `k_ptar_gorton_ud`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp` +2 more |
| tar_m02ac | the object running the script | `k_ptar_tstfl3_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ad | the object running the script, `tar02_alienprisoner`, `tar02_sithtrooper2` | `k_ptar_alien_ud`, `k_ptar_dosearch`, `k_ptar_sithat_en`, `k_ptar_tstfl3_sp` | `k_ptar_alien_ud`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp` +1 more |
| tar_m02ae | the object running the script | `k_ptar_tstfl3_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m04aa | `canderous043`, `daviktroop041`, `daviktroop042`, `daviktroop043` | `k_ptar_candpy_ud` | `k_ptar_candpy_ud` |
| tat_m17aa | `tat17_11iziz_01`, `tat17_05mecha_01`, the object running the script | `k_ptat_jreward_s`, `k_ptat_notalk_s` | `k_ptat_jreward_n`, `k_ptat_jreward_y`, `k_ptat_notalk_c` |
| tat_m17ab | `tat17_twohead` | `k_ptat_twokolto` | `k_ptat_twokolto` |
| tat_m17ac | `tat17_08yuka_01` | `k_ptat_persyuka` | `k_ptat_yukanper2`, `k_ptat_yukanpers` |
| tat_m17ad | `tat17_0xpazaa_01`, `tat17_03fazza_01` | `k_ptat_fazzkorri`, `k_ptat_fazzpaz_s` | `k_ptat_fazzkorri`, `k_ptat_fazzpaz_n`, `k_ptat_fazzpaz_y` |
| tat_m17ae | area | `k_ptat_gooddeal` | `k_ptat_celisdeal`, `k_ptat_gotdeal_y`, `k_ptat_nicofree`, `k_ptat_nicowait` |
| tat_m17af | `tat17_07furko_01`, `tat17_07junix_01`, `tat17_07gandr_01` | `k_ptat_junixkorr`, `k_ptat_notalk1_s`, `k_ptat_win_pay` | `k_ptat_junixkorr`, `k_ptat_loss_pay`, `k_ptat_notalk1_c`, `k_ptat_win_pay` |
| tat_m17ag | `tat17_10czerk_01`, `tat17_10greet_01` | `k_ptat_givevapor`, `k_ptat_stickin_s` | `k_ptat_needvapor`, `k_ptat_stickin_c` |
| tat_m18aa | `tat18_10tanis_01` | `k_ptat_tanpay_1s` | `k_ptat_tanpay_1c` |
| tat_m18ac | area, `tat_test` | `k_ptat_talkkomad`, `tat_test` | `k_ptat_nevermet1`, `tat_test` |

#### Boolean 3

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `pebn_swoopdrd`, `man26_queedle`, the object running the script, `jolee`, `man26d_pada`, `man26d_padb` +3 more | `k_pebn_loc03`, `k_pebn_swoop`, `k_pman_26d_area`, `k_pman_quetell_s`, `k_ptat_pazzwin3`, `k_swg_hk4713` +1 more | `k_pebn_swoop`, `k_pman_quetell_n`, `k_pman_quetell_y`, `k_ptat_3gamewon`, `k_swg_hk4712`, `k_swg_jolee12` |
| danm14ad | `dan14_sdroid` | `k_pdan_temp01` | `k_pdan_temp01` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc03`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc03`, `k_pebn_swoop` | `k_pebn_swoop` |
| end_m01ab | area | `k_pend_sith_7` | `k_pend_sith_7` |
| kas_m22aa | area, `kas22_eli_01`, `kas22_janos_01`, `kas22_dasol_01` | `k_pkas22aa_enter`, `k_pkas_eli_swoop`, `k_pkas_endshop_s`, `k_pkas_janossupp` | `k_pkas22aa_enter`, `k_pkas_eli_swoop`, `k_pkas_endshop_y`, `k_pkas_janoswaep` |
| kas_m22ab | area | `k_pkas_wookcut_d` | `k_pkas_choleave` |
| kas_m23ad | area | `k_pkas_freyupset` | `k_pkas_freyyrmad` |
| kas_m24aa | area | `k_pkas_dernuser` | `k_pkas_poachdead`, `k_pkas_poachove2`, `k_pkas_poachover` |
| korr_m33aa | `kor33_czerkarep` | `k_pkor_czerka03` | `k_pkor_czerka03` |
| korr_m35aa | `kor35_yuthura` | `k_pkor_yuthtalk6` | `k_pkor_yuthtalk5` |
| lev_m40ad | `saulkarath402` | `k_plev_saulcs_ud` | `k_plev_saulcs_ud` |
| manm26ab | area | `k_pman_26b_area` | `k_pman_26b_area` |
| manm27aa | object found at run time, `man27_steam02`, `man27_steam04`, `man27_steam06`, `man27_steam07`, `man27_steam01` +3 more | `k_pman_comp26`, `k_pman_steam02`, `k_pman_steam03`, `k_pman_steam11`, `k_pman_steamxx` | `k_pman_steam01`, `k_pman_steam02`, `k_pman_steam03`, `k_pman_steamxx` |
| sta_m45ad | `sta_plc_captive1`, `sta_plc_captive2`, `sta_plc_captive3`, `sta_plc_captive4`, `sta_plc_captive5`, `sta_plc_captive6` +2 more | `k_psta_castat` | `mal_chk_kill` |
| tar_m02aa | the object running the script | `k_pebn_loc03`, `k_ptar_tstfl4_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ab | the object running the script | `k_ptar_tstfl4_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ac | the object running the script | `k_ptar_tstfl4_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ad | the object running the script, `tar02_alienprisoner` | `k_ptar_alien_ud`, `k_ptar_tstfl4_sp` | `k_ptar_alien_ud`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp` +1 more |
| tar_m02ae | the object running the script | `k_ptar_tstfl4_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tat_m17aa | `tat17_11iziz_01` | `k_ptat_j_more_s` | `k_ptat_j_more_y` |
| tat_m17ab | `tat17_twohead` | `k_ptat_twowookie` | `k_ptat_twowookie` |
| tat_m17ac | `tat17_08yuka_01` | `k_ptat_hk4000_st` | `k_ptat_hk4000_ch` |
| tat_m17ad | `tat17_03fazza_01` | `k_ptat_fazzkolto` | `k_ptat_fazzkolto` |
| tat_m17af | `tat17_07furko_01`, `tat17_07junix_01` | `k_ptat_junixkolt`, `k_ptat_win_pay` | `k_ptat_junixkolt`, `k_ptat_loss_pay`, `k_ptat_win_pay` |
| tat_m17ag | `tat17_10greet_01` | `k_ptat_greeswoop` | `k_ptat_greeswoop` |
| tat_m18aa | area, `tat18_10tanis_01` | `k_ptat_banthafol`, `k_ptat_tanpay_2s` | `k_ptat_banthcome`, `k_ptat_banthdlg`, `k_ptat_banthmove`, `k_ptat_gotfodder`, `k_ptat_tanpay_2c` |
| tat_m18ac | area | `k_ptat_banthafol` | `k_ptat_banthcome`, `k_ptat_banthdlg`, `k_ptat_banthmove`, `k_ptat_gotfodder` |
| unk_m42aa | `unk42_breed01`, `unk42_breed02`, `unk42_breed03` | `unk42_cage01`, `unk42_cage02`, `unk42_cage03` | `k_punk_final02` |

#### Boolean 4

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `pebn_swoopdrd`, `jolee`, `man26d_pada`, `man26d_padb`, `man26d_padc`, `man26aa_myst01_trig` +2 more | `k_pebn_loc04`, `k_pebn_swoop`, `k_pman_26d_area`, `k_pman_door32`, `k_pman_qreturn_s`, `k_swg_jolee15` | `k_pebn_swoop`, `k_pman_qreturn_n`, `k_swg_jolee14` |
| danm13 | `dan13_ahlan` | `k_pdan_alhan03`, `k_pdan_alhan_d` | `k_pdan_alhan03` |
| danm14ac | `dan14_juhani` | `k_pdan_14juh_d` | `k_pdan_14juh_d` |
| danm16 | speaker in `k_pman_comp01` | `k_pman_droid02` | `_pman_comp02`, `k_pman_elec01`, `k_pman_end01` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc04`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc04`, `k_pebn_swoop` | `k_pebn_swoop` |
| kas_m22aa | area | `k_pkas22aa_enter` | `k_pkas22aa_enter` |
| kas_m23ad | area | `k_pkas_chuundatk`, `k_pkas_fightdone`, `k_pkas_freyyratk` | `k_pkas_battleon`, `k_pkas_chuunuser`, `k_pkas_freyyuse2` |
| kas_m24aa | area | `k_pkas_talkwall` | `k_pkas_foundwall` |
| korr_m33aa | `bith`, `kor33_czerkarep` | `k_pkor_czerka04` | `k_pkor_czerka04` |
| korr_m35aa | `kor35_yuthura` | `k_pkor_yuthtalk8` | `k_pkor_yuthtalk7` |
| lev_m40ad | `saulkarath402` | `k_plev_saulcs_ud` | `k_plev_saulcs_ud` |
| manm26ab | `man26_sithyell`, `man26_queedle` | `k_pman_qretur_s2`, `k_pman_yell02` | `k_pman_yell01` |
| manm26ac | `man26aa_myst01_trig` | – | `k_pman_myst01` |
| manm26ae | `man26_repdip`, `man26aa_myst01_trig` | `k_pman_roland05` | `k_pman_myst01`, `k_pman_roland04` |
| manm27aa | speaker in `k_pman_comp01` | – | `_pman_comp02`, `k_pman_end01` |
| manm28aa | speaker in `k_pman_comp01` | `k_pman_droid02` | `_pman_comp02`, `k_pman_elec01`, `k_pman_end01` |
| tar_m02aa | the object running the script | `k_pebn_loc04`, `k_ptar_tstfl5_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ab | the object running the script | `k_ptar_tstfl5_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ac | the object running the script | `k_ptar_tstfl5_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ad | the object running the script | `k_ptar_tstfl5_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ae | the object running the script | `k_ptar_tstfl5_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tat_m17ab | `tat17_twohead` | `k_ptat_twoask_n` | `k_ptat_twoask_n` |
| tat_m17ac | `tat17_08yuka_01` | `k_ptat_hk3000_st` | `k_ptat_hk3000_ch` |
| tat_m17ad | `tat17_03fazza_01` | `k_ptat_fazzwooki` | `k_ptat_fazzwooki` |
| tat_m17af | `tat17_07furko_01`, `tat17_07junix_01` | `k_ptat_junixwook`, `k_ptat_launch_1`, `k_ptat_launch_2`, `k_ptat_launch_3`, `k_ptat_loss_pay`, `k_ptat_win_pay` | `k_ptat_junixwook`, `k_ptat_quickloss`, `k_ptat_quickwon` |
| tat_m17ag | `tat17_10greet_01` | `k_ptat_greekorri` | `k_ptat_greekorri` |
| tat_m18aa | area, `tat18_10tanis_01` | `k_ptat_banthalur`, `k_ptat_fixfailed`, `k_ptat_tandrduse`, `k_ptat_tanisdrd`, `k_ptat_tanistld` | `k_ptat_banthalur`, `k_ptat_banthardy`, `k_ptat_banthcome`, `k_ptat_banthmove`, `k_ptat_failfix`, `k_ptat_nofailfix` +1 more |
| tat_m18ac | area | `k_ptat_banthalur`, `k_ptat_banthcut2` | `k_ptat_banthalur`, `k_ptat_banthardy`, `k_ptat_banthcome`, `k_ptat_banthdlg`, `k_ptat_banthmove`, `k_ptat_kraytramp` |
| unk_m41ac | `unk41_rakplot` | `k_punk_final03` | `k_punk_final02` |
| unk_m44aa | speaker in `k_pman_comp01` | `k_pman_droid02` | `_pman_comp02`, `k_pman_elec01`, `k_pman_end01` |

#### Boolean 5

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `pebn_swoopdrd`, `jolee`, `man26d_pada`, `man26d_padb`, `man26d_padc` | `k_pebn_loc05`, `k_pebn_swoop`, `k_pman_26d_area`, `k_swg_jolee19` | `k_pebn_swoop`, `k_swg_jolee18` |
| danm16 | speaker in `k_pman_comp01` | `k_pman_droid03` | `_pman_comp03`, `k_pman_elec01`, `k_pman_end01` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc05`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc05`, `k_pebn_swoop` | `k_pebn_swoop` |
| kas_m22aa | area | `k_pkas_rebcut01d` | `k_pkas_rebeluse2`, `k_pkas_rebeluser` |
| kas_m23ad | area | `k_pkas_seeking2` | `k_pkas22ad_enter` |
| kas_m24aa | area | `k_pkas_pastwalls` | `k_pkas_joleeopen`, `k_pkas_wallclose`, `k_pkas_wallopen` |
| korr_m33aa | `kor33_czerkarep` | `k_pkor_czerka05` | `k_pkor_czerka05` |
| korr_m35aa | `kor35_yuthura` | `k_pkor_yuthtalka` | `k_pkor_yuthtalk9` |
| lev_m40ad | `saulkarath402` | `k_plev_saulcs_ud` | `k_plev_saulcs_ud` |
| manm26ad | `man_enter6`, `man_enter4`, `man_enter5`, `man_enter7` | `k_pman_enter4`, `k_pman_enter5`, `k_pman_enter6`, `k_pman_enter7` | `k_pman_enter4`, `k_pman_enter5`, `k_pman_enter6`, `k_pman_enter7` |
| manm27aa | speaker in `k_pman_comp01` | – | `_pman_comp03`, `k_pman_end01` |
| manm28aa | speaker in `k_pman_comp01` | `k_pman_droid03` | `_pman_comp03`, `k_pman_elec01`, `k_pman_end01` |
| tar_m02aa | the object running the script | `k_pebn_loc05`, `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp` +1 more | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ab | the object running the script | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ac | the object running the script | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ad | the object running the script | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m02ae | the object running the script | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` | `k_ptar_tstfl1_sp`, `k_ptar_tstfl2_sp`, `k_ptar_tstfl3_sp`, `k_ptar_tstfl4_sp`, `k_ptar_tstfl5_sp`, `k_ptar_tstfl6_sp` |
| tar_m04aa | `republicso` | `k_ptar_repsol_ud` | `k_ptar_repsol_ud` |
| tat_m17ab | `tat17_twohead` | `k_ptat_twoask2_n` | `k_ptat_twoask2_n` |
| tat_m17ac | `tat17_08yuka_01` | `k_ptat_hk2500_st` | `k_ptat_hk2500_ch` |
| tat_m17ag | `tat17_10greet_01` | `k_ptat_greekolto` | `k_ptat_greekolto` |
| tat_m18aa | area, the object running the script | `k_ptat_banthalur`, `k_ptat_fixdroi1b`, `k_ptat_fixdroid1`, `k_ptat_komaddone`, `k_ptat_tanisexpl` | `k_ptat_fixdroi2b`, `k_ptat_fixdroi3b`, `k_ptat_fixdroi4b`, `k_ptat_fixdroid2`, `k_ptat_fixdroid3`, `k_ptat_fixdroid4` +6 more |
| tat_m18ac | area | `k_ptat_banthalur`, `k_ptat_komaddone` | `k_ptat_komadrdy` |
| unk_m42aa | `unk42_scholar` | `k_punk_final10` | `k_punk_final10` |
| unk_m43aa | `unk43_rakstory` | `k_punk_story15` | `k_punk_story15` |
| unk_m44aa | speaker in `k_pman_comp01` | `k_pman_droid03` | `_pman_comp03`, `k_pman_elec01`, `k_pman_end01` |

#### Boolean 6

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `pebn_swoopdrd`, `man26d_pada`, `man26d_padb`, `man26d_padc` | `k_pebn_loc06`, `k_pebn_swoop`, `k_pman_26d_area` | `k_pebn_swoop` |
| danm14ac | area | `k_pdan_trigmurd1`, `k_pdan_trigmurd4` | `k_pdan_trigmurd1`, `k_pdan_trigmurd4` |
| danm16 | speaker in `k_pman_comp01` | `k_pman_droid04` | `_pman_comp04`, `k_pman_elec01`, `k_pman_end01` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc06`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc06`, `k_pebn_swoop` | `k_pebn_swoop` |
| kas_m22aa | area | `k_pkas_rebcut02c` | `k_pkas_rebeluse3`, `k_pkas_rebeluse4` |
| kas_m24aa | area | `k_pkas_fieldinfo` | `k_pkas_whyfield`, `k_pkas_whyfield2` |
| korr_m35aa | `kor35_yuthura` | `k_pkor_yuthtalkc` | `k_pkor_yuthtalkb` |
| manm26ad | `man_enter4`, `man_enter5`, `man_enter6`, `man_enter7` | `k_pman_exit4`, `k_pman_exit5`, `k_pman_exit6`, `k_pman_exit7` | `k_pman_exit4`, `k_pman_exit5`, `k_pman_exit6`, `k_pman_exit7` |
| manm27aa | speaker in `k_pman_comp01` | – | `_pman_comp04`, `k_pman_end01` |
| manm28aa | speaker in `k_pman_comp01` | `k_pman_droid04` | `_pman_comp04`, `k_pman_elec01`, `k_pman_end01` |
| tar_m02aa | the object running the script | `k_pebn_loc06` | – |
| tat_m17ac | `tat17_08yuka_01` | `k_ptat_scareyl_s` | `k_ptat_scareyl_n`, `k_ptat_scareyl_y` |
| tat_m18aa | area, `tat18_10tanis_01` | `k_ptat_fixdroi2b`, `k_ptat_fixdroid2`, `k_ptat_taniscall`, `k_ptat_tanisrest` | `k_ptat_fixdroi1b`, `k_ptat_fixdroi3b`, `k_ptat_fixdroi4b`, `k_ptat_fixdroid1`, `k_ptat_fixdroid3`, `k_ptat_fixdroid4` +6 more |
| unk_m44aa | speaker in `k_pman_comp01` | `k_pman_droid04` | `_pman_comp04`, `k_pman_elec01`, `k_pman_end01` |

#### Boolean 7

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `pebn_swoopdrd`, `man26d_pada`, `man26d_padb`, `man26d_padc` | `k_pebn_loc07`, `k_pebn_swoop`, `k_pman_26d_area` | `k_pebn_swoop` |
| danm14ad | area | `k_pdan_14d_area` | `k_pdan_14d_area` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc07`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc07`, `k_pebn_swoop` | `k_pebn_swoop` |
| kas_m24aa | area | `k_pkas24aa_enter` | `k_pkas24aa_enter` |
| korr_m35aa | `kor35_yuthura` | `k_pkor_yuthtalke` | `k_pkor_yuthtalkd` |
| lev_m40ad | `saulkarath402` | `k_plev_saulcs_ud` | `k_plev_saulcs_ud` |
| tar_m02aa | the object running the script | `k_pebn_loc07` | – |
| tat_m17ac | `tat17_08yuka_01` | `k_ptat_manwinner` | `k_ptat_manwinner` |
| tat_m18aa | area | `k_ptat_fixdroi3b`, `k_ptat_fixdroid3` | `k_ptat_fixdroi1b`, `k_ptat_fixdroi2b`, `k_ptat_fixdroi4b`, `k_ptat_fixdroid1`, `k_ptat_fixdroid2`, `k_ptat_fixdroid4` +5 more |
| unk_m41aa | area | `k_punk_41aa_def` | – |
| unk_m41ac | the object running the script | `k_punk_fan01` | `k_punk_fan01` |
| unk_m43aa | `unk41_rakfan`, `unk43_rakstory` | `k_punk_fan01`, `k_punk_story16` | `k_punk_fan01`, `k_punk_story16` |

#### Boolean 8

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | area, `pebn_swoopdrd`, `man26d_pada`, `man26d_padb`, `man26d_padc` | `k_amb_predator01`, `k_hjol_spawn01`, `k_hjol_userdef01`, `k_pebn_loc08`, `k_pebn_swoop`, `k_pman_26d_area` | `k_amb_predator01`, `k_hjol_userdef01`, `k_pebn_swoop` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc08`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc08`, `k_pebn_swoop` | `k_pebn_swoop` |
| kas_m24aa | area | `k_pkas_kinratfgt` | – |
| tar_m02aa | the object running the script | `k_pebn_loc08` | – |
| tat_m17ac | `tat17_08yuka_01` | `k_ptat_koltodest` | `k_ptat_koltodest` |
| tat_m17ae | area | `k_ptat_17ae_area` | `k_ptat_17ae_area` |
| tat_m18aa | area | `k_ptat_fixdroi4b`, `k_ptat_fixdroid4` | `k_ptat_fixdroi1b`, `k_ptat_fixdroi2b`, `k_ptat_fixdroi3b`, `k_ptat_fixdroid1`, `k_ptat_fixdroid2`, `k_ptat_fixdroid3` +5 more |
| unk_m41ac | the object running the script | `k_punk_fan02` | `k_punk_fan04` |
| unk_m43aa | `unk41_rakfan` | `k_punk_fan02` | `k_punk_fan04` |

#### Boolean 9

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | area, `pebn_swoopdrd`, the object running the script, `man26a_inittrig01`, `man26a_inittrig02`, `man27aa_misssel01` +3 more | `k_pdan_28a_area`, `k_pebn_loc09`, `k_pebn_swoop`, `k_pman_26a_area`, `k_pman_26d_area`, `k_pman_27_area` +4 more | `k_pdan_28a_area`, `k_pebn_swoop`, `k_pman_26a_area`, `k_pman_27_area`, `k_pman_init01`, `k_pman_init02` +2 more |
| danm14ab | `invis_speeder_conv` | `k_pdan_attack`, `k_pdan_explode` | `k_pdan_zuuldead` |
| danm14ac | `dan14ac_cuttrig01` | `k_pdan_juhani27` | `k_pdan_juhani27` |
| danm16 | `dan16_init01`, speaker in `dan16_comp`, speaker in `k_pman_comp01`, `computerpanel` | `k_pdan_comp07`, `k_pman_elec01`, `kpdan_init30` | `_pman_comp01`, `k_pdan_comp01`, `k_pdan_comp11`, `kpdan_init30` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_loc09`, `k_pebn_swoop` | `k_pebn_swoop` |
| ebo_m41aa | `pebn_swoopdrd`, the object running the script | `k_pebn_loc09`, `k_pebn_swoop` | `k_pebn_swoop` |
| end_m01aa | `end_door02`, area, `end_door10_cut2`, `end_trig07`, `end_door16`, `bridgeexplosion1` +7 more | `k_pend_area01`, `k_pend_bridge04`, `k_pend_bridge05`, `k_pend_cut04`, `k_pend_door16`, `k_pend_door18` +6 more | `k_pend_area01`, `k_pend_bridge04`, `k_pend_bridge05`, `k_pend_cut04`, `k_pend_door16`, `k_pend_door18` +6 more |
| end_m01ab | the object running the script, `end_trig_carth02`, `end_trig04`, `end_trig_carth01`, `end_comp01`, area | `k_pend_1b_area`, `k_pend_carth_t01`, `k_pend_carth_t02`, `k_pend_carth_t03`, `k_pend_comp01`, `k_pend_cut04` +3 more | `k_pend_1b_area`, `k_pend_carth_t01`, `k_pend_carth_t02`, `k_pend_carth_t03`, `k_pend_comp01`, `k_pend_cut04` +3 more |
| kas_m24aa | area | `k_pkas_stopfield` | `k_pkas_stopfield` |
| lev_m40aa | object found at run time, `levrodian`, the object running the script | `k_plev_rodpris02`, `k_plev_rodud` | `k_plev_40aa_en` |
| manm26aa | `dan26aa_init07`, `man26a_inittrig03`, `man26a_inittrig02`, module, `dan26aa_init08` | `k_pman_26a_load`, `k_pman_init04`, `k_pman_init20`, `k_pman_init21`, `k_pman_init50` | `k_pman_26a_load`, `k_pman_init04`, `k_pman_init20`, `k_pman_init21`, `k_pman_init50` |
| manm26ab | `man26ab_init01`, area, module | `k_pman_26b_area`, `k_pman_26b_load`, `k_pman_bully01`, `k_pman_init05` | `k_pman_26b_area`, `k_pman_26b_load`, `k_pman_bully01`, `k_pman_init05` |
| manm26ac | area | `k_pman_locked03` | `k_pman_locked03` |
| manm26ad | area, `man26d_trig01` | `k_pman26d_enter`, `k_pman_duncan02` | `k_pman26d_enter`, `k_pman_duncan02` |
| manm26ae | `man26_rolandinit`, `man26ac_door31`, area, `man26_inittrig10` | `k_pman_area_26e`, `k_pman_init99`, `k_pman_post01`, `k_pman_roland03` | `k_pman_area_26e`, `k_pman_init99`, `k_pman_post01`, `k_pman_roland03` |
| manm27aa | `man27aa_init01`, `man27aa_init02`, `man27_steam02`, `man27_steam04`, `man27_steam06`, `man27_steam07` +6 more | `k_pman_door09`, `k_pman_elec01`, `k_pman_sealth`, `k_pman_shasa10`, `k_pman_sithmas03`, `k_pman_spark08` +2 more | `_pman_comp01`, `k_pman_comp19`, `k_pman_door09`, `k_pman_sealth`, `k_pman_shasa10`, `k_pman_sithmas03` +2 more |
| manm28aa | area, speaker in `k_pman_comp01`, `computerpanel` | `k_pdan_28a_area`, `k_pman_elec01` | `_pman_comp01`, `k_pdan_28a_area`, `k_pman_sec01` |
| manm28ad | `demo_trig_sm`, `man28_safetrig` | `demo_trig03`, `k_pman_safe01` | `demo_trig03`, `k_pman_safe01` |
| sta_m45ac | `sta_bastila`, `sta_bastila_dead`, `sta_bastlast_talk`, `sta_invis_bast_conv`, `sta_invis_med_conv` | `k_psta_bastopen` | `k_psta_bastopen` |
| tar_m02aa | object found at run time, `dia022`, the object running the script, `tar02_rodianmsg` | `k_pebn_loc09`, `k_ptar_dialeave`, `k_ptar_msgcs0` | `k_ptar_02aa_en`, `k_ptar_a02aa_en` |
| tar_m02ab | object found at run time, `bountyhunt022`, `bountyhunt023`, `bulliedmer021`, `racistchil021`, `racistchil022` +1 more | `k_ptar_bulmerc01`, `k_ptar_bulmerc02`, `k_ptar_ithbruesc`, `k_ptar_ithbrut03`, `k_ptar_ithbrut04` | `k_ptar_a02ab_en` |
| tar_m02ac | `bountyhunt022`, `bountyhunt023`, `bulliedmer021`, object found at run time, `ganalavin021`, `bulliedmerc021` | `k_ptar_bulmer_ud`, `k_ptar_bulmerc01`, `k_ptar_bulmerc02`, `k_ptar_bulmerc05`, `k_ptar_gana_ud`, `k_ptar_spngan_en` | `k_ptar_a02ac_en`, `k_ptar_bhntover` |
| tar_m02ad | `sarna021`, `yungenda021`, `tar02_alienprisoner`, object found at run time, `tar02_partyf`, `tar02_partym` +3 more | `k_ptar_alien_ud`, `k_ptar_alienesc`, `k_ptar_largoexit`, `k_ptar_partyover`, `k_ptar_sarna99a`, `k_ptar_sarna99x` +2 more | `k_ptar_a02ad_en`, `k_ptar_alien_ud` |
| tar_m02ae | object found at run time, `jergan021`, `noble021`, `christya021`, `yungenda021`, `sarna021` +5 more | `k_ptar_benprep`, `k_ptar_candjav`, `k_ptar_christy2x`, `k_ptar_gana20x`, `k_ptar_jerg2x`, `k_ptar_jerg3` +3 more | `k_ptar_a02ae_en` |
| tar_m03aa | object found at run time, `canderous032`, `blackvulka034`, `blackvulka035`, `canderous033`, the object running the script +4 more | `k_ptar03_candsp`, `k_ptar_calostret`, `k_ptar_candvulk`, `k_ptar_crtcand`, `k_ptar_davagt_ud`, `k_ptar_kandrace` +1 more | `k_ptar_03aa_cl`, `k_ptar_03aa_en`, `k_ptar_davagt_hb`, `k_ptar_davagt_ud` |
| tar_m03ab | object found at run time, `calo032` | `k_ptar_calo_ud`, `k_ptar_talker_ud` | `k_ptar_a03ab_e2`, `k_ptar_a03ab_en` |
| tar_m03ad | object found at run time, `matrik031` | `k_ptar_matrikext` | `k_ptar_a03ad_en` |
| tar_m03ae | `calo031`, object found at run time, `mission031`, `rodian033`, `rodian034`, `zaalbar031` +7 more | `k_ptar_a03ae_en`, `k_ptar_calo_ud`, `k_ptar_danceover`, `k_ptar_holdanend`, `k_ptar_missrod`, `k_ptar_talker_ud` | `k_ptar_a03ae_en` |
| tar_m04aa | object found at run time, `canderous043`, `daviktroop041`, `daviktroop042`, `daviktroop043`, `outcastman041` +3 more | `k_ptar_a04aa_en`, `k_ptar_candpy_ud`, `k_ptar_escout41`, `k_ptar_outdisend`, `k_ptar_villeave`, `k_ptar_villeave2` | `k_ptar_a04aa_en`, `k_ptar_canext_en` |
| tar_m05aa | object found at run time, the object running the script | `k_ptar_gamrun_ud` | `k_ptar_a05aa_en` |
| tar_m05ab | object found at run time | – | `k_ptar_a05ab_en` |
| tar_m09aa | `receptioni091`, `duros` | `k_ptar_recepalrm`, `k_ptar_recepesc` | – |
| tar_m10aa | object found at run time, `tar10_waitress`, `kandonark101`, `tar10_kandtalker`, `tar10_vulkcoward`, `tar10_vulkcoward2` +1 more | `k_ptar_a10aa_en`, `k_ptar_kandoncs0`, `k_ptar_kandrace`, `k_ptar_racecs0`, `k_ptar_waitesc` | `k_ptar_a10aa_en` |
| tar_m10ab | object found at run time | – | `k_ptar_a10ab_en` |
| tar_m10ac | object found at run time, `kandonark101` | `k_ptar_kandon1` | `k_ptar_a10ac_en` |
| tar_m11aa | object found at run time, `gadonthek112`, `tar11_csbek` | `k_ptar_a11aa_en`, `k_ptar_bekrace`, `k_ptar_racecs1` | `k_ptar_a11aa_en` |
| tar_m11ab | object found at run time | – | `k_ptar_a11ab_en` |
| tat_m17ae | area | `k_ptat_17ae_area` | `k_ptat_17ae_area` |
| unk_m41aa | object found at run time, `blackrakata412`, `redrakata412` | `k_punk_blrak01`, `k_punk_bscext_en`, `k_punk_rscext_en` | `k_punk_41aa_en` |
| unk_m41ab | object found at run time | – | `k_punk_41ab_en` |
| unk_m41ac | the object running the script | `k_punk_fan03` | `k_punk_fan05` |
| unk_m41ad | object found at run time | – | `k_punk_41ad_en` |
| unk_m43aa | `unk41_rakfan` | `k_punk_fan03` | `k_punk_fan05` |
| unk_m44aa | `templecomp1`, `templecomp3`, `templecomp2`, speaker in `k_pman_comp01` | `k_pman_elec01`, `k_punk_comp13`, `k_punk_comp14`, `k_punk_comp15`, `k_punk_comp16`, `k_punk_comp18` +1 more | `_pman_comp01`, `k_punk_comptalk`, `k_punk_comptalk2`, `k_punk_comptalk3` |

#### Boolean 10

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `highrfpilelg`, `midcorpse`, `civilbagstrap`, `civilfootlker`, `highcorpse`, `highrubble` +356 more | `k_act_talktrue`, `k_bant_trig`, `k_com_compart`, `k_pdan_belaya02`, `k_pebn_swoop`, `k_pla_actmap` +20 more | `k_bant_trig`, `k_con_comactive`, `k_con_talkedto`, `k_pla_actmap`, `k_plc_tresciv`, `k_plc_trescorhig` +16 more |
| danm13 | `deesra`, `dan13_belaya`, `dan13_solaa` | `k_pdan_deesra02x`, `k_pdan_deestalk` | `k_pdan_deestalk`, `k_pdan_init_bel`, `k_pdan_sol06` |
| danm14ab | `dan_cut_zuulan` | `dan_ud_droid`, `dan_ud_zuulan` | `dan_ud_droid`, `dan_ud_zuulan` |
| danm14ac | `dan14_bolook`, `dan14_sherruk` | `k_pdan_sher01` | `k_pdan_14c_area`, `k_pdan_init14`, `k_pdan_murd01`, `k_pdan_murd02`, `k_pdan_murd03`, `k_pdan_murd04` |
| danm15 | `dan15_opendoor` | `dan15_opendoor` | `dan15_opendoor` |
| ebo_m12aa | `ebo_basttalk2`, `footsteps`, `unlockcompartment`, `spice_container`, `pebn_swoopdrd`, `ebn12_basttalk` +1 more | `k_pebn_basttalk2`, `k_pebn_spice`, `k_pebn_swoop`, `k_pebo_foottrig` | `k_pebn_basttalk`, `k_pebn_basttalk2`, `k_pebn_spice`, `k_pebo_foottrig`, `k_pebo_showmap` |
| ebo_m40aa | `ebo40_carthtlk` | `k_pebo_carthtlk` | `k_pebo_carthtlk` |
| ebo_m40ad | `ebo40_carthtlk` | `k_pebo_carthtlk` | `k_pebo_carthtlk` |
| ebo_m41aa | `unk41_landcs`, `ebo41_carthtlk`, `ebn12_basttalk`, `pebn_swoopdrd` | `k_pebn_basttalk`, `k_pebn_swoop`, `k_pebo_carthtlk`, `k_punk_landcs_en` | `k_pebn_basttalk`, `k_pebo_carthtlk`, `k_punk_landcs_en` |
| ebo_m46ab | `g_pebn_spawnrak` | `k_pebn_spawn` | `k_pebn_spawn` |
| end_m01aa | `end01_trastk` | `k_pend_trastk_en` | `k_pend_trastk_en` |
| end_m01ab | `end_trig10` | `k_pend_explode02` | `k_pend_explode02` |
| kas_m22aa | `kas_xor1`, `kas_xor_enc`, speaker in `tempin0001`, `kas22_capspeak`, `kas22_xxjanos_02`, `kas22_janos_01` +2 more | `k_kas_xor_user`, `k_kas_xorattack`, `k_pkas_captcut02`, `k_pkas_guardfade`, `k_pkas_janostalk` | `k_kas_xorattack`, `k_kas_xorthug_ud`, `k_pkas_talkedton` |
| kas_m22ab | `sennitrigger`, `kas22_chorraw_01` | `k_psennispawn` | `k_pkas_choinit`, `k_psennispawn` |
| kas_m23ad | `kas23_chuunda_01` | – | `k_pkas22ad_enter`, `k_pkas_chuuntrig` |
| kas_m24aa | `jolee`, `kas24_joleespeak` | `k_pkas_joleehome` | `k_pkas_poachove2`, `k_pkas_talked` |
| kas_m25aa | `kas24_computer`, `kas25_starmap`, `kas25_hurt_01` | `k_pkas_openmap`, `k_pkas_starmap` | `k_pkas_grrrtrig2`, `k_pkas_grrruser`, `k_pkas_openmap`, `k_pkas_starmap` |
| korr_m33aa | `kor33_portauthor`, `kor33b_murdered`, `kas_xor1`, `k33_shastudent1`, `k33_shastudent2`, `k33_shastudent3` +10 more | `k_kas_xor_user`, `k_kas_xorattack`, `k_pkor_mrd_talk`, `k_pkor_shaartalk`, `k_pkor_talkmech2`, `k_pkor_talkport1` +1 more | `k33_ud_shaardan`, `k_con_talkedto2`, `k_kas_xorattack`, `k_kas_xorthug_ud`, `k_pkor_talkmech1`, `k_pkor_talkport2` +8 more |
| korr_m33ab | `kor33_mekel`, the object running the script, `k33_academyguard` | `k33_mek_tlkfight` | `k33_mek_!tlkfght`, `k33_mekel_tlkclb`, `k_con_talkedto2` |
| korr_m35aa | `kor35_utharwynn`, `kor35_kelalgwinn` | `k_pkor_talkkel`, `k_pkor_utharinit` | `k35_init_uthar`, `k_pkor_kel01` |
| korr_m36aa | `kor36_lashowe`, the object running the script | `k_pkor_lashtukat` | `k36_dak_talkedto`, `k36_ud_lashowe` |
| korr_m37aa | `kor37_freedon`, the object running the script | `k37_frd_spoken` | `k37_frd_rightswo`, `k37_frd_wrongswd`, `k37_plc_strtconv`, `k37_statue_sword`, `k_pkor_ajufirst` |
| korr_m38ab | `kor38b_jorakuln` | `k38b_jor_gastrap` | `k38b_jor_talked` |
| korr_m39aa | `k39_plc_pillcomp`, `k_kor_star_map`, the object running the script | `k_pkor_pillar1st`, `k_pkor_star_map`, `k_pla_actmap2` | `k_pkor_areaenter`, `k_pkor_pillar1st`, `k_pkor_star_map`, `k_pla_actmap2` |
| lev_m40aa | `bastilla`, `carth`, `lev40_escpcs`, object found at run time, `lev40_setel1`, `lev40_jolcel` +18 more | `k_plev_brigstarb`, `k_plev_candship`, `k_plev_candtlk`, `k_plev_captcs_en`, `k_plev_escpcs_en`, `k_plev_escsetup` +12 more | `k_plev_candship`, `k_plev_candtlk`, `k_plev_captcs_en`, `k_plev_escpcs_en`, `k_plev_escsetup`, `k_plev_hkcs_en` +14 more |
| lev_m40ab | `lev40_sithspwtrga`, `lev40_sithspwtrgb`, `lev40_closeair2`, `lev40_closeair1`, `ptar_stealthxp`, `lev40_brdgcs` +3 more | `k_lev_ramdroid`, `k_plev_brdgcs_en`, `k_plev_closeair1`, `k_plev_closeair2`, `k_plev_openair1`, `k_plev_openair2` +3 more | `k_plev_brdgcs_en`, `k_plev_closeair1`, `k_plev_closeair2`, `k_plev_openair1`, `k_plev_openair2`, `k_plev_sithspwna` +2 more |
| lev_m40ac | the object running the script, `lev40_malfight`, `lev40_blastdoorf`, `lev40_endfight1`, `lev40_testpush`, `spawn_malak_lev` +8 more | `k_plev_airatk_en`, `k_plev_ambush_en`, `k_plev_candship`, `k_plev_endfight1`, `k_plev_finfight`, `k_plev_malacs_en` +9 more | `k_plev_airatk_en`, `k_plev_ambush_en`, `k_plev_candship`, `k_plev_endfight1`, `k_plev_finfight`, `k_plev_malacs_en` +9 more |
| lev_m40ad | `lev40_bdgdoor`, `lev40_brdgcs`, `lev40_closeair2`, `lev40_closeair1`, `lev40_openair1`, `lev40_openair2` +2 more | `k_plev_brdgcs_en`, `k_plev_closeair1`, `k_plev_closeair2`, `k_plev_openair1`, `k_plev_openair2`, `k_plev_saulcs_ud` | `k_plev_brdgcs_en`, `k_plev_closeair1`, `k_plev_closeair2`, `k_plev_openair1`, `k_plev_openair2` |
| manm26aa | `man26_shaelas` | – | `k_pman_init20` |
| manm26ab | `vek` | – | `k_pman_talktrue` |
| manm26ad | `kas_xor1`, `kas_xor_enc`, `vektalk`, `ithtalk` | `k_kas_xor_user`, `k_kas_xorattack`, `k_pman_ithtalk`, `k_pman_vektalk` | `k_kas_xorattack`, `k_kas_xorthug_ud`, `k_pman_ithtalk`, `k_pman_vektalk` |
| manm26ae | `lorgaltrigger`, `man26_repdip`, `man26_reptech` | `k_pman_lorgspawn`, `k_pman_tech10` | `k_pman_lorgspawn`, `k_pman_planet94` |
| manm28ad | `man28_starmap`, `man28_starmapobj` | `k_pman_starmap06` | `k_pman_starmap06` |
| sta_m45aa | the object running the script | `k_sta_spawnstart` | `k_sta_spawnstart` |
| sta_m45ab | `k_spawn_start`, `k_spawn_stop`, `k_spawn_reseth`, `k_spawn_reset` | `k_sta_spawnreseh`, `k_sta_spawnreset`, `k_sta_spawnstart`, `k_sta_spawnstop` | `k_sta_spawnreseh`, `k_sta_spawnreset`, `k_sta_spawnstart`, `k_sta_spawnstop` |
| sta_m45ac | `k_spawn_start`, `k_spawn_stop`, `k_spawn_reset` | `k_sta_spawnreset`, `k_sta_spawnstart`, `k_sta_spawnstop` | `k_sta_spawnreset`, `k_sta_spawnstart`, `k_sta_spawnstop` |
| sta_m45ad | `sta_plc_captive1`, `sta_plc_captive2`, `sta_plc_captive3`, `sta_plc_captive4`, `sta_plc_captive5`, `sta_plc_captive6` +3 more | `k_psta_castat`, `k_psta_init_mala`, `k_psta_malcast`, `k_psta_malcast3`, `sta_cap_onuse` | `sta_cap_onuse` |
| tar_m02aa | `tar02_carbas`, `tar02_carstr`, `tar03_spwcan`, `larrim`, `tar02_rodiantrigger`, `sithtalk` +1 more | `k_ptar_carbas_en`, `k_ptar_carstr_en`, `k_ptar_lartalk`, `k_ptar_rodiantrg`, `k_ptar_sithtalk`, `k_ptar_spwcan_en` | `k_ptar_carbas_en`, `k_ptar_carstr_en`, `k_ptar_lartalk`, `k_ptar_partytogg`, `k_ptar_rodiantrg`, `k_ptar_sithtalk` +1 more |
| tar_m02ab | `sithpatrol022`, `sithpatrol023`, `tar02_drunks2`, `tar02_strgrd`, `tar02_racstr`, `tar02_openbase` +7 more | `k_ptar_bhtstr_en`, `k_ptar_drunks2`, `k_ptar_drunktalk`, `k_ptar_openbase`, `k_ptar_racstr_en`, `k_ptar_sithwalk1` +3 more | `k_ptar_bhtstr_en`, `k_ptar_drunks2`, `k_ptar_nopapers`, `k_ptar_openbase`, `k_ptar_racstr_en`, `k_ptar_sithdis2` +2 more |
| tar_m02ac | `sithpatrol022`, `sithpatrol023`, `tar02_labdoor`, `tar02_gurspk`, `tar02_gurscold`, `tar02_spngan` +2 more | `k_ptar_alertzelk`, `k_ptar_bhtstr_en`, `k_ptar_escapepod`, `k_ptar_gurscold`, `k_ptar_gurspk_en`, `k_ptar_sithwalk1` +2 more | `k_ptar_alertzelk`, `k_ptar_bhtstr_en`, `k_ptar_escapepod`, `k_ptar_gurscold`, `k_ptar_gurspk_en`, `k_ptar_sithdis2` +1 more |
| tar_m02ad | `tar02_crtpty`, `tar02_sithtorture`, `tar02_sithatk`, `tar02_sartlk`, `tar02_yuntlk`, `tar02_sithbp` +6 more | `k_ptar_crtpty_en`, `k_ptar_partyover`, `k_ptar_sartlk_en`, `k_ptar_sithat_en`, `k_ptar_sithtort`, `k_ptar_sithxp` +1 more | `k_ptar_crtpty_en`, `k_ptar_sartlk_en`, `k_ptar_sithat_en`, `k_ptar_sithtort`, `k_ptar_sithxp`, `k_ptar_yuntlk_en` |
| tar_m02ae | `tar02_candtlk`, `tar02_jertlk`, `tar02_chrdlg`, `tar02_ajurrdoor`, `tar02_strdue`, the object running the script | `k_ptar_candtlk`, `k_ptar_chrdlg_en`, `k_ptar_jertlk_en`, `k_ptar_pazsit_hb`, `k_ptar_strdue_en` | `k_ptar_candtlk`, `k_ptar_chrdlg_en`, `k_ptar_jertlk_en`, `k_ptar_pazsit_hb`, `k_ptar_strdue_en` |
| tar_m02af | `workbench`, `tar02_carstr`, `tar02_carbas`, `tar02_aptdoor` | `k_ptar_carbas_en`, `k_ptar_carstr_en`, `k_ptar_extapt`, `k_ptar_startcon` | `k_ptar_carbas_en`, `k_ptar_carstr_en`, `k_ptar_extapt`, `k_ptar_startcon` |
| tar_m03aa | `tar03_candcs`, `tar03_gangcs`, `tar03_spawnkandon`, `tar03_hblkcs`, `tar03_und1st`, `tar03_swpwon` +3 more | `k_ptar_calocs_en`, `k_ptar_candcs_en`, `k_ptar_candcs_ex`, `k_ptar_gangcs_en`, `k_ptar_hblkcs_en`, `k_ptar_spawnkand` +3 more | `k_ptar_calocs_en`, `k_ptar_candcs_en`, `k_ptar_gangcs_en`, `k_ptar_hblkcs_en`, `k_ptar_spawnkand`, `k_ptar_swpwon_en` +3 more |
| tar_m03ab | `tar03_selvintlk`, `tar03_calocs`, `calo032` | `k_ptar_calocs_en`, `k_ptar_seltlk_en`, `k_ptar_talker_ud` | `k_ptar_calocs_en`, `k_ptar_seltlk_en` |
| tar_m03ae | `calo031`, `tar02_candtlk`, `tar03_miscut`, `tar03_calcan`, the object running the script, `mission031` +8 more | `k_ptar_calcan_en`, `k_ptar_calobar`, `k_ptar_candtlk`, `k_ptar_miscs0`, `k_ptar_miscut_en`, `k_ptar_zaxfirst` | `k_ptar_calcan_en`, `k_ptar_calomad`, `k_ptar_candtlk`, `k_ptar_godav_en`, `k_ptar_miscut_en`, `k_ptar_zaxfirst` |
| tar_m03af | `tar03_racefirst` | `k_ptar_racefirst` | `k_ptar_racefirst` |
| tar_m04aa | `tar04_igeartlk`, `tar04_henstr`, `tar04_canstr`, `tar04_sithptl0`, `ta04_closegate`, `tar04_miscrt` +12 more | `k_ptar_candstop`, `k_ptar_canend_en`, `k_ptar_canstr_en`, `k_ptar_closegate`, `k_ptar_elvstr_en`, `k_ptar_henstr_en` +9 more | `k_ptar_acquire04`, `k_ptar_candstop`, `k_ptar_canend_en`, `k_ptar_canstr_en`, `k_ptar_closegate`, `k_ptar_elvstr_en` +10 more |
| tar_m05aa | `tar05_trpdropen`, `ptar_stealthxp`, `tar05_sithcs`, `tar05_trashatk`, `tar05_trashstr`, `tar05_celltalker` | `k_ptar_awardstxp`, `k_ptar_sithcs`, `k_ptar_trashatk`, `k_ptar_trashstr`, `k_ptar_trpdropen` | `k_ptar_awardstxp`, `k_ptar_sithcs`, `k_ptar_trashatk`, `k_ptar_trashstr`, `k_ptar_trigdoor`, `k_ptar_trpdropen` |
| tar_m05ab | `ptar_stealthxp`, `tar05_raneat` | `k_ptar_awardstxp`, `k_ptar_raneat_en` | `k_ptar_awardstxp`, `k_ptar_raneat_en` |
| tar_m08aa | the object running the script, `tar08_davstr`, `ptar_stealthxp`, `tar08_tortcage`, `tar08_destdavik`, `tar08_rubble` +3 more | `k_ptar_awardstxp`, `k_ptar_davatk_en`, `k_ptar_davfadein`, `k_ptar_davstr_en`, `k_ptar_destdavik`, `k_ptar_opencage` +2 more | `k_ptar_awardstxp`, `k_ptar_davstr_en`, `k_ptar_destdavik`, `k_ptar_opencage`, `k_ptar_rubble_hb`, `k_ptar_talkto` +1 more |
| tar_m09aa | `ptar_stealthxp`, `tar09_rcptlk`, `tar09_govtlk`, `tar09_givers`, `tar09_emptycage` | `k_ptar_awardstxp`, `k_ptar_emptycage`, `k_ptar_givers_en`, `k_ptar_govtlk_en`, `k_ptar_rcptlk_en` | `k_ptar_awardstxp`, `k_ptar_emptycage`, `k_ptar_givers_en`, `k_ptar_govtlk_en`, `k_ptar_rcptlk_en` |
| tar_m10aa | `tar03_spawnkandon2`, `tar03_spawnkandon`, `ptar_stealthxp` | `k_ptar_awardstxp`, `k_ptar_spawnkand`, `k_ptar_spwnkand2` | `k_ptar_awardstxp`, `k_ptar_spawnkand`, `k_ptar_spwnkand2` |
| tar_m10ab | `tar10_labcs` | `k_ptar_labcs_en` | `k_ptar_labcs_en` |
| tar_m10ac | `workbench`, `tar10_kantlk`, `tar10_kancut`, `ptar_stealthxp`, `tar10_kandtalker` | `k_ptar_awardstxp`, `k_ptar_kancut_en`, `k_ptar_kantlk_en`, `k_ptar_startcon` | `k_ptar_awardstxp`, `k_ptar_kancut_en`, `k_ptar_kandtalk`, `k_ptar_kantlk_en`, `k_ptar_startcon` |
| tar_m11aa | `tar03_zaeclg` | `k_ptar_zaeclg_en` | `k_ptar_zaeclg_en` |
| tar_m11ab | `tar11_gadkil` | `k_ptar_gadkil_en` | `k_ptar_gadkil_en` |
| tat_m17aa | `sennitrigger`, `tat17_11iziz_01` | `k_psennispawn` | `k_psennispawn`, `k_ptat_iziztalky` |
| tat_m17ab | `kas_xor_enc`, `tat17_01cust_01`, the object running the script, `kas_xor1` | `k_kas_xor_user`, `k_kas_xorattack`, `k_ptat_customwlk` | `k_kas_xorattack`, `k_kas_xorthug_ud`, `k_ptat_customwlk` |
| tat_m17ae | `tat17_04celis_01` | `k_ptat_mottajump` | – |
| tat_m18aa | `tat18_10tanis_01`, the object running the script | `k_ptat_repairdrd` | `k_ptat_tandrduse`, `k_ptat_tanisdrd`, `k_ptat_tanisuser` |
| tat_m18ab | `vornsdroid` | `k_tat_compart` | `k_ptat_disabled`, `tat_ud_droid` |
| tat_m18ac | `tat18_starspeak`, `tat18_11komad_01` | `k_ptat_starcut`, `k_ptat_talkkomad` | `k_ptat_starcut` |
| tat_m20aa | `tressndpplbin`, `tressndppllock`, `tressndpplpouch`, `tat20_griff` | `k_ptat_missmove`, `k_ptat_tusklock` | `k_ptat_tusklock` |
| unk_m41aa | `unk41_rakspk`, `unk41_fincs`, `unk41_shipfixed`, `wraid`, `unk41_landcs`, `unk41_test` +1 more | `k_ptar_test`, `k_punk_fincs_en`, `k_punk_gizka`, `k_punk_landcs_en`, `k_punk_newfight`, `k_punk_rakspk_en` +1 more | `k_ptar_test`, `k_punk_fincs_en`, `k_punk_gizka`, `k_punk_landcs_en`, `k_punk_newfight`, `k_punk_rakspk_en` +1 more |
| unk_m41ab | `unk41_redspk`, `unk41_rakatk` | `k_punk_rakatk_en`, `k_punk_redspk_en` | `k_punk_rakatk_en`, `k_punk_redspk_en` |
| unk_m41ac | `entering` | `k_punk_move` | `k_punk_move` |
| unk_m41ad | `unk41_templecs`, `finalexit` | `k_punk_templecs`, `k_punk_trig03` | `k_punk_templecs`, `k_punk_trig03` |
| unk_m42aa | `unk42_worvio`, `unk42_eldspk2`, `unk42_eldspk`, `unk42_grdchl` | `k_punk_eldspk`, `k_punk_eldspk2`, `k_punk_grdchl_en`, `k_punk_worvio_en` | `k_punk_eldspk`, `k_punk_eldspk2`, `k_punk_grdchl_en`, `k_punk_worvio_en` |
| unk_m43aa | `unk43_onespk`, `unk43_oneatk`, `unk41_rakfan`, `unk43_theone` | `k_punk_blvill30`, `k_punk_oneatk_en`, `k_punk_onespk_en`, `test2` | `k_punk_fan08`, `k_punk_oneatk_en`, `k_punk_onespk_en` |
| unk_m44aa | object found at run time, `unk44_drdatk`, `entering` | `k_punk_drdatk_en`, `k_punk_enter`, `k_punk_patrol_hb` | `k_punk_drdatk_en`, `k_punk_enter`, `k_punk_patrol_hb` |
| unk_m44ab | `floorpanel05`, `floorpanel02`, `floorpanel04`, `floorpanel06`, `floorpanel08`, `floorpanel01` +3 more | `k_punk_floor01`, `k_punk_floor02`, `k_punk_floor03`, `k_punk_floor04`, `k_punk_floor05`, `k_punk_floor06` +4 more | `k_punk_floor01`, `k_punk_floor02`, `k_punk_floor03`, `k_punk_floor04`, `k_punk_floor05`, `k_punk_floor06` +3 more |
| unk_m44ac | `unk44_bastcs`, `unk44_exit` | `k_punk_bastcs_en`, `k_punk_exit` | `k_punk_bastcs_en`, `k_punk_exit` |

#### Boolean 11

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | module, `pebn_swoopdrd`, `man26d_pada`, `man26d_padb`, `man26d_padc` | `k_act_com31`, `k_pebn_swoop`, `k_pman_26d_area` | `k_con_comver31` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_swoop` | – |
| ebo_m41aa | `pebn_swoopdrd` | `k_pebn_swoop` | – |
| lev_m40aa | module | `k_plev_opencel` | – |
| sta_m45ac | module | `k_psta_actcom35`, `k_psta_actcom36`, `k_psta_actcom37` | – |
| tar_m08aa | module | `k_ptar_unlockdrs` | – |
| tar_m09aa | module | `k_tar09_com31` | – |
| tar_m10ac | module | `k_ptar_unlockdrs` | – |
| unk_m44aa | module | `k_punk_comp26` | – |

#### Boolean 12

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | module, `pebn_swoopdrd` | `k_act_com32`, `k_pebn_swoop` | `k_con_comver32` |
| ebo_m12aa | `pebn_swoopdrd` | `k_pebn_swoop` | – |
| ebo_m41aa | `pebn_swoopdrd` | `k_pebn_swoop` | – |
| manm26ae | module | – | `k_con_comp01`, `k_pman_comp66` |

#### Boolean 13

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | module | `k_act_com33`, `k_actq_com33` | `k_con_comver33` |
| danm16 | module | `k_pman_turret01` | – |
| lev_m40aa | module | `k_tar_elevunlock` | – |
| lev_m40ab | module | `k_plev_comp222x`, `k_tar_elevunlock` | – |
| manm27aa | module | `k_pman_turret01` | – |
| manm28aa | module | `k_pman_turret01` | – |
| sta_m45ab | module | `k_psta_turretoff` | – |
| tar_m08aa | module | `k_tar_elevunlock` | – |
| tar_m09aa | module | `k_tar09_com33`, `k_tar_elevunlock` | – |
| tar_m10aa | module | `k_tar_elevunlock` | – |
| tar_m10ac | module | `k_tar_elevunlock` | – |
| tar_m11aa | module | `k_tar_elevunlock` | – |
| unk_m44aa | module | `k_pman_turret01`, `unk_com33` | – |

#### Boolean 14

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | module | `k_act_com33a`, `k_actq_com33a` | `k_con_comver33a`, `k_con_comver34` |
| danm16 | module | `k_pman_droid01` | – |
| lev_m40aa | module | `k_tar_elevunlock` | – |
| lev_m40ab | module | `k_plev_comp221x`, `k_tar_elevunlock` | – |
| manm28aa | module | `k_pman_droid01` | – |
| tar_m08aa | module | `k_tar_elevunlock` | – |
| tar_m09aa | module | `k_tar09_com33a`, `k_tar_elevunlock` | – |
| tar_m10aa | module | `k_tar_elevunlock` | – |
| tar_m10ac | module | `k_tar_elevunlock` | – |
| tar_m11aa | module | `k_tar_elevunlock` | – |
| unk_m44aa | module | `k_pman_droid01`, `unk_com33a` | – |

#### Boolean 15

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | module | `k_act_com34`, `k_actq_com34` | `k_con_comver33a`, `k_con_comver34` |
| lev_m40aa | module | `k_plev_opendet` | – |
| tar_m09aa | module | `k_tar09_com34` | – |
| unk_m44aa | module | `unk_com34` | – |

#### Boolean 16

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `bartenderdroid`, `vulkjunkdroid`, `vulkjunkdroid2`, `dan16_broken`, `decomdroid`, `decomdroid2` +15 more | `k_act_com42` | `k_con_comver42` |
| tat_m18ab | area | `k_tat_com42` | `k_tat_comver42`, `tat_sp_droid2` |

#### Boolean 17

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `bartenderdroid`, `vulkjunkdroid`, `vulkjunkdroid2`, `dan16_broken`, `decomdroid`, `decomdroid2` +15 more | `k_act_com43` | `k_con_comver43` |
| manm26ad | speaker in `man26_assault2` | `k_man_com43` | – |
| tat_m18ab | area | `k_tat_com43` | `k_tat_comver43`, `tat_sp_droid2` |

#### Boolean 18

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `bartenderdroid`, `vulkjunkdroid`, `vulkjunkdroid2`, `dan16_broken`, `decomdroid`, `decomdroid2` +16 more | `k_act_com44` | `k_con_comver44` |
| end_m01ab | `end_assaultdroid` | `k_pend_droid13` | – |
| tat_m18ab | area | `k_tat_com44` | `k_tat_comver44`, `tat_sp_droid2` |

#### Boolean 19

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `bartenderdroid`, `vulkjunkdroid`, `vulkjunkdroid2`, `dan16_broken`, `decomdroid`, `decomdroid2` +19 more | `k_act_com45` | `k_con_comrep`, `k_con_comver45` |
| end_m01ab | the object running the script, `end_assaultdroid` | `k_en_droid12`, `k_end_droid12`, `k_pend_droid12` | – |
| tat_m18ab | area, the object running the script | – | `k_con_comvorn`, `k_tat_comvorn` |

#### Boolean 23

| Module | On | Set by | Read by |
|---|---|---|---|
| sta_m45aa | the object running the script | `k_psta_spn_jedi2` | – |

#### Boolean 40

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `man28_pdroid`, the object running the script | `k_pdan_merckill`, `k_pdan_patrol_9` | – |
| ebo_m46ab | `prisoner` | `k_pebn_spawn02` | – |

#### Boolean 43

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `man28_pdroid`, the object running the script | `k_pdan_merckill`, `k_pdan_patrol_9` | – |
| ebo_m46ab | `prisoner` | `k_pebn_spawn02` | – |

#### Boolean 63

| Module | On | Set by | Read by |
|---|---|---|---|
| any module | `cand` | `k_hen_canduser` | `k_hen_canduser` |
