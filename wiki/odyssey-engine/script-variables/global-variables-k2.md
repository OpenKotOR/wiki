# Global variables in The Sith Lords (TSL)

What every global variable in the shipped game is for: who sets it, who checks it and what it changes. The K1 version is in [global-variables-k1.md](global-variables-k1.md). For the numbered slots on single objects, see [local-variables-k2.md](local-variables-k2.md).

The raw table is in [globalcat.2da](../2da/globalcat-k2.md).

## Short version

| Type | Shipped | Most the game allows | Room for new ones | Shipped but unused |
|---|---:|---:|---:|---:|
| Boolean | 160 | 900 | **740** | 27 |
| Number | 834 | 1000 | **166** | 77 |
| Location | 3 | 100 | 97 | 0 |
| String | 2 | 5 | 3 | 1 |

- **The game itself uses 15 of them by name**, unlike K1, where it uses none. Don't reuse or rename those. See [What the game itself uses](#what-the-game-itself-uses).
- A number holds **-128 to 127**. Setting anything else wraps round.
- A name that is not in `globalcat.2da` does nothing, and no error appears. 27 such names are used by live scripts in the shipped game. See [Broken in the shipped game](#broken-in-the-shipped-game).
- Most TSL flags are numbers used as 0 or 1, so numbers run out long before booleans do.

## Rules

### Declaring one

- Each global is a row in `globalcat.2da` with a `name` and a `type` (`Boolean`, `Number`, `Location` or `String`).
- A name can be at most **21 characters**. A longer one is skipped.
- Upper and lower case don't matter. A second row with the same name is skipped, even if its type differs.
- Rows past the limit for their type are skipped.

### Commands

| Command | Number |
|---|---:|
| `SetGlobalString`, `GetGlobalString` | 160, 194 |
| `GetGlobalBoolean`, `SetGlobalBoolean` | 578, 579 |
| `GetGlobalNumber`, `SetGlobalNumber` | 580, 581 |
| `SetGlobalLocation`, `GetGlobalLocation` | 692, 693 |
| `IncrementGlobalNumber`, `DecrementGlobalNumber` (TSL only) | 799, 800 |

### Values

- **Numbers are one signed byte.** `SetGlobalNumber` keeps the low byte: 128 becomes -128 and 300 becomes 44. This differs from local numbers, which ignore a value that doesn't fit.
- `IncrementGlobalNumber` stops at 127 and `DecrementGlobalNumber` stops at -128. They don't wrap.
- For a boolean, any non-zero value is TRUE.
- Everything starts at 0, FALSE or empty.
- Setting an undeclared name does nothing, and reading one gives 0 or FALSE. Using the wrong command for the type does the same.

### Saves

The save stores the names together with the values. If a mod adds rows to `globalcat.2da`, an old save still loads, and the new globals start at 0. If a saved name is missing from the table, it is added back when there is room.

In the save's [`GLOBALVARS.res`](../../file-types/sav.md#globalvarsres), each type has a list of names and a matching block of values, in the same order:

| Type | Names (each has a `Name`) | Values |
|---|---|---|
| Boolean | `CatBoolean` | `ValBoolean`: one bit each, highest bit first |
| Number | `CatNumber` | `ValNumber`: one signed byte each |
| Location | `CatLocation` | `ValLocation`: always 2400 bytes, 24 each (six floats: position, then orientation) |
| String | `CatString` | `ValString`: a list, each entry holding a `String` |

### Adding your own

- Use a prefix of your own, inside the 21 characters, so two mods don't collide.
- Use booleans for plain flags. There is room for 740 of them and only 166 numbers.
- An unused shipped name is safe as far as the shipped game goes, but another mod may have claimed it.

## What the game itself uses

| Global | The game sets it | The game reads it |
|---|---|---|
| `G_PC_LEVEL` | To 1 on a new game, then to the player's level when XP is gained and when the character loads | For the level of auto-balanced creatures, and of doors and placeables that have none of their own |
| `G_PC_Align_Val` | To 50 on a new game, then to the player's alignment when it changes and when the character loads | To work out how the player's alignment pulls companions along |
| `G_PC_Light_Total` | Adds the light side points the player gets, up to 127 | To keep the running total |
| `G_PC_Dark_Total` | Adds the dark side points the player gets, up to 127 | To keep the running total |
| `CANDEROUS_CUR_IMPLANT` | When Mandalore swaps implant. Anything but 1–4 is put back to 1 | For the action bar |
| `CANDEROUS_P_IMPLANT` | To the implant he had before, just before `a_swapimplant` runs | – |
| `000_Human_Conf_Active` | To 0 when the confusion ends | While above 0, that confusion power can't be chosen |
| `000_Beast_Conf_Active` | To 0 when the confusion ends | While above 0, that confusion power can't be chosen |
| `000_Droid_Conf_Active` | To 0 when the confusion ends | While above 0, the droid version can't be chosen and the lower power is offered |
| `000_Level_Dlg_Fired` | To 1 when the player can first level up | At 0, the game runs `k_level_dlg` once |
| `GBL_GAME_COMPLETE` | To the number of finished games on a new game, and to one more at an ending | – |
| `GBL_MAIN_SITH_LORD` | – | Copied to the settings file when options are saved, for the title screen |
| `GBL_QUIT_SWOOP` | To TRUE when the player quits a swoop race | – |
| `FORFEIT_SWOOPRACE` | To FALSE when a swoop race starts | – |
| `300NAR_Bounty` | – | Shown in dialogue as the bounty: the value × 500 credits |

The three confusion globals are also cleared in one other state tied to the party or a game over. Exactly when is not known.

## Value guides

These 35 globals hold stages or choices, so the number matters. The full table further down covers the rest.

### `000_Jedi_Found`

How many Jedi Masters have been dealt with: Vrook, Kavar, Zez-Kai Ell and Vash each add 1. The galaxy map, party talks and ship scenes open up as it rises.

| Value | Meaning |
|---:|---|
| 1–3 | That many found |
| 4 | All found. The rebuilt enclave on Dantooine opens (`650DAN_Rebuilt`) and the endgame starts |

### `003EBO_BACKGROUND`

What is outside the Ebon Hawk's windows, which is also where the ship is. The galaxy map sets it and uses it to pick the take-off movie. It also has a value 10, set on the ship around the first talk with Atton, whose meaning is not known.

| Value | Meaning |
|---:|---|
| 0 | Peragus, or not set yet |
| 1 | Telos, Citadel Station |
| 2 | Telos, polar region |
| 3 | Nar Shaddaa |
| 4 | Dxun |
| 5 | Dantooine |
| 6 | Korriban |
| 7 | M4-78 (cut planet) |
| 8 | Onderon |
| 9 | Malachor V |

### `003EBO_RETURN_DEST`

Where the exit ramp leads, in the same numbers as `003EBO_BACKGROUND`. At 4 and 6 the ship also changes who can be in the party.

### `K_CURRENT_PLANET`

Left over from K1. No shipped script sets it, so it is always 0 unless a mod sets it. Use `003EBO_BACKGROUND` instead.

### `003EBO_Atton_Talk`

Atton's talks on the ship. The galaxy map refuses to open while this is 4 or less.

### `401DXN_STARTED`

The first trip to Onderon and the crash on Dxun.

| Value | Meaning |
|---:|---|
| 1 | Set by the galaxy map when Dxun is picked |
| 2 | Set by the galaxy map, to start the arrival talk |
| 3 | The arrival talk has started |
| 4 | The turret fight has started |
| 5 | Back on the ship afterwards |

### `GBL_MAIN_SITH_LORD`

Which Sith Lord the title screen shows. The game copies it to its settings file when options are saved.

| Value | Meaning |
|---:|---|
| 0 | Start of a new game |
| 2 | After the alignment movie, up to two finished games |
| 3–4 | After the scene with Atris late in the game |
| 5 | After the alignment movie, three or more finished games |

### `GBL_GAME_COMPLETE`

Finished games. The game fills it in at the start and adds 1 at the end; the last conversation with Kreia also changes it.

### `G_PC_FORM`

Counts the Force forms learned from Jedi Masters.

### `000_RareItemChance`

Shared by the random loot code. It counts up as loot is rolled and goes back to 0 once a rare item drops. Certain bosses set it to 50 or 100 first to improve the odds.

### `000_PLAYER_GENDER`

Set early in the prologue from the player's sex. **TRUE is male**, FALSE is female.

### `101PER_Revan_Sex`

What the player told Atton about Revan. FALSE is a man, TRUE is a woman.

### `101PER_Revan_End`

How the player says K1 ended.

| Value | Meaning |
|---:|---|
| 0 | Light side |
| 1 | Dark side |

### `500OND_DarkSide_Iziz`

Which side you took on Onderon. At 0 you back the queen and Kavar; at 1 you agreed to back General Vaklu. Loot, guards and the later visit all follow it.

### `503OND_Cap_Murder`

The murder case on Onderon.

| Value | Meaning |
|---:|---|
| 1 | Case accepted |
| 2 | The alibi heard |
| 4 | Serving droid found |
| 5 | Its recording paid for |
| 6 | Recording examined |
| 7 | Shown to Nikko |
| 8 | Closing scene |

### `203TEL_Habat`

Working for the Ithorians on Telos. `200TEL_CzerkaM_Exch` is the matching count for Czerka and the Exchange.

| Value | Meaning |
|---:|---|
| 1 and 9 | Offer put off |
| 2 | First job accepted |
| 3 | Attacked by thugs |
| 5 | First job done |
| 6–8 | Dealing with Loppak Slusk |
| 10 | Next job accepted |
| 11 | B-4D4 taken along |
| 12 | That job is done |
| 13 | Told where the Ebon Hawk may be |

### `200TEL_Smuggling`

Samhan's smuggling on Telos.

| Value | Meaning |
|---:|---|
| 1 | Blaster found |
| 2 | Shown to Samhan |
| 3–8 | Three deliveries: odd numbers accepted, even numbers brought back |
| 9 | Going to the shipment |
| 10–11 | The arrest |
| 20 | Told the station security |

### `202TEL_Bounty_Killers`

The bounty hunters on Telos, from the first tip (1) to the reward (7).

### `300NAR_Exchange_Gap`

How much attention you have drawn on Nar Shaddaa. Deeds there add to it. **At 8, Visquis's invitation starts.**

### `300NAR_Bounty`

The bounty on the player. Dialogue shows it as this value × 500 credits. Only scripts nothing runs ever set it, so it stays 0.

### `301NAR_Red_Eclipse_At`

The Red Eclipse attack on the ship.

| Value | Meaning |
|---:|---|
| 1 | Started |
| 2 | Leader dead |
| 3 | Talked over |

### `303NAR_Kath_Poison`

Getting past Vogga's kath hounds.

| Value | Meaning |
|---:|---|
| 1 | You know you need a way in |
| 2 | You have the drink |

### `403DXN_Price_Passage`

How far you have earned passage from Mandalore. Each favour adds to it; 50 is the mark that it is paid.

### `403DXN_Sith_Attack`

The Sith attack on the Mandalorian camp. 1 to 4 are the waves and 5 means it is over.

### `402DXN_Davrel_Fate`

Davrel and the zakkeg.

| Value | Meaning |
|---:|---|
| 1 | Duel with him started |
| 2 | He took offence |
| 3 | Hunting the zakkeg together |
| 4–5 | Zakkeg dead |
| 6 | He turned on you |

### `601DAN_Side`

Which side you take at Khoonda.

| Value | Meaning |
|---:|---|
| 1 | The militia |
| 2 | The mercenaries |

### `601DAN_Battle_Mili`

The battle of Khoonda.

| Value | Meaning |
|---:|---|
| 1 | Fighting for the militia |
| 2 | Fighting for the mercenaries |
| 4 | Battle over |

### `602DAN_Turret_State`

Khoonda's turrets.

| Value | Meaning |
|---:|---|
| 0 | On, normal targets |
| 1 | Attack hostiles |
| 2 | Attack friendlies |
| 3 | Off |
| 4 | Rigged to blow up |

### `604DAN_Vrook_Status`

Finding Vrook. 1 is told where he is, 2 is inside the cave, 3 and 4 come from talking to him (at 4 it is a fight) and 6 is letting the mercenaries take him.

### `711KOR_Vision_Track`

The visions in the secret tomb on Korriban. Odd numbers 1, 3, 5, 7 and 9 are the visions themselves.

### `000_Mira_Jedi`

Training Mira. 1 and 2 are the offer, 3 to 5 are the talks after she becomes a Jedi (5 is the dark side one).

### `000_Atton_ID_Reveal`

How much Atton has told about his past, 1 to 6. The Twi'leks on Nar Shaddaa start it at 1.

### `101PER_Med_Log`

Which log the Peragus medical and droid consoles are showing. It goes back to 0 at the main screen.

### `MIN_RACE_GEAR`

The swoop bike's gear, 0 to 6, with -1 to -5 around the start of a race. The race scripts own it.

### `211TEL_SWOOP_MIN`

The minutes of the last swoop time on Telos. `_SEC` and `_MSEC` hold the rest, and `211TEL_SWOOP_B_MIN` and its partners hold the best. Nar Shaddaa (`371NAR_`) and Onderon (`510OND_`) work the same way, except that no script ever records Onderon's best time. The values stop at 59, 59 and 99.

## Names put together at run time

Some scripts build the name from a number or a tag, so a search for the full name won't find them. Treat all of these as in use.

| Names | What they are for |
|---|---|
| `NPC_INIT_PLANET_0` to `_8` | The planet on which that companion was told to stop starting conversations. The number is the companion's |
| `403DXN_Battle_CNPC0` onwards | The companions sent away before the Mandalorian battle circle. **3 to 7 are not declared**, so only three are kept |
| `602DAN_Wounded…_State` | Whether each wounded militia member on Dantooine has been healed |
| `601DAN_1Squad` to `3Squad` | Where each militia squad stands in the battle of Khoonda |

Some rumour counters (`…_Rumor_…`) are passed to shared scripts by the dialogue itself. They step through a group's rumours and start again at the end.

## Broken in the shipped game

### Names that don't exist

Live scripts use these 27 names, but they are not in `globalcat.2da`. Setting them does nothing and checking them always gives 0 or FALSE. Where a live script both sets and checks a name, adding a row would make it work. Many of the others are misspellings of a real global.

`K_END_JEDI_LEFT` and `K_END_MALAK_JEDI_USED` are left over from K1 in the shared AI code and do no harm.

| Name | Set by | Checked by |
|---|---|---|
| `000_Disc_Council` | `disciple` | `disciple` |
| `000_Hanhar_Debt` | – | `hanharr` |
| `000_HK_Control_C ` | – | `drdparts` (003ebo) |
| `000_RandomItemChance` | script `k_fab_vaklu_si` (506ond) | – |
| `000_RareItemChange` | script `k_plc_it_up_l_ch` (901mal) | – |
| `000_T3_Astro_Fix` | `t3m4` | `t3m4` |
| `003EBO_Mediate_Event` | script `a_setup_cs` (301nar) | – |
| `05PER_Reverse_Code` | – | `admoff` (105per) |
| `203TEL_CS_PRIORITY` | script `k_203tel_enter` (208tel, 209tel) | – |
| `203TEL_DroidInt1` | – | `207falt` (207tel) |
| `207TEL_Ramana` | `dotonhet` (203tel), `ramana` (203tel) | – |
| `301NAR_Geeda_Dantooin` | script `a_setgeedadan` (301nar) | script `c_chkgeedadan` (301nar) |
| `301NAR_Geeda_Dantooine` | `geeda_gbl` (501ond), script `a_setgeedadan` (601dan) | `geeda_gbl` (501ond), script `c_chkgeedadan` (601dan) |
| `302NAR_Geeda_Dantooin` | – | `geeda_gbl` (501ond) |
| `502DAN_Gelesi_Met` | `cp_geles` (503ond) | `cp_geles` (503ond) |
| `502OND_End` | – | `geeda_gbl` (601dan) |
| `601DAN_Jorran` | script `k_jorran_user` (602dan) | – |
| `602DAN_END ` | – | `disciple` |
| `604DAN_Gerevick` | – | `gerevick` (610dan) |
| `800DRO_Padawan_32` | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) |
| `800DRO_Padawan_33` | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) |
| `END_BRIDGE_COMBAT` | – | script `k_ai_master` |
| `K_END_JEDI_LEFT` | – | `203luxa` (208tel), `203slusk` (208tel), `3cfd` (262tel) and 51 more |
| `K_END_MALAK_JEDI_USED` | – | `203luxa` (208tel), `203slusk` (208tel), `3cfd` (262tel) and 51 more |
| `Kreia_Nature` | `kreia` | – |
| `TAR_DUELINPROGRESS` | – | script `k_ptar_sitharm` |
| `TAR_SITHARMOR` | script `k_ptar_sitharm` | script `k_ptar_sitharm` |

Used only by scripts that nothing runs: `102PER_Atton_Com2`, `102PER_Atton_Com3`, `301NAR_Geeda_Dxun`, `302_AngryExchangeThugs`, `401DXN_Visisted`, `G_PazzakDeck`, `PER_ITURNINTO_T3M4`, `Tar_Duel`, `Tar_GaroukDl`, `Tar_PazNik`, `Tar_PazUp`, `TAR_SWOOP_ACCEL`, `TAR_SWOOP_MIN`, `TAR_SWOOP_MIN_BEAT`, `TAR_SWOOP_MSEC`, `TAR_SWOOP_MSEC_BEAT`, `TAR_SWOOP_SEC`, `TAR_SWOOP_SEC_BEAT`, `Tar_SwoopRace`, `Tar_SwoopRaceCounter`, `Tar_SwoopStatus`.

### Wrong command for the type

These exist, but some scripts use the command for another type. Those calls do nothing or always give 0.

| Name | Real type | Wrongly set by | Wrongly checked by |
|---|---|---|---|
| `000_Lightsaber_Built` | Boolean | – | `miraboun` (303nar) |

Wrong only in scripts that nothing runs: none.

## Unused and one-sided globals

### Never used

No shipped script or dialogue touches these with the right command for their type.

- **Booleans (27):** `K_AT_EBON_HAWK`, `END_ROUND_WARN`, `ebo_turret_done`, `G_Banter1`, `G_Banter2`, `G_Banter3`, `G_Banter4`, `G_Banter5`, `G_Banter6`, `G_Banter7`, `G_Banter8`, `G_Banter9`, `G_Banter10`, `G_Banter11`, `K_SPACE_SKYBOX_ON`, `K_RANDOM_MINI_GAME`, `CREDITPLAY`, `M12AB_END_SYNC`, `152HAR_Main_Door`, `GBL_PLAYER_REMOTE`, `202TEL_Batono_Grenn`, `202TEL_Killers_Spawn`, `200_ON_ARMS_QUEST`, `CUT_DISC_REVAN`, `CUT_KREIA_VS_T3`, `003_CHECK_CUTSCENES`, `261TEL_Party_Forced`
- **Numbers (77):** `K_FUTURE_PLANET`, `ebo_num_fighters`, `K_CUTSCENE_TEST`, `G_Party_Init_Trig`, `K_REAL_SELECTION`, `K_TURRET_SKYBOX`, `K_COMBAT_TRACK`, `M12AB_START_SYNC`, `402DXN_Kumus_Rewar`, `101PER_Atton_Intro_4`, `RICH_TEST`, `K_LOCK_CL_PERAGUS`, `K_LOCK_CL_HARBINGER`, `K_LOCK_CL_TELOS`, `K_LOCK_CL_NAR_SHADDAA`, `K_LOCK_CL_DANTOOINE`, `K_LOCK_CL_KORRIBAN`, `K_LOCK_CL_DXUN`, `K_LOCK_CL_ONDERON`, `K_LOCK_CL_M4_78`, `K_LOCK_CL_MALACHOR_V`, `K_LOCK_CL_EBON_HAWK`, `K_LOCK_CL_LIVE_1`, `K_LOCK_CL_LIVE_2`, `K_LOCK_CL_LIVE_3`, `K_LOCK_CL_LIVE_4`, `K_LOCK_CL_LIVE_5`, `K_LOCK_CL_LIVE_6`, `351NAR_Zhug_Enc`, `262TEL_Atton_State`, `RICH_TEST2`, `101PER_Movie`, `303NAR_Vogga_Rumor`, `802DRO_BossStatus`, `802DRO_DroidPC`, `800DRO_BossSound01`, `800DRO_Padawan_01`, `800DRO_Padawan_02`, `800DRO_HK47_Agitation`, `800DRO_Console_23`, `221TEL_FirstEnter`, `300NAR_Plague`, `000_T3_Presence`, `000_T3_Holo`, `000_Skill_Trained`, `000_Kreia_Train_Skill`, `601DAN_Khoonda_Droids`, `601DAN_Khoonda_Medic`, `601DAN_Khoonda_Morale`, `601DAN_DoorBreached`, `200TEL_Mercs`, `403DXN_PARTY1_NPC1`, `403DXN_PARTY1_NPC2`, `300NAR_Dev`, `003EBO_Bao_Kreia`, `105PER_Heard_Code`, `000_Atton_Dead`, `000_Handmaiden_Dead`, `000_Disciple_Dead`, `262TEL_Atris_Dead`, `421DXN_Start_Time`, `299TEL_HK50`, `299TEL_HK51`, `299TEL_Mertrain`, `298TEL_Com_Disabled`, `298TEL_Reactor_Down`, `299TEL_IntTrain`, `503OND_Panar_Dead`, `001EBO_Sensor_Balls`, `001EBO_3CFD_Repaired`, `000_Skill_Best_Set`, `000_Hanharr_Slave_Rea`, `000_HK47_Turret`, `003_ENTER_COUNT`, `299TEL_Mission_Over`, `006EBO_Visas_Love`, `103PER_T3_Response`
- **Other:** `K_STUNT_MODULE`

### Set but never checked (22)

Setting these changes nothing in the shipped game.

`401DXN_Man_Guide`, `101PER_Republic_Jedi`, `602DAN_Thief_ID`, `202TEL_Interview`, `200TEL_Citadel`, `203TEL_Slusk_2i`, `202TEL_Dendis`, `202TEL_Luxa_Blaster`, `203TEL_Batono_Lorso`, `207TEL_Doton`, `501OND_GEEDA_GO`, `601DAN_GEEDA_GO`, `000_Mira_Dead`, `000_Handmaiden_Jedi`, `000_LightsaberQuest`, `601DAN_WrenchFound`, `701_FIRST_SCENE`, `000_Know_Hand_Mom`, `000_Skill_Best_Quest`, `410DXN_Begin`, `400DXN_Space_Battle`, `301NAR_Zhug_Attack`

### Checked but never set (26)

These are always 0 or FALSE, so whatever they guard never happens, or always does.

`K_CURRENT_PLANET`, `501OND_Iziz_Visited`, `000_XBox_Live`, `301NAR_Geeda_Spy`, `302NAR_Airtaxi_Repair`, `104PER_Flame_Exhaust`, `200TEL_Telos`, `900MAL_Open`, `601DAN_Khoonda_Doors`, `302NAR_RefugeeDespair`, `000_T3_Memory_Wipe`, `300NAR_ZezKaiEll`, `300NAR_Chano`, `510OND_SWOOP_B_MIN`, `510OND_SWOOP_B_SEC`, `510OND_SWOOP_B_MSEC`, `000_HK47_Joined`, `105PER_Reverse_Code`, `000_Women_Trouble`, `000_Visas_Duel`, `000_Kreia_Atris`, `000_Kreia_Nature`, `000_Hanharr_Fake_Dead`, `NEVERTRUE`, `000_Atris_Dead`, `000_Hand_Love`

### Only in scripts that nothing runs (16)

`G_NPC_Talk`, `101PER_HvyLaser_Spawn`, `201TEL_Q_Gren`, `208TEL_Q_Xu_1`, `208TEL_Q_Xu_2`, `208TEL_Q_Xu_3`, `301NAR_Geeda_Telos`, `302NAR_Airtaxi_Repair`, `602DAN_Redeem_Good`, `602DAN_Redeem_Bad`, `104PER_Flame_Exhaust`, `202TEL_Interview`, `202_BlackMarket`, `200TEL_Telos`, `211TEL_Swoop_Run`, `000_LightsaberQuest`

## Every global

How to read the tables:

- **#** is the row in `globalcat.2da`.
- **Set by** and **Checked by** name the dialogue, or the script when no dialogue calls it. Module names are in brackets, and [Module names](#module-names) says which area each one is. A † marks a script that no shipped file refers to.
- **What it changes** lists what the scripts do when the global has that value. The script may test other things too. "Picks lines in" means it decides which dialogue lines appear.
- `journal quest 20` means the quest entry with that number is added.
- "worked out" means the script calculates the value.

### Player and whole game

26 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 16 | `G_NPC_Talk` | Boolean | FALSE | script `a_npctalk`† | script `c_npctalk`† | Only in scripts nothing runs |
| 18 | `G_Party_Init_Trig` | Number | – | – | – | **Unused** |
| 21 | `G_Banter1` | Boolean | – | – | – | **Unused** |
| 22 | `G_Banter2` | Boolean | – | – | – | **Unused** |
| 23 | `G_Banter3` | Boolean | – | – | – | **Unused** |
| 24 | `G_Banter4` | Boolean | – | – | – | **Unused** |
| 25 | `G_Banter5` | Boolean | – | – | – | **Unused** |
| 26 | `G_Banter6` | Boolean | – | – | – | **Unused** |
| 27 | `G_Banter7` | Boolean | – | – | – | **Unused** |
| 28 | `G_Banter8` | Boolean | – | – | – | **Unused** |
| 29 | `G_Banter9` | Boolean | – | – | – | **Unused** |
| 30 | `G_Banter10` | Boolean | – | – | – | **Unused** |
| 31 | `G_Banter11` | Boolean | – | – | – | **Unused** |
| 129 | `CANDEROUS_CUR_IMPLANT` | Number | – | the game itself | the game itself, script `a_swapimplant` | See [built-in uses](#what-the-game-itself-uses) |
| 138 | `G_PC_Light_Total` | Number | – | the game itself | the game itself, `attontwi` (302nar), script `k_align_movie`, script `c_lighttotal_bet`†, script `c_lighttotal_lt`† and 3 more | Picks lines in `attontwi`. See [built-in uses](#what-the-game-itself-uses) |
| 139 | `G_PC_Dark_Total` | Number | – | the game itself | the game itself, script `k_align_movie`, script `c_darktotal_bet`†, script `c_darktotal_gt`†, script `c_darktotal_lt`† and 3 more | See [built-in uses](#what-the-game-itself-uses) |
| 142 | `G_PER_In_Space_Suit` | Boolean | FALSE, TRUE | `miraapt` (303nar), `miraatt` (303nar), `visquis` (304nar), script `a_104per_enter` (104per) and 3 more | `aquabar` (304nar), `barpatron` (304nar), `devthug` (304nar), `tranthug` (304nar) and 6 more | **TRUE**: opens or locks doors. Picks lines in `tranthug`, `aquabar`, `barpatron` and 3 more |
| 196 | `GBL_MAIN_SITH_LORD` | Number | 0, 2–5 | `101awake` (101per), `atrend3` (262tel), script `a_bet3m4` (001ebo), script `k_align_movie` | the game itself | See the value guide. See [built-in uses](#what-the-game-itself-uses) |
| 256 | `GBL_PLAYER_REMOTE` | Boolean | – | – | – | **Unused** |
| 266 | `G_Paz_JustPlayed` | Boolean | FALSE, TRUE | `mebla` (207tel), script `k_paz_end` (202tel), script `k_paz_mebla` (202tel), script `k_ptar_pazdonex`† (202tel) and 3 more | `mebla` (207tel), script `k_paz_lost` (202tel), script `k_paz_won` (202tel), script `k_ptar_pazdone`† (202tel) and 2 more | Picks lines in `mebla` |
| 367 | `G_PC_Align_Val` | Number | – | the game itself | the game itself, `904kreia` (904mal), `atton`, `bao_ds_1` (003ebo), `bao_ds_2` (003ebo) and 12 more | **at most 25**: plays movie `NarMov04`, `ScnMov01`; sets `003EBO_VISAS_ARRIVES`, `000_Event_Movie`, `GBL_MAIN_SITH_LORD`. **over 49**: sets `GBL_GAME_COMPLETE`. **at least 75**: plays movie `NarMov04`, `ScnMov01`; sets `003EBO_VISAS_ARRIVES`, `000_Event_Movie`, `GBL_MAIN_SITH_LORD`. Picks lines in `atton`, `baodur`, `kreia` and 10 more. See [built-in uses](#what-the-game-itself-uses) |
| 458 | `G_PC_LEVEL` | Number | – | the game itself | the game itself, `202grenn` (202tel), `203chano` (203tel), `204habat` (204tel), `adum` (602dan) and 207 more | Picks lines in `kreia`, `sec_tomb`, `handmaiden` and 1 more. See [built-in uses](#what-the-game-itself-uses) |
| 548 | `G_PC_FORM` | Number | counts up | `lrn_form`, `zezkaiel` (303nar) | `kavar` (506ond), `lrn_form`, `vrook` (602dan), `zezkaiel` (303nar) | Picks lines in `lrn_form`, `zezkaiel`. See the value guide |
| 802 | `CANDEROUS_P_IMPLANT` | Number | – | the game itself | script `a_swapimplant` | See [built-in uses](#what-the-game-itself-uses) |
| 933 | `GBL_QUIT_SWOOP` | Boolean | FALSE | the game itself, script `heartbeat` (211tel, 371nar +1) | script `heartbeat` (211tel, 371nar +1) | **TRUE**: moves the player to `207TEL`, `503OND`, `301NAR`; sets minigame speed; sets `FORFEIT_SWOOPRACE`, `211TEL_SWOOP_MIN`, `211TEL_SWOOP_MSEC` +9. See [built-in uses](#what-the-game-itself-uses) |
| 977 | `GBL_GAME_COMPLETE` | Number | 1–3, counts up | the game itself, `904kreia` (904mal) | the game itself, `101atton` (101per), `904kreia` (904mal), `handmaiden`, script `k_align_movie` | **at most 2**: sets `GBL_MAIN_SITH_LORD`. **over 2**: sets `GBL_MAIN_SITH_LORD`. Picks lines in `101atton`, `handmaiden`. See the value guide. See [built-in uses](#what-the-game-itself-uses) |

### Travel and shared

37 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 5 | `K_CURRENT_PLANET` | Number | – | – | script `k_sup_guiopen`, script `a_nospeak`† | See the value guide. Never set: always 0 |
| 6 | `K_AT_EBON_HAWK` | Boolean | – | – | – | **Unused** |
| 8 | `K_LAST_LOCATION` | Location | worked out | script `k_421_eboheart` (421dxn), script `k_505_modload` (505ond), script `k_505_turheart` (505ond) | script `k_421_eboheart` (421dxn), script `k_505_turheart` (505ond) | **other checks**: sets `505OND_START_SYNC`, `421DXN_START_SYNC` |
| 11 | `K_FUTURE_PLANET` | Number | – | – | – | **Unused** |
| 12 | `K_STUNT_MODULE` | String | – | – | – | **Unused** |
| 13 | `K_LAST_MODULE` | String | "NO_MODULE" | script `k_sup_guiopen` | script `k_sup_guiopen` |  |
| 17 | `K_CUTSCENE_TEST` | Number | – | – | – | **Unused** |
| 19 | `K_REAL_SELECTION` | Number | – | – | – | **Unused** |
| 20 | `K_TURRET_SKYBOX` | Number | – | – | – | **Unused** |
| 32 | `K_SPACE_SKYBOX_ON` | Boolean | – | – | – | **Unused** |
| 33 | `K_RANDOM_MINI_GAME` | Boolean | – | – | – | **Unused** |
| 34 | `K_COMBAT_TRACK` | Number | – | – | – | **Unused** |
| 149 | `K_LOCK_CL_PERAGUS` | Number | – | – | – | **Unused** |
| 150 | `K_LOCK_CL_HARBINGER` | Number | – | – | – | **Unused** |
| 151 | `K_LOCK_CL_TELOS` | Number | – | – | – | **Unused** |
| 152 | `K_LOCK_CL_NAR_SHADDAA` | Number | – | – | – | **Unused** |
| 153 | `K_LOCK_CL_DANTOOINE` | Number | – | – | – | **Unused** |
| 154 | `K_LOCK_CL_KORRIBAN` | Number | – | – | – | **Unused** |
| 155 | `K_LOCK_CL_DXUN` | Number | – | – | – | **Unused** |
| 156 | `K_LOCK_CL_ONDERON` | Number | – | – | – | **Unused** |
| 157 | `K_LOCK_CL_M4_78` | Number | – | – | – | **Unused** |
| 158 | `K_LOCK_CL_MALACHOR_V` | Number | – | – | – | **Unused** |
| 159 | `K_LOCK_CL_EBON_HAWK` | Number | – | – | – | **Unused** |
| 160 | `K_LOCK_CL_LIVE_1` | Number | – | – | – | **Unused** |
| 161 | `K_LOCK_CL_LIVE_2` | Number | – | – | – | **Unused** |
| 162 | `K_LOCK_CL_LIVE_3` | Number | – | – | – | **Unused** |
| 163 | `K_LOCK_CL_LIVE_4` | Number | – | – | – | **Unused** |
| 164 | `K_LOCK_CL_LIVE_5` | Number | – | – | – | **Unused** |
| 165 | `K_LOCK_CL_LIVE_6` | Number | – | – | – | **Unused** |
| 343 | `K2_Temp_Loc` | Location | worked out | script `tr_end_check1` (502ond) | `cp_replac` (502ond), `end_mark` (502ond), `term_so` (502ond) |  |
| 384 | `K_HANHARR_ITEMS` | Number | counts up | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | Picks lines in `mira`, `t3m4`, `disciple` and 2 more |
| 385 | `K_DISCIPLE_ITEMS` | Number | counts up | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | Picks lines in `mira`, `t3m4`, `disciple` and 2 more |
| 386 | `K_MIRA_ITEMS` | Number | counts up | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | Picks lines in `mira`, `t3m4`, `disciple` and 2 more |
| 387 | `K_ATTON_ITEMS` | Number | counts up | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | Picks lines in `mira`, `t3m4`, `disciple` and 2 more |
| 388 | `K_MAND_ITEMS` | Number | counts up | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | Picks lines in `mira`, `t3m4`, `disciple` and 2 more |
| 389 | `K_T3M4_ITEMS` | Number | counts up | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | Picks lines in `mira`, `t3m4`, `disciple` and 2 more |
| 390 | `K_BAODUR_ITEMS` | Number | counts up | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | `disciple`, `g0t0`, `mandalore`, `mira` and 1 more | Picks lines in `mira`, `t3m4`, `disciple` and 2 more |

### Companions and shared story

220 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 38 | `NPC_INIT_PLANET_0` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 39 | `NPC_INIT_PLANET_1` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 40 | `NPC_INIT_PLANET_2` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 41 | `NPC_INIT_PLANET_3` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 42 | `NPC_INIT_PLANET_4` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 43 | `NPC_INIT_PLANET_5` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 44 | `NPC_INIT_PLANET_6` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 45 | `NPC_INIT_PLANET_7` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 46 | `NPC_INIT_PLANET_8` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 140 | `000_XBox_Live` | Number | – | – | `3cfd` (001ebo, 002ebo) | Picks lines in `3cfd`. Never set: always 0 |
| 170 | `000_Cheat` | Number | 0, 1 | `3cfd` (101per, 104per +8) | `305han` (305nar), `650jedi` (650dan), `atrend3` (262tel), `xaart` (503ond) and 1 more | Picks lines in `650jedi`, `305han`, `atrend3` and 1 more |
| 176 | `000_Disciple_Joined` | Number | 0, 1 | `disc_enc` (602dan, 610dan), `kodin` (301nar), script `a_leaveparty` (304nar), script `a_adddisciple`† | `attontmp` (003ebo, 301nar), `azkul` (601dan), `cp_guard` (501ond), `dahnis` (306nar) and 26 more | **0**: removes `602_receptionist`, `dan_ctz_f1`, `dan_ctz_f2` +7. Picks lines in `twidomo`, `kreia_ac`, `sec_tomb` and 22 more |
| 177 | `000_Hanharr_Joined` | Number | 0, 1 | `kodin` (301nar), script `a_leaveparty` (304nar), script `a_addhanharr`† | `azkul` (601dan), `baodur`, `bounty1` (512ond), `cp_guard` (501ond) and 20 more | Picks lines in `twidomo`, `kreia_ac`, `kreia_cv` and 18 more |
| 215 | `000_Workbench` | Number | 1, counts down, counts up | `000_medstation`, `000_workbench` (103per), `workbnch_tut` (001ebo), `workbnch` (221tel) and 1 more | `000_medstation`, `000_workbench` (103per), `workbnch_tut` (001ebo), `workbnch` (221tel) and 1 more | **0**: starts conversation. **under 3**: starts conversation |
| 221 | `000_MedStation` | Number | 1 | `medstatn` (221tel) | `medstatn` (221tel) | **0**: starts conversation |
| 226 | `000_Lock_Hint` | Number | 1 | script `a_secfaildlg` (106per) | script `a_secfaildlg` (106per) | **0**: starts conversation |
| 240 | `000_Holo_Log` | Number | 0–6, from the dialogue | `admoff` (105per), `brfrmcon` (151har), `coorta` (105per), `dockoff` (105per) and 5 more | `admoff` (105per), `brfrmcon` (151har), `dockoff` (105per), `medcon` (152har) and 8 more | Picks lines in `medcon`, `brfrmcon`, `mincon` and 7 more |
| 271 | `000_React` | Number | 0–2, test value | `000react`, `851tobin` (851nih), `akkere` (601dan), `deton` (402dxn) and 12 more | `000react` | Picks lines in `000react` |
| 295 | `000_Event_Movie` | Number | 1 | script `k_align_movie` | script `k_align_movie` | **0**: plays movie `NarMov04`, `ScnMov01`; sets `003EBO_VISAS_ARRIVES`, `GBL_MAIN_SITH_LORD` |
| 354 | `000_T3_Cand` | Number | from the dialogue | script `a_sett3cand`† (003ebo) | script `c_chkt3cand` (003ebo) |  |
| 355 | `000_Astrogation` | Number | 1 | `003atton` (003ebo) | script `c_chkastrogation` (003ebo) |  |
| 357 | `000_T3_Presence` | Number | – | – | – | **Unused** |
| 358 | `000_T3_Holo` | Number | – | – | – | **Unused** |
| 361 | `000_Skill_Trained` | Number | – | – | – | **Unused** |
| 362 | `000_Kreia_Train_Skill` | Number | – | – | – | **Unused** |
| 383 | `000_Jedi_Found` | Number | 3, 4, counts up | `3cfd` (262tel), `650jedi` (650dan), `atrend3` (262tel), `atrend4` (262tel) and 5 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 52 more | **4**: starts conversation; spawns `p_kreia002`; removes `Handmaiden`, `Sister1`, `Sister2` +5. **at least 4**: starts conversation `atrend3`; spawns `invisible001`; sets `650DAN_Rebuilt`. **under 4**: plays a room animation. Picks lines in `disciple`, `mira`, `t3m4` and 4 more. See the value guide |
| 424 | `000_Quest_Crystal` | Number | worked out | `kreia`, script `a_q_cryst_first` (604dan) | `kreia`, script `a_q_cryst_first` (604dan) | **0**: removes; gives items. Picks lines in `kreia` |
| 430 | `000_T3_Memory_Wipe` | Number | – | – | `t3m4` | Picks lines in `t3m4`. Never set: always 0 |
| 436 | `000_RareItemChance` | Number | 0, 50, 100, counts up | script `a_pergren` (103per), script `a_ranwander` (103per, 105per +1), script `k_ambient_sp` (203tel, 208tel +1), script `k_bak_spawn_vak` (503ond) and 153 more | script `a_pergren` (103per), script `a_ranwander` (103per, 105per +1), script `k_ambient_sp` (203tel, 208tel +1), script `k_bak_spawn_vak` (503ond) and 153 more | See the value guide |
| 442 | `000_Vrook_Dead` | Number | 1 | `lrn_form`, script `k_death_vrook` (650dan) | `650jedi` (650dan), `650kreia` (650dan), `azkul` (602dan), `t3m4` and 5 more | **0**: starts conversation. **1**: removes; starts conversation `krealone`; opens or locks doors. Picks lines in `650jedi`, `650kreia`, `t3m4` |
| 443 | `000_Kavar_Dead` | Number | 1 | `lrn_form`, `vaklu` (506ond), script `k_death_kavar` (650dan) | `650jedi` (650dan), `t3m4`, script `k_death_kavar` (650dan), script `k_death_vrook` (650dan) and 2 more | **1**: removes; starts conversation `krealone`; opens or locks doors. Picks lines in `650jedi`, `t3m4` |
| 444 | `000_ZezKaiEll_Dead` | Number | 1 | `lrn_form`, script `k_death_zez` (650dan), script `k_zez_death` (303nar) | `650jedi` (650dan), `t3m4`, script `k_death_kavar` (650dan), script `k_death_vrook` (650dan) and 2 more | **1**: removes; starts conversation `krealone`; opens or locks doors. Picks lines in `650jedi`, `t3m4` |
| 496 | `000_Atton_ID_Reveal` | Number | 1–6 | `atton`, `attontwi` (302nar) | `atton` | Picks lines in `atton`. See the value guide |
| 499 | `000_Psychotic` | Number | 0, 1 | `000react`, script `k_attonend` (006ebo), script `k_def_userdef_lo` (302nar, 303nar) | script `k_def_userdef_lo` (302nar, 303nar), script `k_hen_attondlg`, script `k_hen_discipdlg`, script `k_hen_kreiadlg` and 1 more | **0**: starts conversation |
| 502 | `000_Level_Dlg_Fired` | Number | – | the game itself | the game itself | See [built-in uses](#what-the-game-itself-uses) |
| 510 | `000_Human_Conf_Active` | Number | 1 | the game itself, script `k_sp1_generic` | the game itself, script `k_sp1_generic` | See [built-in uses](#what-the-game-itself-uses) |
| 511 | `000_Droid_Conf_Active` | Number | 1 | the game itself, script `k_sp1_generic` | the game itself, script `k_sp1_generic` | See [built-in uses](#what-the-game-itself-uses) |
| 512 | `000_Beast_Conf_Active` | Number | 1 | the game itself, script `k_sp1_generic` | the game itself, script `k_sp1_generic` | See [built-in uses](#what-the-game-itself-uses) |
| 545 | `000_PLAYER_GENDER` | Boolean | FALSE, TRUE | script `a_bet3m4` (001ebo), script `a_hatchopen` (101per), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `101atton` (101per), `102atton` (102per) and 141 more | **FALSE**: moves the player to `950COR`, `221TEL`; journal `tutorial_heal_pc 11`; spawns `n_darthtraya001`, `p_sister`, `p_sister2`. **TRUE**: journal `tutorial_heal_pc 10`; starts conversation `sisend`, `atrissis`, `visasend` +1; spawns `p_handmaiden012`, `p_handmaiden013`, `p_handmaiden014` +3. Picks lines in `atton`, `twidomo`, `903sion` and 103 more. See the value guide |
| 552 | `000_Know_Goto` | Number | 1 | `g0t0` | `baorem1` (003ebo), `g0t0` | Picks lines in `g0t0`, `baorem1` |
| 610 | `000_Atton_Dead` | Number | – | – | – | **Unused** |
| 611 | `000_Handmaiden_Dead` | Number | – | – | – | **Unused** |
| 612 | `000_Disciple_Dead` | Number | – | – | – | **Unused** |
| 613 | `000_Mira_Dead` | Number | 1 | script `k_hanharr_ud` (902mal) | – | Never read |
| 614 | `000_Visas_Dead` | Number | 1 | script `a_start_ending` (852nih) | `904kreia` (904mal), script `tr_852mand` (851nih), script `tr_visas_med2` (851nih), script `tr_visas_med` (851nih) | **at most 0**: starts conversation `851medit`; opens or locks doors; repositions characters. Picks lines in `904kreia` |
| 619 | `000_Handmaiden_Jedi` | Number | 1 | `handmaiden` | – | Never read |
| 620 | `000_Atriscs3` | Number | 1, 2 | `atriscs3` (262tel), script `a_262handcs` (003ebo), script `k_262_enter` (262tel) | script `a_262handcs` (003ebo), script `k_262_enter` (262tel) | **0**: moves the player to `262TEL`. **2**: starts conversation `atriscs3`; spawns `p_kreia002`, `atriscut`, `sister1cut` +1; removes `Handmaiden`, `Sister1`, `Sister2` +5 |
| 621 | `000_Siscut1` | Number | 1, 2 | `siscut1` (262tel), script `k_262_enter` (262tel), script `k_sup_galaxymap` | script `k_262_enter` (262tel), script `k_sup_galaxymap` | **2**: starts conversation `siscut1`; spawns `sister1cut`, `sister2cut`, `p_kreia002`; removes `Handmaiden`, `Sister1`, `Sister2` +5 |
| 669 | `000_HK47_Joined` | Number | – | – | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | Never set: always 0 |
| 670 | `000_BAODUR_CS_LEVEL` | Number | 0, worked out | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 692 | `000_LightsaberQuest` | Number | 2 | script `a_take_ls_parts`† | – | Only in scripts nothing runs |
| 700 | `000_Master_Kreia` | Boolean | FALSE, TRUE | `lrn_form` | `lrn_form` | Picks lines in `lrn_form` |
| 746 | `000_R_Psychotic_Kreia` | Number | 1, 3 | `000react` | `000react` | Picks lines in `000react` |
| 747 | `000_R_Psychotic_Visas` | Number | 1–3 | `000react` | `000react` | Picks lines in `000react` |
| 748 | `000_R_Psychotic_Mand` | Number | 0–2 | `000react` | `000react` | Picks lines in `000react` |
| 749 | `000_R_Psychotic_Disc` | Number | 1–3 | `000react` | `000react` | Picks lines in `000react` |
| 750 | `000_R_Psychotic_Hand` | Number | 1–5 | `000react` | `000react` | Picks lines in `000react` |
| 751 | `000_R_Psychotic_Mira` | Number | 1–8 | `000react` | `000react` | Picks lines in `000react` |
| 752 | `000_R_Psychotic_Bao` | Number | 1, 3–5 | `000react` | `000react` | Picks lines in `000react` |
| 753 | `000_R_Psychotic_Atton` | Number | 1–5 | `000react` | `000react` | Picks lines in `000react` |
| 754 | `000_R_Good_Bao` | Number | 1–3 | `000react` | `000react` | Picks lines in `000react` |
| 755 | `000_R_Good_Mira` | Number | 1–4 | `000react` | `000react` | Picks lines in `000react` |
| 756 | `000_R_Good_Disc` | Number | 1–5 | `000react` | `000react` | Picks lines in `000react` |
| 757 | `000_R_Good_Hand` | Number | 1–4 | `000react` | `000react` | Picks lines in `000react` |
| 758 | `000_R_Good_Kreia` | Number | 1–3 | `000react` | `000react` | Picks lines in `000react` |
| 759 | `000_R_Good_Atton` | Number | 1–3 | `000react` | `000react` | Picks lines in `000react` |
| 760 | `000_R_Good_Visas` | Number | 1–3 | `000react` | `000react` | Picks lines in `000react` |
| 762 | `000_R_Psychotic_G0T0` | Number | 0–2 | `000react` | `000react` | Picks lines in `000react` |
| 763 | `000_R_Psychotic_HK47` | Number | 0–3 | `000react` | `000react` | Picks lines in `000react` |
| 764 | `000_R_Good_g0t0` | Number | 1, 2 | `000react` | `000react` | Picks lines in `000react` |
| 765 | `000_R_Good_HK47` | Number | 1, 2 | `000react` | `000react` | Picks lines in `000react` |
| 766 | `000_R_Good_Mand` | Number | 1–4 | `000react` | `000react` | Picks lines in `000react` |
| 767 | `000_HK_Processor` | Number | 1 | `drdparts` (003ebo) | `drdparts` (003ebo) | **0**: journal `RebuildHK47 66`, `RebuildHK47 63`, `RebuildHK47 69`. **1**: journal `RebuildHK47 44`, `RebuildHK47 47`, `RebuildHK47 50`. Picks lines in `drdparts` |
| 768 | `000_HK_Chassis` | Number | 1 | `drdparts` (003ebo) | `drdparts` (003ebo) | **0**: journal `RebuildHK47 70`, `RebuildHK47 67`, `RebuildHK47 60`. **1**: journal `RebuildHK47 46`, `RebuildHK47 51`, `RebuildHK47 41`. Picks lines in `drdparts` |
| 769 | `000_HK_Control_C` | Number | 1 | `drdparts` (003ebo) | `drdparts` (003ebo) | **0**: journal `RebuildHK47 64`, `RebuildHK47 71`, `RebuildHK47 61`. **1**: journal `RebuildHK47 45`, `RebuildHK47 42`. Picks lines in `drdparts` |
| 770 | `000_HK_Vocab` | Number | 1 | `drdparts` (003ebo) | `drdparts` (003ebo) | **0**: journal `RebuildHK47 65`, `RebuildHK47 68`, `RebuildHK47 62`. **1**: journal `RebuildHK47 43`, `RebuildHK47 48`, `RebuildHK47 40`. Picks lines in `drdparts` |
| 771 | `000_HK_Total_Parts` | Number | counts up | `drdparts` (003ebo) | `drdparts` (003ebo) | **1**: journal `RebuildHK47 31`, `RebuildHK47 32`, `RebuildHK47 33` +1. **2**: journal `RebuildHK47 46`, `RebuildHK47 47`, `RebuildHK47 48` +9. **3**: journal `RebuildHK47 60`, `RebuildHK47 61`, `RebuildHK47 62` +9. Picks lines in `drdparts` |
| 772 | `000_HK_Alive` | Number | 1, 2 | `drdparts` (003ebo), `hk47` | `hk47` | Picks lines in `hk47` |
| 773 | `000_Lightsaber_Built` | Boolean | FALSE, TRUE | `baodur` | `kreia`, `miraboun` (303nar) | Picks lines in `miraboun`, `kreia` |
| 775 | `000_Atton_Hanharr` | Number | 1 | `atton` | `atton` | Picks lines in `atton` |
| 776 | `000_Women_Trouble` | Number | – | – | `atton` | Picks lines in `atton`. Never set: always 0 |
| 777 | `000_Hand_Angry` | Number | 1 | `handmaiden` | `atton` | Picks lines in `atton` |
| 778 | `000_Mira_Angry` | Number | 1, 2 | `mira` | `atton`, `mira` | Picks lines in `mira`, `atton` |
| 779 | `000_Mira_Atton_Angry` | Number | 1 | `atton` | `atton` | Picks lines in `atton` |
| 780 | `000_Atton_Pazaak` | Number | 1, 2 | `atton`, `kreia` | `atton` | Picks lines in `atton` |
| 785 | `000_Handmaiden_Force` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 786 | `000_Hand_React_Good` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 787 | `000_Hand_React_Evil` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 788 | `000_Hand_Father` | Number | 2 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 789 | `000_Duel_Fail_1` | Number | 1, 2 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 790 | `000_Battle_Precog` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 791 | `000_Hand_Dad_Teach` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 792 | `000_Know_Hand_Mom` | Number | 1 | `handmaiden` | – | Never read |
| 794 | `000_Prestige` | Number | 1, 2 | `kreia` | `kreia` | Picks lines in `kreia` |
| 795 | `000_Hand_Atris_PC` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 796 | `000_Hand_Mom_PC` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 797 | `000_R_Psychotic_T3M4` | Number | 1, 2 | `000react` | `000react` | Picks lines in `000react` |
| 798 | `000_R_Good_T3M4` | Number | 1, 2 | `000react` | `000react` | Picks lines in `000react` |
| 799 | `000_R_Psychotic_Han` | Number | 0–2 | `000react` | `000react` | Picks lines in `000react` |
| 800 | `000_R_Good_Han` | Number | 0–3 | `000react` | `000react` | Picks lines in `000react` |
| 801 | `000_R_Cunning_Han` | Number | 1 | `000react` | `000react` | Picks lines in `000react` |
| 803 | `000_Hand_Finale` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 804 | `000_Kreia_Hand_Mom` | Number | 1–5 | `handmaiden`, `kreia` | `handmaiden`, `kreia` | Picks lines in `handmaiden`, `kreia` |
| 807 | `000_Hand_Trial` | Number | 1 | `handmaiden` | `handmaiden` | Picks lines in `handmaiden` |
| 808 | `000_Kreia_Dark_React` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 809 | `000_Kreia_Good_React` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 810 | `000_Kreia_Visas_Intro` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 811 | `000_Kreia_Influence` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 812 | `000_Last_Jedi_Kill` | Number | 1–3 | `lrn_form` | `kreia` | Picks lines in `kreia` |
| 813 | `000_Jedi_Killed` | Number | counts up | `lrn_form` | `disciple`, `lrn_form` | Picks lines in `disciple` |
| 814 | `000_Kreia_Questions` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 815 | `000_Kreia_Hanharr` | Number | 1, 2 | `kreia` | `hanharr`, `kreia` | Picks lines in `kreia`, `hanharr` |
| 816 | `000_Visas_Duel` | Number | – | – | `kreia` | Picks lines in `kreia`. Never set: always 0 |
| 817 | `000_Visas_Master` | Number | 1 | `visasmarr` | `kreia` | Picks lines in `kreia` |
| 818 | `000_Visas_Sac_React` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 819 | `000_Kreia_React_Hand` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 820 | `000_Kreia_Sight` | Number | 1–3 | `kreia` | `kreia`, script `c_vis_sight` (003ebo) | Picks lines in `kreia` |
| 821 | `000_Skill_Best_Quest` | Number | 1–8 | `kreia` | – | Never read |
| 822 | `000_Skill_Worst_Quest` | Number | 1–8 | `kreia` | `kreia` | Picks lines in `kreia` |
| 823 | `000_Skill_Best_Set` | Number | – | – | – | **Unused** |
| 824 | `000_Kreia_Skill` | Number | 1, 2 | `kreia` | `kreia` | Picks lines in `kreia` |
| 825 | `000_Kreia_Lightsaber` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 826 | `000_Kreia_Revan` | Number | 1, 2 | `kreia` | `kreia` | Picks lines in `kreia` |
| 827 | `000_Kreia_Atris` | Number | – | – | `kreia` | Picks lines in `kreia`. Never set: always 0 |
| 828 | `000_Kreia_Sith` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 830 | `000_Hanharr_Debt` | Number | 1, 2 | `hanharr` | `hanharr`, `kreia` | Picks lines in `hanharr`, `kreia` |
| 831 | `000_Kreia_Nature` | Number | – | – | `kreia` | Picks lines in `kreia`. Never set: always 0 |
| 832 | `000_Kreia_Taught_Rev` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 833 | `000_Kreia_Revan_XP` | Number | 1 | `kreia` | `kreia` | Picks lines in `kreia` |
| 834 | `000_Kreia_Movie` | Number | 1, 2 | `kreia` | `kreia` | Picks lines in `kreia` |
| 835 | `000_Mira_Good_React` | Number | 1 | `mira` | `mira` | Picks lines in `mira` |
| 836 | `000_Mira_Dark_React` | Number | 1 | `mira` | `mira` | Picks lines in `mira` |
| 837 | `000_Mira_Jedi` | Number | 1–5 | `mira`, `miratch` (301nar) | `mira`, script `k_kreiatouch` (301nar) | **1**: starts conversation `MiraTch`, `KreiaTch`; changes the party. Picks lines in `mira`. See the value guide |
| 838 | `000_Mira_Questions` | Number | 0, 1 | `mira` | `mira` | Picks lines in `mira` |
| 839 | `000_Mira_Dxun` | Number | 1 | `mira` | `mira` | Picks lines in `mira` |
| 840 | `000_Mira_Cooped` | Number | 1 | `mira` | `mira` | Picks lines in `mira` |
| 841 | `000_Talk_Mira_Nar_XP` | Number | 1, 2 | `mira` | `mira` | Picks lines in `mira` |
| 842 | `000_Talk_Mira_Hanharr` | Number | 1–5 | `mira` | `mira` | Picks lines in `mira` |
| 843 | `000_Mira_Family` | Number | 1, 2 | `mira` | `mira` | Picks lines in `mira` |
| 844 | `000_Mira_Malachor_XP` | Number | 1 | `mira` | `mira` | Picks lines in `mira` |
| 845 | `000_Hanharr_Fake_Dead` | Number | – | – | `mira` | Picks lines in `mira`. Never set: always 0 |
| 846 | `000_Hanharr_Slave_Rea` | Number | – | – | – | **Unused** |
| 848 | `000_Disc_Dark_React` | Number | 1 | `disciple` | `disciple` | Picks lines in `disciple` |
| 849 | `000_Disc_Good_React` | Number | 1 | `disciple` | `disciple` | Picks lines in `disciple` |
| 850 | `000_Disc_Heal_Evil_XP` | Number | 1 | `disciple` | `disciple` | Picks lines in `disciple` |
| 851 | `000_Disc_Heal_Good_XP` | Number | 1 | `disciple` | `disciple` | Picks lines in `disciple` |
| 852 | `000_Disc_Meditate` | Number | 1 | `disciple` | `disciple` | Picks lines in `disciple` |
| 853 | `000_Disciple_Job` | Number | 1 | `disciple` | `disciple` | Picks lines in `disciple` |
| 854 | `000_Disciple_Job_XP` | Number | 1 | `disciple` | `disciple` | Picks lines in `disciple` |
| 855 | `000_Disc_Republic_XP` | Number | 1 | `disciple` | `disciple` | Picks lines in `disciple` |
| 856 | `000_Disc_Padawan` | Number | 1, 2, 4, 5 | `disciple` | `disciple` | Picks lines in `disciple` |
| 857 | `000_Disc_Jedi_React` | Number | 1, 2 | `disciple` | `disciple` | Picks lines in `disciple` |
| 858 | `000_Disc_Medic` | Number | 1, 2 | `disciple` | `disciple` | Picks lines in `disciple` |
| 860 | `000_Disc_Jedi_Prob` | Number | 1, 2 | `disciple` | `disciple` | Picks lines in `disciple` |
| 861 | `000_Disc_End_1` | Number | 1, 2 | `disc_enc` (610dan), `disciple` | `disciple` | Picks lines in `disciple` |
| 862 | `000_Disc_Record` | Number | 1–5 | `disciple` | `disciple` | Picks lines in `disciple` |
| 863 | `000_Visas_Health` | Number | 1, 2 | `visasmarr` | `visasmarr` | Picks lines in `visasmarr` |
| 865 | `000_Visas_Bring` | Number | 1 | `visasmarr` | `visasmarr` | Picks lines in `visasmarr` |
| 866 | `000_Visas_Questions` | Number | 1 | `visasmarr` | `visasmarr` | Picks lines in `visasmarr` |
| 867 | `000_Visas_End` | Number | 1 | `visasmarr` | `visasmarr` | Picks lines in `visasmarr` |
| 868 | `000_Visas_Sight` | Number | 1, 2 | `visasmarr` | `visasmarr` | Picks lines in `visasmarr` |
| 869 | `000_Visas_World` | Number | 1 | `visasmarr` | `visasmarr` |  |
| 872 | `000_HK47_Light_React` | Number | 1, 2 | `hk47` | `hk47` | Picks lines in `hk47` |
| 873 | `000_HK47_Dark_React` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 874 | `000_HK47_Good_Retort` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 875 | `000_HK47_Turret` | Number | – | – | – | **Unused** |
| 876 | `000_HK47_PC_Past` | Number | 1, 2 | `hk47` | `hk47` | Picks lines in `hk47` |
| 877 | `000_HK47_Kill_Jedi` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 878 | `000_HK47_HK50` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 879 | `000_HK47_Hold` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 881 | `000_HK_Droid_Function` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 882 | `000_HK47_Level` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 883 | `000_HK47_Sensor` | Number | 1, 2 | `hk47` | `hk47` | Picks lines in `hk47` |
| 884 | `000_HK47_Malachor` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 885 | `000_HK47_Murder` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 886 | `000_HK47_Jedi_XP` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 887 | `000_HK47_Jedi_XP2` | Number | 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 888 | `000_HK_Ques_Switch` | Number | 0, 1 | `hk47` | `hk47` | Picks lines in `hk47` |
| 898 | `000_T3_Message` | Number | 1, 2 | `t3m4` | `t3m4`, script `c_t3_message_0` (003ebo) | Picks lines in `t3m4` |
| 899 | `000_T3_Lvl_Damage` | Number | 1 | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 901 | `000_T3_Jedi_Masters` | Number | 1 | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 902 | `000_T3_Ebon_Hawk_Q` | Number | 1 | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 903 | `000_T3_Friend` | Number | 1 | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 904 | `000_T3_Hawk_Response` | Number | 1 | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 905 | `000_BAO_CLAWS` | Boolean | FALSE, TRUE | `baodur` | `baodur` | Picks lines in `baodur` |
| 907 | `000_T3_Repair` | Number | 2–4, counts up | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 908 | `000_T3_Computer` | Number | 3, counts up | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 911 | `000_HK_Found` | Number | 1–3 | `drdparts` (003ebo), `t3m4` | `drdparts` (003ebo), `t3m4` | Picks lines in `t3m4`, `drdparts` |
| 912 | `000_T3_Why_Me` | Number | 1 | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 913 | `000_T3_Old_Friend` | Number | 1 | `t3m4` | `t3m4` | Picks lines in `t3m4` |
| 914 | `000_Goto_Questions` | Number | 0–2 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 915 | `000_Goto_Questions_2` | Number | 0, 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 919 | `000_Goto_Crimes` | Number | counts up | `borna` (301nar), `drdplay` (306nar), `guron` (301nar), `lupo` (301nar) and 4 more | `drdplay` (306nar), `g0t0`, `t3m4`, `visquis` (301nar) | Picks lines in `g0t0` |
| 926 | `000_Goto_Swoop` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 927 | `000_Goto_Jekk` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 928 | `000_Goto_Ware` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 929 | `000_Goto_Pazaak` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 930 | `000_Goto_Bith` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 931 | `000_Goto_Confront` | Number | counts up | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 932 | `000_Goto_Hutts` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 934 | `000_Goto_Skills` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 935 | `000_Goto_Paid` | Number | 1, 2 | `g0t0` | `g0t0`, script `c_global_goto_eq` (003ebo) | Picks lines in `g0t0` |
| 936 | `000_Goto_Paid_Dan` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 937 | `000_Goto_Paid_Ond` | Number | 1 | `g0t0` | `g0t0` | Picks lines in `g0t0` |
| 939 | `000_Hanharr_Good_Rea` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 940 | `000_Hanharr_Dark_Rea` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 941 | `000_Hanharr_Hunt` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 942 | `000_Han_Shadowlands` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 944 | `000_Han_Shackles` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 945 | `000_Hanharr_People` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 946 | `000_Hanharr_Wars` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 947 | `000_Han_Mira_Per` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 949 | `000_Han_Mira_Awa` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 955 | `000_Hanharr_Mira` | Number | 1, 2 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 956 | `000_Hanharr_Jeedai` | Number | 1 | `hanharr` | `hanharr` | Picks lines in `hanharr` |
| 959 | `000_Hanharr_Massacre` | Number | 1 | `vossk` (301nar) | `hanharr` | Picks lines in `hanharr` |
| 960 | `000_Visas_Love` | Number | 1, 2 | `visasend` (006ebo), `visasmarr` | `904kreia` (904mal), `visasmarr` | Picks lines in `visasmarr`, `904kreia` |
| 975 | `000_Atris_Dead` | Number | – | – | `t3m4` | Picks lines in `t3m4`. Never set: always 0 |
| 979 | `000_Atriscs1` | Number | 1, 2 | script `k_262_enter` (262tel), script `k_sup_galaxymap` | script `k_262_enter` (262tel), script `k_sup_galaxymap` | **2**: starts conversation `atriscs1`; spawns `p_kreia002`, `atriscut`, `sister1cut` +1; removes `Handmaiden`, `Sister1`, `Sister2` +5 |
| 994 | `000_Hand_Love` | Number | – | – | `904kreia` (904mal) | Picks lines in `904kreia`. Never set: always 0 |

### Ebon Hawk

59 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 14 | `ebo_num_fighters` | Number | – | – | – | **Unused** |
| 15 | `ebo_turret_done` | Boolean | – | – | – | **Unused** |
| 72 | `001EBO_Cockpit_Door` | Number | 1 | `comcon` (001ebo) | `comcon` (001ebo), `pilotdr` (001ebo) | Picks lines in `pilotdr` |
| 82 | `001EBO_BEEN_T3_M4` | Number | 1 | script `a_bet3m4` (001ebo) | script `a_bet3m4` (001ebo) | **0**: changes the party; spawns `c_medbaypc`; removes |
| 134 | `003EBO_Atton_Talk` | Number | 2–6, 20 | `003atton` (003ebo), `003kreia` (003ebo), `3cfd` (262tel) | `003atton` (003ebo), `003disci` (003ebo), `003kreia` (003ebo), `atthand` (003ebo) and 38 more | **0**: sets `CUT_FIRST_ATTON`, `003EBO_CLEANUP_VISAS`, `003EBO_VISAS_ARRIVES` +49. **at most 4**: starts conversation `galaxy`. **over 4**: changes galaxy map destinations; starts conversation `galaxy`, `galaxy2`. Picks lines in `003atton`, `003kreia`, `atton` and 1 more. See the value guide |
| 183 | `003EBO_Hatch` | Number | 1, from the dialogue | `ratrin` (301nar), script `a_sethatch2` (004ebo) | script `a_ebo003_load` (003ebo) | **1**: spawns `inveb001` |
| 223 | `001EBO_Movie` | Number | 1 | script `a_bet3m4` (001ebo) | script `a_bet3m4` (001ebo) | **0**: starts conversation `intro`; plays movie `permov01` |
| 258 | `003EBO_PC_Lightsaber` | Number | 0–9 | `003atton` (003ebo), `3cfd` (262tel) | `3cfd` (262tel), `atris` (262tel), `holorec` (950cor), script `a_createpcsaber2`† (262tel) |  |
| 259 | `003EBO_PC_Hilt` | Number | 0–2 | `003atton` (003ebo), `3cfd` (262tel) | `3cfd` (262tel), `atris` (262tel), `holorec` (950cor), script `a_createpcsaber2`† (262tel) |  |
| 392 | `003EBO_Atton_Hand` | Number | 0, 1 | `atthand` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 452 | `003EBO_HANHARR_MOVE` | Boolean | FALSE, TRUE | `hanharr` | `hanharr`, script `k_oei_userdef` | **FALSE**: sets local flags. **TRUE**: sets local flags. Picks lines in `hanharr` |
| 453 | `003EBO_T3M4_MOVE` | Boolean | FALSE, TRUE | `t3m4` | `t3m4`, script `k_oei_userdef` | **FALSE**: sets local flags. **TRUE**: sets local flags. Picks lines in `t3m4` |
| 454 | `003EBO_REMOTE_MOVE` | Boolean | FALSE, TRUE | `remote` | `remote`, script `k_oei_userdef` | **FALSE**: changes sounds or music; sets local flags. **TRUE**: changes sounds or music; sets local flags. Picks lines in `remote` |
| 533 | `005_FIRST_ENTER` | Boolean | TRUE | script `k_005_enter` (005ebo) | script `k_005_enter` (005ebo) |  |
| 544 | `001EBO_HyperDrive` | Number | 1, 2 | `cmp_fix` (002ebo), `hyper` (001ebo) | `cmp_fix` (002ebo), `eng_port` (001ebo), `glxy_map` (001ebo) | Picks lines in `cmp_fix`, `glxy_map`, `eng_port` |
| 555 | `001EBO_End` | Number | 1 | `hyper` (001ebo), `intro` (001ebo), `outro` (001ebo) | `hyper` (001ebo) | Picks lines in `hyper` |
| 556 | `001EBO_Movie_End` | Number | 1 | `intro` (001ebo), `outro` (001ebo), script `k_sup_galaxymap` | `intro` (001ebo), `outro` (001ebo) | **0**: plays movie `permov02` |
| 557 | `003EBO_BACKGROUND` | Number | 0–10 | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 44 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 40 more | **1**: moves the player to `201TEL`, `262TEL`; plays movie `HypMov01`, `TelMov02`; sets `000_Atriscs1`, `000_Siscut1`. **3**: moves the player to `201TEL`, `262TEL`; plays movie `HypMov01`, `NarMov02`; sets `003EBO_RETURN_DEST`, `301_INTRO_SCENE`, `701_FIRST_SCENE` +3. **6**: moves the player to `201TEL`, `262TEL`; plays movie `HypMov01`, `KorMov02`; sets `701_FIRST_SCENE`, `003EBO_RETURN_DEST`, `701_INTRO_SCENE` +2. **8**: changes galaxy map destinations; plays movie `HypMov01`. **10**: changes galaxy map destinations. 4 more cases. See the value guide |
| 558 | `003EBO_RETURN_DEST` | Number | 1–9 | `attond` (003ebo), `ebonhawk` (262tel), script `a_setup_ebo` (262tel), script `k_003start` (003ebo) and 2 more | `003atton` (003ebo), script `check_party_gui` (003ebo), script `tr_leave_ehawk` (003ebo, 004ebo) | **4**: starts conversation `galaxy2`; changes the party. **6**: changes the party. See the value guide |
| 561 | `003_PARTY_SPAWN` | Boolean | FALSE, TRUE | script `check_party_gui` (003ebo), script `k_003ebo_enter` (003ebo) | script `k_003ebo_enter` (003ebo) | **TRUE**: starts conversation `003Atton`, `003Disci`, `Attkreia` +33; spawns `visascut`; removes `VisasBed`, `VisasCut` |
| 562 | `001EBO_3CFD_Inf` | Number | 4, 6, counts down, counts up | `3cfd` (001ebo, 002ebo) | `3cfd` (001ebo, 002ebo) | Picks lines in `3cfd` |
| 563 | `003EBO_Disciple_Atton` | Number | 0–4 | `003disci` (003ebo), `attkreia` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 38 more | Picks lines in `hk47`, `003disci`, `hanharr` and 1 more |
| 564 | `003EBO_Handmaid_Fight` | Number | 1 | `handmaiden`, script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 565 | `003EBO_Goto_HK47` | Number | 0, 1 | `g0t0hk47` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 566 | `003EBO_Atton_End` | Number | 1, 2 | `attkreia` (003ebo), `atton`, script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 36 more | Picks lines in `attkreia`, `atton` |
| 567 | `003EBO_G0t0_Remote` | Number | 0, 1 | `g0t0rem1` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | Picks lines in `g0t0rem1` |
| 568 | `003EBO_Visas_Hand` | Number | 0–3 | `krehand2` (003ebo), `krehand` (003ebo), `vishand` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 39 more | Picks lines in `hk47`, `handmaiden`, `hanharr` and 1 more |
| 569 | `003EBO_Mira_Hand` | Number | 0, 1 | `mirvisha` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 570 | `003EBO_T3_Holo_Seq` | Number | 1, 2 | `kreia`, `t3m4`, script `a_setup_cs` (301nar) | `kreia`, `t3m4` | Picks lines in `kreia`, `t3m4` |
| 578 | `003EBO_HK47_T3` | Number | 0, 1 | `hk47t3m4` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 36 more | Picks lines in `hk47` |
| 579 | `003EBO_Kreia_Disciple` | Number | 0–3 | `kredisc1` (003ebo), `kredisc2` (003ebo), `kredisc3` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 580 | `003EBO_Disciple_Event` | Number | 0–3 | `disc1` (003ebo), `disc2` (003ebo), `disc3` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 582 | `003EBO_Bao_Kreia` | Number | – | – | – | **Unused** |
| 583 | `003EBO_Meditate_Event` | Number | 1 | `disc4` (003ebo) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 584 | `003EBO_Disciple_Med` | Number | 1 | `disciple`, script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 585 | `003EBO_T3_Atton` | Number | 1, 2 | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `attt3` (003ebo) | Picks lines in `attt3` |
| 586 | `003EBO_T3_Pazaak` | Number | 1 | `attt3` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | Picks lines in `attt3` |
| 589 | `002EBO_Door_Override` | Number | 1 | `door_ovr` (002ebo) | script `a_bet3m4` (001ebo) |  |
| 604 | `002EBO_Has_Mine` | Number | 0, 1 | script `a_got_mine` (001ebo, 002ebo), script `a_no_mines` (001ebo, 002ebo), script `k_getitem` (001ebo) | script `a_got_mine` (002ebo), script `a_no_mines` (001ebo) | **0**: journal `tutorial_fix_ebo 30` |
| 606 | `003_cutscene_mode` | Boolean | FALSE, TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 38 more | **FALSE**: changes sides; starts or stops a fight; repositions characters. **TRUE**: starts conversation `003Atton`, `003Disci`, `Attkreia` +33; spawns `visascut`; removes `VisasBed`, `VisasCut` |
| 664 | `003EBO_Hand_Fight` | Number | 1, 7, counts up | `handmaiden`, script `k_inc_handfight` (003ebo) | `handmaiden`, script `k_inc_handfight` (003ebo) | Picks lines in `handmaiden` |
| 667 | `003EBO_ATTON_T3_START` | Number | 1, 2 | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 36 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 668 | `003EBO_T3_Disciple` | Number | 0, 1 | `t3disc` (003ebo), script `a_setup_cs` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 671 | `003EB_MAND_EBON` | Boolean | TRUE | `mand1` (003ebo), `mand2` (003ebo) | `mand1` (003ebo), `mand2` (003ebo) | Picks lines in `mand1`, `mand2` |
| 677 | `003EBO_G0T0_BAO_2` | Number | 1, 2 | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 681 | `003_CHECK_CUTSCENES` | Boolean | – | – | – | **Unused** |
| 716 | `003EBO_VISAS_ARRIVES` | Boolean | FALSE, TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 36 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 761 | `001EBO_Rumble` | Number | 1 | `intro` (001ebo), `outro` (001ebo) | script `a_bet3m4` (001ebo) |  |
| 783 | `003EBO_ATTDISC_COUNT` | Number | 1, 2 | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 793 | `001EBO_Sensor_Balls` | Number | – | – | – | **Unused** |
| 805 | `001EBO_3CFD_Repaired` | Number | – | – | – | **Unused** |
| 963 | `003_Kreia_Train` | Number | 1 | `003kreia` (003ebo) | `003kreia` (003ebo) | Picks lines in `003kreia` |
| 964 | `003_Kreia_History` | Number | 1 | `003kreia` (003ebo) | `003kreia` (003ebo) | Picks lines in `003kreia` |
| 972 | `003_IN_COMBAT` | Number | 0, 1 | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 36 more | `003atton` (003ebo), script `k_003ebo_enter` (003ebo), script `tr_leave_ehawk` (003ebo) | **0**: starts conversation `003Atton`, `003Disci`, `Attkreia` +33; spawns `visascut`; removes `VisasBed`, `VisasCut`. **1**: starts conversation `galaxy` |
| 976 | `003EBO_Atton_Response` | Number | 1 | `003kreia` (003ebo) | `003kreia` (003ebo) | Picks lines in `003kreia` |
| 986 | `003EBO_Atton_Care` | Number | 1 | `003atton` (003ebo) | `003atton` (003ebo) | Picks lines in `003atton` |
| 987 | `003_ENTER_COUNT` | Number | – | – | – | **Unused** |
| 992 | `003EBO_CLEANUP_VISAS` | Boolean | FALSE, TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 34 more | **TRUE**: changes the party |
| 993 | `006EBO_Visas_Love` | Number | – | – | – | **Unused** |

### Peragus and the Harbinger

81 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 47 | `101PER_Know_Sedatives` | Number | 1 | `medlog` (101per) | `101atton` (101per), `101kreia` (101per), `hk50` (101per, 103per), `medlog` (101per) and 1 more | **0**: gives XP. Picks lines in `101atton`, `101kreia`, `hk50` |
| 48 | `101PER_Talk_Kreia` | Number | 1 | `101kreia` (101per), script `a_tlkkre` (103per) | `101kreia` (101per) | Picks lines in `101kreia` |
| 49 | `101PER_Sion_Arrives` | Number | 1 | `3cfd` (101per, 102per +4), script `a_setsion` (104per, 154har +1), script `tr_sion_arrives` (101per) | `101kreia` (101per), `104door` (103per), `3cfd` (106per), `dockoff` (106per) and 21 more | **at most 0**: starts conversation; plays a room animation; repositions characters. **over 0**: plays a room animation. **1**: spawns `n_sithsoldier001`; removes `sithassassin`; switches the controlled character. Picks lines in `hangterm`, `101kreia`, `104door` and 6 more |
| 50 | `101PER_Know_Adm_Code` | Number | 1, 2 | `101atton` (101per), `3cfd` (101per, 102per +3), script `a_setcode` (106per), script `tr_sion_arrives` (101per) and 1 more | `admlog` (101per), script `c_chkcode` (102per, 103per +2), script `k_attontlk2` (101per), script `c_chkcodelt2`† (101per, 102per +2) | **0**: starts conversation `101Atton`. Picks lines in `admlog` |
| 51 | `101PER_Talk_Atton` | Number | 1 | `101atton` (101per), script `a_attontlkjmp`†, script `a_tlkatt`† (101per) | `101atton` (101per) | Picks lines in `101atton` |
| 52 | `101PER_Revan_End` | Number | 0, 1 | `101atton` (101per), `3cfd` (151har) | `003kreia` (003ebo), `201shu` (201tel), `222mand` (222tel), `222tel` (851nih) and 21 more | **0**: spawns `222_carth`, `carth_holo`, `p_disciple` +4; starts conversation `bastila`. **1**: moves the player to `907MAL`; spawns `rep_gen`, `p_Carth002`, `p_bastilla002` +1; plays movie `HypMov01`, `MalMov07`, `MalMov08` +1. Picks lines in `t3m4`, `003kreia`, `mand_cs1` and 16 more. See the value guide |
| 53 | `101PER_Revan_Sex` | Number | 0, 1 | `101atton` (101per) | `003kreia` (003ebo), `650jedi` (650dan), `852mand` (851nih), `904kreia` (904mal) and 18 more | **0**: spawns `p_bastilla001`, `p_bastilla002`. **1**: spawns `p_Carth002`, `p_Carth001`. Picks lines in `t3m4`, `carthend`, `kreia` and 18 more. See the value guide |
| 54 | `101PER_Open_Hatch` | Number | 1 | `101atton` (101per), `3cfd` (101per), script `a_sethatch` (201tel), script `a_opnhatch`† (101per, 103per) | `3cfd` (101per), `admlog` (101per), `shftcon` (105per), script `c_chkhatch` (001ebo, 102per +3) and 1 more | Picks lines in `admlog`, `shftcon`, `3cfd` |
| 55 | `103PER_Talk_HK50` | Number | 1 | script `a_tlkhk50` (101per, 103per) | `101atton` (101per), `102exit` (103per), `emrhatch` (101per), `hk50` (103per) and 3 more | **0**: starts conversation. Picks lines in `101atton`, `emrhatch`, `hk50` |
| 56 | `103PER_Airlock_Code` | Number | 1, 2 | `3cfd` (103per), `airlock` (103per), `drocon` (103per), `voice` (103per) and 2 more | `drocon` (103per), script `c_chkaircode0` (152har), script `c_chkaircode` (152har), script `c_chkaircodelt2`† (103per) | Picks lines in `drocon` |
| 57 | `105PER_Shift_Console` | Number | 1 | `deccon` (106per), `shftcon` (105per), script `a_setshftcon` (151har, 152har +1) | `shftcon` (105per), script `c_chkshftcon` (106per, 151har +1) | Picks lines in `shftcon` |
| 58 | `105PER_Poison_Gas` | Number | 1 | `shftcon` (105per), script `a_setgas` (106per) | `shftcon` (105per), script `a_gas_dmg` (105per) | Picks lines in `shftcon` |
| 59 | `105PER_Dorm_Door` | Number | 1 | `shftcon` (105per), script `a_set105dr` (106per) | `shftcon` (105per), script `c_chk105dr0` (106per), script `c_chk105dr`† (105per) | Picks lines in `shftcon` |
| 60 | `105PER_Admin_Console` | Number | 1, 2 | `3cfd` (101per), `turbocon` (105per), script `a_set101code2` (106per, 201tel), script `a_set101code`† (105per) | script `c_chk101code0`† (105per, 106per), script `c_chk101code1`† (101per, 105per +1), script `c_chk101code2`† (101per, 106per), script `c_chk101code`† (105per) |  |
| 61 | `151HAR_Nav_Comp_Fixed` | Number | 1 | `navcom` (151har), script `a_fixnav` (105per, 154har) | `navcom` (151har), script `c_chkfixnav` (105per, 152har +1) | Picks lines in `navcom` |
| 62 | `151HAR_Asteroid_Chart` | Number | 1 | `navcom` (151har), script `a_setastcht` (105per, 152har +1) | `navcom` (151har), script `c_chkastcht0` (105per, 152har +1) | Picks lines in `navcom` |
| 63 | `152HAR_Engine_Door` | Number | 1 | `engcon` (153har) | `engcon` (153har) | Picks lines in `engcon` |
| 64 | `152HAR_Main_Door` | Boolean | – | – | – | **Unused** |
| 65 | `152HAR_Maint_Door` | Number | 1 | `maincon` (153har) | `maincon` (153har) | Picks lines in `maincon` |
| 66 | `152HAR_Maint_Console` | Number | 1 | `maincon` (153har) | `maincon` (153har) | Picks lines in `maincon` |
| 67 | `106PER_Decon_Door` | Number | 1, 2 | `deccon` (106per) | `deccon` (106per), script `a_gas_dmg2` (106per), script `c_chk106dr0`† (106per) | **2**: spawns `gasvent1`. Picks lines in `deccon` |
| 68 | `101PER_Morgue_Door` | Number | 1 | `medlog` (101per) | `medlog` (101per), script `c_chkmor`† (101per) | Picks lines in `medlog` |
| 69 | `101PER_HK50_Spawned` | Number | 1 | script `a_spawnhk50` (101per) | script `a_spawnhk50` (101per) |  |
| 70 | `101PER_Kreia_Spawn` | Number | 2–4 | `3cfd` (101per), script `a_door105per` (101per), script `a_setkrespaw` (201tel), script `a_setkrespwn` (101per) and 2 more | script `a_door105per` (101per), script `a_setkrespwn` (101per), script `a_spawnkreia1` (101per), script `a_spawnkriea2` (101per) | **0**: starts conversation `101kreia`; spawns `p_kreia002`; removes `kreia_corpse`. **1**: starts conversation `101kreia`; repositions characters. **under 3**: spawns `p_kreia`; removes `kreia`. **under 4**: starts conversation `101Kreia` |
| 71 | `152HAR_Sion_Spawn` | Number | 1 | script `a_sionspawn` (153har) | `153sion` (153har), script `a_sionspawn` (153har) | **0**: starts conversation `153Sion`; spawns `n_darthsion`; changes sides `n_darthsion`. Picks lines in `153sion` |
| 78 | `101PER_Spawn_Ass1` | Number | 1 | script `t_spawnass1` (101per), script `k_recspawn1`† (301nar) | script `t_spawnass1` (101per), script `k_recspawn1`† (301nar) | **0**: switches encounters |
| 79 | `101PER_Spawn_Ass2` | Number | 1 | script `t_spawnass2` (101per) | script `t_spawnass2` (101per) | **0**: switches encounters |
| 80 | `101PER_Spawn_Ass3` | Number | 1 | script `t_spawnass3` (101per) | script `t_spawnass3` (101per) | **0**: switches encounters |
| 83 | `101PER_Med_Log` | Number | 0–6 | `admlog` (101per), `drocon` (103per), `hangterm` (103per, 106per), `medlog` (101per) and 3 more | `admlog` (101per), `admoff` (101per), `dockoff` (106per), `drocon` (103per) and 10 more | Picks lines in `mainoff`, `secoff`, `medoff` and 7 more. See the value guide |
| 86 | `101PER_XP_Sedatives` | Number | 1 | `3cfd` (103per), `medlog` (101per) | `3cfd` (103per), `drocon` (103per), `medlog` (101per), script `c_chksedterm` (152har) | **0**: gives XP. Picks lines in `medlog`, `drocon` |
| 94 | `101PER_Atton_Joined` | Number | 1 | `a_party_test` (153har), `hk50` (101per), `test` (302nar) | `atton`, `attondem`, script `k_hen_attondlg` | Picks lines in `attondem`, `atton` |
| 95 | `101PER_Kreia_Joined` | Number | 1 | `101kreia` (101per), `a_party_test` (153har) | `kreia`, script `a_hintkreia` (101per), script `k_hen_kreiadlg` | Picks lines in `kreia` |
| 96 | `151HAR_Kreia_Mission` | Number | 1, 2 | `151kreia` (151har), script `a_kreiafordlg151` (151har, 154har) | script `a_kreiafordlg151` (151har, 154har), script `c_chkkremis`† | **0**: starts conversation `151Kreia` |
| 97 | `152HAR_Atton_Fuel` | Number | 1, 2 | script `a_attfueldlg` (153har), script `a_setattfuel2`† (101per) | `153atton` (153har), script `a_attfueldlg` (153har) | **0**: starts conversation `153Atton`. Picks lines in `153atton` |
| 98 | `101PER_HvyLaser_Spawn` | Number | 1 | script `a_chkgrdhvylsr`† (101per) | script `a_chkgrdhvylsr`† (101per) | **0**: gives items `heavymininglaser`. Only in scripts nothing runs |
| 99 | `101PER_Kreia_Res1` | Number | 1, 5 | `101kreia` (101per), `902mira` (902mal) | `101kreia` (101per), `904kreia` (904mal) | Picks lines in `904kreia`, `101kreia` |
| 100 | `101PER_Kreia_Res2` | Number | 1 | `101kreia` (101per) | `101kreia` (101per) | Picks lines in `101kreia` |
| 101 | `101PER_Kreia_Telepath` | Number | 1 | `emrhatch` (101per), `grdrmdr` (101per), `prsndoor` (101per) | `101kreia` (101per), script `k_attontlk` (101per) | **1**: starts conversation `101atton`. Picks lines in `101kreia` |
| 102 | `102PER_Atton_Com` | Number | 1 | script `a_attspch3` (102per) | script `a_attspch3` (102per) |  |
| 106 | `101PER_Republic_ID` | Number | 1 | `admoff` (101per), script `a_setshipid`† (201tel) | `201yima` (201tel), `202drdt` (202tel), script `c_chkshipid` (201tel) | Picks lines in `201yima`, `202drdt` |
| 107 | `101PER_Republic_Jedi` | Number | 1 | `admoff` (101per) | – | Never read |
| 112 | `105PER_T3_End` | Number | 1, 2 | `3cfd` (101per, 103per), `hk50amb` (103per), `hk50ambpc` (103per), script `a_101perjump` (106per) and 3 more | `101atton` (101per), script `a_endgame` (106per), script `a_hatchopen` (101per) | **1**: starts conversation `101Atton`. Picks lines in `101atton` |
| 114 | `PER_TURNINTO_T3M4` | Boolean | FALSE, TRUE | `101t3m4` (101per), `3cfd` (101per, 103per), `hk50amb` (103per), `hk50ambpc` (103per) and 5 more | script `a_fadeonload` (101per, 106per), script `a_hatchopen` (101per), script `a_transformt3m4` (106per) | **TRUE**: removes `t3m4`; changes the party; switches the controlled character |
| 116 | `106PER_Hang_Comp` | Number | 1 | `hangterm` (103per, 106per) | `hangterm` (103per, 106per) | Picks lines in `hangterm` |
| 122 | `101PER_Atton_Intro_1` | Number | 1 | script `a_setattintres1`† | `101atton` (101per), script `c_chkattintres1`†, script `c_chkattintres23`† | Picks lines in `101atton` |
| 123 | `101PER_Atton_Intro_2` | Number | 1 | `101atton` (101per) | `101atton` (101per), script `c_chkattintres23`†, script `c_chkattintres2`† | Picks lines in `101atton` |
| 124 | `101PER_Atton_Intro_3` | Number | 1 | `101atton` (101per) | `101atton` (101per), script `c_chkattintres23`†, script `c_chkattintres3`† | Picks lines in `101atton` |
| 125 | `101PER_Atton_Intro_4` | Number | – | – | – | **Unused** |
| 126 | `101PER_Know_Exchange` | Number | 1 | `101atton` (101per) | `101atton` (101per) | Picks lines in `101atton` |
| 127 | `101PER_Exchange_Warn` | Number | 1 | `101atton` (101per) | `101atton` (101per) | Picks lines in `101atton` |
| 132 | `103PER_T3_Ambush` | Number | 1, 2 | `fuelcon` (103per), script `a_creforhk50amb` (103per) | `fuelcon` (103per), script `a_creforhk50amb` (103per) | **1**: starts conversation `hk50ambpc`; repositions characters. Picks lines in `fuelcon` |
| 137 | `106PER_Peragus_End` | Number | 1 | `003atton` (003ebo) | `atris` (262tel), script `c_perend`† (201tel) | Picks lines in `atris` |
| 210 | `107PER_MG_LEFT` | Number | 25, counts down | script `a_106per_cut` (107per), script `a_hangar_timer` (107per), script `a_hangar_load`† (107per) | script `a_hangar_timer` (107per) | **over 0**: spawns `g_sithtroop008` |
| 212 | `107PER_MG_DEAD` | Number | 0, counts up | script `a_106per_cut` (107per), script `a_sith_death` (107per), script `k_sith_death` (005ebo), script `a_hangar_load`† (107per) | `turend` (107per), script `a_hangar_timer` (107per), script `a_sith_death` (107per), script `k_sith_death` (005ebo) and 1 more | **at least 25**: starts conversation `turend`. **under 25**: starts conversation `turend`. Picks lines in `turend` |
| 213 | `107PER_MG_EBON` | Number | 0, counts down, counts up | script `a_106per_cut` (107per), script `a_sithexit` (107per), script `k_sith_death` (005ebo), script `a_hangar_load`† (107per) | script `a_hangar_timer` (107per), script `a_sith_bark` (005ebo), script `a_sith_spawn` (005ebo), script `a_sithexit` (107per) and 1 more | **at least 1**: spawns `g_sithtroop008`. **at most 1**: moves the player to `107PER`; switches the controlled character. **at least 2**: spawns `g_sithtroop008`. **at least 3**: spawns `g_sithtroop008`. **at least 4**: spawns `g_sithtroop008`. 4 more cases |
| 214 | `101PER_Switch` | Number | 0–2, from the dialogue | `admlog` (101per), `secoff` (101per), `shfcon` (102per), script `a_setswitch` (103per) | `3cfd` (101per), `admlog` (101per), script `c_chkswitch` (201tel) | Picks lines in `3cfd`, `admlog` |
| 216 | `103PER_HK50_Code` | Number | 1 | `hk50` (103per) | `101atton` (101per), `drocon` (103per), `hk50` (103per), `secter` (101per) | Picks lines in `101atton`, `hk50`, `secter` and 1 more |
| 217 | `103PER_HK50_Voice` | Number | 1 | `hk50` (103per) | `hk50` (101per, 103per) | Picks lines in `hk50` |
| 218 | `103PER_Voice_Frag_1` | Number | 0, 1, from the dialogue | `3cfd` (103per), `drocon` (103per), `hk50` (103per), `secter` (101per) and 1 more | `drocon` (103per), `hk50` (103per), `secter` (101per), script `c_chk103voicepri`† (103per, 152har) | **0**: journal `VoiceprintProtocol 40`, `VoiceprintProtocol 30`. **1**: journal `VoiceprintProtocol 50`, `VoiceprintProtocol 30`, `VoiceprintProtocol 40`. Picks lines in `drocon` |
| 219 | `103PER_Voice_Frag_2` | Number | 0, 1, from the dialogue | `3cfd` (103per), `drocon` (103per), `hk50` (103per), `secter` (101per) and 1 more | `drocon` (103per), `hk50` (103per), `secter` (101per), script `c_chk103voicepri`† (103per, 152har) | **0**: journal `VoiceprintProtocol 40`, `VoiceprintProtocol 30`. **1**: journal `VoiceprintProtocol 50`, `VoiceprintProtocol 30`, `VoiceprintProtocol 40`. Picks lines in `drocon` |
| 220 | `103PER_Voice_Frag_3` | Number | 0, 1, from the dialogue | `3cfd` (103per), `drocon` (103per), `hk50` (103per), `secter` (101per) and 1 more | `drocon` (103per), `hk50` (103per), `secter` (101per), script `c_chk103voicepri`† (103per, 152har) | **0**: journal `VoiceprintProtocol 40`, `VoiceprintProtocol 30`. **1**: journal `VoiceprintProtocol 50`, `VoiceprintProtocol 30`, `VoiceprintProtocol 40`. Picks lines in `drocon` |
| 222 | `103PER_Droid_Ambush` | Number | 1 | `3cfd` (106per), script `k_set106drdambus` (103per) | script `k_setambush` (106per) | **1**: starts conversation; spawns `g_assassindrd006`, `g_assassindrd007` |
| 224 | `101PER_Movie` | Number | – | – | – | **Unused** |
| 225 | `104PER_Flame_Exhaust` | Number | – | – | script `a_flame_enter`† (104per) | Only in scripts nothing runs |
| 251 | `105PER_Flash_Code` | Number | 1, 2 | `3cfd` (105per), `mincon` (105per), `turbocon` (105per) | `turbocon` (105per) | Picks lines in `turbocon` |
| 267 | `106PER_Droid_Ambush` | Number | 1 | script `t_spawndrd` (106per) | script `t_spawndrd` (106per) | **0**: switches encounters |
| 457 | `107PER_MG_FINISHED` | Number | 1 | script `a_hangar_timer` (107per) | script `a_106per_cut` (107per), script `a_hangar_timer` (107per) | **0**: starts conversation `106PERcut`, `turend`; sets `107PER_MG_DEAD`, `107PER_MG_EBON`, `107PER_MG_LEFT`. **1**: starts conversation `turend`; changes the party |
| 505 | `101PER_Safe_Droid` | Number | 1 | `351drd` (351nar, 352nar), `mindrd` (101per) | `351drd` (351nar, 352nar), `mindrd` (101per, 102per +2) | Picks lines in `mindrd`, `351drd` |
| 534 | `101PER_KREIA_STUNT` | Boolean | TRUE | `101kreia` (101per) | `101kreia` (101per) | Picks lines in `101kreia` |
| 571 | `103PER_T3_Spotted` | Number | 1 | `drocon` (103per) | `hk50` (103per) | Picks lines in `hk50` |
| 595 | `105PER_Heard_Code` | Number | – | – | – | **Unused** |
| 725 | `101PER_Med_Bay_Mur` | Number | 2 | `drocon` (103per) | `drocon` (103per), `hk50` (101per) | Picks lines in `hk50`, `drocon` |
| 726 | `106PER_Poison_Gas` | Number | 1 | `deccon` (106per) | `deccon` (106per), script `a_gas_dmg2` (106per), script `a_gas_dmg` (106per) | Picks lines in `deccon` |
| 732 | `101PER_Recent_History` | Number | counts up | `brfrmcon` (151har), `repcapt` (151har) | `brfrmcon` (151har), `repcapt` (151har) |  |
| 739 | `105PER_Reverse_Code` | Number | – | – | `mincon` (105per) | Picks lines in `mincon`. Never set: always 0 |
| 962 | `103PER_HK_Con` | Number | 1 | `hk50` (103per) | `hk50` (103per) | Picks lines in `hk50` |
| 965 | `101PER_Align_Check` | Number | 1, 2 | `101kreia` (101per) | script `k_aligntrig` (101per) | **1**: sets local flags. **2**: sets local flags |
| 966 | `101PER_Atton_Inter` | Number | 1 | `101atton` (101per) | `101atton` (101per) | Picks lines in `101atton` |
| 980 | `101PER_Atton_Hatch` | Number | 1 | `101atton` (101per) | `101atton` (101per) | Picks lines in `101atton` |
| 995 | `103PER_T3_Response` | Number | – | – | – | **Unused** |
| 997 | `106PER_Hangar_Door` | Number | 1 | `hangterm` (106per) | `hangterm` (106per) | Picks lines in `hangterm` |

### Telos

148 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 117 | `202TEL_Ebon_Missing` | Number | 2, from the dialogue | `202drdt` (202tel), `tempman` (202tel), script `a_setebonmiss` (201tel) | `201yima` (201tel), `202drdt` (202tel), `203atton` (203tel), `203slusk` (208tel) and 3 more | Picks lines in `207luxa`, `204habat`, `203slusk` and 3 more |
| 119 | `201TEL_Q_Yima` | Number | 1, 3 | `201yima` (201tel) | `201yima` (201tel) | Picks lines in `201yima` |
| 121 | `201TEL_Q_Gren` | Number | from the dialogue | script `a_setqgren`† (201tel) | script `c_chkqgren2`† (201tel), script `c_chkqgren`† (201tel, 203tel +2) | Only in scripts nothing runs |
| 128 | `208TEL_Q_Xu_1` | Number | from the dialogue | script `a_setqxu1`† (201tel) | script `c_chkqxu1`† (201tel) | Only in scripts nothing runs |
| 130 | `208TEL_Q_Xu_2` | Number | from the dialogue | script `a_setqxu2`† (201tel) | script `c_chkqxu2`† (201tel) | Only in scripts nothing runs |
| 131 | `208TEL_Q_Xu_3` | Number | from the dialogue | script `a_setqxu3`† (201tel) | script `c_chkqxu3`† (201tel) | Only in scripts nothing runs |
| 136 | `262TEL_Atton_Talk` | Number | 1, 2 | `262atton` (262tel), `262kreia` (262tel), `3cfd` (262tel), `handmaiden` and 1 more | `262atton` (262tel), `262kreia` (262tel), `3cfd` (262tel), `t3m4` | Picks lines in `262atton`, `t3m4`, `262kreia` and 1 more |
| 141 | `262TEL_Atris_Offer` | Number | 1 | `3cfd` (262tel), `atris` (262tel) | `262atton` (262tel), `262kreia` (262tel), `atris` (262tel), `sister` (262tel) | Picks lines in `262kreia`, `262atton`, `atris` and 1 more |
| 143 | `262TEL_CNPC_Freed` | Number | 1, from the dialogue | `262kreia` (262tel) | `003atton` (003ebo), `003disci` (003ebo), `262kreia` (262tel), `atthand` (003ebo) and 40 more | **0**: starts conversation `262Exit`. **at most 0**: starts conversation `262Kreia`. **1**: moves the player to `950COR`; starts conversation `atrissis`; spawns `atriswindcut`, `sister1wind`, `sister2wind`. Picks lines in `sister`, `262kreia` |
| 144 | `262TEL_SisTalk_Atton` | Number | 1 | `sister` (262tel) | `sister` (262tel) | Picks lines in `sister` |
| 145 | `262TEL_Hand_Relic_OK` | Number | 1 | `sister` (262tel) | `handmaiden`, `sister` (262tel) | Picks lines in `sister`, `handmaiden` |
| 146 | `262TEL_Atton_Echani` | Number | 1, 2 | `262atton` (262tel), `atton`, `sister` (262tel) | `262atton` (262tel), `atton` | Picks lines in `262atton`, `atton` |
| 147 | `262TEL_Handmaid_Jedi` | Number | 1 | `sister` (262tel) | `262kreia` (262tel) | Picks lines in `262kreia` |
| 167 | `203TEL_End_Call` | Number | 0, 1 | `203_wallt` (203tel), `203b4d4` (203tel), `203lorso` (203tel), `203tsf2a` (203tel) and 2 more | `203_wallt` (203tel), script `c_chkendcall` (208tel, 209tel) | Picks lines in `203_wallt` |
| 168 | `203TEL_Moza_Call` | Number | 0, 4, from the dialogue | `203_wallt` (203tel), `203tsf2a` (203tel), script `a_setmozacall` (204tel, 208tel +1) | `203atton` (203tel), `203lorso` (203tel), script `c_chkmozacall` (208tel, 209tel) | Picks lines in `203lorso`, `203atton` |
| 169 | `203TEL_Czerka_Call` | Number | 0–4, from the dialogue | `203_wallt` (203tel), `203b4d4` (203tel), `203lorso` (203tel), script `a_b4d4dlg_fire` (208tel, 209tel) and 1 more | `203b4d4` (203tel, 209tel), `203lorso` (203tel), script `c_chkczerkacall` (204tel, 208tel +1), script `c_czerkcallgt` (203tel, 204tel +1) | Picks lines in `203b4d4`, `203lorso` |
| 172 | `203TEL_WallT_Call` | Number | 1–5, from the dialogue | `203_wallt` (203tel), `203atton` (203tel), `203b4d4` (203tel), `203grenn` (203tel) and 3 more | `203_wallt` (203tel), `203bed` (203tel), script `c_chkwalltcall` (208tel, 209tel) | Picks lines in `203bed`, `203_wallt` |
| 173 | `202TEL_Luxa` | Number | 0–3, from the dialogue | `207luxa` (207tel), `tempman` (203tel, 208tel +1), script `a_set202luxa` (202tel) | `203thgd1` (203tel), `203thgd2` (203tel), `203thgd3` (203tel), `203thgd4` (203tel) and 3 more | Picks lines in `203thgd2`, `203thgd3`, `203thgd4` and 3 more |
| 174 | `203TEL_Habat` | Number | 1–3, 5–13 | `203b4d4` (209tel), `203slusk` (208tel), `204habat` (204tel), `mnfrm_c` (209tel) and 9 more | `203slusk` (208tel), `203thgd1` (203tel), `203thgd2` (203tel), `203thgd3` (203tel) and 9 more | **over 2**: starts conversation. **over 6**: removes `202_Luxa`, `g_gam_luxa`. **11**: starts conversation. Picks lines in `204habat`, `207luxa`, `203slusk` and 6 more. See the value guide |
| 178 | `202TEL_Falt` | Number | 1–5 | `207falt` (207tel), `falt` (203tel), `tempman` (202tel, 203tel +2), script `a_falt_stalk` (203tel, 208tel +1) and 1 more | `203b4d4` (209tel), `203chano` (203tel), `204habat` (204tel), `207falt` (207tel) and 5 more | **over 4**: removes `202_Falt`. **5**: spawns `n_czerkaoff002`; starts conversation. Picks lines in `204habat`, `207falt`, `203chano` and 1 more |
| 179 | `203TEL_Chano` | Number | 1–7 | `203chano` (203tel), script `a_set203chano` (208tel, 209tel) | `203chano` (203tel), `204habat` (204tel), script `a_set203chano` (208tel, 209tel), script `c_chanocreds` (208tel, 209tel) and 1 more | Picks lines in `203chano`, `204habat` |
| 180 | `262TEL_Atton_State` | Number | – | – | – | **Unused** |
| 227 | `232TEL_TurretsA` | Number | 0, 1 | `sectrma` (232tel), script `k_ptel_sectrta` (232tel) | `sectrma` (232tel) | Picks lines in `sectrma` |
| 228 | `232TEL_Shuttle` | Number | 1–3 | `bayterm` (232tel), `tempman` (232tel), script `a_ptel_shuttlec` (232tel) | `bayterm` (232tel), `shuttle` (232tel), script `a_ptel_shuttlec` (232tel) | Picks lines in `bayterm`, `shuttle` |
| 229 | `232TEL_Reactor` | Number | 1 | `reactor` (232tel) | `bayterm` (232tel), `reactor` (232tel), script `k_232_enter` (232tel) | **0**: plays a room animation. **1**: plays a room animation. Picks lines in `bayterm`, `reactor` |
| 234 | `200TEL_Moza` | Number | 0, 3, from the dialogue | `203moza` (203tel), `204habat` (204tel), script `a_set200moza` (208tel, 209tel) | `203moza` (203tel), `204ithr` (204tel), script `a_moza_talk` (203tel, 208tel +1), script `c_chk200moza` (204tel, 208tel +1) and 1 more | **0**: starts conversation. Picks lines in `204ithr`, `203moza` |
| 239 | `201TEL_Thugs` | Number | 1, 8, counts up | `201drdi` (201tel), `201ithd2` (201tel), `tempman` (201tel), script `a_thugs_enter` (203tel, 208tel +1) and 1 more | `201drdi` (201tel), `201ithd2` (201tel), `201tsfi` (201tel), script `c_chkthugs` (203tel, 208tel +1) and 2 more | **6**: journal `restdroid 20`; starts conversation. **over 7**: removes `201_ith_drd`, `201_tsf_ith`, `DrdIth`. **14**: repositions characters. Picks lines in `201drdi`, `201ithd2`, `201tsfi` |
| 255 | `203TEL_B-4D4_PC` | Number | 0, 1 | `204habat` (204tel), `mnfrm_c` (209tel), `tempman` (203tel, 208tel +1) | `201ithd` (201tel), `202drdp` (201tel), `202drdt` (202tel), `202grenn` (202tel) and 30 more | **0**: sets `203TEL_BH_CS`, `203TEL_CS_PRIORITY`, `203TEL_MERC_CS`. **1**: starts conversation. Picks lines in `202drdp`, `204habat`, `ithplant` and 28 more |
| 260 | `231TEL_Atton` | Number | 1–6 | script `tr_hint_cache` (231tel), script `tr_hint_mercs2` (231tel), script `tr_hint_mercs` (231tel), script `tr_hint_mines` (231tel) and 3 more | `231atton` (231tel), `231bdur` (231tel), `233bdur` (233tel) | Picks lines in `231atton`, `231bdur`, `233bdur` |
| 268 | `202TEL_Mebla` | Number | 4, counts down, counts up | `mebla` (207tel), script `a_mebla_beaten` (202tel), script `k_pazend_mebla` (202tel) | `mebla` (207tel), script `c_202tel_mebla` (202tel) | Picks lines in `mebla` |
| 269 | `203TEL_Current_Thug` | Number | 0, 2–5 | `203thgd1` (203tel), `203thgd2` (203tel), `203thgd3` (203tel), `203thgd4` (203tel) and 6 more | script `k_203tel_enter` (203tel, 208tel) |  |
| 270 | `202TEL_MeblaP` | Number | 0, 1 | `mebla` (207tel), script `k_paz_mebla` (202tel), script `k_pazend_mebla` (202tel) | script `k_pazend_mebla` (202tel) | **1**: sets `202TEL_Mebla` |
| 275 | `202TEL_Interview` | Number | 0, from the dialogue, counts up | script `a_clearanswers`† (202tel), script `a_setintviewpans`† (202tel) | – | Only in scripts nothing runs |
| 276 | `203TEL_DroidInt_1` | Number | 1–5 | `201drdi` (201tel), `201ithd2` (201tel), `203lorso` (209tel), `204habat` (204tel) and 1 more | `201ithd` (201tel), `203lorso` (209tel), `203luxa` (208tel), `203thgd1` (203tel) and 21 more | **1**: starts conversation; spawns `g_exlt`, `n_czerkaguard02`; repositions characters. **3**: starts conversation; spawns `c_drdith`, `n_duros001`; opens or locks doors. **4**: journal `IthDip 25`, `luxa 40`; starts conversation `203kreia`; sets `203TEL_Exchange_M`, `203TEL_Habat`. **at least 4**: starts conversation `203atton`, `203kreia`. **5**: journal `exchange 50`, `luxa 40`, `opo_chano 22`; starts conversation `203atton`; sets `200TEL_CzerkaM_Exch`. Picks lines in `203lorso`, `201ithd`, `204habat` and 9 more |
| 277 | `200TEL_Citadel` | Number | 1, from the dialogue | `204habat` (204tel), script `a_settelosstatus` (203tel, 208tel +1) | – | Never read |
| 278 | `203TEL_Slusk_2i` | Number | 2, from the dialogue | `204habat` (204tel), script `a_setm2i_status` (203tel, 208tel +1) | – | Never read |
| 280 | `202_BlackMarket` | Number | from the dialogue | script `a_setstatus_bm`† (202tel) | script `c_status_bm`† (202tel) | Only in scripts nothing runs |
| 296 | `202TEL_Dendis` | Number | 1 | `dendis` (202tel), script `a_set_202dendis` (207tel) | – | Never read |
| 297 | `202TEL_Luxa_Blaster` | Number | 1 | `207luxa` (207tel), script `a_set_202luxab` (202tel) | – | Never read |
| 299 | `202TEL_BatuRem` | Number | 1–4 | `202grenn` (202tel), `durosdock` (201tel), `tempman` (201tel) | `202grenn` (202tel), `durosdock` (201tel) | Picks lines in `202grenn`, `durosdock` |
| 312 | `203TEL_Slusk_Number` | Number | counts up | script `k_slusk_death` (203tel, 208tel +1), script `k_turret_death` (203tel, 208tel +1) | script `k_slusk_death` (203tel, 208tel +1), script `k_turret_death` (203tel, 208tel +1) | **3**: starts conversation |
| 313 | `203TEL_Luxa_Number` | Number | counts up | script `k_gamluxa_death` (203tel, 208tel +1), script `k_luxa_death` (203tel, 208tel +1) | script `k_gamluxa_death` (203tel, 208tel +1), script `k_luxa_death` (203tel, 208tel +1) | **4**: starts conversation |
| 314 | `203TEL_Total_Number` | Number | counts up | script `k_gamluxa_death` (203tel, 208tel +1), script `k_luxa_death` (203tel, 208tel +1), script `k_slusk_death` (203tel, 208tel +1), script `k_turret_death` (203tel, 208tel +1) | script `k_gamluxa_death` (203tel, 208tel +1), script `k_luxa_death` (203tel, 208tel +1), script `k_slusk_death` (203tel, 208tel +1), script `k_turret_death` (203tel, 208tel +1) | **7**: journal `IthDip 25`, `exchange 50`, `luxa 40`; starts conversation `203atton`; sets `200TEL_CzerkaM_Exch`, `203TEL_Exchange_M`, `203TEL_Habat`. **at least 7**: journal `IthDip 25`, `exchange 50`, `luxa 40`; starts conversation `203atton`; sets `200TEL_CzerkaM_Exch`, `203TEL_Exchange_M`, `203TEL_Habat` |
| 315 | `203TEL_ExchangeChoice` | Number | 1–3, from the dialogue | `203luxa` (208tel), `203slusk` (208tel), script `a_exchange_h` (203tel, 209tel), script `a_set203exchange` (203tel, 209tel) | script `k_gamluxa_death` (203tel, 208tel +1), script `k_luxa_death` (203tel, 208tel +1), script `k_slusk_death` (203tel, 208tel +1), script `k_turret_death` (203tel, 208tel +1) | **1**: starts conversation. **2**: starts conversation. **3**: journal `IthDip 25`, `exchange 50`, `luxa 40`; starts conversation `203atton`; sets `200TEL_CzerkaM_Exch`, `203TEL_Exchange_M`, `203TEL_Habat` |
| 321 | `203TEL_Exchange_M` | Number | 1, 2 | `203slusk` (208tel), `tempman` (203tel, 208tel +1), script `a_slusk_set` (203tel, 208tel +1), script `k_gamluxa_death` (203tel, 208tel +1) and 3 more | `204habat` (204tel), script `c_203exchange_m` (203tel, 208tel +1) | Picks lines in `204habat` |
| 325 | `200TEL_CzerkaM_Exch` | Number | 1–12, 14, 15, 17, 20, 23, 24 | `201shu` (201tel), `203chano` (203tel), `203lorso` (209tel), `207luxa` (207tel) and 9 more | `201shu` (201tel), `203chano` (203tel), `203lorso` (209tel), `203slusk` (208tel) and 15 more | **over 3**: starts conversation `203atton`. **6**: starts conversation `meeting`. **23**: starts conversation `201shu`. Picks lines in `207luxa`, `203chano`, `203lorso` and 9 more |
| 326 | `203TEL_Bounty_Hunters` | Number | counts up | script `k_bh_death` (203tel, 208tel +1) | script `k_bh_death` (203tel, 208tel +1) | **2**: journal `exch_meeting 30`; opens or locks doors; sets `200TEL_CzerkaM_Exch` |
| 342 | `200TEL_B4D4_T1N1` | Number | 1, 2, 4, from the dialogue | `204habat` (204tel), script `a_set200b4d4t1n1` (203tel, 208tel +1), script `a_t3m4intro` (303nar), script `k_ptel201_enter` (201tel) | script `a_t3m4intro` (303nar), script `k_ptel201_enter` (201tel) | **1**: spawns `d_201b4d4`, `d_201t1n1`. **3**: spawns `b4d4`, `t1n1` |
| 347 | `231TEL_BaoDur` | Number | 1 | script `tr_baodurpad` (231tel, 233tel) | `233bdur` (233tel), script `c_231baodur`† (231tel) | Picks lines in `233bdur` |
| 349 | `200TEL_Telos` | Number | – | – | script `c_200telos_gt`† (231tel), script `c_200telos`† (231tel) | Only in scripts nothing runs |
| 351 | `221TEL_FirstEnter` | Number | – | – | – | **Unused** |
| 353 | `203TEL_Czerka_Attack` | Number | 0–2 | `201shu` (201tel), `204habat` (204tel), `tempman` (203tel, 208tel +1), script `a_moza_czerka` (203tel, 208tel +1) and 1 more | `201shu` (201tel), `204ithr` (204tel), `204moza` (204tel), script `a_czerka_fp` (203tel, 204tel +2) and 4 more | **1**: journal `czerka_attack 35`; spawns `203_merc005`, `merc_bguard1`, `merc_bguard2` +1; starts conversation `precog`. Picks lines in `204ithr`, `204moza` |
| 356 | `262TEL_Escape_Telos` | Number | 1, from the dialogue | `holorec` (950cor), script `a_settelosescape`† (003ebo) | `003atton` (003ebo), `003disci` (003ebo), `201trma1e` (201tel), `202drdt` (202tel) and 52 more | **0**: changes the party; harms characters. **1**: moves the player to `003EBO`; changes galaxy map destinations; removes `TSFDockGuard2`. Picks lines in `t3m4`, `202grenn`, `kreia` and 5 more |
| 360 | `203TEL_Mercs_Dead` | Number | counts up | script `k_mercl_death` (203tel, 208tel +1) | script `k_mercl_death` (203tel, 208tel +1) | **3**: starts conversation |
| 366 | `207TEL_Benok` | Number | 1–3 | `203slusk` (208tel), script `k_207tel_enter` (207tel), script `k_benok_death` (203tel, 209tel), script `tr_sluskbdyguard` (207tel) | script `k_207tel_enter` (207tel), script `k_benok_death` (203tel, 209tel), script `tr_sluskbdyguard` (207tel) | **0**: starts conversation. **1**: spawns `n_telf01s`, `n_telm02s`. **3**: removes `207_benok`, `207_matu`, `207_nahata` |
| 369 | `202TEL_Batono` | Number | 1–14 | `202grenn` (202tel), `203lorso` (209tel), `204habat` (204tel), `batono` (203tel) and 5 more | `202grenn` (202tel), `203lorso` (209tel), `204habat` (204tel), `batono` (203tel) and 8 more | **8**: journal `batono 63`; starts conversation. **9**: journal `batono 66`. **12**: spawns `203_batono`; starts conversation. Picks lines in `203lorso`, `204habat`, `batono` and 3 more |
| 376 | `200TEL_Fuel` | Number | 0, 1, 3–5, from the dialogue | `202grenn` (202tel), `g0t0`, `twiserv` (303nar), `vogga` (303nar) and 1 more | `202grenn` (202tel), `g0t0`, `twiserv` (303nar), `vogga` (303nar) and 2 more | Picks lines in `twiserv`, `202grenn`, `vogga` and 2 more |
| 379 | `211TEL_SWOOP_MIN` | Number | 0, 59, worked out | script `heartbeat` (211tel), script `k_207tel_enter` (207tel) | script `k_207tel_enter` (207tel), script `k_ptar_postswoop`† (207tel) | **59**: sets `207TEL_Swoop_Champ`, `211TEL_SWOOP_B_MIN`, `211TEL_SWOOP_B_MSEC` +3. See the value guide |
| 380 | `211TEL_SWOOP_SEC` | Number | 0, 59, worked out | script `heartbeat` (211tel), script `k_207tel_enter` (207tel) | script `k_207tel_enter` (207tel), script `k_ptar_postswoop`† (207tel) | **59**: sets `207TEL_Swoop_Champ`, `211TEL_SWOOP_B_MIN`, `211TEL_SWOOP_B_MSEC` +3 |
| 381 | `211TEL_SWOOP_MSEC` | Number | 0, 99, worked out | script `heartbeat` (211tel), script `k_207tel_enter` (207tel) | script `k_207tel_enter` (207tel), script `k_ptar_postswoop`† (207tel) | **99**: sets `207TEL_Swoop_Champ`, `211TEL_SWOOP_B_MIN`, `211TEL_SWOOP_B_MSEC` +3 |
| 382 | `211TEL_Swoop_Run` | Boolean | FALSE | script `k_ptar_postswoop`† (207tel) | script `k_ptar_postswoop`† (207tel) | **TRUE**: starts conversation; harms characters; sets `TAR_SWOOP_ACCEL`, `TAR_SWOOP_MIN_BEAT`, `TAR_SWOOP_MSEC_BEAT` +2. Only in scripts nothing runs |
| 394 | `231TEL_Shield_Network` | Boolean | TRUE | script `tr_baodurpad` (231tel, 233tel) | script `tr_baodurpad` (233tel), script `tr_checknetwork` (231tel, 233tel) | **FALSE**: starts conversation `233bdur`, `231bdur`; switches the controlled character; sets `231TEL_BaoDur` |
| 395 | `203TEL_Merc_Batono` | Number | counts up | script `k_mercbat_death` (203tel, 208tel +1) | script `k_mercbat_death` (203tel, 208tel +1) | **2**: starts conversation |
| 396 | `203TEL_Batono_Lorso` | Boolean | TRUE | `203lorso` (209tel), script `a_set203batlorso` (203tel, 208tel) | – | Never read |
| 397 | `202TEL_Batono_Grenn` | Boolean | – | – | – | **Unused** |
| 403 | `222TEL_Spawned` | Boolean | TRUE | script `k_222tel_enter` (222tel) | script `k_222tel_enter` (222tel) | **FALSE**: spawns `talia_door`, `talia_sold`, `talia_wound` +3 |
| 404 | `221TEL_Spawned` | Boolean | TRUE | script `k_221tel_enter` (221tel) | script `k_221tel_enter` (221tel) | **FALSE**: spawns `221_chodo`, `221_moza`, `221_riiken` +3 |
| 406 | `222TEL_Sith_Dead` | Number | counts up | script `k_fuelsith_death` (222tel) | script `k_fuelsith_death` (222tel) | **6**: journal `fuel_sith 20` |
| 407 | `201TEL_Spawned_Return` | Boolean | TRUE | script `k_ptel201_enter` (201tel) | script `k_ptel201_enter` (201tel) | **FALSE**: removes `TSFDockGuard2` |
| 408 | `203TEL_Spawned_Return` | Boolean | TRUE | script `k_203tel_enter` (203tel, 208tel) | script `k_203tel_enter` (203tel, 208tel) |  |
| 410 | `200TEL_Control` | Number | 1, 2 | `201shu` (201tel) | script `k_221tel_enter` (221tel) | **1**: spawns `221_chodo`, `221_moza` |
| 413 | `221TEL_Sith_Dead` | Number | counts up | script `k_sithass_death` (221tel) | script `k_sithass_death` (221tel) | **5**: spawns `n_tsfoff002`, `n_tsfoff003` |
| 420 | `211TEL_SWOOP_B_MIN` | Number | worked out | script `k_207tel_enter` (207tel) | script `k_207tel_enter` (207tel) |  |
| 421 | `211TEL_SWOOP_B_SEC` | Number | worked out | script `k_207tel_enter` (207tel) | script `k_207tel_enter` (207tel) |  |
| 422 | `211TEL_SWOOP_B_MSEC` | Number | worked out | script `k_207tel_enter` (207tel) | script `k_207tel_enter` (207tel) |  |
| 423 | `202TEL_Bounty_Killers` | Number | 1–7 | `202grenn` (202tel), `rodkill` (209tel), script `k_killers_death` (203tel, 208tel +2), script `tr_killers` (203tel, 208tel +2) | `202grenn` (202tel), script `k_203tel_enter` (209tel), script `tr_killers` (231tel) | **1**: sets `203TEL_BH_CS`. **4**: starts conversation. Picks lines in `202grenn`. See the value guide |
| 425 | `202TEL_Killers_Spawn` | Boolean | – | – | – | **Unused** |
| 427 | `202TEL_Spawn_Killers` | Number | 1, 3, 5, 11, 12 | `202grenn` (202tel), `203lorso` (209tel), `204habat` (204tel), `rodkill` (209tel) and 3 more | script `k_203tel_enter` (208tel, 209tel), script `k_231area_enter` (231tel) | **1**: sets `203TEL_CS_PRIORITY`, `203TEL_BH_CS`. **5**: sets `203TEL_CS_PRIORITY`. **11**: spawns `dev_killer`, `rod_killer`; removes `merc_rep1`, `merc_rep2`, `merc_rep3` |
| 428 | `200TEL_Killers_Dead` | Number | counts up | script `k_killers_death` (203tel, 208tel +2) | script `k_killers_death` (203tel, 208tel +2) | **2**: journal `killers 20`, `killers 30`; sets `202TEL_Bounty_Killers` |
| 432 | `201TEL_INFO_TERM` | Boolean | TRUE | `200_info_term` | `200_info_term`, script `c_tel_globalset`† | Picks lines in `200_info_term` |
| 433 | `202TEL_INFO_TERM` | Boolean | TRUE | `200_info_term` | `200_info_term`, script `c_tel_globalset`† | Picks lines in `200_info_term` |
| 434 | `203TEL_INFO_TERM` | Boolean | TRUE | `200_info_term` | `200_info_term`, script `c_tel_globalset`† | Picks lines in `200_info_term` |
| 435 | `204TEL_INFO_TERM` | Boolean | TRUE | `200_info_term` | `200_info_term`, script `c_tel_globalset`† | Picks lines in `200_info_term` |
| 437 | `203TEL_Harra` | Number | 1–6 | `207luxa` (207tel), `dotonhet` (207tel), `harra` (203tel), script `tr_from207tel` (203tel, 208tel +1) | `207luxa` (207tel), `dotonhet` (207tel), `harra` (203tel), script `k_203tel_enter` (203tel, 208tel) and 1 more | **5**: spawns `203_doton`, `203_ramana`, `gam_enforcer`; starts conversation. Picks lines in `dotonhet`, `207luxa`, `harra` |
| 446 | `203TEL_Ramana` | Number | 1–5 | `dotonhet` (203tel, 207tel), `ramana` (203tel), script `0_cheatlever` (207tel), script `a_end_pazak` (207tel) and 1 more | `dotonhet` (207tel), `ramana` (207tel), script `k_207tel_enter` (207tel) | **1**: spawns `203_harra`; removes `doton`. **3**: removes `doton`. **4**: spawns `tar02_musictw001`; removes `ramana`. Picks lines in `dotonhet`, `ramana` |
| 447 | `207TEL_Doton` | Number | 1–3 | `dotonhet` (203tel), `ramana` (203tel) | – | Never read |
| 448 | `207TEL_Dancer_Spawn` | Number | 1, 2 | `dotonhet` (203tel), `ramana` (203tel), script `k_207tel_enter` (207tel) | script `k_207tel_enter` (207tel) | **1**: spawns `203_harra`, `tar02_musictw001`; removes `doton`, `ramana`; sets `203TEL_Ramana` |
| 449 | `204TEL_Spawn_B4D4` | Boolean | FALSE, TRUE | `203b4d4` (209tel), script `a_b4d4steal` (203tel, 208tel), script `k_204tel_enter` (204tel) | script `k_204tel_enter` (204tel) | **TRUE**: spawns `n_b4d4` |
| 464 | `200TEL_Mercs` | Number | – | – | – | **Unused** |
| 467 | `200TEL_SmugglingM1` | Number | 1–3 | `plant` (204tel), `samhan` (202tel), `tempman` (204tel) | `204ithr` (204tel), `ithplant` (204tel), `plant` (204tel), `samhan` (202tel) | Picks lines in `ithplant`, `204ithr`, `plant` and 1 more |
| 468 | `204TEL_Attack_Spawned` | Boolean | TRUE | script `k_204tel_enter` (204tel) | script `k_204tel_enter` (204tel) | **FALSE**: spawns `203_merc005`, `merc_bguard1`, `merc_bguard2`; switches encounters; repositions characters |
| 469 | `200TEL_SmugglingM2` | Number | 1–3 | `201iths` (201tel), `samhan` (202tel) | `201ithd` (201tel), `ithbay` (201tel), script `a_updatesmggling` (201tel), script `k_201tel_enter` (201tel) | **at least 1**: journal `smuggling 35`; spawns `c_ithorian004`; gives items `ith_shield`. Picks lines in `201ithd`, `ithbay` |
| 470 | `200TEL_SmugglingM3` | Number | 1–3 | `samhan` (202tel), script `tr_smuggling` (204tel) | script `a_updatesmggling` (204tel), script `tr_smuggling` (204tel) | **1**: gives items `medical_supplies`. **at least 1**: journal `Smuggling 55` |
| 472 | `200TEL_Smuggling` | Number | 1–11, 20 | `201ithd2` (201tel), `202grenn` (202tel), `czerbay` (201tel), `samhan` (201tel, 202tel) and 1 more | `201trma3a` (201tel), `czerbay` (201tel), `dendis` (202tel), `samhan` (201tel, 202tel) and 1 more | **9**: spawns `n_repsold006`, `n_czerkaguard003`, `n_samhan`; starts conversation. **10**: starts conversation. Picks lines in `samhan`, `dendis`, `201trma3a` and 1 more. See the value guide |
| 473 | `201TEL_TSF_Dead` | Number | counts up | script `k_tsf_death` (201tel) | script `k_tsf_death` (201tel) | **3**: starts conversation |
| 474 | `200TEL_Sting` | Number | 1–11, 20 | `201ithd2` (201tel), `202grenn` (202tel), `czerbay` (201tel), `samhan` (201tel, 202tel) and 2 more | `201trma3a` (201tel), `202grenn` (202tel), `samhan` (202tel), script `tr_samhan_jail` (202tel) and 1 more | **8**: starts conversation; spawns `n_czerkaguard003`, `n_samhan`. **9**: starts conversation; spawns `plc_forcecageblk`; repositions characters. Picks lines in `202grenn`, `samhan`, `201trma3a` |
| 475 | `203TEL_Chano_Destroy` | Boolean | FALSE, TRUE | `203chano` (203tel), script `a_chano` (208tel, 209tel), script `k_203tel_enter` (203tel), script `k_203tel_leave`† (208tel, 209tel) | script `k_203tel_enter` (203tel), script `k_203tel_leave`† (208tel, 209tel) | **TRUE**: removes `203_Chano` |
| 476 | `201TEL_Chano_Spawn` | Number | 1–5 | `201shu` (201tel), `203chano` (203tel), `test1` (303nar), script `a_chano` (208tel, 209tel) and 1 more | `201shu` (201tel), `test1` (303nar), script `k_ptel201_enter` (201tel) | **1**: spawns `201_chano`. **2**: spawns `201_chano`. **3**: removes `201_chano`. **4**: spawns `chano` |
| 477 | `200TEL_Falt_Arrest` | Number | 1–5, 7 | `203lorso` (209tel), `207falt` (207tel), script `k_207tel_enter` (207tel) | `203lorso` (209tel), `207falt` (207tel), script `k_207tel_enter` (207tel) | **6**: starts conversation `czerka`; spawns `csd1`, `csd2`. Picks lines in `207falt`, `203lorso` |
| 484 | `203TEL_Merc_Attack` | Number | 1–3 | `203lorso` (209tel), `207luxa` (207tel), `tempman` (203tel, 208tel +1), script `k_203tel_enter` (208tel, 209tel) | `203b4d4` (209tel), script `k_203tel_enter` (208tel, 209tel), script `tr_b4d4_start` (208tel, 209tel), script `tr_merc_warning` (203tel, 208tel +1) | **over 0**: sets `203TEL_CS_PRIORITY`, `203TEL_MERC_CS`. **1**: sets `203TEL_CS_PRIORITY`, `203TEL_BH_CS`. **2**: journal `merc_attack 10`; starts conversation `mercfp`. Picks lines in `203b4d4` |
| 485 | `204TEL_Mercs_Dead` | Number | counts up | script `k_mercl_death` (204tel) | script `k_mercl_death` (204tel) | **3**: starts conversation |
| 486 | `200TEL_Moza_Help` | Boolean | TRUE | script `a_czerkaattack` (203tel, 208tel +1), script `a_moza_czerka` (203tel, 208tel +1), script `tr_moza_help` (201tel, 202tel) | script `a_czerkaattack` (203tel, 208tel +1), script `a_moza_czerka` (203tel, 208tel +1), script `tr_moza_help` (201tel, 202tel) | **FALSE**: starts conversation `moza`; spawns `203_moza`, `moza`; sets `200TEL_Moza_Call`, `203TEL_Czerka_Attack` |
| 501 | `201TEL_Shuttle_Ready` | Number | 0–2 | `201shu` (201tel), `204habat` (204tel) | `201ithd` (201tel), `201shu` (201tel), script `k_orb_shuttle2` (201tel) | **1**: starts conversation `201shu`. Picks lines in `201shu`, `201ithd` |
| 503 | `207TEL_Destroy_Luxa` | Boolean | FALSE, TRUE | script `k_207tel_enter` (207tel), script `k_luxa_death` (203tel, 208tel +1) | script `k_207tel_enter` (207tel) | **TRUE**: removes `207_Luxa`, `g_gam_luxa` |
| 504 | `262TEL_Echani_Fights` | Number | 1, counts up | `fight` (262tel), script `k_dojo_ud` (262tel), script `tr_dojo_out` (262tel) | `fight` (262tel), `sister` (262tel), script `k_262_ud` (262tel), script `k_dojo_ud` (262tel) and 1 more | **4**: starts conversation; changes the party; changes sides `Dojo`, `SisterDojo`. **at least 4**: starts conversation; changes the party; changes sides `Dojo`, `SisterDojo`. **under 4**: starts conversation; changes the party; changes sides `Dojo`, `SisterDojo`. **5**: starts conversation; changes the party; changes sides `Dojo`, `SisterDojo`. Picks lines in `fight`, `sister` |
| 509 | `232_SHUTTLE_GONE` | Boolean | TRUE | `shuttle` (232tel) | script `k_232_enter` (232tel) | **FALSE**: plays a room animation. **TRUE**: plays a room animation |
| 513 | `201_FIRST_ENTER` | Boolean | TRUE | script `a_setup_cs` (301nar), script `k_201tel_enter` (201tel) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 37 more | **FALSE**: moves the player to `201TEL`, `262TEL`; plays movie; changes the party |
| 514 | `202_FIRST_ENTER` | Boolean | TRUE | script `k_202tel_enter` (202tel) | script `k_202tel_enter` (202tel) | **FALSE**: changes the party; switches the controlled character |
| 515 | `203_FIRST_ENTER` | Boolean | TRUE | script `k_203tel_area` (203tel, 208tel) | script `k_203tel_area` (203tel, 208tel) | **FALSE**: changes the party; switches the controlled character |
| 532 | `221_FIRST_ENTER` | Boolean | TRUE | script `k_221_area_enter` (221tel) | script `k_221_area_enter` (221tel) | **FALSE**: changes the party; switches the controlled character |
| 542 | `231_FIRST_ENTER` | Boolean | TRUE | script `k_231area_enter` (231tel) | script `k_231area_enter` (231tel) | **FALSE**: changes the party |
| 543 | `232_FIRST_ENTER` | Boolean | TRUE | script `k_232_enter` (232tel) | script `k_232_enter` (232tel) | **FALSE**: switches the controlled character |
| 546 | `222_FIRST_ENTER` | Boolean | TRUE | script `k_222area_enter` (222tel) | script `k_222area_enter` (222tel) |  |
| 551 | `207TEL_Swoop_Champ` | Number | 1 | script `k_207tel_enter` (207tel) | `207swpmc` (207tel) | Picks lines in `207swpmc` |
| 553 | `262TEL_Echani_Killed` | Number | 0, counts up | `fight` (262tel), script `k_dojo_ud` (262tel), script `tr_dojo_out` (262tel) | script `k_dojo_ud` (262tel), script `tr_dojo_out` (262tel) | **2**: starts conversation; changes the party; changes sides `Dojo`, `SisterDojo`. **5**: starts conversation; changes the party; changes sides `Dojo`, `SisterDojo` |
| 560 | `207TEL_Ramana_Level` | Number | worked out | `ramana` (207tel) | `ramana` (207tel) | Picks lines in `ramana` |
| 590 | `202TEL_Mercs` | Number | counts up | script `k_merc_death` (202tel) | script `k_merc_death` (202tel) | **2**: starts conversation |
| 592 | `204_B4D4_PARTY_1` | Number | worked out | `204habat` (204tel) | `204habat` (204tel) |  |
| 594 | `204_B4D4_PARTY_2` | Number | worked out | `204habat` (204tel) | `204habat` (204tel) |  |
| 596 | `200_ON_ARMS_QUEST` | Boolean | – | – | – | **Unused** |
| 597 | `203_LUXA_DROIDS` | Number | counts up | script `k_drd_death` (208tel, 209tel) | script `k_drd_death` (208tel, 209tel) | **at least 2**: opens or locks doors |
| 605 | `203TEL_T1N1_Done` | Number | 1, 2 | `203t1n12` (209tel), `203t1n1` (209tel), `204habat` (204tel), script `a_call_rampage` (203tel, 208tel) | `203lorso` (209tel) | Picks lines in `203lorso` |
| 607 | `203TEL_Mainframe_Seal` | Boolean | FALSE, TRUE | `204habat` (204tel), `mnfrm_c` (209tel), `tempman` (203tel, 208tel +1), script `k_203tel_enter` (203tel, 208tel +1) | script `k_203tel_enter` (203tel, 208tel +1) |  |
| 617 | `262TEL_Atris_Dead` | Number | – | – | – | **Unused** |
| 618 | `262TEL_Atris_End` | Number | 1, 2 | `atrend3` (262tel) | `atrend4` (262tel) | Picks lines in `atrend4` |
| 665 | `203TEL_Slusk_Dead` | Boolean | TRUE | script `k_slusk_death` (203tel, 208tel +1) | `203chano` (203tel), `term_slusk` (208tel) | Picks lines in `203chano`, `term_slusk` |
| 694 | `299TEL_HK50` | Number | – | – | – | **Unused** |
| 695 | `299TEL_HK51` | Number | – | – | – | **Unused** |
| 696 | `299TEL_Mertrain` | Number | – | – | – | **Unused** |
| 697 | `202TEL_Samhan_Gone` | Boolean | FALSE, TRUE | `samhan` (202tel), `tempman` (202tel) | `dendis` (202tel) | Picks lines in `dendis` |
| 701 | `261TEL_Party_Forced` | Boolean | – | – | – | **Unused** |
| 702 | `207TEL_Ramana_Bought` | Boolean | FALSE, TRUE | `dotonhet` (207tel), script `tr_from207tel` (203tel, 208tel +1) | script `tr_from207tel` (203tel, 208tel +1) | **FALSE**: starts conversation; sets `203TEL_Harra`. **TRUE**: starts conversation; spawns `203_ramana` |
| 715 | `298TEL_Com_Disabled` | Number | – | – | – | **Unused** |
| 722 | `298TEL_Reactor_Down` | Number | – | – | – | **Unused** |
| 724 | `220TEL_Battle_Over` | Boolean | FALSE, TRUE | script `k_220area_hb` (220tel) | `tsfsold` (220tel), script `k_220area_hb` (220tel), script `tr_220_enter` (220tel), script `k_220area_enter`† (220tel) | Picks lines in `tsfsold` |
| 727 | `207TEL_Destroy_Falt` | Boolean | FALSE, TRUE | script `k_207tel_enter` (207tel), script `k_falt_death` (203tel, 208tel +1) | script `k_207tel_enter` (207tel) | **TRUE**: removes `207_Falt` |
| 728 | `203TEL_BH_CS` | Number | 1–3 | script `k_203tel_enter` (208tel, 209tel), script `tr_killers` (203tel, 208tel +1) | script `k_203tel_enter` (208tel, 209tel), script `tr_killers` (203tel, 208tel +1) | **0**: sets `203TEL_CS_PRIORITY`. **1**: spawns `dev_killer`, `rod_killer`, `203_merc005` +2; removes `203_merc1`, `203_merc2`, `203_merc3`; switches encounters. **2**: starts conversation; sets `202TEL_Bounty_Killers` |
| 729 | `203TEL_MERC_CS` | Number | 1–3 | script `k_203tel_enter` (208tel, 209tel), script `tr_merc_lead` (203tel, 208tel +1) | script `k_203tel_enter` (208tel, 209tel), script `tr_merc_lead` (203tel, 208tel +1) | **0**: sets `203TEL_CS_PRIORITY`. **1**: spawns `dev_killer`, `rod_killer`, `203_merc005` +2; removes `203_merc1`, `203_merc2`, `203_merc3`; switches encounters. **2**: starts conversation |
| 731 | `200TEL_Moza_Call` | Boolean | FALSE, TRUE | `204habat` (204tel), script `a_moza_czerka` (203tel, 208tel +1), script `tr_moza_help` (201tel, 202tel) | script `a_moza_czerka` (203tel, 208tel +1), script `tr_moza_help` (201tel, 202tel) | **TRUE**: starts conversation `moza`; spawns `203_moza`, `moza`; sets `200TEL_Moza_Help`, `203TEL_Czerka_Attack` |
| 742 | `232TEL_ForceField` | Number | 1 | `ffield_1` (232tel) | `ffield_1` (232tel) | Picks lines in `ffield_1` |
| 743 | `299TEL_IntTrain` | Number | – | – | – | **Unused** |
| 781 | `262TEL_Atton_Mind` | Number | 1, 2 | `262atton` (262tel), `atton` | `262atton` (262tel), `atton` | Picks lines in `atton`, `262atton` |
| 782 | `262TEL_Atton_Inter` | Number | 1, 2 | `262atton` (262tel), `atton` | `262atton` (262tel), `atton` | Picks lines in `atton`, `262atton` |
| 859 | `262TEL_BD_Influence` | Number | 1, 2 | `262bdcg` (262tel) | `262bdcg` (262tel) | Picks lines in `262bdcg` |
| 891 | `208TEL_Vula_Dead` | Boolean | TRUE | script `tr_vula_start` (208tel) | `exchwallt` (203tel) | Picks lines in `exchwallt` |
| 897 | `207TEL_Doton_Pazaak` | Boolean | FALSE, TRUE | `dotonhet` (207tel) | `harra` (203tel) | Picks lines in `harra` |
| 988 | `299TEL_Mission_Over` | Number | – | – | – | **Unused** |
| 989 | `262TEL_Atris_Response` | Number | counts up | `atris` (262tel) | `atris` (262tel) | Picks lines in `atris` |

### Nar Shaddaa

119 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 166 | `351NAR_Zhug_Enc` | Number | – | – | – | **Unused** |
| 182 | `300NAR_Exchange_Favor` | Number | 0, counts down, counts up | `c9t9` (301nar), `drdplay` (306nar), `excthg1` (302nar), `fassa` (303nar) and 18 more | `904kreia` (904mal), `c9t9` (301nar), `drdplay` (306nar), `fassa` (303nar) and 7 more | Picks lines in `fassa`, `kaalanah`, `zezkaiel` and 3 more |
| 184 | `300NAR_Random_Talk` | Number | 0, counts up | `nscommal` (301nar) | `nscommal` (301nar) | Picks lines in `nscommal` |
| 185 | `300NAR_Jedi_Talk` | Number | from the dialogue | script `a_setjeditalk`† (301nar) | `barpat` (306nar), `nscommal` (301nar) | Picks lines in `nscommal`, `barpat` |
| 186 | `351NAR_G0T0_Ship` | Number | 1, 2 | `barpat` (306nar), `gambler` (306nar), `gamblerf` (306nar), `gotocut1` (351nar, 352nar) and 5 more | `barpat` (306nar), `fassa` (303nar), `gambler` (306nar), `gamblerf` (306nar) and 10 more | **0**: moves the player to `003EBO`; changes the party; switches the controlled character. **at most 0**: starts conversation `MiraBoun`, `HanhBoun`; spawns `p_mira`, `p_hanharr`; removes `Rod_Jekk`, `Tran_Jekk`, `tr_jekkdoor`. Picks lines in `fassa`, `kaalanah`, `vogga` and 5 more |
| 187 | `301NAR_Know_Geeda` | Number | 1 | `geeda` (301nar) | `geeda` (301nar), `oondar` (301nar) | Picks lines in `oondar`, `geeda` |
| 188 | `301NAR_Trade_War` | Number | 1–3, 9, 10 | `geeda` (301nar), `oondar` (301nar) | `geeda` (301nar), `oondar` (301nar) | **0**: opens a shop. **at least 2**: opens a shop. **under 2**: opens a shop. Picks lines in `oondar`, `geeda` |
| 189 | `301NAR_New_Markets` | Number | 1 | `geeda` (301nar) | `geeda` (301nar) | Picks lines in `geeda` |
| 190 | `301NAR_Geeda_Spy` | Number | – | – | `geeda` (301nar) | Picks lines in `geeda`. Never set: always 0 |
| 191 | `301NAR_Geeda_Dan` | Number | 1 | `geeda` (301nar) | `geeda` (301nar) | **1**: journal `NewTradeRoutes 33`, `NewTradeRoutes 11`, `NewTradeRoutes 12` +4. Picks lines in `geeda` |
| 192 | `301NAR_Geeda_Telos` | Number | from the dialogue | script `a_setgeedatel`† (301nar) | script `c_chkgeedatel`† (301nar) | Only in scripts nothing runs |
| 193 | `301NAR_Geeda_Onderon` | Number | 2, from the dialogue | `geeda_gbl` (601dan), script `a_setgeedaond` (301nar, 501ond) | `geeda_gbl` (601dan), script `c_chkgeedaond`† (301nar) | Picks lines in `geeda_gbl` |
| 194 | `301NAR_Geeda_Dxn` | Number | 1 | `geeda` (301nar) | `geeda` (301nar) | **1**: journal `NewTradeRoutes 33`, `NewTradeRoutes 11`, `NewTradeRoutes 12` +4. Picks lines in `geeda` |
| 195 | `300NAR_Bounty` | Number | from the dialogue, counts up | script `a_setbountyvalue`† (301nar) | the game itself | See the value guide. See [built-in uses](#what-the-game-itself-uses) |
| 197 | `302NAR_Airtaxi_Repair` | Number | – | – | script `c_chkairtaxifix`† (301nar) | Only in scripts nothing runs |
| 198 | `301NAR_Droid_Quest` | Number | 1–5, from the dialogue | `it31` (301nar), `kodin` (301nar), `tt32` (301nar), script `a_kodin_payment` (202tel, 203tel +3) and 2 more | `it31` (301nar), `kodin` (301nar), `tt32` (301nar), script `c_chkscrapdrdbt` (202tel, 203tel +3) | Picks lines in `kodin`, `it31`, `tt32` |
| 199 | `301NAR_ID_Quest` | Number | 1, 2 | `tienn` (301nar), `tt32` (301nar) | script `k_tt32talk` (301nar), script `c_chkidquest`† (301nar) | **1**: starts conversation `TT32` |
| 200 | `301NAR_Droid_Memory` | Number | 0, 1 | `tt32` (301nar) | `kodin` (301nar), script `c_chkdroidmodule` (202tel, 203tel +3) | Picks lines in `kodin` |
| 201 | `301NAR_Tienn_Discount` | Number | 1 | `tt32` (301nar) | `tienn` (301nar) | **0**: opens a shop. **at least 1**: opens a shop |
| 202 | `301NAR_IT31_T3M4` | Number | 1 | `it31` (301nar) | script `c_chkit31t3m4`† (301nar) |  |
| 203 | `301NAR_IT31_Leave` | Number | 1 | `it31` (301nar) | `it31` (301nar), `tt32` (301nar), script `k_it31_userdef` (301nar) | Picks lines in `it31`, `tt32` |
| 238 | `301NAR_Red_Eclipse_At` | Number | 1–3 | `cahhmakt` (004ebo), script `k_redeclattbegin` (301nar), script `k_releader_death` (004ebo) | script `a_306onenter` (306nar), script `k_recspawn` (301nar), script `tr_ehawk_custom` (301nar), script `k_recspawn1`† (301nar) | **1**: moves the player to `004EBO`; switches encounters. **over 2**: spawns `g_blkvulkgang014`. See the value guide |
| 241 | `303NAR_Vogga_Rumor` | Number | – | – | – | **Unused** |
| 242 | `303NAR_Dancer` | Number | 1–3 | `twidomo` (301nar, 306nar), `twiserv` (303nar), `vogga` (303nar) | `twidomo` (301nar, 303nar +1), `twiserv` (303nar), `vogga` (303nar), `voggathg` (303nar) | **1**: journal `dancer 23`; gives items `g_danceroutfit`; sets `303_Dance_Machine`. **2**: journal `dancer 21`; gives items `g_danceroutfit`; sets `303_Dance_Machine`. **3**: journal `dancer 22`; gives items `g_danceroutfit`; sets `303_Dance_Machine`. Picks lines in `voggathg` |
| 243 | `300NAR_Exchange_Gap` | Number | 8, 10, counts up | `c9t9` (301nar), `champ` (303nar, 306nar), `cheat_term` (301nar), `drdplay` (306nar) and 23 more | `c9t9` (301nar), `champ` (303nar, 306nar), `drdplay` (306nar), `kaalanah` (306nar) and 3 more | **at least 8**: starts conversation `visquis`; switches the controlled character; changes the party. Picks lines in `kaalanah`. See the value guide |
| 244 | `301NAR_Random_Talk` | Number | 0–4, counts up | `barpat` (306nar), `gambler` (306nar), `gamblerf` (306nar), script `c_random_talk` (301nar) | `barpat` (306nar), `gambler` (306nar), `gamblerf` (306nar), script `c_random_talk` (301nar) | Picks lines in `barpat`, `gambler`, `gamblerf` |
| 245 | `303NAR_Kath_Poison` | Number | 1, 2, from the dialogue | `bartend` (306nar), `vogthfs` (303nar), script `a_setkathpoison` (301nar) | `bartend` (306nar), `vogthfs` (303nar), script `a_setkathpoison` (301nar), script `c_chkkathpoison` (301nar) | Picks lines in `bartend`. See the value guide |
| 248 | `303NAR_Know_Lootra` | Number | 1–5 | `aaida` (302nar), `lootra` (302nar, 303nar) | `aaida` (302nar), `excthg1` (302nar), `lootra` (302nar, 303nar), `saquesh` (302nar) | Picks lines in `saquesh`, `aaida`, `lootra` and 1 more |
| 249 | `302NAR_Know_Aaida` | Number | 1, from the dialogue | `aaida` (302nar), script `a_setknowaaida` (303nar) | `lootra` (302nar, 303nar) | Picks lines in `lootra` |
| 350 | `302NAR_ExchThugs_01` | Number | 1–3, from the dialogue | `excthg1` (302nar), script `tr_exch_thugs_ex` (302nar), script `a_300_plague_01`† (302nar), script `a_302_serroco`† (302nar) | `aaida` (302nar), `excthg1` (302nar) | Picks lines in `aaida`, `excthg1` |
| 352 | `300NAR_Plague` | Number | – | – | – | **Unused** |
| 364 | `302NAR_Refugee_Favor` | Number | 10, counts up | script `k_enter_302` (302nar), script `a_refugee_favor`† (302nar) | script `a_refugee_favor`† (302nar), script `c_refugee_favor`† (302nar) |  |
| 365 | `302NAR_Random_Talk` | Number | random, counts up | `excthg3` (302nar), `refugeem` (302nar), `serthugb` (302nar) | `excthg3` (302nar), `refugeem` (302nar), `serthugb` (302nar) | Picks lines in `refugeem`, `excthg3`, `serthugb` |
| 368 | `301NAR_Kreia_Teach` | Number | 1, 2 | `kreiatch` (301nar), `miratch` (301nar) | `mira`, script `k_kreiatouch` (301nar) | **0**: starts conversation `KreiaTch`; changes the party. **1**: starts conversation `MiraTch`, `KreiaTch`; changes the party. Picks lines in `mira` |
| 371 | `302NAR_Serroco` | Number | 2 | `serdoor` (302nar), `serlead` (302nar), `serthug2` (302nar), `serthug` (302nar) and 1 more | script `tr_ser_thugs_01` (302nar), script `tr_ser_thugs_02` (302nar), script `a_hstle_serdoor`† (302nar), script `c_302_serroco`† (302nar) | **under 2**: starts conversation `serthug2`, `serthug` |
| 372 | `351NAR_Fuel_Shipment` | Number | 1 | `202grenn` (202tel) | `grenn` (221tel) | Picks lines in `grenn` |
| 373 | `302NAR_Airspeeder_41` | Number | 1 | `airtaxi` (302nar) | `airtaxi2` (301nar, 302nar +1), `airtaxi` (302nar), `test1` (303nar), script `k_301_mapenter` (301nar) | Picks lines in `airtaxi`, `airtaxi2` |
| 374 | `302NAR_Airspeeder_42` | Number | 1 | `airtaxi` (302nar) | `airtaxi2` (301nar, 302nar +1), `airtaxi` (302nar), `test1` (303nar), script `k_301_mapenter` (301nar) | Picks lines in `airtaxi`, `airtaxi2` |
| 375 | `302NAR_Airspeeder_43` | Number | 1 | `airtaxi` (302nar) | `airtaxi2` (301nar, 302nar +1), `airtaxi` (302nar), `test1` (303nar), script `k_301_mapenter` (301nar) | Picks lines in `airtaxi`, `airtaxi2` |
| 377 | `302NAR_Airspeeder_44` | Number | 1, 2 | `airtaxi` (302nar) | `airtaxi2` (301nar, 302nar +1), `airtaxi` (302nar), `test1` (303nar), script `k_301_mapenter` (301nar) | Picks lines in `airtaxi`, `airtaxi2` |
| 378 | `302NAR_Airspeeder_00` | Number | counts up | `airtaxi2` (302nar), `airtaxi` (302nar), script `a_302_inc_airsp` (303nar) | `airtaxi2` (301nar, 302nar +1), `airtaxi` (302nar), script `a_302_inc_airsp` (303nar), script `c_302_status_as`† (302nar) | Picks lines in `airtaxi2`, `airtaxi` |
| 409 | `302NAR_Saquesh` | Number | 1, 2 | `saquesh` (302nar), script `k_saquesh_dead` (302nar) | `adana` (302nar), `hussef` (302nar), `nadaa` (302nar), `refugeem` (302nar) and 2 more | **0**: journal `30004 20`, `30004 22`. **1**: journal `30004 41`, `30004 40`. **2**: journal `30004 42`, `30004 44`. Picks lines in `hussef`, `refugeem`, `adana` and 1 more |
| 411 | `302NAR_RefugeeDespair` | Number | – | – | `refugeem` (302nar), script `k_enter_302` (302nar) | Picks lines in `refugeem`. Never set: always 0 |
| 415 | `302NAR_Know_Exch` | Number | 1, 2 | `hussef` (302nar), `refugeem` (302nar), `saquesh` (302nar) | `saquesh` (302nar), `serlead` (302nar), `serthug` (302nar) | Picks lines in `saquesh`, `serlead`, `serthug` |
| 416 | `302NAR_Know_Serr` | Number | 1 | `hussef` (302nar), `refugeem` (302nar) | `saquesh` (302nar), `serlead` (302nar), `serthug` (302nar) | Picks lines in `saquesh`, `serlead`, `serthug` |
| 487 | `302_AngryExchangeThug` | Number | counts down, counts up | `adana` (302nar), script `a_chest_exch02` (302nar), script `a_chest_exch03` (302nar), script `a_door_exch03` (302nar) and 2 more | script `k_exch_dead` (302nar), script `k_heartbt_exch` (302nar) | **over 0**: turns hostile; starts or stops a fight |
| 488 | `303NAR_Kath_Asleep` | Boolean | TRUE | `waterurn` (303nar) | `kath` (303nar), `waterurn` (303nar), script `a_voggaawake` (303nar) | **FALSE**: starts conversation; repositions characters. **TRUE**: starts conversation; repositions characters. Picks lines in `kath`, `waterurn` |
| 489 | `303NAR_Vogga_Asleep` | Boolean | FALSE, TRUE | `twidomo` (303nar), `twiserv` (303nar), `vogga` (303nar) | `vogga` (303nar), `waterurn` (303nar), script `a_voggaasleepcon` (303nar), script `a_voggaawake` (303nar) | **FALSE**: starts conversation; repositions characters. **TRUE**: starts conversation. Picks lines in `vogga`, `waterurn` |
| 490 | `301NAR_Domo` | Number | 1–4 | `twidomo` (301nar, 306nar), script `a_voggadance` (303nar) | `twidomo` (301nar, 306nar), script `a_voggadance` (303nar) | **3**: starts conversation; spawns `twilekdomo`; opens or locks doors. Picks lines in `twidomo` |
| 491 | `303NAR_PylonPower` | Number | 0–4 | `fassa` (303nar), `lasavvou` (303nar), `term_pow` (303nar) | `term_pow` (303nar), `term_py1` (303nar), `term_py2` (303nar), `term_py3` (303nar) | Picks lines in `term_pow`, `term_py1`, `term_py2` and 1 more |
| 492 | `300NAR_IDSIG_01` | Number | 1 | `term_py2` (303nar) | `tienn` (301nar) | Picks lines in `tienn` |
| 493 | `300NAR_IDSIG_02` | Number | 1 | `term_py1` (303nar) | `tienn` (301nar) | Picks lines in `tienn` |
| 494 | `300NAR_IDSIG_03` | Number | 1 | `term_py3` (303nar) | `tienn` (301nar) | Picks lines in `tienn` |
| 495 | `303NAR_PylonAccess` | Number | 1, 2 | `fassa` (303nar), `term_py1` (303nar), `term_py2` (303nar), `term_py3` (303nar) | `fassa` (303nar), `term_py1` (303nar), `term_py2` (303nar), `term_py3` (303nar) | Picks lines in `fassa`, `term_py1`, `term_py2` and 1 more |
| 500 | `300NAR_ZezKaiEll` | Number | – | – | `vrook` (602dan, 604dan) | Picks lines in `vrook`. Never set: always 0 |
| 506 | `300NAR_T3M4` | Number | 1, 2, 4, 5 | `b4r5` (303nar), `hanapt` (303nar), `kodin` (301nar), `miraapt` (303nar) and 3 more | `b5d8` (303nar), `c7e3` (303nar), `hanapt` (303nar), `kodin` (303nar) and 6 more | **at most 1**: spawns `n_commf003`. **over 1**: spawns `n_walrusman001`. **4**: starts conversation; opens or locks doors. Picks lines in `c7e3`, `b5d8`, `hanapt` and 2 more |
| 507 | `303NAR_T3M4_Solo` | Boolean | FALSE, TRUE | `b5d8` (303nar), `hanapt` (303nar), `miraapt` (303nar), `test1` (303nar) and 1 more | script `a_t3m4exit` (303nar), script `a_t3m4intro` (303nar) | **TRUE**: starts conversation; spawns `b4d4`, `n_commf003`, `n_walrusman001` +1; opens or locks doors |
| 508 | `300NAR_Bounty_Attack` | Number | 1, 2 | `3cfd` (303nar, 304nar), `attwarn2` (301nar), `visquis` (301nar), script `a_attonparty`† (301nar) | `devthug` (304nar), `gandthug` (304nar), `test1` (303nar), `tranthug` (304nar) and 12 more | **1**: moves the player to `003EBO`; starts conversation `HanhBoun`, `Attwarn`, `attstop`; spawns `p_hanharr`. **at least 1**: starts conversation `MiraBoun`; spawns `p_mira`; removes `Rod_Jekk`, `Tran_Jekk`, `tr_jekkdoor`. **2**: moves the player to `003EBO`; changes the party; switches the controlled character. **at most 2**: starts conversation `MiraBoun`; spawns `p_mira`; removes `Rod_Jekk`, `Tran_Jekk`, `tr_jekkdoor`. Picks lines in `devthug`, `twilekdo`, `gandthug` and 3 more |
| 516 | `300NAR_Chano` | Number | – | – | `chano` (303nar) | Picks lines in `chano`. Never set: always 0 |
| 524 | `351NAR_Bounty_Board` | Number | 1 | `console01` (351nar), `console03` (351nar), `console04` (351nar), script `a_logout_power3` (351nar) | `console01` (351nar), `console01b` (351nar), `console03` (351nar), `console04` (351nar) and 1 more | **0**: gives XP. Picks lines in `console01`, `console01b`, `console03` and 1 more |
| 525 | `300NAR_Dev` | Number | – | – | – | **Unused** |
| 526 | `301NAR_MIRA_SPAWN` | Boolean | FALSE, TRUE | `ref_mira` (301nar) | `ref_mira` (301nar), script `tr_spawn_enter` (301nar) | **FALSE**: starts conversation `ref_mira`; spawns `p_mira`. Picks lines in `ref_mira` |
| 527 | `301NAR_Mira_Warning` | Number | 1 | `3cfd` (303nar), `hanhboun` (303nar), `miraboun` (303nar) | `attwarn` (306nar), `vossk` (301nar), script `a_miraapatconv` (303nar), script `k_301_attonwarn2` (301nar) | **1**: starts conversation `Attwarn2`; changes the party; repositions characters. Picks lines in `attwarn`, `vossk` |
| 528 | `301NAR_T3_Sold` | Number | 1, 2 | `kodin` (301nar), `t3m4` | `kodin` (301nar), `t3m4`, `visquis` (301nar), script `k_004_heart` (004ebo) and 1 more | **over 0**: moves the player to `003EBO`, `003ebo`, `301nar`; changes the party; switches the controlled character. Picks lines in `kodin`, `visquis`, `t3m4` |
| 529 | `301_FIRST_ENTER` | Boolean | TRUE | script `a_setup_cs` (301nar), script `k_301_enter` (301nar) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 37 more | **FALSE**: moves the player to `201TEL`, `262TEL`; plays movie; changes the party. **TRUE**: plays movie `NarMov01` |
| 535 | `303NAR_Gand_Attack` | Number | 1 | `duroamb2` (303nar) | script `k_gand_spawn` (303nar) |  |
| 547 | `300NAR_Visquis_Call` | Boolean | TRUE | script `k_301_heartbeat` (301nar) | `airtaxi2` (301nar, 303nar), `airtaxi` (302nar), `kaalanah` (306nar), `testexch` (301nar) and 3 more | **TRUE**: starts conversation `303Mira`; spawns `p_hanharr`, `p_mira`. Picks lines in `airtaxi`, `airtaxi2` |
| 554 | `300NAR_ODIS_EMPLOYEED` | Boolean | FALSE, TRUE | `fassa` (303nar), script `k_enter_302` (302nar) | script `k_enter_302` (302nar) | **TRUE**: removes `odis` |
| 572 | `371NAR_SWOOP_MIN` | Number | 0, 59, worked out | script `heartbeat` (371nar), script `k_301_mapenter` (301nar) | script `k_301_mapenter` (301nar) | **59**: sets `371NAR_SWOOP_B_MIN`, `371NAR_SWOOP_B_MSEC`, `371NAR_SWOOP_B_SEC` +2 |
| 573 | `371NAR_SWOOP_SEC` | Number | 0, 59, worked out | script `heartbeat` (371nar), script `k_301_mapenter` (301nar) | script `k_301_mapenter` (301nar) | **59**: sets `371NAR_SWOOP_B_MIN`, `371NAR_SWOOP_B_MSEC`, `371NAR_SWOOP_B_SEC` +2 |
| 574 | `371NAR_SWOOP_MSEC` | Number | 0, 99, worked out | script `heartbeat` (371nar), script `k_301_mapenter` (301nar) | script `k_301_mapenter` (301nar) | **99**: sets `371NAR_SWOOP_B_MIN`, `371NAR_SWOOP_B_MSEC`, `371NAR_SWOOP_B_SEC` +2 |
| 575 | `371NAR_SWOOP_B_MIN` | Number | worked out | script `k_301_mapenter` (301nar) | script `k_301_mapenter` (301nar) |  |
| 576 | `371NAR_SWOOP_B_SEC` | Number | worked out | script `k_301_mapenter` (301nar) | script `k_301_mapenter` (301nar) |  |
| 577 | `371NAR_SWOOP_B_MSEC` | Number | worked out | script `k_301_mapenter` (301nar) | script `k_301_mapenter` (301nar) |  |
| 581 | `301NAR_Swoop_Champ` | Number | 1 | `modo` (301nar) | `modo` (301nar) | Picks lines in `modo` |
| 598 | `301NAR_Geeda_Planets` | Number | 1, counts up | `geeda_gbl` (501ond), `geeda` (301nar), script `a_stock_geeda` (601dan, 603dan) | `geeda_gbl` (501ond, 601dan), `geeda` (301nar), script `a_stock_geeda` (601dan, 603dan), script `a_store_geeda` (603dan) | **other checks**: gives items `a_band_x01`, `a_belt_17`, `a_heavy_06` +15; sets `501OND_Geeda_Stock`, `601DAN_Geeda_Stock`, `301NAR_Geeda_Stock`. **2**: gives items `a_belt_17`, `a_heavy_06`, `a_helm_13` +7. **3**: gives items `a_band_x01`, `a_heavy_09`, `a_light_12` +5 |
| 599 | `301NAR_Geeda_Stock` | Number | counts up | `geeda` (301nar) | `geeda` (301nar) |  |
| 603 | `301NAR_Ratrin_Answer` | Number | 1, 2 | `ratrin` (301nar) | `cahhmakt` (004ebo), `ratrin` (004ebo) | Picks lines in `cahhmakt`, `ratrin` |
| 688 | `303NAR_Enforcers_Dead` | Number | counts up | script `k_enforcer_death` (303nar) | script `k_enforcer_death` (303nar) | **2**: starts conversation |
| 704 | `304NAR_Visquis_Meet` | Number | 1–3 | `visenter` (304nar), `visquis` (304nar), `zezkaiel` (303nar) | `visenter` (304nar), `zezkaiel` (303nar), script `a_visleaveconv` (304nar), script `a_visquisconv` (304nar) and 2 more | **1**: starts conversation; spawns `Npc_vrook002`. **at most 1**: starts conversation. **2**: starts conversation `VisEnter`; opens or locks doors. **3**: starts conversation `VisLeave`; opens or locks doors. Picks lines in `zezkaiel`, `visenter` |
| 706 | `303_Dance_Machine` | Number | 1–3 | `twidomo` (303nar), `twiserv` (303nar), `vogga` (303nar) | `twidomo` (303nar), `twiserv` (303nar), `vogga` (303nar) |  |
| 708 | `303NAR_Hanharr_Side` | Number | 0, 1 | `305han` (305nar), `genodisc` (305nar), `hanhboun` (303nar) | `305alarm` (305nar), `305end` (305nar), `305han2` (305nar), `305han` (305nar) and 13 more | **0**: starts conversation `MiraApt`, `ref_mira`; switches the controlled character; spawns `p_mira`. **at most 0**: starts conversation `MiraBoun`; spawns `p_mira`; removes `Rod_Jekk`, `Tran_Jekk`, `tr_jekkdoor`. **1**: moves the player to `303NAR`; removes `Hanharr`; switches the controlled character. Picks lines in `305han2`, `twilekat`, `305kreia` and 6 more |
| 710 | `302NAR_AttonTwilek` | Number | 1–3 | `attontwi2` (302nar), `attontwi` (302nar) | `attontwi` (302nar), script `tr_atton_enter1` (302nar), script `tr_atton_enter2` (302nar) | **1**: starts conversation `attontwi`. Picks lines in `attontwi` |
| 711 | `303NAR_Got_Codes` | Number | 1 | `b5d8` (303nar) | `hanapt` (303nar), `miraapt` (303nar), script `a_t3returnconv` (303nar) | **1**: starts conversation `miraapt`. Picks lines in `hanapt`, `miraapt` |
| 714 | `305NAR_Visquis_Attack` | Number | 1 | `305vis` (305nar), `visquis` (305nar) | `miraapt` (303nar), script `a_post305conv` (303nar), script `a_zezconv` (303nar) | **at most 0**: starts conversation; spawns `Npc_vrook002`. Picks lines in `miraapt` |
| 718 | `303NAR_T3_Mission` | Number | 1 | `b5d8` (303nar), `miraapt` (303nar) | `hanapt` (303nar), `kodin` (301nar), `miraapt` (303nar), `t3m4` and 3 more | **0**: moves the player to `003EBO`, `003ebo`, `301nar`; changes the party; switches the controlled character. Picks lines in `t3m4`, `hanapt`, `miraapt` and 2 more |
| 719 | `351NAR_Ebon_Released` | Number | 1 | `console01` (351nar), `console03` (351nar), `console04` (351nar), script `a_logout_power3` (351nar) | `console03` (351nar), `console04` (351nar), script `k_351_miraend` (351nar) | **0**: gives XP; opens or locks doors. **at least 1**: moves the player to `007EBO`; plays movie `NarMov07`; sets `351NAR_G0T0_Ship` |
| 730 | `303NAR_PylonFailures` | Number | counts up | `term_py1` (303nar), `term_py2` (303nar), `term_py3` (303nar) | `term_py1` (303nar), `term_py2` (303nar), `term_py3` (303nar) | Picks lines in `term_py2`, `term_py1`, `term_py3` |
| 737 | `301_INTRO_SCENE` | Number | 1, 2 | script `k_sup_galaxymap`, script `tr_301_first` (003ebo) | script `k_sup_galaxymap`, script `tr_301_first` (003ebo) | **0**: moves the player to `201TEL`, `262TEL`; plays movie; sets `003EBO_RETURN_DEST`, `701_FIRST_SCENE`, `000_Atriscs1` +2. **1**: starts conversation `attontmp`; repositions characters |
| 740 | `301NAR_Know_G0T0` | Number | 1 | `fassa` (303nar), `twiserv` (303nar), `vogga` (303nar), `vogthugs` (301nar, 306nar) | `twiserv` (303nar), `vogga` (303nar), `voggathg` (303nar) | Picks lines in `twiserv`, `vogga`, `voggathg` |
| 741 | `303NAR_Know_Hijack` | Number | 1 | `fassa` (303nar) | `miraapt` (303nar), `twiserv` (303nar), `vogga` (303nar), `voggathg` (303nar) | Picks lines in `twiserv`, `miraapt`, `vogga` and 1 more |
| 774 | `303NAR_LUN` | Number | counts up | script `k_301_lureac` (303nar) | script `k_301_lureac` (303nar) | **at least 3**: journal `30011 22` |
| 806 | `301NAR_Tribute_Level` | Number | worked out | `recontac` (301nar, 306nar) | `recontac` (301nar, 306nar) | Picks lines in `recontac` |
| 871 | `306_DEAD_TWIN_SUNS` | Number | counts up | script `k_twinsun_death` (306nar) | `301twin` (301nar), script `k_twinsun_death` (306nar) | **at least 2**: starts conversation `twindead`; opens or locks doors. Picks lines in `301twin` |
| 893 | `351NAR_Power` | Number | 1, 10, 11, 100, 101, 110, 111 | `console03` (351nar), `console04` (351nar), script `k_351_enter` (351nar) | `console01` (351nar), `console03` (351nar), `console04` (351nar), script `a_logout_power3` (351nar) | **at least 100**: opens or locks doors. Picks lines in `console03`, `console04` |
| 896 | `351NAR_KnowBoard` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console03` (351nar), `console04` (351nar) | `console01` (351nar), `console01b` (351nar), `console03` (351nar), `console04` (351nar) | Picks lines in `console01`, `console01b`, `console03` and 1 more |
| 906 | `351NAR_TurretCount` | Number | counts up | script `k_def_death_tur` (351nar) | `auddoor` (351nar), script `k_def_death_tur` (351nar) | **at least 6**: opens or locks doors. Picks lines in `auddoor` |
| 909 | `303NAR_Entered` | Number | 1 | `test1` (303nar), `testexch` (301nar) | script `k_301_heartbeat` (301nar), script `tr_ehawk_custom` (301nar) |  |
| 910 | `302NAR_Entered` | Number | 1 | `testexch` (301nar), script `k_enter_302` (302nar) | script `k_301_heartbeat` (301nar), script `k_enter_302` (302nar), script `k_redeclcutbegin` (301nar), script `tr_ehawk_custom` (301nar) | **0**: journal `LandingRights 15`; starts conversation `RECutArr`; spawns `n_twilekm003` |
| 917 | `351NAR_FIRST_TIME` | Boolean | FALSE, TRUE | `gotoyach` (301nar), `miraapt` (303nar), `tienn` (301nar), script `k_351_enter` (351nar) | script `k_351_enter` (351nar) | **TRUE**: starts conversation `gotocut1`; switches the controlled character; sets `351NAR_Power`, `800DRO_Console_56`, `800DRO_Count_01` |
| 918 | `306NAR_Goto_Pazaak` | Number | 1 | `drdplay` (306nar) | `g0t0` | Picks lines in `g0t0` |
| 920 | `301NAR_Goto_Swoop` | Number | 1 | `borna` (301nar), `guron` (301nar), `lupo` (301nar), `nodobo` (301nar) | `borna` (301nar), `g0t0`, `guron` (301nar), `lupo` (301nar) and 1 more | **0**: sets `000_Goto_Crimes`. Picks lines in `g0t0` |
| 921 | `351NAR_Party1` | Number | 0–2, 4–11 | `gotoyach` (301nar), `miraapt` (303nar), `tienn` (301nar) | `auddoor` (351nar), `gotocut1` (351nar), `gotoyach` (301nar), `miraapt` (303nar) and 1 more | Picks lines in `gotoyach`, `tienn`, `miraapt` |
| 922 | `351NAR_Party2` | Number | 0–2, 4–11 | `gotoyach` (301nar), `miraapt` (303nar), `tienn` (301nar) | `auddoor` (351nar), `gotocut1` (351nar) |  |
| 923 | `303NAR_Goto_Ware` | Number | 1 | `t3m4` | `g0t0`, `t3m4` | Picks lines in `t3m4`, `g0t0` |
| 924 | `301NAR_Goto_Jekk` | Number | 1 | `visquis` (301nar) | `g0t0` | Picks lines in `g0t0` |
| 925 | `303NAR_Goto_Bith` | Number | 1 | script `a_btststdead` (303nar) | `g0t0` | Picks lines in `g0t0` |
| 948 | `351NAR_Mine01` | Number | 1 | `console01` (351nar), `console01b` (351nar) | `console01` (351nar), `console01b` (351nar) | **0**: gives XP |
| 950 | `351NAR_Mine02` | Number | 1 | `console01` (351nar), `console01b` (351nar) | `console01` (351nar), `console01b` (351nar) | **0**: gives XP |
| 951 | `351NAR_Turret01` | Number | 1 | `console01` (351nar), `console01b` (351nar) | `console01` (351nar), `console01b` (351nar) | **0**: gives XP |
| 952 | `351NAR_Turret02` | Number | 1 | `console01` (351nar), `console01b` (351nar) | `console01` (351nar), `console01b` (351nar) | **0**: gives XP |
| 953 | `351NAR_Cell01` | Number | 1 | `console01` (351nar), `console01b` (351nar) | `console01` (351nar), `console01b` (351nar) | **0**: gives XP |
| 954 | `351NAR_Droid01` | Number | 1 | `console01` (351nar), `console01b` (351nar) | `console01` (351nar), `console01b` (351nar) | **0**: gives XP |
| 967 | `300NAR_From_MiraApt` | Boolean | FALSE, TRUE | `hanapt` (303nar), `miraapt` (303nar), `term_help` (303nar), script `k_301_mapenter` (301nar) | script `k_301_mapenter` (301nar) | **TRUE**: starts conversation; removes `Vossk` |
| 968 | `303NAR_SWITCH_TO_PC` | Boolean | FALSE, TRUE | `attwarn2` (301nar), `miraapt` (303nar) | `test1` (303nar) |  |
| 969 | `301NAR_Zhug_Attack` | Boolean | FALSE | `attwarn2` (301nar) | – | Never read |
| 974 | `304NAR_Fem_Twilek` | Number | 1 | `twilekat` (304nar) | `twilekat` (304nar) | Picks lines in `twilekat` |
| 978 | `305NAR_Intro` | Number | 1 | `305han` (305nar) | script `k_305_intro` (305nar) |  |
| 985 | `305NAR_PC_Saved` | Number | 1 | `305alarm` (305nar), `genodisc` (305nar) | `ringdoor` (305nar), script `a_ringdrdlg` (305nar), script `k_enablemap` (305nar) | **1**: starts conversation `visquis`. Picks lines in `ringdoor` |

### Dxun

61 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 73 | `401DXN_Zhug_Encounter` | Number | counts up | `dezanti` (401dxn) | `dezanti` (401dxn) | Picks lines in `dezanti` |
| 74 | `401DXN_Zhug_Talked` | Number | 1 | script `a_zhugtalk` (401dxn) | script `a_zhugtalk` (401dxn) |  |
| 75 | `401DXN_Man_Guide` | Number | 1 | script `k_401enter` (401dxn) | – | Never read |
| 76 | `403DXN_Camp_Visited` | Number | 1, 2 | `mand_cs1` (403dxn), `mandalor` (403dxn), `meetm_cs` (403dxn), script `a_con_mandend` (403dxn) and 3 more | `sentry` (402dxn), script `k_401enter` (401dxn), script `k_403_enter` (403dxn), script `k_cloak_user` (402dxn) and 4 more | **0**: starts conversation `meetm_cs`. **over 0**: spawns `f_man_guide`; sets `401DXN_Man_Guide`. **under 1**: starts conversation `sentry2`. Picks lines in `sentry` |
| 81 | `401DXN_Circle_Scene` | Number | 1 | script `a_circlecut1` (401dxn) | script `a_circlecut1` (401dxn) | **0**: starts conversation; spawns `c_maalraas_cs` |
| 84 | `402DXN_Sentry_Talk` | Number | 1 | script `tr_sentrytlk` (402dxn) | script `tr_sentrytlk` (402dxn) |  |
| 85 | `402DXN_Sentry_Bypass` | Number | 0 | `sentry` (402dxn) | `sentry` (402dxn) | Picks lines in `sentry` |
| 87 | `402DXN_SentryPost` | Boolean | FALSE, TRUE | `sentry` (402dxn), script `k_402_enter` (402dxn) | script `k_402_enter` (402dxn), script `tr_sentryblock` (402dxn) | **FALSE**: starts conversation `sentry2`. **TRUE**: repositions characters |
| 88 | `402DXN_Kumus_Reward` | Boolean | TRUE | `kumus` (402dxn, 403dxn) | `kumus` (403dxn) | **FALSE**: gives credits. **TRUE**: gives credits. Picks lines in `kumus` |
| 89 | `402DXN_Quest_Boma` | Number | counts up | script `k_user_questboma` (402dxn) | `kumus` (402dxn), script `k_user_questboma` (402dxn) | Picks lines in `kumus` |
| 90 | `403DXN_Missing_Mand` | Number | 1–6, from the dialogue | `deton` (402dxn), `kumus` (402dxn), `xarga` (403dxn), script `a_mm_set` (410dxn, 411dxn) | `deton` (402dxn), `kumus` (402dxn), `mandalor` (403dxn), `xarga` (403dxn) and 2 more | **3**: spawns `npc_kumus`. Picks lines in `xarga`, `mandalor`, `kumus` and 1 more |
| 91 | `403DXN_ES_Quest` | Number | 1–4 | `deton2` (402dxn), `mandalor` (403dxn), script `a_es_reward` (501ond), script `a_es_start` (501ond) | `deton2` (402dxn), `mandalor` (403dxn), script `c_es_done` (501ond), script `c_es_started` (501ond) | Picks lines in `mandalor` |
| 92 | `402DXN_ScoutHunt` | Number | 1, 4, counts up | `kelborn` (402dxn), script `a_kel_wpwalk` (410dxn), script `tr_scout2tlk` (402dxn), script `tr_scouttlk` (402dxn) | `kelborn` (402dxn), `sarge` (403dxn), script `a_kel_wpwalk` (410dxn), script `tr_scout2tlk` (402dxn) and 1 more | **0**: spawns `npc_2scout1`, `npc_2scout2`, `npc_scout1` +1; starts conversation; sets `402DXN_FirstScout`, `402DXN_SecondScout`. **3**: sets `403DXN_Price_Passage`. Picks lines in `sarge`, `kelborn` |
| 93 | `402DXN_FirstScout` | Number | 1 | script `tr_scouttlk` (402dxn) | script `tr_scouttlk` (402dxn) | **1**: starts conversation; spawns `npc_scout1`, `npc_scout2`; sets `402DXN_ScoutHunt` |
| 103 | `402DXN_SecondScout` | Number | 1 | script `tr_scout2tlk` (402dxn) | script `tr_scout2tlk` (402dxn) | **1**: starts conversation; sets `402DXN_ScoutHunt` |
| 104 | `403DXN_TechSupport` | Number | 1, 4, counts up | `ts_comp` (403dxn), `ts_wire` (403dxn), `zuka` (403dxn) | `gategrd` (403dxn), `mandalor` (403dxn), `ts_comp` (403dxn), `ts_wire` (403dxn) and 3 more | **4**: sets local flags. Picks lines in `zuka`, `mandalor`, `gategrd` |
| 105 | `403DXN_CannokTrouble` | Number | 1, 5 | `zuka` (403dxn) | `kelborn` (403dxn), `mandalor` (403dxn), `zuka` (403dxn), script `c_pp_check` (501ond) | **5**: sets local flags. Picks lines in `mandalor`, `zuka`, `kelborn` |
| 108 | `403DXN_TS_Wires` | Number | 1 | `ts_wire` (403dxn) | `zuka` (403dxn) | Picks lines in `zuka` |
| 109 | `403DXN_TS_Telecomp` | Number | 1 | `ts_comp` (403dxn) | `zuka` (403dxn), script `k_403_enter` (403dxn) | **1**: plays a room animation. Picks lines in `zuka` |
| 110 | `403DXN_Price_Passage` | Number | 1, 50, counts up | `gategrd` (403dxn), `kelborn` (402dxn), `mandalor` (403dxn), `xarga` (403dxn) and 5 more | `gategrd` (403dxn), `kelborn` (402dxn), `mandalor` (403dxn), `xarga` (403dxn) and 3 more | **1**: sets local flags. Picks lines in `mandalor`, `kelborn`. See the value guide |
| 111 | `403DXN_Zakkeg_Ch` | Number | 2, 3 | `gategrd` (403dxn), script `k_zak_death` (402dxn) | `mandalor` (403dxn), script `c_pp_check` (501ond), script `c_zc_done`† (403dxn) | **3**: sets local flags. Picks lines in `mandalor` |
| 113 | `402DXN_Kumus_Rewar` | Number | – | – | – | **Unused** |
| 118 | `410DXN_Ramp_Spawns` | Number | counts up | script `tr_spawnfirst` (410dxn) | script `tr_spawnfirst` (410dxn) | **0**: spawns `g_darkjedi002`, `g_sithcomm002`, `g_sithtroop004` +1. **1**: spawns `g_darkjedi002`, `g_sithcomm002`, `g_sithtroop004` +1. **2**: spawns `g_darkjedi002`, `g_sithcomm002`, `g_sithtroop004` +1. **3**: spawns `g_darkjedi002`, `g_sithcomm002`, `g_sithtroop004` +1 |
| 171 | `403DXN_Kumus_Story` | Number | 1, from the dialogue | `xarga` (403dxn), script `a_setkumusexpose` (410dxn, 411dxn) | `kumus` (403dxn), `xarga` (403dxn), script `c_chkkumusexpose` (410dxn, 411dxn), script `k_402_enter` (402dxn) and 1 more | **0**: starts conversation. Picks lines in `kumus`, `xarga` |
| 257 | `402DXN_PPC_Count` | Number | counts up | script `k_check_item` (402dxn) | script `k_check_item` (402dxn) |  |
| 261 | `403DXN_Battle_Circle` | Number | counts up | script `k_fab_dueluser` (403dxn), script `tr_circle` (403dxn) | `sarge` (403dxn), script `k_403_user` (403dxn), script `k_fab_dueluser` (403dxn), script `tr_circle_warn` (403dxn) and 1 more | **1**: removes. **3**: removes. Picks lines in `sarge` |
| 262 | `403DXN_Duel_Start` | Location | worked out | `sarge` (403dxn) | script `k_403_user` (403dxn), script `k_fab_dueluser` (403dxn), script `tr_circle_warn` (403dxn), script `tr_circle` (403dxn) |  |
| 263 | `403DXN_Battle_CNPCs` | Number | counts down, worked out | `fight` (262tel), `sarge` (403dxn) | script `k_262_ud` (262tel), script `k_403_user` (403dxn), script `k_dojo_ud` (262tel), script `k_fab_dueluser` (403dxn) and 3 more | **over 0**: changes the party; changes sides. **over 1**: changes the party; changes sides. **over 2**: changes the party; changes sides. **over 3**: changes the party; changes sides. **over 4**: changes the party; changes sides. 3 more cases |
| 264 | `403DXN_Battle_CNPC0` | Number | 0–6, counts up | `fight` (262tel), `sarge` (403dxn) | script `k_262_ud` (262tel), script `k_403_user` (403dxn), script `k_dojo_ud` (262tel), script `k_fab_dueluser` (403dxn) and 3 more | Also reached by [a built name](#names-put-together-at-run-time) |
| 265 | `403DXN_Battle_CNPC1` | Number | 0–6, counts up | `fight` (262tel), `sarge` (403dxn) | script `k_262_ud` (262tel), script `k_403_user` (403dxn), script `k_dojo_ud` (262tel), script `k_fab_dueluser` (403dxn) and 3 more | Also reached by [a built name](#names-put-together-at-run-time) |
| 279 | `402DXN_Sentry_Killer` | Number | 1 | `sentry` (402dxn) | `mandalor` (403dxn), script `tr_sentryblock` (402dxn) | Picks lines in `mandalor` |
| 298 | `402DXN_Davrel_Fate` | Number | 0–6 | `davrel` (402dxn), script `k_fab_dueluser` (403dxn), script `k_zak_death` (402dxn), script `tr_circle` (403dxn) | `gategrd` (403dxn), `gen_mand` (403dxn), script `k_402_enter` (402dxn), script `k_403_enter` (403dxn) and 3 more | **over 0**: repositions characters. **1**: spawns `npc_davrel`; starts conversation; repositions characters. **3**: journal `zchallenge 30`; starts conversation; repositions characters. **4**: repositions characters. **over 4**: removes `npc_davrel`. Picks lines in `gen_mand`, `gategrd`. See the value guide |
| 304 | `403DXN_Rumor_Mand` | Number | 0–5 | `gen_mand` (403dxn) | `gen_mand` (403dxn) | Picks lines in `gen_mand` |
| 324 | `403DXN_Sith_Attack` | Number | 1–5 | `sith_att` (403dxn), script `k_403_hb` (403dxn) | `bralor` (403dxn), `davrel` (403dxn), `gategrd` (403dxn), `gen_mand` (403dxn) and 18 more | **0**: spawns `sith_ass_405`, `sith_ass_406`; starts conversation; repositions characters. **over 0**: journal `battle_circle 0`, `battle_circle 30`, `battle_circle 40` +5; starts conversation `zukabark`; changes the party. **1**: starts conversation `sith_att`; spawns `sith_ass_403`. **at least 1**: starts conversation `sith_att`; opens or locks doors; repositions characters. **at most 4**: starts conversation `sith_att`; opens or locks doors; repositions characters. 2 more cases. Picks lines in `sith_att`, `bralor`, `davrel` and 10 more. See the value guide |
| 346 | `403DXN_Second_Visit` | Number | 1 | `t3kelbrn` (003ebo), script `temp` (403dxn), script `a_second_visit`† (403dxn) | `bralor` (403dxn), `davrel` (403dxn), `gategrd` (403dxn), `gen_mand` (403dxn) and 10 more | **0**: starts conversation; sets `403DXN_Camp_Visited`. **1**: journal `explosivesit 20`; starts conversation; spawns `npc_kelborn`. Picks lines in `bralor`, `davrel`, `gategrd` and 6 more |
| 359 | `411DXN_Complete` | Number | 1 | `xarga` (411dxn), script `temp` (403dxn) | `shuttle` (403dxn), `sith_att` (403dxn), `zuka` (403dxn), script `a_to_iziz2` (501ond) and 1 more | **0**: moves the player to `501OND`; changes the party; removes. **1**: starts conversation; changes the party; repositions characters |
| 445 | `403DXN_Battle_CNPC2` | Number | 0–6, counts up | `fight` (262tel), `sarge` (403dxn) | script `k_262_ud` (262tel), script `k_403_user` (403dxn), script `k_dojo_ud` (262tel), script `k_fab_dueluser` (403dxn) and 3 more | Also reached by [a built name](#names-put-together-at-run-time) |
| 465 | `401DXN_Visited` | Number | 1 | script `k_401enter` (401dxn) | `003atton` (003ebo), `atton`, `mandlead` (605dan), script `k_sup_galaxymap` | **0**: changes galaxy map destinations; plays movie `OndScn01`; sets `003EBO_BACKGROUND`, `003EBO_RETURN_DEST`, `401DXN_STARTED`. Picks lines in `atton`, `mandlead` |
| 478 | `403DXN_PARTY1_NPC1` | Number | – | – | – | **Unused** |
| 479 | `403DXN_PARTY1_NPC2` | Number | – | – | – | **Unused** |
| 480 | `403DXN_PARTY2_NPC1` | Number | -1, 0, 4, 7, 9, 11 | `kelborn` (403dxn) | `kelborn` (403dxn), `reunion` (401dxn), `xarga` (411dxn), script `k_401enter` (401dxn) and 2 more | Picks lines in `kelborn` |
| 481 | `403DXN_PARTY2_NPC2` | Number | -1–5, 7–11 | `kelborn` (403dxn) | `kelborn` (403dxn), `xarga` (411dxn), script `k_401enter` (401dxn), script `k_403_enter` (403dxn) and 1 more | Picks lines in `kelborn` |
| 482 | `403DXN_PARTY2_NPC3` | Number | -1–5, 7–11 | `kelborn` (403dxn) | `kelborn` (403dxn), `xarga` (411dxn), script `k_401enter` (401dxn), script `k_403_enter` (403dxn) and 1 more |  |
| 587 | `411DXN_Tempt_NPC` | Number | 0, 4, 7, 9, 11 | `ritlead` (411dxn) | `atton`, `baodur`, `disciple`, `handmaiden` and 2 more | Picks lines in `baodur`, `disciple`, `mira` and 3 more |
| 588 | `411DXN_Tempt` | Number | 1, 2 | `ritlead` (411dxn) | `atton`, `baodur`, `disciple`, `handmaiden` and 2 more | Picks lines in `baodur`, `disciple`, `mira` and 3 more |
| 666 | `401_FIRST_ENTER` | Boolean | TRUE | script `a_setup_cs` (301nar), script `k_401enter` (401dxn) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 37 more | **FALSE**: sets `401DXN_Visited`. **TRUE**: changes the party |
| 673 | `421DXN_Total_Enemies` | Number | 0, counts up | script `k_421_enemygo` (421dxn), script `k_421_modload` (421dxn) | script `k_421_enemydead2` (421dxn), script `k_421_enemydead3` (421dxn), script `k_421_enemydead4` (421dxn), script `k_421_enemydead5` (421dxn) and 3 more | **other checks**: sets `421DXN_Turret_Done` |
| 674 | `421DXN_Dead_Enemies` | Number | 0, counts up | script `k_421_enemydead2` (421dxn), script `k_421_enemydead3` (421dxn), script `k_421_enemydead4` (421dxn), script `k_421_enemydead5` (421dxn) and 3 more | script `k_421_ebohit` (421dxn), script `k_421_enemydead2` (421dxn), script `k_421_enemydead3` (421dxn), script `k_421_enemydead4` (421dxn) and 4 more |  |
| 675 | `421DXN_Turret_Done` | Boolean | FALSE, TRUE | script `k_421_enemydead2` (421dxn), script `k_421_enemydead3` (421dxn), script `k_421_enemydead4` (421dxn), script `k_421_enemydead5` (421dxn) and 4 more | script `k_421_modheart` (421dxn) | **TRUE**: moves the player to `003EBO`; gives XP; sets `401DXN_STARTED` |
| 676 | `421DXN_Start_Time` | Number | – | – | – | **Unused** |
| 678 | `421DXN_Timer_Started` | Boolean | TRUE | script `k_421_modheart` (421dxn) | script `k_421_modheart` (421dxn) | **FALSE**: sets `MIN_TIME_HOUR`, `MIN_TIME_MIL`, `MIN_TIME_MIN` +1. **TRUE**: sets `421DXN_Turret_Done` |
| 679 | `421DXN_START_SYNC` | Number | 1, 2 | script `k_421_eboheart` (421dxn) | script `k_421_eboheart` (421dxn) |  |
| 680 | `421DXN_END_SYNC` | Boolean | TRUE | script `k_421_ebohit` (421dxn) | script `k_421_ebohit` (421dxn), script `k_421_modheart` (421dxn) | **FALSE**: moves the player to `003EBO`; gives XP; sets `421DXN_Timer_Started`, `421DXN_Turret_Done`, `401DXN_STARTED` +4 |
| 689 | `401DXN_STARTED` | Number | 1–5 | `attond` (003ebo), script `k_003ebo_enter` (003ebo), script `k_421_ebohit` (421dxn), script `k_421_modheart` (421dxn) and 1 more | script `k_003ebo_enter` (003ebo), script `k_sup_galaxymap` | **0**: plays movie `OndScn01`; sets `003EBO_BACKGROUND`, `003EBO_RETURN_DEST`. **1**: moves the player to `003EBO`; plays movie. **2**: starts conversation `attond`; repositions characters. **4**: starts conversation `attond`; repositions characters. See the value guide |
| 705 | `403DXN_Return_Trigger` | Number | worked out | `mand_cs2` (403dxn) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | Picks lines in `t3kelbrn` |
| 880 | `410DXN_Begin` | Number | 1 | script `k_410_enter` (410dxn) | – | Never read |
| 889 | `400DXN_Space_Battle` | Number | 1, 2 | `attond` (003ebo) | – | Never read |
| 916 | `411DXN_Learn_Power` | Number | 7, 9, 16, 30, 35, 43, 45, 50, worked out | `taint1` (411dxn), `taint2` (411dxn) | `taint1` (411dxn), `taint2` (411dxn) | Picks lines in `taint1`, `taint2` |
| 958 | `402DXN_Scouts_Dead` | Number | counts up | script `k_scout_user` (402dxn) | `kelborn` (402dxn), script `k_scout_user` (402dxn) | **5**: journal `scouthunt 40`; spawns `npc_2scout002`. **at least 6**: sets `403DXN_Price_Passage`. Picks lines in `kelborn` |
| 990 | `403DXN_Kreia_Spawned` | Boolean | TRUE | `mand_cs1` (403dxn), `mandalor` (403dxn) | `sith_att` (403dxn) | **TRUE**: removes `kreia` |
| 996 | `404DXN_RECEIVED_DATA` | Boolean | TRUE | script `k_get_item` (404dxn) | script `k_get_item` (404dxn) |  |

### Onderon

49 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 77 | `501OND_Iziz_Visited` | Number | – | – | `manguide` (401dxn), `shuttle` (403dxn), script `c_manguide` (403dxn), script `k_fab_dueluser` (403dxn) | **0**: journal `battle_circle 0`, `battle_circle 30`, `battle_circle 40` +5; starts conversation; changes the party. Picks lines in `manguide`, `shuttle`. Never set: always 0 |
| 115 | `501OND_Mand_Join` | Number | 1 | script `k_501_enter` (501ond) | script `k_501_enter` (501ond) | **0**: changes the party; spawns `p_mand` |
| 120 | `502OND_First_Visa` | Number | 1 | `cp_terly` (502ond), `cp_tolas` (502ond), `gormo` (503ond), `sakarie` (503ond) and 1 more | `cp_terly` (502ond), `cp_tolas` (502ond), `gormo` (503ond), `sakarie` (503ond) and 1 more |  |
| 133 | `503OND_Cap_Murder` | Number | 1, 2, 4–8, from the dialogue | `al_droid` (512ond), `bahima` (503ond), `kiph` (503ond), `mp_128` (512ond) and 5 more | `bahima` (503ond), `d_thug` (512ond), `kiph` (503ond), `mp_riike` (502ond) and 9 more | **7**: spawns `npc_nikko`; removes `npc_nikko`; starts conversation. **8**: starts conversation. Picks lines in `bahima`, `nikko`, `kiph` and 3 more. See the value guide |
| 135 | `506OND_RD_Termset` | Number | 1 | `termeast` (506ond), `termnort` (506ond) | `ro_weed` (506ond), `termeast` (506ond), `termnort` (506ond) | Picks lines in `ro_weed`, `termeast`, `termnort` |
| 272 | `501OND_Rumor_Citizen` | Number | 0–4 | `gen_citf` (501ond, 502ond), `gen_citi` (501ond, 502ond) | `gen_citf` (501ond, 502ond), `gen_citi` (501ond, 502ond) | **0**: sets local flags. **1**: sets local flags. **2**: sets local flags. **3**: sets local flags. Picks lines in `gen_citf`, `gen_citi` |
| 273 | `501OND_Rumor_Soldier` | Number | 0–5, counts up | `gen_sold` (501ond, 502ond), `gn_rsold1` (506ond), `gn_rsold` (506ond), `gn_vsold` (506ond) and 1 more | `gen_sold` (501ond, 502ond), script `c_rumor_soldier` (222tel, 512ond) | **0**: sets local flags. **other checks**: sets local flags. **1**: sets local flags. **2**: sets local flags. **3**: sets local flags. 1 more cases. Picks lines in `gen_sold` |
| 274 | `501OND_Rumor_Worker` | Number | 0–4 | `gen_work` (501ond) | `gen_work` (501ond) | **0**: sets local flags. **1**: sets local flags. **2**: sets local flags. **3**: sets local flags. Picks lines in `gen_work` |
| 316 | `503OND_Rumor_Patron` | Number | 0–4 | `gen_patr` (503ond), `twf_patr` (503ond) | `gen_patr` (503ond), `twf_patr` (503ond) | Picks lines in `gen_patr`, `twf_patr` |
| 317 | `503OND_Rumor_Thug` | Number | 0–3, counts up | `gen_thug` (503ond), script `c_rumor_thug` (502ond) | `gen_thug` (503ond), script `c_rumor_thug` (502ond) | Picks lines in `gen_thug` |
| 320 | `502OND_Gelesi_Cantina` | Number | 1, 2 | `bostuco` (502ond), `cp_geles` (503ond), `mp_anda` (502ond), `mp_ponla` (502ond) and 3 more | `panar` (503ond), script `k_503_enter` (503ond) | **1**: spawns `npc_gelesi`, `npc_kavar`. Picks lines in `panar` |
| 334 | `503OND_Gelesi_Gone` | Number | 1, 2 | `cp_geles` (503ond), `panar` (503ond) | script `a_panar_back` (503ond), script `k_502_enter` (502ond) | **1**: sets local flags. **2**: sets local flags |
| 341 | `502OND_End_First` | Number | 1, 2 | `dhagon` (512ond), `kavar` (503ond), `tobin` (503ond), script `a_dhagon` (502ond) and 2 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 75 more | **0**: starts conversation `galaxy2`. **at most 0**: spawns `n_mand_train003`; changes sides `n_mand_train003`; starts or stops a fight. **over 0**: spawns `npc_kelborn`; removes `CircleMandalorian`, `TrainingMandalorian`, `npc_mandy_sarge` +4; changes the party. **1**: spawns `npc_gelesi`, `npc_kavar`; removes `kavar`; starts conversation. **2**: journal `explosivesit 20`; spawns `vaklu_troop`, `tobin`, `vaklu` +1; removes `dhagon`, `g_riiken`, `fake_kumus` +12. Picks lines in `bralor`, `davrel`, `gategrd` and 22 more |
| 348 | `502OND_Vocal_Vaklu` | Number | 1 | `al_poli` (502ond), `bostuco` (502ond), `intgate` (502ond), `mp_anda` (502ond) and 3 more | `mp_anda` (502ond), script `tr_anda_mess` (502ond) | **1**: starts conversation; spawns `anda_mess`. Picks lines in `mp_anda` |
| 370 | `500OND_DarkSide_Iziz` | Number | 1 | `kavar` (503ond), `tobin` (503ond), script `temp` (403dxn) | `bralor` (403dxn), `cp_replac` (502ond), `cs_tal_3` (511ond), `cs_vak_2` (504ond) and 65 more | **0**: removes `v_troop`, `sith_drexl`, `g_t_sonic02` +4; spawns `ro_sold_hvy001`, `ro_sold_gun001`, `va_sold_gun002` +25; starts conversation. **over 0**: spawns `vaklu_lead`, `vaklu_door`, `vaklu_sold` +1. **1**: spawns `c_boma1`, `ds_ro_sold`, `ds_ro_sold_cow` +37; starts conversation; removes `g_t_sonic02`, `g_t_trap002`, `g_t_trap005` +2. Picks lines in `t3kelbrn`, `xarga`, `bralor` and 19 more. See the value guide |
| 405 | `506OND_Slicer_Dead` | Number | 1, 2 | `kiph` (506ond) | `term_bom` (506ond), `termeast` (506ond), `termnort` (506ond), script `tr_boom` (506ond, 610dan) and 1 more | **0**: opens or locks doors; harms characters. Picks lines in `term_bom` |
| 414 | `506OND_Rumor_RSoldier` | Number | 0–3 | `gn_rsold1` (506ond), `gn_rsold` (506ond), `gn_vsold` (506ond) | `gn_rsold1` (506ond), `gn_rsold` (506ond), `gn_vsold` (506ond) | **0**: sets `501OND_Rumor_Soldier`. **1**: sets `501OND_Rumor_Soldier`. **2**: sets `501OND_Rumor_Soldier`. Picks lines in `gn_rsold`, `gn_rsold1`, `gn_vsold` |
| 418 | `506OND_End` | Number | 1, 2 | `506kreia` (506ond), `kavar` (506ond), `talia` (506ond), `vaklu` (506ond) | `851tobin` (851nih), `bralor` (403dxn), `davrel` (403dxn), `g0t0` and 11 more | **0**: spawns `geeda`, `geedagoods`. **over 0**: starts conversation `reunion`; changes the party; switches the controlled character. Picks lines in `g0t0`, `bralor`, `davrel` and 10 more |
| 419 | `506OND_MuseumThief` | Number | 1 | script `k_mus_treasure` (506ond) | `talia` (506ond) | Picks lines in `talia` |
| 426 | `502OND_Dhagon_Free` | Number | 1 | `mp_riike` (502ond), script `a_alibi_end2` (512ond) | script `k_512_enter` (512ond), script `tr_rik_start` (512ond) | **1**: starts conversation; spawns `npc_dhagon`, `vaklu_troop`; removes `bh_thug1`, `bh_thug2`, `bhunter1` +2. **at least 1**: starts conversation `ri_start`; spawns `g_sithcomm003`; sets `512OND_Riiken_Patrol` |
| 429 | `501OND_Joke_Response` | Number | 1 | `cp_guard` (501ond) | `th_lead` (512ond) | Picks lines in `th_lead` |
| 431 | `512OND_Riiken_Patrol` | Number | 1–3 | `ri_end` (512ond), `riiken` (512ond), script `k_rik_ud` (512ond), script `tr_rik_start` (512ond) | `gen_citf` (501ond, 502ond), `gen_citi` (501ond, 502ond), `gen_patr` (503ond), `gen_sold` (501ond, 502ond) and 8 more | **0**: starts conversation `ri_start`; spawns `g_sithcomm003`; repositions characters. Picks lines in `gen_citf`, `gen_citi`, `gen_sold` and 7 more |
| 438 | `502OND_Riot_PC` | Number | 1 | `mp_ponla` (502ond) | `gen_citf` (501ond, 502ond), `gen_citi` (501ond, 502ond), `gen_patr` (503ond), `gen_sold` (501ond, 502ond) and 5 more | Picks lines in `gen_citf`, `gen_citi`, `gen_sold` and 6 more |
| 439 | `502OND_SkyRamp_Boom` | Number | 1 | `bostuco` (502ond), `mp_anda` (502ond), `mp_ponla` (502ond), `mp_riike` (502ond) and 1 more | `gen_citf` (501ond, 502ond), `gen_citi` (501ond, 502ond), `gen_patr` (503ond), `gen_sold` (501ond, 502ond) and 5 more | Picks lines in `gen_citf`, `gen_citi`, `gen_sold` and 6 more |
| 440 | `503OND_Swoop_Champ` | Number | 1 | `qimtiq` (503ond) | `gen_citf` (501ond, 502ond), `gen_citi` (501ond, 502ond), `gen_patr` (503ond), `gen_sold` (501ond, 502ond) and 5 more | Picks lines in `gen_citf`, `gen_citi`, `gen_sold` and 6 more |
| 441 | `512OND_Visited` | Number | 1 | script `k_512_enter` (512ond) | `gen_citf` (501ond, 502ond), `gen_citi` (501ond, 502ond), `gen_patr` (503ond), `gen_sold` (501ond, 502ond) and 7 more | **1**: starts conversation; spawns `tobin`, `vaklu`, `vaklu_common`. Picks lines in `gen_citf`, `gen_citi`, `gen_sold` and 6 more |
| 455 | `501OND_GEEDA_GO` | Boolean | FALSE, TRUE | `geeda_gbl` (601dan) | – | Never read |
| 531 | `502OND_Gelesi_Met` | Number | 1 | `cp_geles` (502ond) | `cp_geles` (502ond) | Picks lines in `cp_geles` |
| 536 | `510OND_SWOOP_MIN` | Number | 0, 59, worked out | script `heartbeat` (510ond), script `k_503_enter` (503ond) | script `k_503_enter` (503ond) | **59**: sets `510OND_SWOOP_MSEC`, `510OND_SWOOP_SEC` |
| 537 | `510OND_SWOOP_SEC` | Number | 0, 59, worked out | script `heartbeat` (510ond), script `k_503_enter` (503ond) | script `k_503_enter` (503ond) | **59**: sets `510OND_SWOOP_MIN`, `510OND_SWOOP_MSEC` |
| 538 | `510OND_SWOOP_MSEC` | Number | 0, 99, worked out | script `heartbeat` (510ond), script `k_503_enter` (503ond) | script `k_503_enter` (503ond) | **99**: sets `510OND_SWOOP_MIN`, `510OND_SWOOP_SEC` |
| 539 | `510OND_SWOOP_B_MIN` | Number | – | – | script `k_503_enter` (503ond) | Never set: always 0 |
| 540 | `510OND_SWOOP_B_SEC` | Number | – | – | script `k_503_enter` (503ond) | Never set: always 0 |
| 541 | `510OND_SWOOP_B_MSEC` | Number | – | – | script `k_503_enter` (503ond) | Never set: always 0 |
| 549 | `501_FIRST_ENTER` | Boolean | TRUE | script `k_501_enter` (501ond) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 36 more |  |
| 600 | `501OND_Geeda_Stock` | Number | counts up | `geeda_gbl` (501ond) | `geeda_gbl` (501ond) |  |
| 672 | `502OND_Riiken_Talked` | Number | 1 | `mp_riike` (502ond) | `mp_anda` (502ond), script `tr_rik_start` (512ond) | **0**: starts conversation `ri_start`; spawns `g_sithcomm003`; sets `512OND_Riiken_Patrol`. Picks lines in `mp_anda` |
| 682 | `505OND_Total_Enemies` | Number | 0, counts up | script `k_505_enemygo` (505ond), script `k_505_modload` (505ond) | script `k_505_enemydead2` (505ond), script `k_505_enemydead3` (505ond), script `k_505_enemydead4` (505ond), script `k_505_enemydead5` (505ond) and 6 more | **other checks**: sets `505OND_Turret_Done` |
| 683 | `505OND_Dead_Enemies` | Number | 0, counts up | script `k_505_enemydead2` (505ond), script `k_505_enemydead3` (505ond), script `k_505_enemydead4` (505ond), script `k_505_enemydead5` (505ond) and 6 more | script `k_505_enemydead2` (505ond), script `k_505_enemydead3` (505ond), script `k_505_enemydead4` (505ond), script `k_505_enemydead5` (505ond) and 6 more |  |
| 684 | `505OND_Turret_Done` | Boolean | FALSE, TRUE | script `k_505_enemydead2` (505ond), script `k_505_enemydead3` (505ond), script `k_505_enemydead4` (505ond), script `k_505_enemydead5` (505ond) and 8 more | script `k_505_modheart` (505ond) | **TRUE**: moves the player to `504OND`; gives XP |
| 685 | `505OND_END_SYNC` | Boolean | TRUE | script `k_505_turhit` (505ond) | script `k_505_turhit` (505ond) | **FALSE**: sets `505OND_Turret_Done` |
| 686 | `505OND_Timer_Started` | Boolean | TRUE | script `k_505_modheart` (505ond) | script `k_505_modheart` (505ond) | **FALSE**: sets `MIN_TIME_HOUR`, `MIN_TIME_MIL`, `MIN_TIME_MIN` +1. **TRUE**: sets `505OND_Turret_Done` |
| 687 | `505OND_START_SYNC` | Number | 1, 2 | script `k_505_turheart` (505ond) | script `k_505_turheart` (505ond) |  |
| 723 | `502OND_Captain_Killer` | Number | counts up | `bostuco` (502ond), `mp_anda` (502ond), `mp_ponla` (502ond), `mp_riike` (502ond) and 2 more | `bostuco` (502ond), `mp_anda` (502ond), `mp_ponla` (502ond), `mp_riike` (502ond) and 4 more | **over 0**: starts conversation; spawns `npc_col_tobin`; removes `col_tobin`. Picks lines in `tobin` |
| 744 | `503OND_Tobin_Battle` | Number | 1 | `kavar` (503ond), `tobin` (503ond), script `a_vaklu_attack` (503ond) | script `k_cantina_user` (503ond) | **1**: sets local flags. **2**: sets local flags |
| 745 | `503OND_Panar_Dead` | Number | – | – | – | **Unused** |
| 829 | `500OND_Civil_War` | Number | 1–3 | `kelborn` (403dxn), `vaklu` (506ond) | `904kreia` (904mal), `geeda` (301nar), `kreia` | Picks lines in `geeda`, `kreia`, `904kreia` |
| 890 | `500OND_Turret` | Number | 1, 2 | `term_acc` (504ond), script `a_check_turret` (504ond) | script `a_check_turret` (504ond) |  |
| 957 | `502OND_Riot` | Number | 1–5 | `mp_ponla` (502ond), script `k_502_exit` (502ond), script `tr_market_mob` (502ond) | `mp_ponla` (502ond), script `k_502_exit` (502ond), script `tr_market_mob` (502ond) | **0**: starts conversation. **2**: starts conversation. Picks lines in `mp_ponla` |

### Dantooine

65 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 204 | `602DAN_Thief_ID` | Number | 0 | `suulru` (602dan) | – | Never read |
| 205 | `602DAN_Redeem_Good` | Number | counts up | script `a_jedi_redeem`† (602dan) | script `a_jedi_redeem`† (602dan) | Only in scripts nothing runs |
| 206 | `602DAN_Redeem_Bad` | Number | counts up | script `a_jedi_redeem`† (602dan) | script `a_jedi_redeem`† (602dan) | Only in scripts nothing runs |
| 207 | `610DAN_Jorran_Jerk` | Number | 0–4, from the dialogue | `jorran` (610dan), script `a_jorr_state` (605dan), script `k_fab_jor_user` (610dan) | `daraala` (605dan), `jorran` (605dan, 610dan), `taepalae` (605dan), script `c_jorr_state` (602dan) | Picks lines in `jorran`, `daraala`, `taepalae` |
| 208 | `610DAN_Jorran_Salvage` | Number | 0–4, from the dialogue | `jorran` (610dan), script `a_jorr_state` (605dan) | `daraala` (605dan), `jorran` (605dan, 610dan), `taepalae` (605dan), script `c_jorr_state` (602dan) | Picks lines in `jorran`, `daraala`, `taepalae` |
| 209 | `605DAN_Daraala_Ghosts` | Number | 1, 2 | `daraala` (605dan), `jorran` (605dan, 610dan), script `a_jorr_trueghost` (602dan) | `berun` (602dan), `daraala` (605dan), `fakewill` (610dan), `jorran` (605dan, 610dan) and 5 more | Picks lines in `zherron`, `terena`, `jorran` and 4 more |
| 211 | `604DAN_Merc_BodyCount` | Number | counts up | script `k_fab_userdef01` (604dan) | script `k_fab_userdef01` (604dan) |  |
| 230 | `602DAN_Rumor_Settle` | Number | 0–9 | `g_settle` (602dan), `g_settlf` (602dan) | `g_settle` (602dan), `g_settlf` (602dan) | Picks lines in `g_settle`, `g_settlf` |
| 231 | `602DAN_Rumor_Militi` | Number | 0–9 | `g_militi` (602dan) | `g_militi` (602dan) | Picks lines in `g_militi` |
| 232 | `602DAN_Rumor_Staff` | Number | 0–6 | `g_staff` (602dan) | `g_staff` (602dan) | Picks lines in `g_staff` |
| 233 | `610DAN_Jorran_Saved` | Number | 1 | `jorran` (610dan), script `a_jorr_state` (605dan) | `gen_salv` (605dan), `jorran` (610dan), `taepalae` (605dan), script `k_enter_605` (605dan) | Picks lines in `taepalae`, `jorran`, `gen_salv` |
| 235 | `602DAN_Rumor_Merc` | Number | 0–6 | `gen_merc` (605dan) | `gen_merc` (605dan) | Picks lines in `gen_merc` |
| 236 | `602DAN_Rumor_Salv` | Number | 0–5 | `gen_salv` (605dan) | `gen_salv` (605dan) | Picks lines in `gen_salv` |
| 237 | `602DAN_Dopak_Quest` | Number | worked out | `dopak` (605dan), `gen_merc` (605dan), `zherron` (602dan), script `a_dopa_warning` (602dan) and 1 more | `dopak` (605dan), `gen_merc` (605dan), `zherron` (602dan), script `a_dopa_warning` (602dan) and 2 more | Picks lines in `dopak`, `gen_merc` |
| 250 | `602DAN_Mili_Recruit` | Number | worked out | `akkere` (601dan), `dillan` (601dan), `jorran` (605dan), `suulru` (602dan) and 2 more | `adum` (602dan), `akkere` (601dan), `daraala` (605dan), `dillan` (601dan) and 8 more | Picks lines in `akkere`, `dillan`, `suulru` and 6 more |
| 252 | `601DAN_1Squad` | Number | 0–2, 4 | `azkul` (601dan), `zherron` (601dan), script `a_khoondad` (221tel, 603dan) | `azkul` (601dan), `zherron` (601dan), script `a_khoondad` (221tel, 603dan) | **0**: sets `601DAN_2Squad`, `601DAN_3Squad`. Also reached by [a built name](#names-put-together-at-run-time) |
| 253 | `601DAN_2Squad` | Number | 0–2, 4 | `azkul` (601dan), `zherron` (601dan), script `a_khoondad` (221tel, 603dan) | `azkul` (601dan), `zherron` (601dan), script `a_khoondad` (603dan) | Also reached by [a built name](#names-put-together-at-run-time) |
| 254 | `601DAN_3Squad` | Number | 0–2, 4 | `azkul` (601dan), `zherron` (601dan), script `a_khoondad` (221tel, 603dan) | `azkul` (601dan), `zherron` (601dan), script `a_khoondad` (603dan) | Also reached by [a built name](#names-put-together-at-run-time) |
| 363 | `650DAN_Rebuilt` | Number | 1 | script `k_enter_605` (605dan) | script `k_enter_605` (605dan), script `tr_enclave_cam` (605dan) | **0**: starts conversation `enc_ruin`, `encl_cam` |
| 393 | `601DAN_Jedi_Exposed` | Number | 1 | `mechanic` (601dan), `olddroid` (601dan) | `dillan` (601dan), `jedi_rum` (602dan), `olddroid` (601dan), script `c_jedi_exposed`† (601dan) | Picks lines in `dillan`, `olddroid`, `jedi_rum` |
| 398 | `601DAN_Khoonda_Droids` | Number | – | – | – | **Unused** |
| 399 | `601DAN_Khoonda_Doors` | Number | – | – | `azkul` (601dan), `zherron` (601dan) | **1**: journal `khoonda_doors 91`. **2**: journal `khoonda_doors 90`. Never set: always 0 |
| 400 | `601DAN_Khoonda_Guns` | Number | counts up | `turret1` (601dan) | `turret1` (601dan) | **at least 3**: journal `khoonda_guns 92`; sets `602DAN_Turret_State` |
| 401 | `601DAN_Khoonda_Medic` | Number | – | – | – | **Unused** |
| 402 | `601DAN_Khoonda_Morale` | Number | – | – | – | **Unused** |
| 412 | `601DAN_Rumor_Militia` | Number | 0–10, random, counts up | `g_militi` (601dan), script `c_rumor_global`† (601dan), script `c_rumor_militia`† (601dan) | `g_militi` (601dan), script `c_rumor_global`† (601dan), script `c_rumor_militia`† (601dan) | Picks lines in `g_militi` |
| 417 | `604DAN_Vrook_Status` | Number | 1–4, 6 | `disciple`, `merc_cpt` (604dan), `vrook` (604dan), script `k_fab_enter` (604dan) and 1 more | `azkul` (602dan), `terena` (602dan), `vrook` (602dan), `zezkaiel` (303nar) and 10 more | **0**: journal `lostshad 20`; starts conversation `jedi_rum`; harms characters. **1**: spawns `g_merc`, `g_merc001`, `g_merc002` +4. **over 2**: starts conversation `azkul`; spawns `g_merc_az`, `npc_azkul`, `g_merc`; removes `KhoundA`, `KhoundB`, `Kinrath` +4. **3**: starts conversation `lrn_form`; spawns `npc_vrook`; changes sides `npc_vrook`. **at least 3**: spawns `npc_vrook`; repositions characters. 2 more cases. Picks lines in `vrook`, `azkul`, `terena` and 2 more. See the value guide |
| 450 | `602DAN_End` | Number | 1, 2 | `azkul` (602dan), script `k_battle_death` (602dan) | `904kreia` (904mal), `adum` (602dan), `akkere` (601dan), `azkul` (602dan) and 28 more | **at most 0**: starts conversation; spawns `g_militia_sec`. **1**: spawns `merc_winner`, `militia_winner`; changes sides `npc_suulru_milit`; repositions characters. **2**: spawns `merc_leader`, `merc_winner`, `militia_winner` +1; removes `g_merc_east`, `g_merc_west`, `g_militia` +33; starts conversation `merclead`. Picks lines in `akkere`, `g0t0`, `jorran` and 23 more |
| 451 | `601DAN_Azkul` | Number | 1, 2 | `azkul` (601dan) | `azkul` (601dan), script `a_check_mine` (601dan), script `k_enter_dan` (601dan), script `k_fab_enter` (601dan) | **0**: starts conversation `azkul`; spawns `g_merc_az`, `npc_azkul`, `g_merc`; removes `KhoundA`, `KhoundB`, `Kinrath` +1. **1**: starts conversation; sets `601DAN_Mines_East`, `601DAN_Mines_West`. **2**: starts conversation; sets `601DAN_Mines_East`, `601DAN_Mines_West`. Picks lines in `azkul` |
| 456 | `601DAN_GEEDA_GO` | Boolean | FALSE, TRUE | `geeda_gbl` (501ond) | – | Never read |
| 459 | `605DAN_Enclave_Open` | Number | 1 | `terena` (602dan) | script `k_enter_605` (605dan) |  |
| 460 | `601DAN_Side` | Number | 1, 2 | `azkul` (601dan), `zherron` (601dan, 602dan), script `a_khoondad` (603dan) | `azkul` (601dan, 602dan), `vrook` (602dan), `zherron` (601dan), script `k_fab_vrook_ud` (602dan) and 5 more | **1**: journal `khoonda_morale 90`, `khoonda_morale 92`, `khoonda_morale 93`; starts conversation `lrn_form`, `zherron`; spawns `npc_vrook`, `npc_zherron`. **2**: journal `khoonda_morale 91`; changes sides `g_merc_az001`, `g_merc_az`. Picks lines in `vrook`, `azkul`, `zherron`. See the value guide |
| 461 | `601DAN_DoorBreached` | Number | – | – | – | **Unused** |
| 462 | `601DAN_Battle_Mili` | Number | 1, 2, 4 | `azkul` (601dan, 602dan), `zherron` (601dan, 602dan), script `a_khoondad` (603dan), script `k_battle_death` (602dan) and 2 more | `g_militi` (602dan), `terena` (602dan), `vrook` (602dan), `zherron` (601dan, 602dan) and 21 more | **0**: spawns `npc_vrook`, `npc_zherron`; starts conversation `zherron`; turns hostile `khoonda_turret1`, `khoonda_turret2`, `khoonda_turret2` +26. **over 0**: journal `danthief 89`, `ssensor 89`. **1**: spawns `g_merc_az`, `g_merc_az001`, `npc_vrook` +1; starts conversation `zherron`; changes the party. **at least 1**: starts conversation; spawns `npc_vrook`; repositions characters. **4**: spawns `merc_winner`, `militia_winner`; removes `g_merc_east`, `g_merc_west`, `g_militia` +35; changes sides `npc_suulru_milit`, `khoonda_turret1`, `khoonda_turret2` +27. 1 more cases. Picks lines in `zherron`, `terena`, `vrook` and 1 more. See the value guide |
| 463 | `602DAN_Changing_Guard` | Number | 2, 3 | `terena` (602dan) | `berun` (602dan), `terena` (602dan), `zherron` (602dan) | Picks lines in `zherron`, `berun`, `terena` |
| 483 | `604DAN_PC_Crystal` | Number | 1 | script `a_kreia_speak` (604dan) | `kreia_cr` (604dan), `kreia`, script `a_kreia_speak` (604dan) | **0**: starts conversation `kreia_cr`. Picks lines in `kreia`, `kreia_cr` |
| 517 | `602DAN_Droids_Active` | Number | counts up | `def_drd` (602dan) | `azkul` (601dan), `cmp_drd` (602dan), `def_drd` (602dan), `zherron` (601dan) and 1 more | **over 0**: changes sides `defense_droid`; repositions characters. **over 1**: changes sides `defense_droid`; repositions characters. **3**: journal `khoonda_droids 90`, `khoonda_droids 91`, `khoonda_droids 92`. **at least 3**: journal `khoonda_droids 90`, `khoonda_droids 91`, `khoonda_droids 92`. **under 3**: journal `khoonda_droids 92`. 6 more cases. Picks lines in `cmp_drd`, `def_drd` |
| 518 | `602DAN_Droid_State` | Number | 0, 1 | `cmp_drd` (602dan) | `azkul` (601dan), `cmp_drd` (602dan), `zherron` (601dan) | **0**: journal `khoonda_droids 90`, `khoonda_droids 91`, `khoonda_droids 92`. **1**: journal `khoonda_droids 91`. Picks lines in `cmp_drd` |
| 519 | `602DAN_Turret_State` | Number | 0–4 | `cmp_tur` (602dan), `turret1` (601dan) | `azkul` (601dan), `cmp_tur` (602dan), `zherron` (601dan), script `defend_on` (603dan) | **0**: journal `khoonda_guns 93`. **1**: journal `khoonda_guns 90`. **2**: journal `khoonda_guns 91`. **3**: journal `khoonda_guns 94`. **4**: journal `khoonda_guns 92`. Picks lines in `cmp_tur`. See the value guide |
| 520 | `602DAN_Wounded1_State` | Number | 2 | `g_ml_wnd` (602dan), `med_drd` (602dan), script `k_setup_battle` (602dan) | `azkul` (601dan), `g_ml_wnd` (602dan), `med_drd` (602dan), `zherron` (601dan) and 3 more | **1**: journal `khoonda_medic 92`, `khoonda_medic 91`, `khoonda_medic 93`. **2**: journal `khoonda_medic 91`, `khoonda_medic 93`. Picks lines in `g_ml_wnd`, `med_drd`. Also reached by [a built name](#names-put-together-at-run-time) |
| 521 | `602DAN_Wounded2_State` | Number | 2 | `g_ml_wnd` (602dan) | `azkul` (601dan), `g_ml_wnd` (602dan), `zherron` (601dan), script `k_wound2_si` (602dan) and 1 more | Picks lines in `g_ml_wnd`. Also reached by [a built name](#names-put-together-at-run-time) |
| 522 | `602DAN_Wounded3_State` | Number | 2 | `g_ml_wnd` (602dan) | `azkul` (601dan), `g_ml_wnd` (602dan), `zherron` (601dan), script `k_wound3_si` (602dan) and 1 more | Picks lines in `g_ml_wnd`. Also reached by [a built name](#names-put-together-at-run-time) |
| 523 | `602DAN_Wounded4_State` | Number | 2 | `g_ml_wnd` (602dan) | `azkul` (601dan), `g_ml_wnd` (602dan), `zherron` (601dan), script `k_wound4_si` (602dan) and 1 more | Picks lines in `g_ml_wnd`. Also reached by [a built name](#names-put-together-at-run-time) |
| 530 | `604DAN_Has_SweatGland` | Boolean | TRUE | script `k_getitem` (604dan) | script `k_kin_endconv`, script `k_kin_percept` |  |
| 591 | `602DAN_Gerevick` | Number | 1–3 | `berun` (602dan), `g_militi` (601dan, 602dan), `g_settle` (602dan), `g_settlf` (602dan) and 5 more | `berun` (602dan), `g_militi` (601dan, 602dan), `g_settle` (602dan), `g_settlf` (602dan) and 8 more | **3**: removes `npc_gerevick`. Picks lines in `recept`, `zherron` |
| 593 | `650DAN_Revelation` | Number | 1 | `650kreia` (650dan) | script `k_hen_kreiadlg`, script `k_kreiaspawn` (650dan) |  |
| 601 | `601DAN_Geeda_Stock` | Number | counts up | script `a_stock_geeda` (601dan, 603dan) | script `a_stock_geeda` (601dan, 603dan) |  |
| 693 | `601DAN_WrenchFound` | Number | 1–3 | `akkere` (601dan), `def_drd` (602dan) | – | Never read |
| 698 | `601DAN_Mines_East` | Number | 6, worked out | `azkul` (601dan), script `a_check_mine` (601dan), script `a_spawn_mines` (603dan) | `azkul` (601dan), `zherron` (601dan), script `a_check_mine` (601dan) | **0**: journal `khoonda_traps 96`, `khoonda_traps 90`, `khoonda_traps 91` +2. **other checks**: starts conversation. **over 0**: journal `khoonda_traps 95`, `khoonda_traps 97`. **at least 10**: journal `khoonda_traps 91`, `khoonda_traps 90`, `khoonda_traps 95` +1. **under 10**: journal `khoonda_traps 90`, `khoonda_traps 95`, `khoonda_traps 97` |
| 699 | `601DAN_Mines_West` | Number | 6, worked out | `azkul` (601dan), script `a_check_mine` (601dan), script `a_spawn_mines` (603dan) | `azkul` (601dan), `zherron` (601dan), script `a_check_mine` (601dan) | **0**: journal `khoonda_traps 96`, `khoonda_traps 90`, `khoonda_traps 91` +2. **other checks**: starts conversation. **over 0**: journal `khoonda_traps 95`, `khoonda_traps 97`. **at least 10**: journal `khoonda_traps 91`, `khoonda_traps 90`, `khoonda_traps 95` +1. **under 10**: journal `khoonda_traps 90`, `khoonda_traps 95`, `khoonda_traps 97` |
| 703 | `650DAN_006EBO_Trans` | Number | 1 | `krehand1` (650dan) | script `k_006ebo` (650dan) | **1**: moves the player to `006EBO`; sets `003EBO_Background` |
| 713 | `601DAN_PC_DOOR_DEFEND` | Boolean | FALSE, TRUE, from the dialogue | `azkul` (601dan), `zherron` (601dan), script `a_khoondad` (603dan) | `zherron` (601dan), script `a_khoondad` (603dan), script `a_mil_retreat` (601dan, 603dan), script `a_retreat_cs` (603dan) | **FALSE**: moves the player to `602DAN`; repositions characters. **TRUE**: moves the player to `602DAN`; repositions characters. Picks lines in `zherron` |
| 720 | `601DAN_Dead_Militia` | Number | counts up | script `k_mil_death` (601dan) | script `k_mil_death` (601dan) | **over 4**: sets `601DAN_Battle_Mili` |
| 721 | `601DAN_Dead_Merc` | Number | counts up | script `k_merc_death` (601dan, 603dan) | script `k_merc_death` (601dan, 603dan) | **over 50**: sets `601DAN_Battle_Mili` |
| 738 | `605DAN_Dopak` | Number | 1, 2 | `dopak` (605dan) | `azkul` (602dan), `zherron` (602dan) | **1**: turns hostile `npc_azkul`; changes sides `npc_dopak`. Picks lines in `zherron`, `azkul` |
| 870 | `600DAN_Battle_Spawned` | Boolean | TRUE | script `k_setup_battle` (602dan) | script `tr_battle` (602dan) |  |
| 894 | `601DAN_Akkere` | Number | 1–4 | `akkere` (601dan), script `k_akkere_user` (601dan, 602dan), script `k_enter_dan` (601dan) | `azkul` (601dan), `zherron` (601dan), script `k_enter_dan` (601dan), script `k_setup_battle` (602dan) | **1**: spawns `g_merc_az`, `npc_akkere_milit`, `npc_azkul` +4. **2**: removes `npc_akkere` |
| 895 | `602DAN_Suulru` | Number | 1, 2 | `suulru` (602dan), script `k_suulru_user` (602dan) | `azkul` (601dan), `zherron` (601dan), script `k_setup_battle` (602dan) | **1**: spawns `g_merc_az`, `npc_akkere_milit`, `npc_azkul` +4 |
| 938 | `601DAN_Winners` | Boolean | TRUE | script `a_clean_up` (601dan) | script `a_clean_up` (601dan) | **FALSE**: spawns `merc_winner`, `militia_winner`; removes `g_merc_east`, `g_merc_west`, `g_militia` +14; harms characters |
| 943 | `602DAN_Winners` | Boolean | TRUE | script `a_clean_up` (602dan) | script `a_clean_up` (602dan) | **FALSE**: spawns `merc_winner`, `militia_winner`; removes `602_receptionist`, `dan_ctz_f1`, `dan_ctz_f2` +21; changes sides `npc_suulru_milit` |
| 961 | `601_FIRST_ENTER` | Boolean | TRUE | script `k_enter_dan` (601dan) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 36 more |  |
| 970 | `605DAN_Jorran` | Number | 1, 4 | `jorran` (605dan), script `k_enter_605` (605dan) | `azkul` (601dan), `zherron` (601dan), script `k_enter_605` (605dan), script `k_setup_battle` (602dan) | **1**: spawns `g_merc_az`, `npc_akkere_milit`, `npc_azkul` +4. **2**: removes `npc_jorran` |
| 971 | `601DAN_Dillan` | Number | 1, 2, 4 | `dillan` (601dan), script `k_dillan_user` (602dan), script `k_enter_dan` (601dan) | `azkul` (601dan), `zherron` (601dan), script `k_enter_dan` (601dan), script `k_setup_battle` (602dan) | **1**: spawns `g_merc_az`, `npc_akkere_milit`, `npc_azkul` +4. **2**: removes `npc_dillan` |
| 973 | `601DAN_Saedhe` | Number | 4, 5 | script `k_enter_dan` (601dan) | script `k_enter_dan` (601dan) | **0**: repositions characters. **2**: removes `npc_saedhe`. **3**: repositions characters |
| 991 | `650DAN_Jedi_End` | Number | 1 | `650jedi` (650dan) | `650jedi` (650dan) | Picks lines in `650jedi` |

### Korriban

10 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 246 | `711KOR_Vision_Track` | Number | 1, 3, 5, 9, counts up | `malak` (711kor), script `711kor_ud` (711kor), script `k_fab_fade2_ud` (711kor), script `k_fab_fade_ud` (711kor) and 8 more | `pc_death` (711kor), script `711kor_ud` (711kor), script `k_fab_fade2_ud` (711kor), script `k_fab_fade_ud` (711kor) and 6 more | **1**: journal `hidden_power 40`, `hidden_power 50`; removes `g_jedi1`, `g_jedi2`, `g_jedi2` +38; starts conversation `kreia_tm`. **3**: journal `hidden_power 50`, `hidden_power 40`; starts conversation `kreia_tm`; removes `Atton`, `BaoDur`, `Disciple` +38. **5**: journal `hidden_power 40`, `hidden_power 50`; starts conversation `kreia_tm`; removes `Atton`, `BaoDur`, `Disciple` +38. **at least 5**: journal `hidden_power 40`, `hidden_power 50`; starts conversation `kreia_tm`; removes `Atton`, `BaoDur`, `Disciple` +38. **7**: journal `hidden_power 40`, `hidden_power 50`; starts conversation `kreia_tm`; removes `Atton`, `BaoDur`, `Disciple` +38. 2 more cases. Picks lines in `pc_death`. See the value guide |
| 247 | `711KOR_Mand_Dead` | Number | counts up | script `k_fab_fade_ud` (711kor), script `k_fab_malak_ud` (711kor), script `k_mand_fade_ud` (711kor) | script `k_fab_fade_ud` (711kor), script `k_fab_malak_ud` (711kor), script `k_mand_fade_ud` (711kor) | **5**: journal `hidden_power 40`, `hidden_power 50`; starts conversation `kreia_tm`; removes `Atton`, `BaoDur`, `Disciple` +38 |
| 466 | `701KOR_Hssiss` | Number | 1, 2 | `kreia_kr` (701kor), script `corpse_tr_hssiss` (701kor) | `kreia_kr` (701kor), script `corpse_tr_hssiss` (701kor) | **0**: starts conversation `kreia_kr`. Picks lines in `kreia_kr` |
| 471 | `702KOR_Sion` | Number | 1–3 | `kreia_si` (702kor), `sion` (702kor) | `hk47`, `sion` (702kor), script `tr_exit702_end` (701kor), script `tr_exit` (702kor) | **at least 3**: sets local flags. Picks lines in `hk47`, `sion` |
| 497 | `711KOR_Party_Dead` | Number | counts up | script `k_oei_userdef` | script `k_oei_userdef` |  |
| 498 | `711KOR_Party_Count` | Number | counts down, counts up | `kreia_vs` (711kor), script `tr_evil_kreia` (711kor) | script `k_oei_userdef` |  |
| 550 | `701_FIRST_ENTER` | Boolean | TRUE | script `a_setup_cs` (301nar), script `tr_intro` (701kor) | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 37 more | **FALSE**: moves the player to `201TEL`, `262TEL`; plays movie; sets `701_FIRST_SCENE`, `003EBO_RETURN_DEST`, `701_INTRO_SCENE` +2 |
| 735 | `701_FIRST_SCENE` | Boolean | TRUE | script `k_sup_galaxymap` | – | Never read |
| 736 | `701_INTRO_SCENE` | Number | 1, 2 | script `k_sup_galaxymap`, script `tr_301_first` (003ebo) | script `k_sup_galaxymap`, script `tr_301_first` (003ebo) | **0**: moves the player to `201TEL`, `262TEL`; plays movie; sets `701_FIRST_SCENE`, `003EBO_RETURN_DEST`, `000_Atriscs1` +1. **1**: starts conversation `kor_int`; repositions characters |
| 900 | `702KOR_Vash` | Number | 1 | script `tr_vash` (702kor) | `t3m4` | Picks lines in `t3m4` |

### Droid planet and the Ravager

51 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 281 | `800DRO_Console_41` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 282 | `800DRO_Console_42` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 283 | `800DRO_Console_43` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 284 | `800DRO_Console_44` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 285 | `800DRO_Console_51` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 286 | `800DRO_Console_52` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 287 | `800DRO_Console_53` | Number | 1, 2 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 288 | `800DRO_Console_56` | Number | 0–2 | `351mine` (351nar), `console01` (351nar), `console01b` (351nar), `console02` (351nar) and 1 more | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 289 | `800DRO_Console_57` | Number | 1–4 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 290 | `800DRO_Console_58` | Number | 1, 2 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 291 | `800DRO_Console_40` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 292 | `802DRO_BossStatus` | Number | – | – | – | **Unused** |
| 293 | `800DRO_Count_01` | Number | 0, 2, counts up | script `a_800dro_count` (351nar), script `k_351_enter` (351nar) | `console02` (351nar), `count` (351nar), script `a_800dro_count` (351nar) | **0**: sets `800DRO_Count_02`. **1**: sets `800DRO_Count_02`. **2**: sets `800DRO_Count_02`. **3**: sets `800DRO_Count_02`. **4**: sets `800DRO_Count_02`. 3 more cases. Picks lines in `console02`, `count` |
| 294 | `800DRO_Count_02` | Number | 0–3, 8, 9 | `console02` (351nar), script `a_800dro_count` (351nar) | `console02` (351nar), script `a_800dro_count` (351nar) | Picks lines in `console02` |
| 300 | `800DRO_Upg_T3M4_01` | Number | 1 | `console02` (351nar) | `console02` (351nar) | **0**: sets `800DRO_Upg_G0T0_01`, `800DRO_Upg_G0T0_02`, `800DRO_Upg_T3M4_02` +2. Picks lines in `console02` |
| 301 | `800DRO_Upg_HK47_01` | Number | 1 | `console02` (351nar) | `console02` (351nar) | **0**: sets `800DRO_Upg_T3M4_01`, `800DRO_Upg_HK47_02`, `800DRO_Upg_T3M4_02` +2. Picks lines in `console02` |
| 302 | `800DRO_Upg_G0T0_01` | Number | 1 | `console02` (351nar) | `console02` (351nar) | **0**: sets `800DRO_Upg_T3M4_01`, `800DRO_Upg_G0T0_02`, `800DRO_Upg_T3M4_02` +2. Picks lines in `console02` |
| 303 | `800DRO_Console_01` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 305 | `800DRO_Console_03` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 306 | `800DRO_Map_82` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 307 | `800DRO_Map_83` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 308 | `800DRO_Map_84` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 309 | `800DRO_Upg_G0T0_02` | Number | 1 | `console02` (351nar) | `console02` (351nar) | Picks lines in `console02` |
| 310 | `800DRO_Upg_HK47_02` | Number | 1 | `console02` (351nar) | `console02` (351nar) | Picks lines in `console02` |
| 311 | `800DRO_Upg_T3M4_02` | Number | 1 | `console02` (351nar) | `console02` (351nar) | Picks lines in `console02` |
| 318 | `802DRO_DroidPC` | Number | – | – | – | **Unused** |
| 319 | `800DRO_Console_02` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 322 | `800DRO_BossSound01` | Number | – | – | – | **Unused** |
| 327 | `800DRO_Padawan_01` | Number | – | – | – | **Unused** |
| 328 | `800DRO_Padawan_02` | Number | – | – | – | **Unused** |
| 329 | `800DRO_Console_10` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 330 | `800DRO_Console_11` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 331 | `800DRO_Console_12` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 332 | `800DRO_Console_13` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 333 | `800DRO_Padawan_20` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 335 | `800DRO_HK47_Agitation` | Number | – | – | – | **Unused** |
| 336 | `800DRO_Console_23` | Number | – | – | – | **Unused** |
| 337 | `800DRO_Padawan_21` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 338 | `800DRO_Padawan_22` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 339 | `800DRO_Padawan_23` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 340 | `800DRO_Padawan_31` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 344 | `800DRO_Console_54` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 345 | `800DRO_Console_59` | Number | 1, 2 | `console01` (351nar), `console01b` (351nar), `console02` (351nar), script `a_logout_power3` (351nar) | `console01` (351nar), `console01b` (351nar), `console03` (351nar), `console04` (351nar) | **1**: gives XP; opens or locks doors; sets `351NAR_Bounty_Board`, `351NAR_Ebon_Released`. Picks lines in `console01`, `console01b`, `console03` and 1 more |
| 559 | `853NIH_CUTSCENE` | Number | 0–2 | script `853nih_enter` (853nih), script `temp` (853nih) | script `853nih_enter` (853nih), script `a_cleanup` (853nih) | **0**: starts conversation `Nihilus`; spawns `p_visas002`; removes `Nihilus`, `VisasMarr`. **1**: starts conversation `NihTobin`; spawns `npc_tobin`; removes `Nihilus`, `Sith`, `Tobin`. **2**: starts conversation `sioncut`; spawns `n_darthsion001`; removes `DarthSion`, `Nihilus`, `Sith` |
| 615 | `852NIH_VisasSacrifice` | Number | 1 | `852nih` (852nih) | `852nih` (852nih), `visasmarr`, script `a_start_ending` (852nih) | **1**: starts conversation `852sacri`; sets `000_Visas_Dead`. Picks lines in `visasmarr` |
| 616 | `852NIH_Nihilus_Dead` | Number | 1 | script `a_start_ending` (852nih) | `222tel` (851nih), `851dem` (851nih), `g0t0`, `visasmarr` and 1 more | Picks lines in `851dem`, `visasmarr`, `222tel` and 1 more |
| 690 | `851NIH_Bomb_Ravager` | Number | 1–3 | `851dem` (851nih), `851mis` (851nih) | `222tel` (851nih), `851com` (851nih), `851dem` (851nih), `851mis` (851nih) and 6 more | **1**: sets local flags. Picks lines in `222tel`, `851com`, `851dem` and 2 more |
| 691 | `851NIH_Missile_Bay` | Number | 1, 2 | `851com` (851nih), `851mis` (851nih) | `851com` (851nih), `851mis` (851nih) | Picks lines in `851com`, `851mis` |
| 864 | `800DRO_Console_55` | Number | 1 | `console01` (351nar), `console01b` (351nar), `console02` (351nar) | `console01` (351nar), `console01b` (351nar), `console02` (351nar), `console03` (351nar) | Picks lines in `console01`, `console01b`, `console02` and 1 more |
| 892 | `800DRO_Console_60` | Number | 0, 1 | `console01` (351nar), `console01b` (351nar) | `console01` (351nar), `console01b` (351nar) | Picks lines in `console01`, `console01b` |
| 984 | `851NIH_BOMBSITE` | Number | 1–4 | script `tr_851demfour` (851nih), script `tr_851demone` (851nih), script `tr_851demthree` (851nih), script `tr_851demtwo` (851nih) | `851dem` (851nih), `851exp` (851nih) |  |

### Malachor V and Coruscant

9 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 323 | `901MAL_Mass_Shadow` | Number | 1–4 | `conmain` (902mal), `console` (901mal, 902mal) | `conmain` (902mal), `console` (901mal, 902mal) | Picks lines in `console`, `conmain` |
| 391 | `900MAL_Open` | Number | – | – | `003atton` (003ebo), script `c_chk_map`† (003ebo) | **1**: changes galaxy map destinations. Never set: always 0 |
| 602 | `907MAL_CUTSCENE` | Number | 2 | `222tel` (851nih), script `a_901jump` (205tel) | script `a_cleanup` (907mal), script `k_907_enter` (907mal) | **0**: starts conversation `kreiaend`; spawns `n_darthnihilu001`, `n_darthsion`, `p_kreia_evil001`; removes `DarthNihilus`, `DarthSion`, `KreiaEvil` +1. **1**: starts conversation `sioncut1`; spawns `c_hologrampc`, `g_sithass002`, `g_sithass003` +1; removes `DarthSion`, `SithAssassin`, `SithAssassin2`. **2**: starts conversation `krecut1`; spawns `n_darthsion`, `p_kreia_evil001` |
| 608 | `904MAL_Atton_End` | Number | 1, 2 | `test01` (904mal) | `904atton` (904mal), script `k_attonend` (904mal) | **2**: spawns `p_atton`. Picks lines in `904atton` |
| 609 | `904MAL_Kreia_Battle` | Number | 1–3 | `904kreia` (904mal) | `904kreia` (904mal) | Picks lines in `904kreia` |
| 712 | `901MAL_REMOTE` | Number | 1 | `901bao` (901mal) | `conmain` (902mal), `console` (901mal, 902mal) | Picks lines in `console`, `conmain` |
| 981 | `950COR_Hand_Loop` | Number | 1 | `holorec` (950cor) | `holorec` (950cor) | Picks lines in `holorec` |
| 982 | `950COR_PLAYER_ALIGN` | Number | counts down | `holorec` (950cor) | `holorec` (950cor) |  |
| 998 | `904MAL_Lightsaber` | Number | counts up | script `k_def_death01_ls` (904mal) | script `k_def_death01_ls` (904mal) | **3**: starts conversation; changes sides; repositions characters |

### Cutscenes

46 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 622 | `CUT_ATTON_T3_PAZAAK_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 623 | `CUT_ATTON_T3_PAZAAK_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 624 | `CUT_ATTON_T3_ARGUE` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 625 | `CUT_ATTON_MAID_FIGHT` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 626 | `CUT_ATTON_KREIA_OFF` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 627 | `CUT_ATTON_KREIA_GIVE` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 628 | `CUT_ATTON_KREIA_TAKE` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | **FALSE**: sets `CUT_ATTON_BAO_PLAYER`, `CUT_BAO_CONFRONT_KRE`, `CUT_BAO_G0T0_1` +18 |
| 629 | `CUT_ATTON_BAO_PLAYER` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 630 | `CUT_BAO_CONFRONT_KRE` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 631 | `CUT_BAO_REMOTE_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | **FALSE**: sets `CUT_BAO_G0T0_1`, `CUT_BAO_G0T0_2`, `CUT_BAO_HK47_1` +9 |
| 632 | `CUT_BAO_REMOTE_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 633 | `CUT_BAO_REMOTE_3` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 634 | `CUT_BAO_T3` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 635 | `CUT_BAO_HK47_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 636 | `CUT_BAO_HK47_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 637 | `CUT_BAO_G0T0_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | **FALSE**: sets `003EBO_G0T0_BAO_2`, `CUT_BAO_G0T0_2`, `CUT_BAO_MALACHOR` +2 |
| 638 | `CUT_BAO_G0T0_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 639 | `CUT_BAO_VS_MAND_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | **FALSE**: sets `CUT_BAO_VS_MAND_2` |
| 640 | `CUT_BAO_VS_MAND_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 641 | `CUT_BAO_MALACHOR` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 642 | `CUT_DISC_PLAYER_MED` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 643 | `CUT_ATTON_DISC_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 644 | `CUT_ATTON_DISC_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 645 | `CUT_ATTON_DISC_3` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 646 | `CUT_DISC_TELOS` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | **FALSE**: sets `CUT_ATTON_BAO_PLAYER`, `CUT_ATTON_KREIA_GIVE`, `CUT_ATTON_KREIA_OFF` +21 |
| 647 | `CUT_DISC_WORLD_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 648 | `CUT_DISC_WORLD_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 649 | `CUT_DISC_FORCE` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 650 | `CUT_DISC_REVAN` | Boolean | – | – | – | **Unused** |
| 651 | `CUT_G0T0_HK47_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 652 | `CUT_G0T0_REMOTE_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 653 | `CUT_G0T0_REMOTE_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 654 | `CUT_KREIA_VS_T3` | Boolean | – | – | – | **Unused** |
| 655 | `CUT_KREIA_MAID_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 656 | `CUT_KREIA_MAID_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 657 | `CUT_KREIA_DISC_1` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 658 | `CUT_KREIA_DISC_2` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 659 | `CUT_KREIA_DISC_3` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 660 | `CUT_MIRA_MAID` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 661 | `CUT_T3_VS_HK47` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 662 | `CUT_T3_DISC_HOLO` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 663 | `CUT_VISAS_VS_MAID` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 707 | `CUT_MSG_FROM_KELBORN` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 733 | `CUT_FIRST_ATTON` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | **FALSE**: sets `003EBO_CLEANUP_VISAS`, `003EBO_VISAS_ARRIVES`, `CUT_ATTON_BAO_PLAYER` +48 |
| 734 | `CUT_SECOND_ATTON` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more |  |
| 784 | `CUT_BAODUR_LIGHTSABER` | Boolean | TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 35 more | **FALSE**: sets `CUT_ATTON_BAO_PLAYER`, `CUT_ATTON_DISC_1`, `CUT_ATTON_DISC_2` +44 |

### Minigames

10 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 0 | `MIN_RACE_GEAR` | Number | -5–1, 6, counts down, counts up, worked out | script `enemyhitfollower` (211tel, 371nar +1), script `heartbeat` (211tel, 371nar +1), script `hitvehicle` (371nar), script `mine` (211tel, 371nar +1) and 4 more | script `enemyaccelpad` (211tel), script `enemyhitfollower` (211tel, 371nar +1), script `heartbeat` (211tel, 371nar +1), script `hitvehicle` (371nar) and 6 more | **-5**: sets `MIN_TIME_HOUR`, `MIN_TIME_MIL`, `MIN_TIME_MIN` +1. **at least -1**: sets minigame speed. **over -1**: moves the player to `207TEL`, `503OND`, `301NAR`; sets minigame speed; sets `FORFEIT_SWOOPRACE`, `GBL_QUIT_SWOOP`, `211TEL_SWOOP_MIN` +9. **under 0**: moves the player to `207TEL`, `503OND`, `301NAR`; sets `MIN_TIME_HOUR`, `MIN_TIME_MIL`, `MIN_TIME_MIN` +13; sets minigame speed. **under 6**: moves the player to `207TEL`, `503OND`, `301NAR`; sets minigame speed. 10 more cases. See the value guide |
| 1 | `MIN_TIME_HOUR` | Number | worked out | script `heartbeat` (211tel, 371nar +1), script `k_421_modheart` (421dxn), script `k_505_modheart` (505ond) | script `heartbeat` (211tel, 371nar +1), script `k_421_modheart` (421dxn), script `k_505_modheart` (505ond) |  |
| 2 | `MIN_TIME_MIN` | Number | worked out | script `heartbeat` (211tel, 371nar +1), script `k_421_modheart` (421dxn), script `k_505_modheart` (505ond) | script `heartbeat` (211tel, 371nar +1), script `k_421_modheart` (421dxn), script `k_505_modheart` (505ond) |  |
| 3 | `MIN_TIME_SEC` | Number | worked out | script `heartbeat` (211tel, 371nar +1), script `k_421_modheart` (421dxn), script `k_505_modheart` (505ond) | script `heartbeat` (211tel, 371nar +1), script `k_421_modheart` (421dxn), script `k_505_modheart` (505ond) |  |
| 4 | `MIN_TIME_MIL` | Number | worked out | script `heartbeat` (211tel, 371nar +1), script `k_421_modheart` (421dxn), script `k_505_modheart` (505ond) | script `heartbeat` (211tel, 371nar +1), script `k_421_modheart` (421dxn), script `k_505_modheart` (505ond) |  |
| 7 | `MIN_TENTH_GEAR` | Number | worked out | script `heartbeat` (211tel, 371nar +1) | script `heartbeat` (211tel, 371nar +1) |  |
| 36 | `M12AB_START_SYNC` | Number | – | – | – | **Unused** |
| 37 | `M12AB_END_SYNC` | Boolean | – | – | – | **Unused** |
| 175 | `MIN_RACE_LAP` | Number | 0 | script `oncreate` (211tel, 371nar +1) | script `heartbeat` (211tel, 371nar +1) |  |
| 983 | `FORFEIT_SWOOPRACE` | Boolean | FALSE, TRUE | the game itself, `207swpmc` (207tel), `qimtiq` (503ond), script `heartbeat` (211tel, 371nar +1) | script `k_207tel_enter` (207tel), script `k_301_mapenter` (301nar), script `k_503_enter` (503ond) | **TRUE**: sets `207TEL_Swoop_Champ`, `211TEL_SWOOP_B_MIN`, `211TEL_SWOOP_B_MSEC` +13. See [built-in uses](#what-the-game-itself-uses) |

### Everything else

8 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 9 | `END_ROUND_WARN` | Boolean | – | – | – | **Unused** |
| 10 | `END_HURT_WARN` | Boolean | TRUE | script `k_ai_master` | script `k_ai_master` | **FALSE**: harms characters; starts or stops a fight |
| 35 | `CREDITPLAY` | Boolean | – | – | – | **Unused** |
| 148 | `RICH_TEST` | Number | – | – | – | **Unused** |
| 181 | `RICH_TEST2` | Number | – | – | – | **Unused** |
| 709 | `MAL_TURNINTO_REMOTE` | Boolean | FALSE, TRUE | `902mira` (902mal), `flank` (902mal), script `k_hanharr_ud` (902mal), script `tr_sionenter` (903mal) | script `k_901mal_enter` (901mal), script `tr_sionenter` (903mal) | **TRUE**: starts conversation `903kreia`; changes the party; spawns `p_baodur001` |
| 717 | `VISAS_ARRIVES_CONV` | Boolean | FALSE, TRUE | `003atton` (003ebo), `003disci` (003ebo), `atthand` (003ebo), `attkreia` (003ebo) and 36 more | `visasmarr` | Picks lines in `visasmarr` |
| 847 | `NEVERTRUE` | Number | – | – | `351hub` (351nar), `console03` (351nar), `miraapt` (303nar) | Picks lines in `miraapt`, `351hub`, `console03`. Never set: always 0 |

## Module names

| Module | Area |
|---|---|
| `001ebo` | Ebon Hawk - Interior |
| `002ebo` | Ebon Hawk - Exterior Hull |
| `003ebo` | Ebon Hawk - Interior |
| `004ebo` | Ebon Hawk - Interior |
| `005ebo` | Ebon Hawk - Interior |
| `006ebo` | Untitled |
| `007ebo` | Untitled |
| `101per` | Peragus - Administration Level |
| `102per` | Peragus - Mining Tunnels |
| `103per` | Peragus - Fuel Depot |
| `104per` | Peragus - Asteroid Exterior |
| `105per` | Peragus - Dormitories |
| `106per` | Peragus - Hangar Bay |
| `107per` | Peragus - Hangar Bay Turret |
| `151har` | Harbinger - Command Deck |
| `152har` | Harbinger - Crew Quarters |
| `153har` | Harbinger - Engine Deck |
| `154har` | Harbinger - Command Deck |
| `201tel` | Citadel Station - Dock Module |
| `202tel` | Citadel Station - Entertainment |
| `203tel` | Citadel Station - Residential 082 East |
| `204tel` | Citadel Station - Residential 082 West |
| `205tel` | Untitled |
| `207tel` | Citadel Station - Cantina |
| `208tel` | Citadel Station - Bumani Exchange Corp. |
| `209tel` | Czerka Offices |
| `211tel` | Citadel Station - Swoop Race Track |
| `220tel` | Citadel Station - Suburban |
| `221tel` | Citadel Station - Suburban |
| `222tel` | Citadel Station - Entertainment Module 081 |
| `231tel` | Telos - Restoration Zone |
| `232tel` | Telos - Underground Base |
| `233tel` | Telos - Czerka Site |
| `261tel` | Telos - Polar Plateau |
| `262tel` | Telos - Secret Academy |
| `301nar` | Nar Shaddaa - Refugee Landing Pad |
| `302nar` | Nar Shaddaa - Refugee Quad |
| `303nar` | Nar Shaddaa - Docks |
| `304nar` | Nar Shaddaa - Jekk'Jekk Tarr |
| `305nar` | Nar Shaddaa - Jekk'Jekk Tarr Tunnels |
| `306nar` | Nar Shaddaa - Entertainment Promenade |
| `351nar` | Nar Shaddaa - Goto's Yacht |
| `352nar` | Untitled |
| `371nar` | Nar Shaddaa Swoop Track |
| `401dxn` | Dxun - Jungle Landing |
| `402dxn` | Dxun - Jungle |
| `403dxn` | Dxun - Mandalorian Ruins |
| `404dxn` | Mandalorian Cache |
| `410dxn` | Dxun - Jungle Tomb |
| `411dxn` | Dxun - Sith Tomb |
| `421dxn` | Dxun - Blockade Turret |
| `501ond` | Onderon - Iziz Spaceport |
| `502ond` | Onderon - Merchant Quarter |
| `503ond` | Onderon - Iziz Cantina |
| `504ond` | Onderon - Sky Ramp |
| `505ond` | Onderon Turret |
| `506ond` | Onderon - Royal Palace |
| `510ond` | Onderon Swoop Race Track |
| `511ond` | Merchant Quarter |
| `512ond` | Iziz - Western Square |
| `601dan` | Dantooine - Khoonda Plains |
| `602dan` | Dantooine - Khoonda |
| `603dan` | Dantooine - Khoonda Plains |
| `604dan` | Dantooine - Crystal Cave |
| `605dan` | Dantooine - Enclave Courtyard |
| `610dan` | Dantooine - Enclave Sublevel |
| `650dan` | Dantooine - Rebuilt Jedi Enclave |
| `701kor` | Korriban - Valley of Dark Lords |
| `702kor` | Korriban - Sith Academy |
| `710kor` | Korriban - Shyrack Cave |
| `711kor` | Korriban - Secret Tomb |
| `851nih` | Ravager - Command Deck |
| `852nih` | Ravager - Bridge |
| `853nih` | 853NIH |
| `901mal` | Malachor V - Surface |
| `902mal` | Malachor V - Depths |
| `903mal` | Malachor V - Trayus Academy |
| `904mal` | Malachor V - Trayus Core |
| `905mal` | Malachor V - Trayus Crescent |
| `906mal` | Malachor V - Trayus Proving Grounds  |
| `907mal` | Malachor V - Trayus Core |
| `950cor` | Ebon Hawk - Interior |

## How this was worked out

- Every script in the shipped disc copy was read: 5,118 files, 3,730 of them different. So were 23,970 links from dialogues to scripts. The Steam copy gave the same counts of unused and one-sided globals.
- The rules and limits come from checking how the game itself behaves.
- Five scripts (`a_atrend2`, `a_mira`, `a_flank_cs`, `a_system52`, `a_sensor_cs`) could not be followed all the way through, and `k_sp1_generic` was read in less detail. A use inside those parts could be missing.
- The value guides were written by reading the scripts and dialogue around each value. The full table was generated and not checked row by row.
- A script marked as run by nothing is one whose name appears in no shipped file or script. The restored content mod may bring some back.
