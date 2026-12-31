# Global variables in Knights of the Old Republic (K1)

What every global variable in the shipped game is for: who sets it, who checks it and what it changes. The TSL version is in [global-variables-k2.md](global-variables-k2.md). For the numbered slots on single objects, see [local-variables-k1.md](local-variables-k1.md).

The raw table is in [globalcat.2da](../2da/globalcat-k1.md).

## Short version

| Type | Shipped | Most the game allows | Room for new ones | Shipped but unused |
|---|---:|---:|---:|---:|
| Boolean | 809 | 900 | **91** | 47 |
| Number | 369 | 500 | **131** | 24 |
| Location | 5 | 100 | 95 | 0 |
| String | 2 | 5 | 3 | 1 |

- **Everything a global does in K1 comes from scripts.** The game itself never looks one up by name.
- A number holds **-128 to 127**. Setting anything else wraps round.
- A name that is not in `globalcat.2da` does nothing, and no error appears. 24 such names are used by live scripts in the shipped game. See [Broken in the shipped game](#broken-in-the-shipped-game).
- The five that steer the main plot are `K_KOTOR_MASTER`, `K_STAR_MAP`, `K_CURRENT_PLANET`, `K_CAPTURED_LEV` and `K_KALO_BANDON`.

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

### Values

- **Numbers are one signed byte.** `SetGlobalNumber` keeps the low byte: 128 becomes -128 and 300 becomes 44. This differs from local numbers, which ignore a value that doesn't fit.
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
- Two mods that each add 100 numbers won't both fit: there is room for 131.
- One number can stand in for many flags, since it holds 0 to 127.
- An unused shipped name is safe as far as the shipped game goes, but another mod may have claimed it.

## What the game itself uses

Nothing. K1 has no built-in use for any global. It only runs the script commands and saves and loads the table.

## Value guides

These 31 globals hold stages or choices, so the number matters. The full table further down covers the rest.

### `K_CURRENT_PLANET`

Where the Ebon Hawk is. The galaxy map sets it. Companions, news broadcasts, landing movies and the Ebon Hawk's exit ramp all read it.

| Value | Meaning |
|---:|---|
| 5 | Endar Spire |
| 10 | Taris |
| 15 | Dantooine |
| 20 | Kashyyyk |
| 25 | Manaan |
| 30 | Korriban |
| 35 | Tatooine |
| 40 | Leviathan |
| 45 | Unknown World |
| 50 | Star Forge |
| 55–75, in fives | Reserved for five extra planets |

### `K_FUTURE_PLANET`

Where the ship is heading, in the same numbers as `K_CURRENT_PLANET`. The travel scripts copy it to `K_CURRENT_PLANET` on arrival.

### `K_STAR_MAP`

How many Star Maps have been found, times ten. It decides which villain scenes run and when the Leviathan and the Unknown World open up.

| Value | Meaning |
|---:|---|
| 10 | First map (Dantooine) |
| 20 | Second |
| 30 | Third |
| 40 | Fourth. With `K_CAPTURED_LEV` at 5, the next trip is the Leviathan capture |
| 50 | All five. The Unknown World can be reached |

### `K_KOTOR_MASTER`

The main plot stage. The galaxy map and most "how far along are we" checks use it.

| Value | Meaning |
|---:|---|
| 10 | The Sith attack on Davik's estate on Taris |
| 15 | The Council has sent you to find the Star Maps |
| 20 | Escaped the Leviathan |
| 30 | Fifth Star Map found |
| 40 | Travelling to the Unknown World |
| 50 | Free to leave the Unknown World |
| 60 | On the way to the Star Forge |

### `K_CAPTURED_LEV`

The Leviathan capture.

| Value | Meaning |
|---:|---|
| 0 | Not yet |
| 5 | Capture is due on the next trip |
| 10 | Escaped |

### `K_KALO_BANDON`

Calo Nord and Darth Bandon hunting the player.

| Value | Meaning |
|---:|---|
| 0 | Not started |
| 10 | Calo Nord's scene has played; his ambush is armed |
| 20 | Calo Nord's ambush has happened |
| 30 | Darth Bandon's scene has played; his ambush is armed |
| 40 | Darth Bandon's ambush has happened |

### `G_FinalChoice`

The choice on the temple summit. It picks the approach movie to the Star Forge, the final party and the ending.

| Value | Meaning |
|---:|---|
| 0 | Not made |
| 1 | Dark side |
| 2 | Light side |

### `END_TRASK_DLG`

The Endar Spire tutorial, from -1 to 16. Trask's next line, the control hand-overs and the door locks follow it. At 16 the doors out are unlocked.

### `DAN_PLANET_PLOT`

Dantooine's main plot.

| Value | Meaning |
|---:|---|
| 2 | Vandar has sent you after the Star Maps |
| 3 | Dantooine has been destroyed |

### `DAN_JEDI_PLOT`

Jedi training. It gates the enclave, the grove and Juhani's start.

| Value | Meaning |
|---:|---|
| 1–2 | Training accepted |
| 3 | Lessons learned |
| 4 | Sent to deal with the grove, or Juhani has been dealt with |
| 5–6 | Only in scripts nothing runs |
| 7 | Made a Padawan |

### `DAN_JUHANI_PLOT`

Juhani in the grove.

| Value | Meaning |
|---:|---|
| 1 | Sent to find the source of the taint |
| 2 | Killed. Belaya later turns up on Korriban |
| 3 | Talked down; she returns to the Council |

### `DAN_ROMANCE_PLOT`

The Sandral and Matale feud.

| Value | Meaning |
|---:|---|
| 1 | Told about it |
| 2 | Told that Shen is held prisoner |
| 3 | The families meet |
| 4 | Shen and Rahasia leave together |
| 5–6 | The couple break up |
| 7 | The fathers come to blows |

### `DAN_ELISE_PLOT`

Elise and her droid.

| Value | Meaning |
|---:|---|
| 1 | Asked to find it |
| 2–3 | You chose to destroy it |
| 4–5 | You sent it back |
| 6 | Elise has gone |

### `MAN_PLANET_PLOT`

Manaan's main plot. The news broadcasts, the court and the enemies at Hrakert Station follow it.

| Value | Meaning |
|---:|---|
| 1 | Told that the Republic is hiding something |
| 2 | Sent to the underwater station |
| 3 | Star Map reached by blowing up the harvesting machine |
| 4 | Star Map reached by poisoning the shark, which taints the kolto |

### `MAN_MURDER_PLOT`

Sunry's trial.

| Value | Meaning |
|---:|---|
| 1 | Case open |
| 3–4 | Found guilty |
| 5 | Found innocent |

### `MAN_SELJUD1_STATE`

How the first judge leans in Sunry's trial. `MAN_SELJUD2_STATE` to `MAN_SELJUD5_STATE` are the other four. Testimony counts them up and down and they are cleared at the end of the trial.

### `KOR_START_FINAL`

The final test in Naga Sadow's tomb.

| Value | Meaning |
|---:|---|
| 1 | Uthar takes you there |
| 2 | Arrived |
| 3 | Uthar or Yuthura is down |

### `KOR_FINAL_TEST`

How the final test ended, 1 to 7. Uthar's and Yuthura's lines set it. It decides who is left in the academy: at 5 Uthar is gone, at 6 Yuthura is gone, and at 7 Yuthura appears on Dantooine. Above 0, some Sith students leave too.

### `Lev_Escape`

Who breaks out of the Leviathan cells.

| Value | Meaning |
|---:|---|
| 1 | Mission |
| 2 | T3-M4 |
| 3 | Jolee |
| 4 | Canderous |
| 5 | Juhani |
| 6 | HK-47 |

### `Mis_MissionTalk`

Mission's story about her brother.

| Value | Meaning |
|---:|---|
| 1–4 | Her past, told in parts |
| 5 | Ready for Lena to turn up |
| 6 | Lena met |
| 7–8 | Talked over with Mission |
| 9 | Czerka told you about Griff. He is held at the Sand People enclave |
| 10–14 | Dealing with Griff afterwards |
| 15 | Told more about Griff at the Czerka office |
| 99 | Finished |

### `G_CAND_STATE`

How many of Canderous's stories have been told, 1 to 9. At 8, with `G_CAND_PLOT` at 0, Jagi can turn up.

### `G_CAND_PLOT`

Jagi's challenge.

| Value | Meaning |
|---:|---|
| 0 | Not met |
| 1 | Challenge made |
| 2 | Fight started |
| 3 | Talked over with Canderous |

### `G_JUHANI_PLOT`

Xor.

| Value | Meaning |
|---:|---|
| 1 | First met |
| 2–3 | Second meeting |
| 4 | Talked over with Juhani |

### `K_SWG_HELENA`

Bastila's mother.

| Value | Meaning |
|---:|---|
| 1 | Ready for the messenger |
| 2 | Told that Helena is on Tatooine |
| 3–5 | Meeting Helena, by outcome |

### `K_SWG_BASTILA`

Bastila's conversations and romance. It counts up as you talk; 99 means closed. The Star Map scenes push it forward when it is low.

### `K_SWG_CARTH`

Carth's conversations and romance. It counts up as you talk; 14 and 16 are the late romance steps and 99 means closed.

### `k_genoharadan`

The Genoharadan assassins. The five targets each have their own global: `k_Geno_Zuulan`, `k_geno_lorgal`, `k_geno_Vorn`, `k_geno_Rulan`, `k_geno_Ithorak`. In all five, 1 is accepted and 99 is paid.

| Value | Meaning |
|---:|---|
| 1–4 | Datapad found, Hulas met, invited, joined |
| 5–9 | Counts up as targets are paid for |
| 10 | Given the harder targets |
| 50–70 | Showdown with Hulas in the Dune Sea |
| 98, 99, 101 | Closed: refused, ended, or thrown out |

### `Tar_BenChall`

Bendak Starkiller's death match.

| Value | Meaning |
|---:|---|
| 10 | Challenge refused for now |
| 20 | Accepted |
| 30 | Bendak is dead (set only by a script nothing runs) |

### `K_PARTY_STORE1`

A companion number, kept while the party is taken away on Manaan. `K_PARTY_STORE2` is the second. **-2 means nobody.**

### `K_END_JEDI_LEFT`

Jedi captives left in the Malak fight. Set to 8 on entry, counted down as he drains them. `K_END_MALAK_JEDI_USED` counts how many he used. Many scripts contain a check on both because the shared AI code does.

### `MIN_RACE_GEAR`

The swoop bike's gear, 0 to 6. The negative values, down to -6, are the stages before and around the start of a race. The race scripts own it.

## Names put together at run time

Some scripts build the name from a number or a tag, so a search for the full name won't find them. Treat all of these as in use.

| Names | What they are for |
|---|---|
| `NPC_INIT_PLANET_0` to `_8` | The planet on which that companion was told to stop starting conversations. The number is the companion's |
| `MAN_WATER_…` | Water in the Hrakert station rooms. The last letter comes from the object's tag |
| `KOR_REMOVE_PC0` onwards | The companions sent away before the final test on Korriban. **3 to 7 are not declared**, so only three are kept |
| `TAR_ARENANPC0` onwards | The companions sent away before a Taris duel. **2 to 7 are not declared**, so only two are kept |

## Broken in the shipped game

### Names that don't exist

Live scripts use these 24 names, but they are not in `globalcat.2da`. Setting them does nothing and checking them always gives 0 or FALSE. Where a live script both sets and checks a name, adding a row would make it work. Many of the others are misspellings of a real global.

| Name | Set by | Checked by |
|---|---|---|
| `BenBount` | script `k_ptar_zaxbx` (tar_m03ab, tar_m03ad +3) | – |
| `Dan_Deesra_Hunt` | `dan13_deesra` (danm13) | `dan13_deesra` (danm13) |
| `K_KAS_SWOOP_POINT_05` | – | `pebn_swoopdrd` (ebo_m12aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) |
| `K_PTAR_SWOOP_POINT_01` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `K_PTAR_SWOOP_POINT_02` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `K_PTAR_SWOOP_POINT_03` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `K_PTAR_SWOOP_POINT_04` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `K_PTAR_SWOOP_POINT_05` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `K_PTAR_SWOOP_POINT_06` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `K_PTAR_SWOOP_POINT_07` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `K_PTAR_SWOOP_POINT_08` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `K_PTAR_SWOOP_POINT_09` | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_nodest` (ebo_m41aa) |
| `Kas_ChuunderDead` | – | `dan13_crattis` (danm13), `dan13_karal` (danm13), `man26_tyvark` (manm26ae) and 2 more |
| `kas_poacherstate` | `kas24_pgener_01` (kas_m24aa), `kas24_poffice_01` (kas_m24aa) | `kas24_jolee_02` (kas_m24aa) |
| `LEV_SPACEWALKING` | script `k_plev_closeair1` (lev_m40ab, lev_m40ad), script `k_plev_closeair2` (lev_m40ab, lev_m40ad) | – |
| `MAN_GONTOD_DONE` | `man26_gonto` (danm13, manm26aa) | `man26_gonto` (danm13, manm26aa) |
| `MAN_JOLAN_GIFT` | `man26_jolan` (manm26ac) | `man26_jolan` (manm26ac) |
| `MAN_SITHDIF_DONE` | `man26_sithdip` (manm26ab) | `man26_sithdip` (manm26ab) |
| `MAN_SITHKEY_DONE` | – | `man26_repint` (manm26ae) |
| `tar_igearquest` | script `k_ptar_igeartlk` (tar_m04aa) | – |
| `tar_janicesmb` | – | `tar02_janice021` (tar_m02ab), script `k_ptar_janicemb` (tar_m03aa, tar_m03ab +4) |
| `Tar_VulkSpice` | `tar10_vulkmech04` (tar_m10ab) | `tar10_vulkmech04` (tar_m10ab) |
| `tat_IzizGotMad` | `tat17_11iziz_01` (tat_m17aa) | `tat17_07jawag_01` (tat_m17af) |
| `ZelkaTk` | `tar02_zelka021` (tar_m02ac), script `k_ptar_zelkatk4x` (tar_m03aa, tar_m03ab +4) | – |

Used only by scripts that nothing runs: `Calo_spawned`, `K_CAPTURE_LEV`, `K_CURRENT_NUMBER`, `K_FUTURE_NUMBER`, `kas_NAMEetc`, `MAN_DUAN_DRINK`, `MAN_GLUUPOR_DONE`, `MAN_IGNUSF_DONE`, `MAN_SELWARDF_DONE`, `MAN_SITHSFR_DONE`, `MAN_TAPE_DONE`, `MAN_VIGLO_DRINK`, `Tar_JanicInv`.

### Wrong command for the type

These exist, but some scripts use the command for another type. Those calls do nothing or always give 0.

| Name | Real type | Wrongly set by | Wrongly checked by |
|---|---|---|---|
| `DAN_BOLOOK_ANGER` | Number | – | `dan14_bolook` (danm14ac) |
| `DAN_RAHASHIA_DARK` | Number | `dan16_rahasia` (danm16) | `dan16_rahasia` (danm16) |
| `K_CAPTURED_LEV` | Number | – | `ebn12_galaxymap` (ebo_m12aa), script `k_pebn_kashy` (ebo_m41aa), script `k_pebn_korrib` (ebo_m41aa) and 2 more |
| `K_CURRENT_PLANET` | Number | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_DAN_SWOOP_POINT_01` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_DAN_SWOOP_POINT_02` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_DAN_SWOOP_POINT_03` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_DAN_SWOOP_POINT_04` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_DAN_SWOOP_POINT_05` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_KOR_SWOOP_POINT_01` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_KOR_SWOOP_POINT_02` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_KOR_SWOOP_POINT_03` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_KOR_SWOOP_POINT_04` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_MAN_SWOOP_POINT_01` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_MAN_SWOOP_POINT_02` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_MAN_SWOOP_POINT_03` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_MAN_SWOOP_POINT_04` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_MAN_SWOOP_POINT_05` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_01` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_02` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_03` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_04` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_05` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_06` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_07` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_08` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `K_TAR_SWOOP_POINT_09` | Boolean | – | `pebn_swoopdrd` (ebo_m40ad) |
| `KOR_FINAL_TEST` | Number | – | `man26_yortal` (manm26ab) |
| `MAN_MISSING_PLOT` | Number | `man26_shaelas` (manm26aa) | – |
| `T_JUHANIC` | Boolean | `dan14_settlerm` (danm14aa), `dan16_nurik` (danm16) | `dan14_settlerm` (danm14aa), `dan16_nurik` (danm16) |
| `Tar_DiaBounty` | Boolean | – | script `k_ptar_zaxboun` (tar_m03ab, tar_m03ad +3) |
| `Tar_MilBase` | Boolean | – | script `k_ptar_janicemb` (tar_m03aa, tar_m03ab +4), script `k_ptar_keblamb` (tar_m02ae) |
| `Tar_SwoopRace` | Boolean | – | script `k_ptar_keblasw` (tar_m02ae) |

Wrong only in scripts that nothing runs: `DAN_JUHANI_PLOT`, `K_SPACE_SKYBOX_ON`, `MAN_ZORIISF_DONE`, `Unk_Prisoner`.

## Unused and one-sided globals

### Never used

No shipped script or dialogue touches these with the right command for their type.

- **Booleans (47):** `MAIN_DAY`, `DAN_DROID_DONE`, `MAN_SITHACF_DONE`, `KOR_TALK_MECH`, `KOR_TALK_PORT`, `KOR_KEL_TALK`, `MAN_SITHFF_DONE`, `MAN_YORTALS_DONE`, `Tar_ZaxCollect`, `K_SWG_CARTHROM`, `MAN_SHASAQ_DONE`, `KOR33_YUTHURA`, `KOR35_UTHAR_TALK`, `KOR37_WARDROID_DEAD`, `KOR37_SARC_OPEN`, `KOR37_SHIELD5C`, `KOR37_SHIELD4H`, `KOR37_SHIELD3H`, `KOR37_SHIELD2E`, `KOR37_SHIELD1C`, `KOR37_DROIDHOSTILE`, `KOR38B_DROID_DEAD`, `KOR38B_TOMB_STATUE`, `KOR39_GONG1`, `KOR39_GONG2`, `KOR39_GONG3`, `DAN_VANDARF_DONE`, `T_JUHANIR`, `T_BASTGONE`, `MAN_OFF_TUR`, `MAN_OFF_PAT`, `KOR_RENEGADE_TALK`, `KOR_RENEGADE_DEAD`, `01_TEST`, `fgdfghf`, `vbcvbv`, `EBO_SASH_LANG`, `DEMO_FIELD_DONE`, `MAN_SDROID1`, `MAN_SDROID2`, `END_ROUND_WARN`, `STA_BASTILA_LEAVE`, `End_Droid`, `DAN_TAREEJ_DONE`, `tat_KomadDune`, `DAN_TEST_ARMOR`, `K_TARIS_CRASH`
- **Numbers (24):** `MAIN_PLOT`, `Tar_PazGel`, `KOR_TOMB_STATUE`, `Tar_PazVulk`, `T_SIGNAL`, `T_STARMAP_NUM`, `T_JUHANIS`, `T_JUHANIL`, `T_CURLEV`, `KOR_TUKATA_DEAD`, `Lev_BastTalk`, `kas_DefenseDroid`, `MAN_MIN_QUEED`, `MAN_SEC_QUEED`, `MAN_MSEC_QUEED`, `K_CUTSCENE_TEST`, `KOR_TEREN_DEAD`, `G_Party_Init_Trig`, `CUTSCENE_NPC_1`, `CUTSCENE_NPC_2`, `K_REAL_SELECTION`, `K_COMBAT_TRACK`, `test_test`, `DAN_RAHASHIA_DARK`
- **Other:** `K_STUNT_MODULE`

### Set but never checked (39)

Setting these changes nothing in the shipped game.

`DAN_MEET_DONE`, `DAN_CRYSTAL_DONE`, `DAN_PLAINS_DONE`, `DAN_DOOR_DONE`, `DAN_COMMENT_DONE`, `DAN_DROIDS_DONE`, `DAN_BODY_DONE`, `DAN_MISSC_DONE`, `DAN_MISSB_DONE`, `MAN_REWARD_DONE`, `Tar_JaniceMB`, `KOR_KNDFCELL`, `MAN_SITHSFF_DONE`, `TAR_CANDINCANTINA`, `UNK_RakataTemple`, `UNK_BlackTemple`, `DAN_LOCATION`, `KOR_PRESTIGE`, `MAN_HAS_CHUM`, `K_MESSENGER_AVAILABLE`, `MAN_SWOOP_DONE`, `DAN_ELISE_TOLD`, `tat_KomadPissed`, `TAT_SWOOP_DONE`, `tat_OneDroidDead`, `tat_KomadHuntEnd`, `tat_AreaLocator`, `MAN_ENTER`, `STA_ASSASSIN_DROID`, `STA_MARK2_DROID`, `STA_WAR_DROID`, `STA_SPYDER_DROID`, `STA_PROBE_DROID`, `STA_MARK4_DROID`, `KOR_DROID_NOSTUN`, `DAN_CORT_START`, `KOR_PILLAR_END`, `LEV_ALIGNMENT`, `UNK_TEMP11`

### Checked but never set (38)

These are always 0 or FALSE, so whatever they guard never happens, or always does.

`DAN_SOLD_DONE`, `DAN_EGGS_DONE`, `DAN_ZAALBAR_ZONE`, `MAN_ECHANIR_DONE`, `MAN_FIRITHR_DONE`, `MAN_GONTOR_DONE`, `MAN_NILKOF_DONE`, `MAN_SHALASF_DONE`, `MAN_DOOR_DONE`, `MAN_OPEN_DONE`, `MAN_ZORIISF_DONE`, `MAN_REPS_DONE`, `MAN_FIRITHI_DONE`, `MAN_DAKOTA_STATE`, `MAN_JENNA_STATE`, `Tar_PazLow`, `Tar_JaniceInv`, `DAN_NEMOB_DONE`, `MAN_AUTOF_DONE`, `MAN_QUEEDLE_DONE`, `MAN_AUTOGF_DONE`, `DAN_LIEM_DONE`, `DAN_LIED_DONE`, `DAN_BASTM_DONE`, `K_KOR_SWOOP_POINT_01`, `T_JUHANIK`, `T_JUHANIKD`, `KOR_MEKEL_DEAD`, `kas_ZaalbarPris`, `K_TAT_SWOOP_POINT_06`, `tat_KraytFight`, `STA_GEN_NEW`, `MAN_SITHBASE`, `EBO_PUZZLE4`, `DAN_CONDUIT1`, `DAN_CONDUIT2`, `MAN_FDROID`, `DAN_EXTRA`

### Only in scripts that nothing runs (104)

`DAN_KARAL_DONE`, `DAN_COMMENT_DONE`, `DAN_BODY_DONE`, `DAN_MISSC_DONE`, `DAN_MISSB_DONE`, `DAN_ZAALK_DONE`, `DAN_ZHARD_DONE`, `DAN_ZHARC_DONE`, `DAN_ZHARH_DONE`, `DAN_VROOKR_DONE`, `DAN_NEMOR_DONE`, `DAN_SOLD_DONE`, `DAN_EGGS_DONE`, `DAN_CANDER_ZONE`, `DAN_MISSION_ZONE`, `DAN_ZAALBAR_ZONE`, `DAN_RANDOM`, `MAN_RODIAN_PLOT`, `MAN_DAKOTAF_DONE`, `MAN_FIRITHR_DONE`, `MAN_RODIANF_DONE`, `MAN_NILKOF_DONE`, `MAN_REPRET_DONE`, `MAN_REPSPYC_DONE`, `MAN_SHALASF_DONE`, `MAN_SITHB1_DONE`, `MAN_SITHB2_DONE`, `MAN_DOOR_DONE`, `MAN_OPEN_DONE`, `MAN_YUKAF_DONE`, `MAN_ZORIISF_DONE`, `MAN_REWARD_DONE`, `MAN_REPS_DONE`, `MAN_SITHS_DONE`, `MAN_FIRITHI_DONE`, `MAN_FIRITHH_DONE`, `MAN_DAKOTA_STATE`, `MAN_DUAN_STATE`, `MAN_JENNA_STATE`, `MAN_VIGLO_STATE`, `TAR_HEAL_TALK`, `Tar_Kebla`, `Tar_Janice`, `Tar_JaniceSw`, `Tar_JaniceInv`, `Tar_GortonBoun`, `KOR_KNOW_SHYRACK`, `KOR_KNDFCELL`, `KOR_SITH_TALK`, `KOR_PILLAR_USE`, `MAN_MIND_DONE`, `MAN_AUTOM_DONE`, `MAN_AUTOF_DONE`, `MAN_QUEEDLE_DONE`, `MAN_HUKTAL_DONE`, `MAN_SWOOPR_DONE`, `MAN_AUTOGM_DONE`, `MAN_AUTOGF_DONE`, `MAN_SITHSMF_DONE`, `MAN_SITHSFF_DONE`, `MAN_SITHSC_DONE`, `DAN_JUHANI_ANGER`, `DAN_LIEM_DONE`, `DAN_LIED_DONE`, `DAN_ANGER5_DONE`, `DAN_ANGER6_DONE`, `DAN_ANGER7_DONE`, `TAR_CANDINCANTINA`, `MAN_DOCK_STATE`, `unk_BlackRakata`, `UNK_RakataTemple`, `TAR_GAMMOREANS_RUN`, `UNK_RedTemple`, `UNK_BlackTemple`, `Unk_RedConch`, `UNK_injuredSith`, `DAN_HAND_STATE`, `DAN_RICK_STATE`, `DAN_IDROID_STATE`, `KOR_PRESTIGE`, `DAN_HANDONG_DONE`, `MAN_HAS_CHUM`, `MAN_SWOOPREG`, `UNK_USEDDARKSIDE`, `K_SWG_DUSTIL2`, `T_CANDR`, `STA_GEN_BLASTER`, `STA_GEN_EXPLOSIVE`, `STA_GEN_DESTROYED`, `STA_GEN_FRIEND`, `tat_KomadPissed`, `MAN_COMP_DONE`, `tat_OneDroidDead`, `TAR_SITHBASEALARM`, `Tar_DavikGas`, `UNK_GUARD`, `UNK_PUZD_STATE`, `UNK_PUZD_FINAL`, `UNK_PUZE_STATE`, `UNK_PUZE_FINAL`, `UNK_PUZF_FINAL`, `UNK_PUZG_DONE`, `G_Mika_Revan`, `LEV_ALIGNMENT`

## Every global

How to read the tables:

- **#** is the row in `globalcat.2da`.
- **Set by** and **Checked by** name the dialogue, or the script when no dialogue calls it. Module names are in brackets, and [Module names](#module-names) says which area each one is. A † marks a script that no shipped file refers to.
- **What it changes** lists what the scripts do when the global has that value. The script may test other things too. "Picks lines in" means it decides which dialogue lines appear.
- `journal quest 20` means the quest entry with that number is added.
- "worked out" means the script calculates the value.

### Main plot and travel

130 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 251 | `K_SWG_CARTH` | Number | 14, 16, 99, counts up | `ebo_carth` (ebo_m40ad), `k_hcar_dialog`, `k_hdustil_dialog` (korr_m35aa), `lev40_darthmala2` (lev_m40ac) and 3 more | `ebo_carth` (ebo_m40ad), `k_hcar_dialog`, `k_sta_darthmalak` (sta_m45ad), `lev40_darthmala2` (lev_m40ac) and 7 more | Picks lines in `k_hcar_dialog`, `ebo_carth`, `unk41_carth`. See the value guide |
| 252 | `K_SWG_CARTHROM` | Boolean | – | – | – | **Unused** |
| 286 | `K_SWG_BASTILA` | Number | 2, 3, 13, 99, counts up | `k_hbas_dialog`, `k_hhelena_dialog` (tat_m17af), `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac) and 12 more | `k_hbas_dialog`, `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac), `kas25_comp_01` (kas_m25aa) and 13 more | **under 4**: starts conversation; sets `Ebn_Bast_ForceTalk`. **under 6**: starts conversation; sets `Ebn_Bast_ForceTalk`. Picks lines in `k_hbas_dialog`, `unk44_evilbast`, `unk44_evilbast2` and 2 more. See the value guide |
| 313 | `K_MAN_PORT_FEE` | Boolean | FALSE, TRUE | `ebn12_galaxymap` (ebo_m12aa), script `k_pman_26c_area`† | script `k_pman_26c_area`† | **FALSE**: sets `MAN_PORT_ZONE` |
| 325 | `K_CURRENT_PLANET` | Number | 5, 10, 15, 20, 25, 30, 35, 40, 45, 50, test value, worked out | `cut00_convers` (stunt_00), `ebn12_galaxymap` (ebo_m12aa, ebo_m40ad), `ebo_bast_vision` (ebo_m12aa), `g_cheatbot` and 43 more | `ambush_test` (tat_m18ac), `cut00_convers` (stunt_00), `ebn12_galaxymap` (ebo_m12aa), `ebo46_sasha` (ebo_m12aa) and 79 more | **other checks**: moves the player to `STUNT_00`, `STUNT_12`, `STUNT_14` +6; changes galaxy map destinations; sets `K_RANDOM_MINI_GAME`, `k_vis_kashyyyk2`, `k_vis_korriban2` +4. **5**: moves the player to `k_end_ebon_hawk_transition`, `tar_m02af`. **10**: moves the player to `tar_m02ab`, `tar_m02ac`, `tar_m03aa` +8; spawns `g_lastlocal`; removes `K_LAST_LOCATION`. **15**: moves the player to `danm13`, `danm14aa`, `danm14ab` +8; spawns `g_lastlocal`; removes `K_LAST_LOCATION`. **20**: moves the player to `kas_m22ab`, `kas_m23aa`, `kas_m24aa` +8; spawns `g_lastlocal`; removes `K_LAST_LOCATION`. 16 more cases. Picks lines in `k_hzaa_dialog`, `k_hjuh_dialog`, `k_hcan_dialog` and 21 more. See the value guide |
| 328 | `K_KOR_SWOOP_POINT_01` | Boolean | – | – | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ckorr01` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_ebn12_nodest`† (ebo_m12aa, ebo_m40ad +1) | Picks lines in `pebn_swoopdrd`. Never set: always 0 |
| 329 | `K_KOR_SWOOP_POINT_02` | Boolean | TRUE | script `k_kor_swoop_02` (korr_m33ab) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_kor_swoop_02` (korr_m33ab), script `k_pebn_ckorr02` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 330 | `K_KOR_SWOOP_POINT_03` | Boolean | TRUE | script `k_kor_swoop_03` (korr_m34aa) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_kor_swoop_03` (korr_m34aa), script `k_pebn_ckorr03` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 331 | `K_KOR_SWOOP_POINT_04` | Boolean | TRUE | script `k_kor_swoop_04` (korr_m36aa) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_kor_swoop_04` (korr_m36aa), script `k_pebn_ckorr04` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 335 | `K_DAN_SWOOP_POINT_01` | Boolean | TRUE | script `k_pdan_rapid01` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pdan_rapid01`, script `k_pebn_cdan01` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 336 | `K_DAN_SWOOP_POINT_02` | Boolean | TRUE | script `k_pdan_rapid02` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pdan_rapid02`, script `k_pebn_cdan02` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 337 | `K_DAN_SWOOP_POINT_03` | Boolean | TRUE | script `k_pdan_rapid03` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pdan_rapid03`, script `k_pebn_cdan03` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 338 | `K_DAN_SWOOP_POINT_04` | Boolean | TRUE | script `k_pdan_rapid04` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pdan_rapid04`, script `k_pebn_cdan04` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 339 | `K_DAN_SWOOP_POINT_05` | Boolean | TRUE | script `k_pdan_rapid05` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pdan_rapid05`, script `k_pebn_cdan05` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 340 | `K_MAN_SWOOP_POINT_01` | Boolean | TRUE | script `k_pman_rapid01`† | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_cmann01` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_ebn12_nodest`† (ebo_m12aa, ebo_m40ad +1) and 1 more | Picks lines in `pebn_swoopdrd` |
| 341 | `K_MAN_SWOOP_POINT_02` | Boolean | TRUE | script `k_pman_rapid02` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_cmann02` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_pman_rapid02` and 1 more | Picks lines in `pebn_swoopdrd` |
| 342 | `K_MAN_SWOOP_POINT_03` | Boolean | TRUE | script `k_pman_rapid03` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_cmann03` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_pman_rapid03` and 1 more | Picks lines in `pebn_swoopdrd` |
| 343 | `K_MAN_SWOOP_POINT_04` | Boolean | TRUE | script `k_pman_rapid04` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_cmann04` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_pman_rapid04` and 1 more | Picks lines in `pebn_swoopdrd` |
| 344 | `K_MAN_SWOOP_POINT_05` | Boolean | TRUE | script `k_pman_rapid05` | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_cmann05` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_pman_rapid05` and 1 more | Picks lines in `pebn_swoopdrd` |
| 345 | `K_TAR_SWOOP_POINT_01` | Boolean | TRUE | script `k_ptar_swoop02ab` (tar_m02ab) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris01` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 346 | `K_TAR_SWOOP_POINT_02` | Boolean | TRUE | script `k_ptar_swoop02ab` (tar_m02ab) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris02` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 347 | `K_TAR_SWOOP_POINT_03` | Boolean | TRUE | script `k_ptar_swoop02ac`† (tar_m02ac) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris03` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 348 | `K_TAR_SWOOP_POINT_04` | Boolean | TRUE | script `k_ptar_swoop02ac`† (tar_m02ac) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris04` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 349 | `K_TAR_SWOOP_POINT_05` | Boolean | TRUE | script `k_ptar_swoop03aa` (tar_m03aa) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris05` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 350 | `K_TAR_SWOOP_POINT_06` | Boolean | TRUE | script `k_ptar_swoop03aa` (tar_m03aa) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris06` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 351 | `K_TAR_SWOOP_POINT_07` | Boolean | TRUE | script `k_ptar_swoop04aa` (tar_m04aa) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris07` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 352 | `K_TAR_SWOOP_POINT_08` | Boolean | TRUE | script `k_ptar_swoop04aa` (tar_m04aa) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris08` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 353 | `K_TAR_SWOOP_POINT_09` | Boolean | TRUE | script `k_ptar_swoop04aa` (tar_m04aa) | `pebn_swoopdrd` (ebo_m12aa, ebo_m40ad), script `k_pebn_ctaris09` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (tar_m02aa) | Picks lines in `pebn_swoopdrd` |
| 454 | `K_STAR_MAP` | Number | 10, 20, 30, 40, 50, test value, counts up | `dan15_bastila` (danm15), `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac) and 13 more | `ebn12_galaxymap` (ebo_m12aa), `g_cheatbot`, `k_hbas_dialog`, `k_hcan_dialog` and 40 more | **0**: moves the player to `ebo_m12aa`, `STUNT_35`, `ebo_m40ad`; spawns `k_star_map_01`, `k_star_map_02`, `k_star_map_03` +2; sets `K_SPACE_SKYBOX_ON`. **30**: moves the player to `STUNT_14`, `STUNT_00`, `STUNT_16` +5; changes galaxy map destinations; starts conversation. **40**: moves the player to `STUNT_16`, `STUNT_00`, `STUNT_18` +7; changes galaxy map destinations; starts conversation. **at least 40**: moves the player to `ebo_m40aa`; sets `K_CURRENT_PLANET`. **50**: moves the player to `STUNT_18`, `STUNT_00`, `STUNT_42` +4; changes galaxy map destinations; journal `k_starforge 50`. 9 more cases. Picks lines in `k_hbas_dialog`, `k_hcar_dialog`, `k_hjuh_dialog` and 6 more. See the value guide |
| 455 | `K_KAS_SWOOP_POINT_02` | Boolean | FALSE, TRUE | `kas25_freyyr_01` (kas_m25aa), script `k_pkas_swoopdwn2` (kas_m23aa) | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ckash02` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_pkas_swoopdwn2` (kas_m23aa) | Picks lines in `pebn_swoopdrd` |
| 456 | `K_KAS_SWOOP_POINT_01` | Boolean | TRUE | script `k_pkas_swoopdwn1` (kas_m22ab) | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ckash01` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_pkas_swoopdwn1` (kas_m22ab) | Picks lines in `pebn_swoopdrd` |
| 457 | `K_KAS_SWOOP_POINT_03` | Boolean | TRUE | script `k_pkas_swoopdwn3` (kas_m24aa) | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ckash03` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_pkas_swoopdwn3` (kas_m24aa) | Picks lines in `pebn_swoopdrd` |
| 458 | `K_KAS_SWOOP_POINT_04` | Boolean | TRUE | script `k_pkas25aa_enter` (kas_m25aa), script `k_pkas_swoopdwn4` (kas_m25aa) | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ckash04` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_pkas25aa_enter` (kas_m25aa) and 1 more | Picks lines in `pebn_swoopdrd` |
| 485 | `K_SWG_JOLEE` | Number | 99, counts up | `k_hjol_dialog` | `k_hjol_dialog`, script `k_trg_partyinit` | Picks lines in `k_hjol_dialog` |
| 499 | `K_TAT_SWOOP_POINT_01` | Boolean | TRUE | script `k_ptat_swoopdwn1` (tat_m17aa) | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ctat01` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_ptat_swoopdwn1` (tat_m17aa) | Picks lines in `pebn_swoopdrd` |
| 500 | `K_TAT_SWOOP_POINT_02` | Boolean | TRUE | script `k_ptat_swoopdwn2` (tat_m17aa) | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ctat02` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_ptat_swoopdwn2` (tat_m17aa) | Picks lines in `pebn_swoopdrd` |
| 501 | `K_TAT_SWOOP_POINT_03` | Boolean | TRUE | script `k_ptat_swoopdwn3` | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ctat03` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_ptat_swoopdwn3` | Picks lines in `pebn_swoopdrd` |
| 508 | `K_TAT_SWOOP_POINT_04` | Boolean | TRUE | script `k_ptat_swoopdwn4` | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ctat04` (ebo_m41aa, tar_m02aa), script `k_pebn_nodest` (ebo_m41aa, tar_m02aa), script `k_ptat_swoopdwn4` | Picks lines in `pebn_swoopdrd` |
| 509 | `K_TAT_SWOOP_POINT_05` | Boolean | TRUE | script `k_ptat_swoopdwn5` (tat_m18aa) | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ctat05` (ebo_m41aa, tar_m02aa), script `k_ptat_swoopdwn5` (tat_m18aa) | Picks lines in `pebn_swoopdrd` |
| 510 | `K_TAT_SWOOP_POINT_06` | Boolean | – | – | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ctat06` (ebo_m41aa, tar_m02aa) | Picks lines in `pebn_swoopdrd`. Never set: always 0 |
| 526 | `K_SWG_DUSTIL1` | Boolean | TRUE | `k_hcar_dialog` | `k_hcar_dialog` | Picks lines in `k_hcar_dialog` |
| 527 | `K_SWG_DUSTIL2` | Boolean | TRUE | script `k_swg_carth23`† | script `k_swg_carth22`† | Only in scripts nothing runs |
| 528 | `K_SWG_HELENA` | Number | 1–5 | `k_hbas_dialog`, `k_hhelena_dialog` (tat_m17af), `k_hmalare_dialog`, script `k_qa`† | `k_hbas_dialog`, `k_hhelena_dialog` (tat_m17af), script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01` and 21 more | **1**: starts conversation; spawns `g_malare`, `g_davink`, `g_jagi` +3; sets `K_MESSENGER_AVAILABLE`, `K_MESS_BASTILA`, `K_MESS_CANDEROUS` +4. **2**: spawns `helena`, `tat17aa_bastplot`; removes `Helena`; gives XP. **3**: spawns `k_swg_helena01`. Picks lines in `k_hbas_dialog`, `k_hhelena_dialog`. See the value guide |
| 534 | `K_SWG_HELENA_TALK` | Boolean | TRUE | `k_hbas_dialog` | `k_hbas_dialog` | Picks lines in `k_hbas_dialog` |
| 536 | `K_SWG_BASTILA_HOLO` | Boolean | TRUE | `tat18_bastila` (tat_m18aa) | script `k_ptat_holocron`† (tat_m18aa), script `k_swg_bastila18`† | **FALSE**: starts conversation `tat18_bastila` |
| 539 | `K_XOR_AMBUSH` | Number | 1, 2 | `k_hxor_dialog_k` (kas_m22aa), `k_hxor_dialog`, `kas_xor_dialog` (kas_m22aa, korr_m33aa +2), script `k_sup_gohawk` and 1 more | `k_hxor_dialog_k` (kas_m22aa), `k_hxor_dialog`, `kas_xor_dialog` (kas_m22aa, korr_m33aa +2), script `k_kas_xor_user` (kas_m22aa, korr_m33aa +2) and 21 more | **0**: starts conversation; spawns `g_Ziagrom`, `g_davink`, `g_jagi` +4; sets `K_MESSENGER_AVAILABLE`, `K_MESS_BASTILA`, `K_MESS_CANDEROUS` +5. **1**: starts conversation; spawns `kas_xor1`, `kas_xor2`, `kas_xor3`; switches encounters. **over 2**: starts conversation; spawns `g_Ziagrom`, `g_davink`, `g_jagi` +4; sets `K_MESSENGER_AVAILABLE`, `K_MESS_BASTILA`, `K_MESS_CANDEROUS` +5. Picks lines in `kas_xor_dialog`, `k_hxor_dialog`, `k_hxor_dialog_k` |
| 540 | `K_AT_EBON_HAWK` | Boolean | FALSE, TRUE | script `k_pebn_hawkgo` (ebo_m12aa, ebo_m41aa), script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4), script `k_pebn_hawkgo1`† (ebo_m12aa), script `k_pebo_40aa_en`† (ebo_m40aa) | `k_hjuh_dialog`, script `k_swg_gizka01` (ebo_m12aa), script `k_hcan_state28`†, script `k_hcan_state29`† and 4 more | Picks lines in `k_hjuh_dialog` |
| 547 | `K_SWG_CARTH_LEVEL` | Number | 0, worked out | `k_hcar_dialog`, script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) | `k_hcar_dialog`, script `k_swg_carth24` (tar_m02aa), script `k_trg_partyinit` | Picks lines in `k_hcar_dialog` |
| 548 | `K_SWG_BASTILA_LEVEL` | Number | 0, worked out | `k_hbas_dialog`, script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) | `k_hbas_dialog`, script `k_trg_partyinit` | Picks lines in `k_hbas_dialog` |
| 549 | `K_SWG_JOLEE_LEVEL` | Number | 0, worked out | `k_hjol_dialog`, script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) | `k_hjol_dialog`, script `k_trg_partyinit` | Picks lines in `k_hjol_dialog` |
| 553 | `k_vis_korriban` | Boolean | TRUE | `ebn12_galaxymap` (ebo_m12aa), `ebo_bast_vision` (ebo_m12aa), script `k_ebn12_kortrue` (ebo_m41aa), script `k_ebn12_messon` (ebo_m41aa) and 1 more | `ebn12_galaxymap` (ebo_m12aa), `k_hbas_dialog`, script `k_ebn12_messon` (ebo_m41aa), script `k_pebn_basttalk` (ebo_m12aa, ebo_m41aa) | **FALSE**: sets `k_vis_tatooine`. Picks lines in `k_hbas_dialog` |
| 554 | `k_vis_Manaan` | Boolean | TRUE | `ebn12_galaxymap` (ebo_m12aa), `ebo_bast_vision` (ebo_m12aa), script `k_ebn12_mantrue` (ebo_m41aa), script `k_ebn12_messon` (ebo_m41aa) and 1 more | `ebn12_galaxymap` (ebo_m12aa), `k_hbas_dialog`, script `k_ebn12_messon` (ebo_m41aa), script `k_pebn_basttalk` (ebo_m12aa, ebo_m41aa) | **FALSE**: sets `k_vis_korriban`, `k_vis_tatooine`. Picks lines in `k_hbas_dialog` |
| 555 | `k_vis_Tatooine` | Boolean | TRUE | `ebn12_galaxymap` (ebo_m12aa), `ebo_bast_vision` (ebo_m12aa), script `k_ebn12_messon` (ebo_m41aa), script `k_ebn12_tattrue` (ebo_m41aa) and 1 more | `ebn12_galaxymap` (ebo_m12aa), `k_hbas_dialog`, script `k_ebn12_messon` (ebo_m41aa), script `k_pebn_basttalk` (ebo_m12aa, ebo_m41aa) | Picks lines in `k_hbas_dialog` |
| 556 | `k_vis_Kashyyyk` | Boolean | TRUE | `ebn12_galaxymap` (ebo_m12aa), `ebo_bast_vision` (ebo_m12aa), script `k_ebn12_kastrue` (ebo_m41aa), script `k_ebn12_messon` (ebo_m41aa) and 1 more | `ebn12_galaxymap` (ebo_m12aa), `k_hbas_dialog`, script `k_ebn12_messon` (ebo_m41aa), script `k_pebn_basttalk` (ebo_m12aa, ebo_m41aa) | **FALSE**: sets `k_vis_korriban`, `k_vis_manaan`, `k_vis_tatooine`. Picks lines in `k_hbas_dialog` |
| 562 | `K_CAPTURED_LEV` | Number | 5, 10, test value | `kas25_comp_01` (kas_m25aa), `lev40_carth` (lev_m40ac), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac) and 7 more | `ebn12_galaxymap` (ebo_m12aa), `g_cheatbot`, script `k_ebn12_leviath` (ebo_m41aa), script `k_ebn12_travel` (ebo_m41aa) and 2 more | **5**: moves the player to `STUNT_16`, `STUNT_00`, `STUNT_18` +4; changes galaxy map destinations; sets `K_CURRENT_PLANET`, `K_RANDOM_MINI_GAME`, `k_vis_kashyyyk2` +4. Picks lines in `ebn12_galaxymap`. See the value guide |
| 563 | `K_KOTOR_MASTER` | Number | 10, 15, 20, 30, 40, 50, 60, test value | `dan13_vandar` (danm13), `ebn12_galaxymap` (ebo_m12aa, ebo_m41aa), `kas25_comp_01` (kas_m25aa), `lev40_carth` (lev_m40ac) and 14 more | `dan13_vandar` (danm13), `ebn12_galaxymap` (ebo_m12aa), `ebo46_sasha` (ebo_m12aa), `g_cheatbot` and 44 more | **10**: moves the player to `ebo_m12aa`, `STUNT_35`, `ebo_m40ad`; changes galaxy map destinations; sets `K_SPACE_SKYBOX_ON`. **15**: moves the player to `STUNT_12`, `STUNT_00`, `STUNT_14` +6; changes galaxy map destinations; changes the party. **20**: moves the player to `ebo_m40ad`, `STUNT_35`; changes galaxy map destinations. **30**: moves the player to `STUNT_18`, `STUNT_00`, `STUNT_42` +3; changes galaxy map destinations; sets `K_RANDOM_MINI_GAME`, `k_vis_kashyyyk2`, `k_vis_korriban2` +3. **40**: moves the player to `STUNT_35`. 4 more cases. Picks lines in `ebo46_sasha`, `ebn12_galaxymap`, `k33_academyguard` and 6 more. See the value guide |
| 565 | `k_vis_Dantooine` | Boolean | TRUE | `ebn12_galaxymap` (ebo_m12aa), `ebo_bast_vision` (ebo_m12aa), script `k_ebn12_dantrans` (ebo_m41aa), script `k_ebn12_messon` (ebo_m41aa) and 1 more | `ebn12_galaxymap` (ebo_m12aa), script `k_ebn12_messon` (ebo_m41aa), script `k_pebn_basttalk` (ebo_m12aa, ebo_m41aa), script `k_ebn12_danvis`† (ebo_m12aa) | **FALSE**: sets `k_vis_kashyyyk`, `k_vis_korriban`, `k_vis_manaan` +1 |
| 566 | `K_PSTA_SAIDLOVE` | Boolean | TRUE | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac), script `k_psta_saidlove` (sta_m45aa) | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac), script `k_psta_saidlove2` (sta_m45aa) | Picks lines in `k_sta_bastila`, `k_sta_bastlast` |
| 577 | `K_MESSENGER_AVAILABLE` | Boolean | FALSE | `ebn12_galaxymap` (ebo_m12aa), script `k_ebn12_messon` (ebo_m41aa), script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01` and 14 more | – | Never read |
| 579 | `K_KALO_BANDON` | Number | 10, 20, 30, 40, test value | script `k_pkas_ambush` (kas_m24aa), script `k_pkor_ambush` (korr_m36aa), script `k_pman_enemy01` (manm28aa), script `k_pman_survivex` (manm28aa) and 7 more | script `k_def_calodef`, script `k_pkas_ambush` (kas_m24aa), script `k_pkor_ambush` (korr_m36aa), script `k_pman_enemy01` (manm28aa) and 9 more | **0**: moves the player to `STUNT_12`, `STUNT_00`, `STUNT_14` +6; changes galaxy map destinations; sets `K_RANDOM_MINI_GAME`, `k_vis_kashyyyk2`, `k_vis_korriban2` +4. **10**: starts conversation; spawns `calo_thug1`, `calo_thug2`, `g_darkjedi003` +25; switches encounters. **at least 10**: starts conversation `k_h_calo`, `k_h_bandon`. **20**: moves the player to `STUNT_14`, `STUNT_00`, `STUNT_16` +5; changes galaxy map destinations; sets `K_RANDOM_MINI_GAME`, `k_vis_kashyyyk2`, `k_vis_korriban2` +4. **30**: starts conversation; spawns `calo_thug1`, `calo_thug2`, `g_bandon001` +19; switches encounters. 1 more cases. See the value guide |
| 605 | `K_SWG_DAVIN` | Boolean | TRUE | `k_hdavin_dialog` | `k_hjol_dialog` | Picks lines in `k_hjol_dialog` |
| 609 | `K_SWG_HK47_FIX` | Number | 1, counts up | `k_hhkd_dialog` | `ebo_carth` (ebo_m40ad), `k_hhkd_dialog`, script `k_swg_hk4700` (ebo_m12aa), script `k_swg_hk4711`† | Picks lines in `k_hhkd_dialog`, `ebo_carth` |
| 627 | `K_SWG_HK47_DC` | Number | counts up | `k_hhkd_dialog` | `k_hhkd_dialog` | Picks lines in `k_hhkd_dialog` |
| 630 | `K_TAT_SWOOP_POINT_07` | Boolean | TRUE | script `k_ptat_swoopdwn7` (tat_m18aa, tat_m18ac) | `pebn_swoopdrd` (ebo_m12aa), script `k_ebn12_ctat07` (ebo_m41aa, tar_m02aa), script `k_ptat_swoopdwn7` (tat_m18aa, tat_m18ac) | Picks lines in `pebn_swoopdrd` |
| 635 | `K_SWG_HK47_KNOW` | Boolean | TRUE | `ebo_carth` (ebo_m40ad) | `k_hhkd_dialog` | Picks lines in `k_hhkd_dialog` |
| 644 | `K_MESS_BASTILA` | Boolean | FALSE, TRUE | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 14 more | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 14 more | **FALSE**: starts conversation; spawns `g_malare`, `g_davink`, `g_jagi` +3; sets `K_MESSENGER_AVAILABLE`, `K_MESS_CANDEROUS`, `K_MESS_CARTH` +3 |
| 645 | `K_MESS_CARTH` | Boolean | FALSE, TRUE | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 14 more | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 14 more | **FALSE**: starts conversation; spawns `g_davink`, `g_jordo`, `g_lena` +2 |
| 646 | `K_MESS_JOLEE` | Boolean | TRUE | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 13 more | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 14 more | **FALSE**: starts conversation; spawns `g_davink`, `g_jordo`, `g_lena` +2 |
| 647 | `K_MESS_JUHANI` | Boolean | TRUE | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 13 more | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 16 more | **FALSE**: starts conversation; spawns `g_davink`, `g_jordo`, `g_lena` +2. **TRUE**: moves the player to `kas_m22aa`; sets `K_XOR_AMBUSH_FIX`, `K_XOR_AMBUSH` |
| 648 | `K_MESS_CANDEROUS` | Boolean | TRUE | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 13 more | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 15 more | **FALSE**: starts conversation; spawns `g_jagi`. **TRUE**: starts conversation; spawns `g_jagi`, `tat18_jagithug01`, `tat18_jagithug02`; removes |
| 649 | `K_MESS_MISSION` | Boolean | TRUE | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 13 more | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 14 more | **FALSE**: starts conversation; spawns `g_davink`, `g_jordo`, `g_lena` +2 |
| 700 | `K_PSTA_BASTSAVE` | Boolean | TRUE | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac) | `k_sta_bastila` (sta_m45ac), `k_sta_carth` (sta_m45aa), script `k_psta_bastsaved` (sta_m45ac), script `k_psta_init_cart` (sta_m45aa) and 1 more | **TRUE**: spawns `sta_bastila`, `sta_carth`. Picks lines in `k_sta_carth`, `k_sta_bastila` |
| 733 | `K_KOR_PORT_FEE` | Boolean | FALSE, TRUE | `ebn12_galaxymap` (ebo_m12aa), `kor33_portauth` (korr_m33aa) | script `k33_trg_initport` (korr_m33aa), script `k_pkor_33arenter` (korr_m33aa) | **FALSE**: starts conversation; switches the controlled character; opens or locks doors |
| 771 | `K_LAST_LOCATION` | Location | worked out | script `k_heartbeat` (m12ab), script `k_pebo_mgload` (m12ab) | script `k_heartbeat` (m12ab) | **other checks**: sets `M12AB_START_SYNC` |
| 817 | `K_FUTURE_PLANET` | Number | 20, 25, 30, 35, worked out | script `k_ren_leavlev`, script `k_sup_galaxymap`, script `k_sup_galaxmap`† | `cut00_convers` (stunt_00), `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_pebo_mgheart` (m12ab) and 10 more | **20**: moves the player to `ebo_m12aa`; sets `k_vis_kashyyyk2`, `k_vis_korriban2`, `k_vis_manaan2` +2. **25**: moves the player to `ebo_m12aa`; sets `k_vis_manaan2`, `k_vis_korriban2`, `k_vis_tatooine2` +1. **30**: moves the player to `ebo_m12aa`; sets `k_vis_korriban2`, `k_vis_tatooine2`, `K_CURRENT_PLANET`. **35**: moves the player to `ebo_m12aa`; sets `k_vis_tatooine2`, `K_CURRENT_PLANET`. See the value guide |
| 824 | `K_STUNT_MODULE` | String | – | – | – | **Unused** |
| 828 | `K_LAST_MODULE` | String | "", "NO_MODULE", worked out | script `k_sup_galaxymap`, script `k_sup_gohawk`, script `k_sup_guiopen`, script `k_ren_taris01`† | script `k_sup_gohawk`, script `k_sup_guiopen`, script `qa_trans`† | **other checks**: moves the player to `K_LAST_LOCATION` |
| 832 | `k_vis_kashyyyk2` | Boolean | TRUE | `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_ren_leavlev`, script `k_sup_galaxymap` and 1 more | `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_ren_leavlev`, script `k_sup_galaxymap` and 2 more | **FALSE**: sets `k_vis_korriban2`, `k_vis_manaan2`, `k_vis_tatooine2` |
| 833 | `k_vis_manaan2` | Boolean | TRUE | `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_ren_leavlev`, script `k_sup_galaxymap` and 1 more | `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_ren_leavlev`, script `k_sup_galaxymap` and 2 more | **FALSE**: sets `k_vis_korriban2`, `k_vis_tatooine2` |
| 834 | `k_vis_korriban2` | Boolean | TRUE | `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_ren_leavlev`, script `k_sup_galaxymap` and 1 more | `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_ren_leavlev`, script `k_sup_galaxymap` and 2 more | **FALSE**: sets `k_vis_tatooine2` |
| 835 | `k_vis_tatooine2` | Boolean | TRUE | `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_ren_leavlev`, script `k_sup_galaxymap` and 1 more | `stunt12` (stunt_12), `stunt14` (stunt_14), script `k_ren_leavlev`, script `k_sup_galaxymap` and 2 more |  |
| 861 | `K_HK47_SIMULATION` | Boolean | FALSE, TRUE | `k_hhkd_dialog`, script `k_pebo_mgheart` (m12ab), script `k_pebo_sthdeath2` (m12ab), script `k_pebo_sthdeath3` (m12ab) and 5 more | script `k_pebo_hawkhit` (m12ab), script `k_pebo_mgheart` (m12ab), script `k_pebo_mgload` (m12ab), script `k_pebo_skybox` (m12ab) and 7 more | **FALSE**: moves the player to `STUNT_35`, `ebo_m12aa`, `ebo_m40ad`; sets `K_RANDOM_MINI_GAME`, `K_SPACE_SKYBOX_ON`, `K_CURRENT_PLANET`. **TRUE**: moves the player to `ebo_m12aa` |
| 882 | `K_CUTSCENE_TEST` | Number | – | – | – | **Unused** |
| 899 | `K_LastPlanet` | Number | worked out | `k_hbas_dialog` | `k_hbas_dialog` | Picks lines in `k_hbas_dialog` |
| 959 | `K_REAL_SELECTION` | Number | – | – | – | **Unused** |
| 962 | `K_PARTY_STORE1` | Number | -2, 0–7, worked out | `man26_pcexile` (manm26aa), `man26_selarb` (manm26aa), `man28_airlock` (manm28aa), script `k_pman_26a_area` and 4 more | `man26_pcexile` (manm26aa), `man26_selarb` (manm26aa), script `k_pman_arrest11` (manm26aa), script `k_pman_mod28a` (manm28aa) and 1 more | **at least 0**: changes the party. **at most 8**: changes the party. See the value guide |
| 963 | `K_PARTY_STORE2` | Number | -2, 0–7, worked out | `man26_pcexile` (manm26aa), `man26_selarb` (manm26aa), `man28_airlock` (manm28aa), script `k_pman_26a_area` and 4 more | `man26_pcexile` (manm26aa), `man26_selarb` (manm26aa), script `k_pman_arrest11` (manm26aa), script `k_pman_mod28a` (manm28aa) and 1 more | **at least 0**: changes the party. **at most 8**: changes the party |
| 964 | `K_PARTY_STORED` | Boolean | FALSE, TRUE | `man26_pcexile` (manm26aa), `man26_selarb` (manm26aa), `man28_airlock` (manm28aa), script `k_pman_26a_area` and 4 more | `man26_pcexile` (manm26aa), `man26_selarb` (manm26aa), script `k_pman_arrest11` (manm26aa), script `k_pman_mod28a` (manm28aa) and 1 more | **TRUE**: changes the party |
| 967 | `K_ZAALBAR_ITEMS` | Number | counts up | `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog`, `k_hzaa_dialog` | `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog` and 1 more | Picks lines in `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog` and 2 more |
| 968 | `K_JOLEE_ITEMS` | Number | counts up | `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog`, `k_hzaa_dialog` | `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog` and 1 more | Picks lines in `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog` and 2 more |
| 969 | `K_MISSION_ITEMS` | Number | counts up | `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog`, `k_hzaa_dialog` | `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog` and 1 more | Picks lines in `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog` and 2 more |
| 970 | `K_CAND_ITEMS` | Number | counts up | `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog` and 1 more | `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog` and 1 more | Picks lines in `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog` and 2 more |
| 971 | `K_T3M4_ITEMS` | Number | counts up | `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog`, `k_hzaa_dialog` | `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog`, `k_htmd_dialog` and 1 more | Picks lines in `k_hcan_dialog`, `k_hjol_dialog`, `k_hmis_dialog` and 2 more |
| 975 | `K_TURRET_SKYBOX` | Number | -1, 5, 10, 15 | `m12aa_c03_carth` (stunt_34), `scene_start` (stunt_07), script `k_pebo_mgheart` (m12ab), script `k_pebo_sthdeath2` (m12ab) and 7 more | script `k_pebo_skybox` (m12ab) | **5**: plays a room animation. **10**: plays a room animation. **15**: plays a room animation |
| 997 | `K_SPACE_SKYBOX_ON` | Boolean | FALSE, TRUE | script `k_pebn_pophawk` (ebo_m40aa, ebo_m40ad +3), script `k_pebo_mgheart` (m12ab), script `k_pebo_skybox` (ebo_m12aa), script `k_pebo_sthdeath2` (m12ab) and 7 more | script `k_pebn_pophawk` (ebo_m40aa, ebo_m40ad +3), script `k_pebo_skybox` (ebo_m12aa) | **FALSE**: plays a room animation. **TRUE**: plays a room animation |
| 1001 | `K_RANDOM_MINI_GAME` | Boolean | FALSE, TRUE | script `k_pebo_mgheart` (m12ab), script `k_pebo_sthdeath2` (m12ab), script `k_pebo_sthdeath3` (m12ab), script `k_pebo_sthdeath4` (m12ab) and 5 more | script `k_pebo_mgheart` (m12ab), script `k_pebo_sthdeath2` (m12ab), script `k_pebo_sthdeath3` (m12ab), script `k_pebo_sthdeath4` (m12ab) and 4 more | **FALSE**: moves the player to `STUNT_35`, `ebo_m12aa`, `ebo_m40ad`; sets `K_SPACE_SKYBOX_ON`. **TRUE**: moves the player to `ebo_m12aa`; sets `K_CURRENT_PLANET` |
| 1038 | `K_COMBAT_TRACK` | Number | – | – | – | **Unused** |
| 1051 | `K_STAR_MAP_MANAAN` | Boolean | TRUE | `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac), script `k_pkas_starmap` (kas_m25aa) and 2 more | `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac), script `k_pkas_starmap` (kas_m25aa) and 4 more |  |
| 1052 | `K_STAR_MAP_KORRIBAN` | Boolean | TRUE | `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac), script `k_pkas_starmap` (kas_m25aa) and 2 more | `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac), script `k_pkas_starmap` (kas_m25aa) and 4 more |  |
| 1053 | `K_STAR_MAP_KASHYYYK` | Boolean | TRUE | `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac), script `k_pkas_starmap` (kas_m25aa) and 2 more | `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac), script `k_pkas_starmap` (kas_m25aa) and 4 more |  |
| 1054 | `K_STAR_MAP_TATOOINE` | Boolean | TRUE | `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac), script `k_pkas_starmap` (kas_m25aa) and 2 more | `kas25_comp_01` (kas_m25aa), `man28_starmap` (manm28ad), `tat18_starspeak` (tat_m18ac), script `k_pkas_starmap` (kas_m25aa) and 4 more |  |
| 1061 | `k_Geno_Zuulan` | Number | 1–3, 99, 100 | `dan_zuulan` (danm14ab), `k_dan_speeder` (danm14ab), `man26_hulas` (manm26ae), script `dan_ud_zuulan` (danm14ab) and 1 more | `man26_hulas` (manm26ae), script `k_pdan_14b_area` (danm14ab) | **1**: spawns `cut_bike`, `dan_alarm`, `zuulanspeeder`. **at least 2**: removes `zuulanspeeder`. Picks lines in `man26_hulas` |
| 1062 | `k_geno_lorgal` | Number | 1, 2, 99 | `man26_hulas` (manm26ae), `man_lorgal` (manm26ae), `man_lorgterm` (manm26ae) | `man26_hulas` (manm26ae), `man_lorgterm` (manm26ae), script `k_pman_area_26e` (manm26ae), script `k_pman_lorgspawn` (manm26ae) | **at least 1**: spawns `Lorgal`, `man26_repkol002`; removes. Picks lines in `man26_hulas`, `man_lorgterm` |
| 1063 | `k_geno_Vorn` | Number | 1, 2, 99 | `man26_hulas` (manm26ae), `tat18_vornbike` (tat_m18ab), `tat18_vorndroid` (tat_m18ab), script `k_ptat_vornud` (tat_m18ab) | `man26_hulas` (manm26ae), `tat18_vornbike` (tat_m18ab), `tat18_vorndroid` (tat_m18ab), script `k_ptat18ab_enter` (tat_m18ab) and 1 more | **1**: spawns `Vornsdroid`, `Vornsbike`, `tat_hide` +1; sets `K_VornSpawn`. Picks lines in `man26_hulas`, `tat18_vorndroid`, `tat18_vornbike` |
| 1064 | `k_geno_Rulan` | Number | 1, 3, 4, 50, 99 | `k_pkas_rulan2` (kas_m24aa), `k_pkas_rulan` (kas_m24aa), `man26_hulas` (manm26ae), script `k_pkas_rulanudx` (kas_m24aa) and 2 more | `man26_hulas` (manm26ae), script `k_pkas24aa_enter` (kas_m24aa), script `k_pkas_active`† (kas_m24aa) | **1**: spawns `Rulan`, `Grarwwaar`, `plc_firepit`; sets `RulanSpawn`. Picks lines in `man26_hulas` |
| 1065 | `k_geno_Ithorak` | Number | 1, 10, 50, 99 | `man26_hulas` (manm26ae), `man26_vek` (manm26ab), script `k_pman_ithud` (manm26ad) | `man26_assault1` (manm26ad), `man26_hulas` (manm26ae), `man26_vek` (manm26ab), script `k_pman26d_enter` (manm26ad) and 4 more | **10**: spawns `Ithorak`, `vek`, `vekdroid`; removes `man26_sithkol1`, `man26_sithkol2`; starts conversation. **at least 10**: removes `Vek`. **over 10**: spawns `man26_sithkol1`, `man26_sithkol2`; removes `vek`, `vekdroid`; sets `K_SithDestroy`. Picks lines in `man26_hulas`, `man26_vek`, `man26_assault1` |
| 1066 | `k_genoharadan` | Number | 1–4, 10, 50, 60, 70, 98, 99, 101, counts up | `k_hsenni_dialog`, `k_hsenni_dialogx` (kas_m22ab, korr_m33aa +1), `man26_hulas` (manm26ae), script `k_ptat18aa_enter` (tat_m18aa) and 4 more | `man26_hulas` (manm26ae), script `k_psennispawn` (kas_m22ab, korr_m33aa +1), script `k_ptat18aa_enter` (tat_m18aa), script `k_ptat_hulas_tri` (tat_m18aa) and 1 more | **0**: starts conversation. **50**: spawns `n_duros001`, `tat_bounty`, `tat_senni` +6. **60**: starts conversation. Picks lines in `man26_hulas`. See the value guide |
| 1068 | `k_geno_story` | Number | counts up | `man26_hulas` (manm26ae) | `man26_hulas` (manm26ae) | Picks lines in `man26_hulas` |
| 1071 | `k_vornspawn` | Boolean | TRUE | script `k_ptat18ab_enter` (tat_m18ab) | script `k_ptat18ab_enter` (tat_m18ab) | **FALSE**: spawns `Vornsdroid`, `Vornsbike`, `tat_hide` +1 |
| 1072 | `k_rulan_morph` | Number | 1, 3–5, counts up | `k_pkas_rulan2` (kas_m24aa), `k_pkas_rulan` (kas_m24aa), script `k_pkas_morph1` (kas_m24aa), script `k_pkas_rulanud2` (kas_m24aa) and 1 more | `k_pkas_rulan2` (kas_m24aa), `k_pkas_rulan` (kas_m24aa), `kas24_tach` (kas_m24aa), script `k_pkas_rulanud2` (kas_m24aa) and 2 more | **2**: spawns `rulan004`, `rulan_ter`, `rulan_corpse`; removes; turns hostile `rulan_ter`. **3**: spawns `rulan004`, `rulan_ter`, `rulan_corpse`; removes; changes sides. Picks lines in `k_pkas_rulan`, `k_pkas_rulan2`, `kas24_tach` |
| 1075 | `k_vek_threat` | Boolean | FALSE, TRUE | `man26_vek` (manm26ab) | `man26_vek` (manm26ab) | Picks lines in `man26_vek` |
| 1076 | `k_ithorakspawn` | Boolean | TRUE | script `k_pman26d_enter` (manm26ad) | script `k_pman26d_enter` (manm26ad) | **FALSE**: spawns `Ithorak`, `vek`, `vekdroid`; removes `man26_sithkol1`, `man26_sithkol2`; sets `K_SithDestroy` |
| 1077 | `k_sithdestroy` | Boolean | FALSE, TRUE | script `k_pman26d_enter` (manm26ad) | script `k_pman26d_enter` (manm26ad), script `k_pman26d_exit`† (manm26ad) | **TRUE**: spawns `man26_sithkol1`, `man26_sithkol2`; removes `vek`, `vekdroid` |
| 1078 | `K_Ithorak_Mine` | Boolean | TRUE | `man26_assault2` (manm26ad) | `man_ithordead` (manm26ad) | Picks lines in `man_ithordead` |
| 1079 | `K_TARIS_CRASH` | Boolean | – | – | – | **Unused** |
| 1085 | `K_BAST_DREAMTALK` | Boolean | TRUE | `k_hbas_dialog` | `k_hbas_dialog` | Picks lines in `k_hbas_dialog` |
| 1086 | `k_Exchange_Store` | Number | 5, 10 | `k_hziagrom_dlg`, `kor33_bartender` (korr_m33aa) | `kor33_bartender` (korr_m33aa), script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02` and 13 more | **0**: starts conversation; spawns `g_Ziagrom`, `g_davink`, `g_jagi` +4; sets `K_MESS_ZIAGROM`, `K_MESSENGER_AVAILABLE`, `K_MESS_BASTILA` +5. Picks lines in `kor33_bartender` |
| 1087 | `k_mIKA_HAWKTALK` | Boolean | TRUE | `kor33_bartender` (korr_m33aa) | `kor33_bartender` (korr_m33aa) | Picks lines in `kor33_bartender` |
| 1091 | `K_Mika_Krayt` | Boolean | TRUE | `kor33_bartender` (korr_m33aa) | `kor33_bartender` (korr_m33aa) | Picks lines in `kor33_bartender` |
| 1092 | `k_mika_kolto` | Boolean | TRUE | `kor33_bartender` (korr_m33aa) | `kor33_bartender` (korr_m33aa) | Picks lines in `kor33_bartender` |
| 1093 | `k_mika_czerka` | Boolean | TRUE | `kor33_bartender` (korr_m33aa) | `kor33_bartender` (korr_m33aa) | Picks lines in `kor33_bartender` |
| 1094 | `k_mika_wookiee` | Boolean | TRUE | `kor33_bartender` (korr_m33aa) | `kor33_bartender` (korr_m33aa) | Picks lines in `kor33_bartender` |
| 1101 | `K_Hulas_Revan` | Boolean | TRUE | `man26_hulas` (manm26ae) | `man26_hulas` (manm26ae) | Picks lines in `man26_hulas` |
| 1150 | `K_STA_SPAWNER` | Boolean | FALSE, TRUE | script `k_sta_spawnstart` (sta_m45aa, sta_m45ab +1), script `k_sta_spawnstop` (sta_m45ab, sta_m45ac) | script `k_psta_spawnhb2` (sta_m45ac), script `k_psta_spawnhb` (sta_m45ab), script `k_psta_spawnha`† (sta_m45aa) | **TRUE**: spawns `k_sta_darkjedien`, `k_sta_sithtrp001`, `k_sta_sithtrpenc` +12; sets `K_STA_HORDE` |
| 1151 | `K_STA_HORDE` | Number | 0, 5, counts up | script `k_psta_spawnhb2` (sta_m45ac), script `k_psta_spawnhb` (sta_m45ab), script `k_sta_spawnreseh` (sta_m45ab), script `k_sta_spawnreset` (sta_m45ab, sta_m45ac) and 2 more | script `k_psta_spawnhb2` (sta_m45ac), script `k_psta_spawnhb` (sta_m45ab), script `k_psta_spawnha`† (sta_m45aa) | **under 9**: spawns `k_sta_darkjedien`, `k_sta_sithtrp001`, `k_sta_sithtrpenc` +12 |
| 1152 | `K_MESS_ZIAGROM` | Boolean | TRUE | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 12 more | script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02`, script `k_pdan_rapid03` and 12 more | **FALSE**: starts conversation; spawns `g_Ziagrom`, `g_davink`, `g_jagi` +4; sets `K_MESSENGER_AVAILABLE`, `K_MESS_BASTILA`, `K_MESS_CANDEROUS` +4 |
| 1165 | `K_PUNK_BEACH_RESET` | Boolean | TRUE | script `k_punk_41aa_def` (unk_m41aa), script `k_punk_41aa_ex` (unk_m41aa) | script `k_punk_41aa_def` (unk_m41aa) | **FALSE**: starts conversation `unk41_ithor01`; spawns `unk41_ithor01`, `unk41_ithor02`; switches the controlled character |
| 1167 | `K_END_JEDI_LEFT` | Number | 8, counts down | `k_sta_darthmalak` (sta_m45ad), `k_sta_jedi` (sta_m45ad), `sta_firstjedi_co` (sta_m45ad), script `k_psta_areaenter` (sta_m45ad) and 1 more | `dan14_cutscene` (danm14ad), `dan14_juhani` (danm14ac), `dan14_sherruk` (danm14ac), `dan15_compb` (danm15) and 225 more | Picks lines in `tar03_hidbek031`, `unk42_breedx`. See the value guide |
| 1168 | `K_END_MALAK_JEDI_USED` | Number | counts up | `k_sta_darthmalak` (sta_m45ad), `k_sta_jedi` (sta_m45ad), `sta_firstjedi_co` (sta_m45ad) | `dan14_cutscene` (danm14ad), `dan14_juhani` (danm14ac), `dan14_sherruk` (danm14ac), `dan15_compb` (danm15) and 225 more | Picks lines in `tar03_hidbek031`, `unk42_breedx` |
| 1169 | `K_XOR_AMBUSH_FIX` | Boolean | TRUE | script `k_sup_gohawk` | script `k_sup_gohawk`, script `qa_xor`† | **FALSE**: moves the player to `kas_m22aa`; sets `K_XOR_AMBUSH` |

### Companions and shared story

64 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 0 | `G_PazzakDeck` | Boolean | TRUE | `dan13_solaa` (danm13), `kas22_xxpazaa_01` (kas_m22aa), `man26_gonto` (danm13, manm26aa), `man26_jolan` (manm26ac) and 5 more | `dan13_solaa` (danm13), `kor33_toll` (korr_m33aa), `man26_gonto` (danm13, manm26aa), `man26_jolan` (manm26ac) and 10 more | Picks lines in `yav47_suvam`, `man26_gonto`, `kor33_toll` and 7 more |
| 312 | `G_JoleeJoined` | Boolean | TRUE | `kas24_jolee_02` (kas_m24aa) | `ebo_carth` (ebo_m40ad), `lev40_carth` (lev_m40aa), script `k_con_joleejoin` (ebo_m40aa), script `k_pman_26d_area`† | **TRUE**: sets `MAN_MURDER_PLOT`. Picks lines in `lev40_carth`, `ebo_carth` |
| 357 | `G_FinalChoice` | Number | 1, 2, test value | `unk44_evilbast2` (unk_m44ac), `unk44_evilbast` (unk_m44ac), script `k_punk_end2` (unk_m41aa), script `k_punk_end` (unk_m41aa) and 6 more | `k_hbas_dialog`, `k_hjuh_dialog`, `k_sta_bastila` (sta_m45aa, sta_m45ac), `k_sta_carth` (sta_m45aa) and 45 more | **0**: starts conversation `unk41_carth`. **over 0**: changes the party; starts conversation `unk41_carth`, `unk41_endb`, `unk41_endr`; switches the controlled character. **1**: moves the player to `STUNT_44`, `STUNT_54a`; journal `k_starforge 70`, `unk_trapped 98`; starts conversation `unk44_exittrig`, `sta_walkaway`. **2**: moves the player to `STUNT_42`, `STUNT_56a`; removes `Carth`; changes the party. Picks lines in `k_sta_darthmalak`, `unk42_redelder`, `sta_firstjedi_co` and 14 more. See the value guide |
| 366 | `G_JUHANIC_NUM` | Number | counts up | `22aa_zaalb01_01` (kas_m22aa), `dan14_handon` (danm14ac), `dan14_settlerm` (danm14aa), `dan16_nurik` (danm16) | `22aa_zaalb01_01` (kas_m22aa), `dan14_handon` (danm14ac), `dan14_settlerm` (danm14aa), `dan16_nurik` (danm16) and 1 more | Picks lines in `k_hjuh_dialog` |
| 367 | `G_JUHANIP_STATE` | Number | 1–4, 6, 7, 9–11 | `k_hjuh_dialog` | `k_hjuh_dialog`, script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02` and 14 more | **3**: sets `T_LEVP`. **4**: sets `T_LEVP`. Picks lines in `k_hjuh_dialog` |
| 368 | `G_JUHANIH_STATE` | Number | 0–7 | `k_hjuh_dialog`, script `k_hjuh_h10x`†, script `k_qa`† | `k_hjuh_dialog`, script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02` and 17 more | **1**: sets `T_LEVH`. **2**: sets `T_LEVH`. **3**: sets `T_LEVH`, `G_JUHANIP_STATE`, `T_LEVP`. **4**: sets `T_LEVH`. **7**: starts conversation; spawns `g_davink`, `g_jordo`, `g_lena` +3; sets `K_MESS_JUHANI`, `K_MESS_CANDEROUS`, `K_MESS_MISSION`. 1 more cases. Picks lines in `k_hjuh_dialog` |
| 369 | `T_SIGNAL` | Number | – | – | – | **Unused** |
| 370 | `T_STARMAP_NUM` | Number | – | – | – | **Unused** |
| 371 | `T_JUHANIS` | Number | – | – | – | **Unused** |
| 372 | `T_JUHANIR` | Boolean | – | – | – | **Unused** |
| 373 | `T_JUHANIL` | Number | – | – | – | **Unused** |
| 374 | `T_CURLEV` | Number | – | – | – | **Unused** |
| 375 | `T_LEVH` | Number | counts down, counts up, worked out | `k_hjuh_dialog` | `k_hjuh_dialog`, script `k_hjuh_h01x`† | **other checks**: sets `G_JUHANIH_STATE`. Picks lines in `k_hjuh_dialog` |
| 376 | `T_LEVP` | Number | counts up, worked out | `k_hjuh_dialog` | `k_hjuh_dialog` | **other checks**: sets `G_JUHANIP_STATE`. Picks lines in `k_hjuh_dialog` |
| 392 | `T_JUHANIR_DONE` | Boolean | TRUE | `k_hjuh_dialog`, script `k_hjuh_p13`†, script `k_hjuh_p14`† | script `k_hjuh_p13`† |  |
| 393 | `T_JUHANIROM` | Boolean | FALSE, TRUE | `k_hjuh_dialog` | `k_hjuh_dialog` | Picks lines in `k_hjuh_dialog` |
| 394 | `T_BASTGONE` | Boolean | – | – | – | **Unused** |
| 396 | `T_JUHANIK` | Boolean | – | – | `k_hjuh_dialog` | Picks lines in `k_hjuh_dialog`. Never set: always 0 |
| 397 | `T_JUHANIKD` | Boolean | – | – | `k_hjuh_dialog`, script `k_hjuh_p08`† | **TRUE**: sets `T_JUHANIKF`. Picks lines in `k_hjuh_dialog`. Never set: always 0 |
| 398 | `T_JUHANIKF` | Boolean | TRUE | `k_hjuh_dialog` | `k_hjuh_dialog`, script `k_hjuh_p08`† | Picks lines in `k_hjuh_dialog` |
| 399 | `T_JUHANIC` | Boolean | TRUE | `k_hjuh_dialog` | `k_hjuh_dialog` | Picks lines in `k_hjuh_dialog` |
| 446 | `Mis_GriffAngry` | Boolean | TRUE | `k_hmis_dialog` | `k_hmis_dialog`, `tat17_griff` (tat_m17ag) | Picks lines in `k_hmis_dialog`, `tat17_griff` |
| 447 | `Mis_MissionTalk` | Number | 1–15, 99 | `k_hlena_dialog`, `k_hmis_dialog`, `tat17_10czerk_01` (tat_m17ag), `tat17_10greet_01` (tat_m17ag) and 6 more | `k_hmis_dialog`, `tat17_10czerk_01` (tat_m17ag), `tat17_10greet_01` (tat_m17ag), `tat17_griff` (tat_m17ag) and 25 more | **5**: starts conversation; spawns `g_davink`, `g_jordo`, `g_lena` +2; sets `K_MESS_MISSION`. **9**: spawns `tat20_09warr_01`, `tat20_griff`; gives XP. **14**: sets `Tat_Greet_Griff`. Picks lines in `k_hmis_dialog`, `tat17_10czerk_01`, `tat17_griff` and 1 more. See the value guide |
| 513 | `G_KashyyykSlaver` | Boolean | TRUE | `kas22_janos_01` (kas_m22aa), script `k_pkas22ab_enter` (kas_m22ab) | `k_hzaa_dialog`, `tat17_10czerk_01` (tat_m17ag), `tat17_10greet_01` (tat_m17ag), script `k_pkas22ab_enter` (kas_m22ab) | Picks lines in `k_hzaa_dialog`, `tat17_10czerk_01`, `tat17_10greet_01` |
| 521 | `G_CAND_STATE` | Number | 1–9, counts down | `k_hcan_dialog`, `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac), script `k_qa`† | `k_hcan_dialog`, `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac), script `k_kor_swoop_01` (korr_m33aa) and 18 more | **6**: sets `G_CAND_THING`. **8**: starts conversation; spawns `g_jagi`, `g_davink`, `g_jordo` +3; sets `K_MESS_CANDEROUS`, `K_MESS_MISSION`. Picks lines in `k_hcan_dialog`. See the value guide |
| 524 | `T_LEVC` | Number | counts up, worked out | `k_hcan_dialog` | `k_hcan_dialog` | **other checks**: sets `G_CAND_THING`. Picks lines in `k_hcan_dialog` |
| 525 | `G_CAND_PLOT` | Number | 0–3 | `k_hcan_dialog`, `k_hjagi_dialog`, script `k_hcan_state27`†, script `k_qa`† | `k_hcan_dialog`, `k_hjagi_dialog`, script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01` and 16 more | **0**: starts conversation; spawns `g_jagi`, `g_davink`, `g_jordo` +3; sets `K_MESS_CANDEROUS`, `K_MESS_MISSION`. Picks lines in `k_hcan_dialog`, `k_hjagi_dialog`. See the value guide |
| 533 | `G_JUHANI_PLOT` | Number | 1–4 | `k_hjuh_dialog`, `k_hxor_dialog_k` (kas_m22aa), `k_hxor_dialog`, `kas_xor_dialog` (kas_m22aa, korr_m33aa +2) | `k_hjuh_dialog`, script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02` and 15 more | **0**: starts conversation; spawns `g_davink`, `g_jordo`, `g_lena` +3; sets `K_MESS_JUHANI`, `K_MESS_CANDEROUS`, `K_MESS_MISSION`. **4**: sets `G_JUHANIP_STATE`. Picks lines in `k_hjuh_dialog`. See the value guide |
| 546 | `T_CANDR` | Boolean | TRUE | script `k_hcan_state32`† | script `k_hcan_state32`† | Only in scripts nothing runs |
| 569 | `Mission_Taris` | Boolean | TRUE | `k_hmis_dialog`, script `k_hmis_tardestx` (lev_m40aa) | `k_hmis_dialog`, script `k_hmis_tardest` (lev_m40aa) | Picks lines in `k_hmis_dialog` |
| 572 | `ZaalbarTalk` | Number | 1 | `k_hzaa_dialog` | `k_hzaa_dialog` | Picks lines in `k_hzaa_dialog` |
| 573 | `ZaalbarTalkMad` | Boolean | TRUE | `k_hzaa_dialog` | `k_hzaa_dialog` | Picks lines in `k_hzaa_dialog` |
| 701 | `CARTH_ROM_END` | Number | 1, 2 | `k_sta_carth` (sta_m45aa), script `k_psta_carthrom1`† (sta_m45aa) | `k_sta_bastila` (sta_m45aa), `k_sta_carth` (sta_m45aa), script `k_psta_carthrom6`† (sta_m45aa) | Picks lines in `k_sta_carth`, `k_sta_bastila` |
| 841 | `G_Paz_JustPlayed` | Boolean | FALSE, TRUE | `dan13_solaa` (danm13), `kor33_toll` (korr_m33aa), `man26_gonto` (danm13, manm26aa), `man26_jolan` (manm26ac) and 9 more | `dan13_solaa` (danm13), `kor33_toll` (korr_m33aa), `man26_gonto` (danm13, manm26aa), `man26_jolan` (manm26ac) and 8 more | **TRUE**: journal `k_pazaak 99`; sets `MAN_GONTON`, `YAV_SUVAM_NUM`. Picks lines in `man26_gonto`, `kor33_toll`, `yav47_suvam` and 6 more |
| 868 | `G_NPC_Talk` | Boolean | FALSE, TRUE | `k_hbas_dialog`, `k_hcan_dialog`, `k_hcar_dialog`, `k_hjol_dialog` and 3 more | `k_hbas_dialog`, `k_hcan_dialog`, `k_hcar_dialog`, `k_hjol_dialog` and 2 more | Picks lines in `k_hbas_dialog`, `k_hcan_dialog`, `k_hcar_dialog` and 3 more |
| 875 | `G_Sta_Bastila_Leave` | Boolean | TRUE | script `k_psta_initbas2x` (sta_m45ac), script `k_psta_initbast2` (sta_m45ac) | `k_hbas_dialog` | Picks lines in `k_hbas_dialog` |
| 926 | `G_Party_Init_Trig` | Number | – | – | – | **Unused** |
| 976 | `G_Banter1` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 977 | `G_Banter2` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 978 | `G_Banter3` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 979 | `G_Banter4` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 980 | `G_Banter5` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 981 | `G_Banter6` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 982 | `G_Banter7` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 983 | `G_Banter8` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 984 | `G_Banter9` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 985 | `G_Banter10` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 986 | `G_Banter11` | Boolean | TRUE | `banter` | `banter`, script `k_bant_trig` | Picks lines in `banter` |
| 988 | `G_CAND_THING` | Boolean | TRUE | `k_hcan_dialog`, script `k_qa`† | `k_hcan_dialog`, script `k_kor_swoop_01` (korr_m33aa), script `k_pdan_rapid01`, script `k_pdan_rapid02` and 13 more | Picks lines in `k_hcan_dialog` |
| 1088 | `G_Mika_Revan` | Boolean | TRUE | script `k_pkor_mikrevanx`† (korr_m33aa) | script `k_pkor_mikrevan`† (korr_m33aa) | Only in scripts nothing runs |
| 1102 | `G_Lightside_Plot` | Boolean | TRUE | `dan13_deesra` (danm13) | `dan13_deesra` (danm13) | **FALSE**: sets `DAN_Deesra`. Picks lines in `dan13_deesra` |
| 1104 | `G_Terentanek_Dead` | Boolean | TRUE | script `k_pkas_beastuser` (kas_m25aa), script `k_pkor_ud_tarant` (korr_m34aa), script `k_pkor_ud_terent` (korr_m39aa) | `dan13_deesra` (danm13) | Picks lines in `dan13_deesra` |
| 1106 | `G_Juhani_RevTalk` | Boolean | TRUE | `k_hjuh_dialog` | `k_hjuh_dialog` | Picks lines in `k_hjuh_dialog` |
| 1107 | `G_Carth_RevTalk` | Boolean | TRUE | `k_hcar_dialog` | `k_hcar_dialog` | Picks lines in `k_hcar_dialog` |
| 1123 | `NPC_INIT_PLANET_0` | Number | 0 | script `k_sup_galaxymap` | script `k_trg_partyinit` | Also reached by [a built name](#names-put-together-at-run-time) |
| 1124 | `NPC_INIT_PLANET_1` | Number | 0 | script `k_sup_galaxymap` | script `k_trg_partyinit` | Also reached by [a built name](#names-put-together-at-run-time) |
| 1125 | `NPC_INIT_PLANET_2` | Number | 0 | script `k_sup_galaxymap` | script `k_trg_partyinit` | Also reached by [a built name](#names-put-together-at-run-time) |
| 1126 | `NPC_INIT_PLANET_3` | Number | 0 | script `k_sup_galaxymap` | – | Also reached by [a built name](#names-put-together-at-run-time). Never read |
| 1127 | `NPC_INIT_PLANET_4` | Number | 0 | script `k_sup_galaxymap` | script `k_trg_partyinit` | Also reached by [a built name](#names-put-together-at-run-time) |
| 1128 | `NPC_INIT_PLANET_5` | Number | 0 | script `k_sup_galaxymap` | script `k_trg_partyinit` | Also reached by [a built name](#names-put-together-at-run-time) |
| 1129 | `NPC_INIT_PLANET_6` | Number | 0 | script `k_sup_galaxymap` | script `k_trg_partyinit` | Also reached by [a built name](#names-put-together-at-run-time) |
| 1130 | `NPC_INIT_PLANET_7` | Number | 0 | script `k_sup_galaxymap` | – | Also reached by [a built name](#names-put-together-at-run-time). Never read |
| 1131 | `NPC_INIT_PLANET_8` | Number | – | – | – | Also reached by [a built name](#names-put-together-at-run-time) |
| 1166 | `G_HK47_RevanTalk` | Boolean | TRUE | `k_hhkd_dialog` | `k_hhkd_dialog` | Picks lines in `k_hhkd_dialog` |

### Endar Spire

15 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 459 | `End_TraskTalk` | Number | 1, counts up | `end_trask01` (end_m01aa), script `k_pend_trig05` (end_m01ab) | `end_trask01` (end_m01aa) | Picks lines in `end_trask01` |
| 560 | `END_TRASK_DLG` | Number | -1, 1–4, 6–17, 20, 22, 28, 29, 31, counts up | `end_pop02` (end_m01aa), `end_room3` (end_m01aa), `end_trask01` (end_m01aa), script `k_pend_activate` (end_m01aa) and 37 more | `end_pop02` (end_m01aa), `end_trask01` (end_m01aa), script `k_pend_activate` (end_m01aa), script `k_pend_chest01` (end_m01aa, end_m01ab) and 30 more | **2**: switches the controlled character. **3**: starts conversation. **5**: starts conversation. **11**: switches the controlled character; repositions characters. **16**: switches the controlled character; spawns `end_bridgesith1`, `end_bridgesith2`; opens or locks doors. 3 more cases. Picks lines in `end_trask01`, `end_pop02`. See the value guide |
| 567 | `END_CARTH_DLG` | Number | 1–6, counts up | `end_carth001` (end_m01ab), `end_trask01` (end_m01aa), script `k_pend_carth_t01` (end_m01ab), script `k_pend_carth_t02` (end_m01ab) and 6 more | `end_carth001` (end_m01ab), `end_trask01` (end_m01aa), script `k_pend_trig03` (end_m01aa, end_m01ab), script `k_pend_carth00`† (end_m01ab) and 6 more | Picks lines in `end_carth001` |
| 698 | `END_SITH_DEAD` | Number | counts up | script `k_pend_sith_d` (end_m01aa, end_m01ab) | script `k_pend_door08`, script `k_pend_sith_d` (end_m01aa, end_m01ab) | **4**: switches the controlled character; gives XP; sets `END_BRIDGE_COMBAT`, `END_TRASK_DLG`. **at least 5**: opens or locks doors. **at least 7**: opens or locks doors. **under 7**: starts conversation |
| 803 | `END_BRIDGE_COMBAT` | Boolean | FALSE, TRUE | script `k_pend_sith_d` (end_m01aa), script `k_pend_door07`† | script `k_ai_master` | **TRUE**: sets `END_HURT_WARN`; starts or stops a fight |
| 809 | `END_ROUND_WARN` | Boolean | – | – | – | **Unused** |
| 810 | `END_HURT_WARN` | Boolean | TRUE | script `k_ai_master` | script `k_ai_master` | **FALSE**: starts or stops a fight |
| 829 | `End_Droid` | Boolean | – | – | – | **Unused** |
| 937 | `END_ROOM3_DEAD` | Number | counts up | script `k_pend_room3_01` (end_m01aa), script `k_pend_ud_cut1a` (end_m01aa) | script `k_pend_room3_01` (end_m01aa), script `k_pend_ud_cut1a` (end_m01aa) | **at least 1**: switches the controlled character; sets `END_TRASK_DLG`; opens or locks doors |
| 938 | `END_ROOM5_DEAD` | Number | counts up | script `k_pend_room5_01` (end_m01aa), script `k_pend_sith2_d` (end_m01aa) | script `k_pend_room5_01` (end_m01aa), script `k_pend_sith2_d` (end_m01aa) |  |
| 939 | `END_ROOM7_DEAD` | Number | counts up | script `k_pend_room7_01` (end_m01aa) | script `k_pend_door15` (end_m01aa), script `k_pend_room7_01` (end_m01aa) | **at least 2**: starts conversation `end_levelup`; opens or locks doors; sets `END_TRASK_DLG` |
| 1074 | `END_ROOM8_DEAD` | Number | counts up | script `k_pend_reinfrc08` (end_m01aa), script `k_pend_reinfrc09` (end_m01aa) | script `k_pend_door20` (end_m01aa), script `k_pend_reinfrc08` (end_m01aa), script `k_pend_reinfrc09` (end_m01aa) | **at least 2**: spawns `end_bridgesith1`, `end_bridgesith2`; switches the controlled character; opens or locks doors |
| 1139 | `END_BRIDGE_SEALED` | Boolean | TRUE | script `k_pend_room7_01` (end_m01aa) | script `k_pend_door20` (end_m01aa) | **FALSE**: spawns `end_bridgesith1`, `end_bridgesith2`; switches the controlled character; opens or locks doors. **TRUE**: starts conversation `end_bridgeseal` |
| 1140 | `END_PC_ON_BRIDGE` | Boolean | FALSE, TRUE | script `k_pend_bridge06` (end_m01aa), script `k_pend_bridge07` (end_m01aa) | script `k_pend_room7_01` (end_m01aa) | **TRUE**: sets `END_BRIDGE_SEALED`; opens or locks doors |
| 1141 | `END_TRASK_ON_BRIDGE` | Boolean | FALSE, TRUE | script `k_pend_bridge06` (end_m01aa), script `k_pend_bridge07` (end_m01aa) | script `k_pend_room7_01` (end_m01aa) | **TRUE**: sets `END_BRIDGE_SEALED`; opens or locks doors |

### Taris

157 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 126 | `TAR_OUTCAST_ELEV` | Boolean | TRUE | `tar04_outman041` (tar_m04aa), script `k_tar_elevout02`† (tar_m04aa) | `tar04_outman041` (tar_m04aa), script `k_tar_elevout01`† (tar_m04aa) | Picks lines in `tar04_outman041` |
| 127 | `TAR_GENDAR_TALK` | Boolean | TRUE | `tar04_gendar041` (tar_m04aa) | script `k_ptar_gendar01`† (tar_m04aa) |  |
| 128 | `TAR_OUT_DISEASE` | Number | 1, 2, 99 | `tar04_infect041` (tar_m04aa), `tar04_infectf041` (tar_m04aa), script `k_ptar_outdisx01`† (tar_m04aa) | `tar04_gendar041` (tar_m04aa), `tar04_infect041` (tar_m04aa), `tar04_infectf041` (tar_m04aa), `tar04_outchild2` (tar_m04aa) and 5 more | Picks lines in `tar04_gendar041`, `tar04_infect041`, `tar04_infectf041` and 6 more |
| 129 | `TAR_HEAL_TALK` | Boolean | TRUE | script `k_ptar_healer02`† (tar_m04aa) | script `k_ptar_healer01`† (tar_m04aa) | Only in scripts nothing runs |
| 130 | `TAR_RANDOM_TALK` | Number | 0, 1, counts up | `tar02_alien4` (tar_m02aa), `tar02_alien` (tar_m02aa), `tar02_ambman1` (tar_m02ab, tar_m02ac), `tar02_ambman2` (tar_m02ab, tar_m02ac) and 65 more | `tar02_alien4` (tar_m02aa), `tar02_alien` (tar_m02aa), `tar02_ambman1` (tar_m02ab, tar_m02ac), `tar02_ambman2` (tar_m02ab, tar_m02ac) and 70 more | Picks lines in `tar03_citizen`, `tar03_citizen3`, `tar03_citizen2` and 63 more |
| 131 | `TAR_HENDAR` | Number | 1–3, 98, 99 | `tar04_hendar` (tar_m04aa), `tar04_outman045` (tar_m04aa), `tar04_outwom043` (tar_m04aa), script `k_ptar_hdfate_ud` (tar_m04aa) and 3 more | `tar04_hendar` (tar_m04aa), `tar04_outman045` (tar_m04aa), `tar04_outwom043` (tar_m04aa), script `k_ptar_hdfate_ud` (tar_m04aa) | Picks lines in `tar04_outwom043`, `tar04_outman045`, `tar04_hendar` |
| 132 | `Tar_GadonDead` | Boolean | TRUE | script `k_ptar_gadatt` (tar_m10aa, tar_m10ab +2), script `k_ptar_gadon_ud` (tar_m11ab), script `k_ptar_gadatt2`† (tar_m11aa) | `tar03_anglu` (tar_m03af), `tar03_announcer` (tar_m03af), `tar03_bounhun31` (tar_m03ae), `tar03_bounhun33` (tar_m03ae) and 14 more | **TRUE**: starts conversation; spawns `tar10_kandona001`; turns hostile. Picks lines in `tar03_citizen`, `tar03_mechanic`, `tar10_kandon01` and 10 more |
| 133 | `Tar_SwoopEng` | Boolean | TRUE | script `k_ptar_accelused` (tar_m10ac) | `tar03_bounhun31` (tar_m03ae), `tar11_gadon112` (tar_m11aa), `tar11_zaerdra111` (tar_m11aa), script `k_ptar_swoopeng` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar11_gadon112`, `tar11_zaerdra111`, `tar03_bounhun31` |
| 134 | `Tar_BastVulk` | Boolean | TRUE | `tar04_blackvulk` (tar_m04aa), `tar11_gadon112` (tar_m11aa), script `k_ptar_bastvulkx` (tar_m10aa, tar_m10ab +1), script `k_ptar_ssbastvul`† (tar_m03aa) | `tar02_zelka021` (tar_m02ac), `tar03_mission031` (tar_m03ae), `tar03_zax031` (tar_m03ae), `tar11_gadon112` (tar_m11aa) and 2 more | Picks lines in `tar11_gadon112`, `tar03_mission031`, `tar03_zax031` and 1 more |
| 135 | `Tar_out_village` | Boolean | FALSE, TRUE | script `k_tar_insidegate`† (tar_m04aa), script `k_tar_outgate`† (tar_m04aa) | `tar04_outman045` (tar_m04aa) | Picks lines in `tar04_outman045` |
| 136 | `Tar_out_gate` | Boolean | FALSE, TRUE | `tar04_outman045` (tar_m04aa), script `k_ptar_hendar02x`† (tar_m04aa), script `k_ptar_hendar98x`† (tar_m04aa) | `tar04_outman045` (tar_m04aa) | Picks lines in `tar04_outman045` |
| 137 | `Tar_Canderous` | Number | 1, 2 | `tar04_cand043` (tar_m04aa), script `k_ptar_canend_en` (tar_m04aa) | `tar04_cand043` (tar_m04aa) | **0**: spawns `tar04_rakghoulco`. Picks lines in `tar04_cand043` |
| 138 | `Tar_Carth` | Number | 1, 2 | `tar02_carth022` (tar_m02aa, tar_m02af), script `k_ptar_carth01x` (tar_m02ab, tar_m02ac +8), script `k_ptar_carth02x` (tar_m02ab, tar_m02ac +8) | `tar02_carth022` (tar_m02aa, tar_m02af), script `k_ptar_carstr_en` (tar_m02ac, tar_m02ae), script `k_ptar_carth00` (tar_m02ab, tar_m02ac +8), script `k_ptar_carth01` (tar_m02ab, tar_m02ac +9) | **0**: starts conversation. Picks lines in `tar02_carth022` |
| 139 | `Tar_Mission` | Number | 10, 30 | `tar03_mission031` (tar_m03ae), `tar04_mission` (tar_m04aa), script `k_ptar_mission1x` (tar_m03aa, tar_m03ab +4) | `tar04_mission` (tar_m04aa), script `k_ptar_mission10`† (tar_m03aa, tar_m03ab +4) | Picks lines in `tar04_mission` |
| 140 | `Tar_Kebla` | Boolean | TRUE | script `k_ptar_keblax`† (tar_m02ac, tar_m02ae +6) | script `k_ptar_kebla`† (tar_m02ac, tar_m02ae +6) | Only in scripts nothing runs |
| 141 | `Tar_KeblaDl1` | Boolean | TRUE | `tar02_kebla021` (tar_m02ac), script `k_ptar_kebladl1x` (tar_m02ae, tar_m03aa +5) | `tar02_kebla021` (tar_m02ac), script `k_ptar_kebladl1` (tar_m02ae, tar_m03aa +5) | Picks lines in `tar02_kebla021` |
| 142 | `Tar_KeblaDl2` | Boolean | TRUE | `tar02_kebla021` (tar_m02ac), script `k_ptar_kebladl2x` (tar_m02ae, tar_m03aa +5) | `tar02_kebla021` (tar_m02ac), script `k_ptar_kebladl2` (tar_m02ae, tar_m03aa +5) | Picks lines in `tar02_kebla021` |
| 143 | `Tar_KeblaSw` | Boolean | TRUE | `tar02_kebla021` (tar_m02ac), script `k_ptar_keblaswx` (tar_m02ae) | `tar02_kebla021` (tar_m02ac), script `k_ptar_keblasw` (tar_m02ae) | Picks lines in `tar02_kebla021` |
| 144 | `Tar_KeblaMB` | Boolean | TRUE | `tar02_kebla021` (tar_m02ac), script `k_ptar_keblambx` (tar_m02ae) | `tar02_kebla021` (tar_m02ac), script `k_ptar_keblamb` (tar_m02ae) | Picks lines in `tar02_kebla021` |
| 145 | `Tar_KeblaInv` | Boolean | TRUE | `tar02_kebla021` (tar_m02ac), script `k_ptar_keblainvx` (tar_m02ae, tar_m03aa +5) | `tar02_kebla021` (tar_m02ac), script `k_ptar_keblainv` (tar_m02ae, tar_m03aa +5) | Picks lines in `tar02_kebla021` |
| 146 | `Tar_Duel` | Number | 5–7, counts up | `tar02_bendak021` (tar_m02ae), `tar02_duelfaker` (tar_m02ae), script `k_ptar_bendak_ud` (tar_m02ae), script `k_ptar_duekil_en` (tar_m02ae) and 10 more | `tar02_bendak021` (tar_m02ae), `tar02_citizen` (tar_m02ab, tar_m02ad), `tar02_deadeye021` (tar_m02ae), `tar02_duelann021` (tar_m02ae) and 57 more | **1**: gives credits. **2**: gives credits. **3**: gives credits. **6**: journal `tar_bendakbounty 66`; spawns `tar02_bendak021`; removes `Bendakstar021`. **at least 7**: starts conversation; gives XP. 3 more cases. Picks lines in `tar03_zax031`, `tar02_duelorg021`, `tar02_duelann021` and 24 more |
| 147 | `Tar_DuelPrep` | Boolean | TRUE | `tar02_duelorg021` (tar_m02ae), script `k_ptar_duelorg0x` (tar_m03aa, tar_m03ab +4) | `tar02_duelorg021` (tar_m02ae), script `k_ptar_duelorgaa` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_duelorg021` |
| 148 | `Tar_DuelOver` | Boolean | FALSE, TRUE | `tar02_duelann021` (tar_m02ae), `tar02_duelfaker` (tar_m02ae), `tar02_duelorg021` (tar_m02ae), script `k_ptar_bendak_ud` (tar_m02ae) and 4 more | `tar02_duelann021` (tar_m02ae), `tar02_duelorg021` (tar_m02ae), script `k_ptar_duelover` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_duelann021`, `tar02_duelorg021` |
| 149 | `Tar_SwoopRace` | Boolean | TRUE | `tar03_mechanic` (tar_m03af), script `k_ptar_ssswpwin`† (tar_m02ab, tar_m02ac), script `k_ptar_winrace`† (tar_m03aa) | `tar02_citizen` (tar_m02ab, tar_m02ad), `tar02_kebla021` (tar_m02ac), `tar02_male021` (tar_m02ab, tar_m02ae), `tar02_male022` (tar_m02ab, tar_m02ae) and 34 more | **FALSE**: starts conversation. **TRUE**: starts conversation; spawns `tar03_cander031`, `tar03_bastila`, `tar03_brejik031` +2; switches the controlled character. Picks lines in `tar03_citizen`, `tar03_citizen3`, `tar03_citizen2` and 20 more |
| 150 | `Tar_MilBase` | Boolean | TRUE | script `k_ptar_ssmilbase`† (tar_m02ab, tar_m02ac) | `tar02_janice021` (tar_m02ab), `tar02_kebla021` (tar_m02ac), `tar02_male021` (tar_m02ab, tar_m02ae), `tar02_male022` (tar_m02ab, tar_m02ae) and 7 more | Picks lines in `tar02_male021`, `tar02_male022`, `tar02_merchant` and 5 more |
| 151 | `Tar_ZelkaRm` | Number | 0–2, 99 | `tar02_zelka021` (tar_m02ac), script `k_ptar_alertzelk` (tar_m02ac), script `k_ptar_zelkarm1x` (tar_m03aa, tar_m03ab +4), script `k_ptar_zelkarm2x` (tar_m03aa, tar_m03ab +4) and 1 more | `tar02_zelka021` (tar_m02ac), script `k_ptar_alertzelk` (tar_m02ac), script `k_ptar_zelkarm1` (tar_m03aa, tar_m03ab +4), script `k_ptar_zelkarm99` (tar_m03aa, tar_m03ab +4) and 1 more | **under 2**: starts conversation; switches the controlled character; starts or stops a fight. Picks lines in `tar02_zelka021` |
| 152 | `Tar_ZelkaThr` | Boolean | FALSE, TRUE | `tar02_zelka021` (tar_m02ac), script `k_ptar_zelkathrf` (tar_m03aa, tar_m03ab +4), script `k_ptar_zelkathrt` (tar_m03aa, tar_m03ab +4) | `tar02_zelka021` (tar_m02ac), script `k_ptar_zelkathrx` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_zelka021` |
| 153 | `Tar_ZelkaStor` | Number | 3, 5 | `tar02_zelka021` (tar_m02ac), script `k_ptar_rakserumy` (tar_m03aa, tar_m03ab +4), script `k_ptar_zelkastr5` (tar_m03aa, tar_m03ab +4), script `k_ptar_zelkastr3`† (tar_m02ac, tar_m03aa +5) | `tar02_zelka021` (tar_m02ac) | **0**: opens a shop. **1**: opens a shop. **2**: opens a shop. **3**: opens a shop. **4**: opens a shop. 2 more cases |
| 154 | `Tar_RakSerum` | Number | 0–2 | `tar02_zelka021` (tar_m02ac), `tar03_zax031` (tar_m03ae), script `k_ptar_rakserumy` (tar_m03aa, tar_m03ab +4), script `k_ptar_zaxsertak` (tar_m03aa, tar_m03ab +4) and 3 more | `tar02_gurney021` (tar_m02ac), `tar02_zelka021` (tar_m02ac), `tar03_zax031` (tar_m03ae), script `k_ptar_gurscold` (tar_m02ac) and 6 more | Picks lines in `tar02_zelka021`, `tar03_zax031`, `tar02_gurney021` |
| 155 | `Tar_ZelkaTk` | Number | 1–3 | `tar02_gurney021` (tar_m02ac), `tar02_zelka021` (tar_m02ac), script `k_ptar_zelkatk1x` (tar_m03aa, tar_m03ab +4), script `k_ptar_zelkatk2x` (tar_m03aa, tar_m03ab +4) and 2 more | `tar02_gurney021` (tar_m02ac), `tar02_zelka021` (tar_m02ac), `tar03_zax031` (tar_m03ae), script `k_ptar_gurspk_en` (tar_m02ac) and 5 more | Picks lines in `tar03_zax031`, `tar02_gurney021`, `tar02_zelka021` |
| 156 | `Tar_BenBount` | Number | 1, 99 | `tar03_zax031` (tar_m03ae), script `k_ptar_benboun99` (tar_m03aa, tar_m03ab +4), script `k_ptar_zaxbx` (tar_m03aa), script `k_ptar_ssbountie`† (tar_m02aa, tar_m02ab +11) | `tar02_bendak021` (tar_m02ae), `tar03_zax031` (tar_m03ae), script `k_ptar_benboun1` (tar_m02ab, tar_m03aa +5), script `k_ptar_benbounv` (tar_m03aa, tar_m03ab +4) and 1 more | Picks lines in `tar03_zax031`, `tar02_bendak021` |
| 157 | `Tar_BenChall` | Number | 10, 20, 30 | `tar02_bendak021` (tar_m02ae), script `k_ptar_benchalx1` (tar_m02ab, tar_m03aa +5), script `k_ptar_duel06x` (tar_m02ab, tar_m02ac +7), script `k_ptar_bendkdead`† (tar_m02ab, tar_m02ae +8) and 1 more | `tar02_bendak021` (tar_m02ae), script `k_ptar_benchal10` (tar_m02ab, tar_m03aa +5) | Picks lines in `tar02_bendak021`. See the value guide |
| 158 | `Tar_BenBrag` | Boolean | TRUE | `tar02_bendak021` (tar_m02ae), script `k_ptar_benbragx` (tar_m02ab, tar_m03aa +5) | `tar02_bendak021` (tar_m02ae), script `k_ptar_benbrag` (tar_m02ab, tar_m03aa +5) | Picks lines in `tar02_bendak021` |
| 159 | `Tar_Christya` | Number | 1, 2 | `tar02_christy021` (tar_m02ae), script `k_ptar_christy1x` (tar_m03aa, tar_m03ab +4), script `k_ptar_christy1y` (tar_m03aa, tar_m03ab +4), script `k_ptar_christy2x` (tar_m03aa, tar_m03ab +4) | `tar02_christy021` (tar_m02ae), script `k_ptar_christy1` (tar_m02ad, tar_m03aa +5) | Picks lines in `tar02_christy021` |
| 160 | `Tar_PazUp` | Number | 1, 99 | `tar02_niklos021` (tar_m02ae), script `k_ptar_paznikdec` (tar_m03aa, tar_m03ab +5), script `k_ptar_paznikinc` (tar_m03aa, tar_m03ab +5) | `tar02_christy021` (tar_m02ae), `tar02_niklos021` (tar_m02ae), script `k_ptar_pazup1` (tar_m03aa, tar_m03ab +5), script `k_ptar_pazup99` (tar_m03aa, tar_m03ab +5) | Picks lines in `tar02_christy021`, `tar02_niklos021` |
| 161 | `Tar_PazLow` | Number | – | – | script `k_ptar_gelrood02` (tar_m03aa, tar_m03ab +4), script `k_ptar_gelrood03` (tar_m03aa, tar_m03ab +4) | Never set: always 0 |
| 162 | `Tar_PazNik` | Number | counts down, counts up | `tar02_niklos021` (tar_m02ae), script `k_ptar_nikpazend` (korr_m33aa, tar_m02ae), script `k_ptar_paznikinc` (tar_m03aa, tar_m03ab +5) | `tar02_niklos021` (tar_m02ae), script `k_ptar_nikpazend` (korr_m33aa, tar_m02ae), script `k_ptar_paznik3` (tar_m03aa, tar_m03ab +5), script `k_ptar_paznikinc` (tar_m03aa, tar_m03ab +5) | Picks lines in `tar02_niklos021` |
| 163 | `Tar_PazGel` | Number | – | – | – | **Unused** |
| 164 | `Tar_GaroukDl` | Number | 1, 2 | `tar02_garouk021` (tar_m02ae), script `k_ptar_garoukd1x` (tar_m03aa, tar_m03ab +4), script `k_ptar_garoukd2x` (tar_m03aa, tar_m03ab +4) | `tar02_garouk021` (tar_m02ae), script `k_ptar_garoukd1` (tar_m03aa, tar_m03ab +4), script `k_ptar_garoukd2` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_garouk021` |
| 165 | `Tar_Jergan` | Number | 1, 2 | `tar02_jergan021` (tar_m02ae), script `k_ptar_jerg1x` (tar_m03aa, tar_m03ab +4), script `k_ptar_jerg2x` (tar_m03aa, tar_m03ab +4) | `tar02_jergan021` (tar_m02ae), script `k_ptar_jerg1` (tar_m03aa, tar_m03ab +4), script `k_ptar_jerg2`† (tar_m02ae, tar_m03aa +5) | Picks lines in `tar02_jergan021` |
| 166 | `Tar_GerlonTk` | Boolean | TRUE | `tar02_gerlon021` (tar_m02ae), script `k_ptar_gerlontkx` (tar_m02ac, tar_m03aa +5) | `tar02_gerlon021` (tar_m02ae), script `k_ptar_gerlontk1` (tar_m02ac, tar_m03aa +5) | Picks lines in `tar02_gerlon021` |
| 167 | `Tar_IceTk` | Boolean | TRUE | `tar02_ice021` (tar_m02ae), script `k_ptar_icetkx` (tar_m03aa, tar_m03ab +4) | `tar02_ice021` (tar_m02ae), script `k_ptar_icetk1` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_ice021` |
| 168 | `Tar_MarlTk` | Boolean | TRUE | `tar02_marl021` (tar_m02ae), script `k_ptar_marltkx` (tar_m03aa, tar_m03ab +4) | `tar02_marl021` (tar_m02ae), script `k_ptar_marltk1` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_marl021` |
| 169 | `Tar_DuelAnTk` | Number | 1, 2 | `tar02_duelann022` (tar_m02ae), script `k_ptar_duelantkx`† (tar_m02ae, tar_m03aa +5), script `k_ptar_duelantky`† (tar_m02ae, tar_m03aa +5) | `tar02_duelann022` (tar_m02ae), script `k_ptar_duelantk0` (tar_m03aa, tar_m03ab +4), script `k_ptar_duelantk1` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_duelann022` |
| 170 | `Tar_DuelOrg` | Boolean | TRUE | `tar02_duelorg021` (tar_m02ae), script `k_ptar_duelorg0y` (tar_m03aa, tar_m03ab +4) | `tar02_duelorg021` (tar_m02ae), script `k_ptar_duelorg00` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_duelorg021` |
| 171 | `Tar_BenReward` | Boolean | TRUE | `tar02_duelorg021` (tar_m02ae), script `k_ptar_duelrew` (tar_m03aa, tar_m03ab +4) | `tar02_duelorg021` (tar_m02ae), script `k_ptar_duelorg01` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_duelorg021` |
| 172 | `Tar_DuelLost` | Boolean | FALSE, TRUE | `tar02_duelfaker` (tar_m02ae), `tar02_duelorg021` (tar_m02ae), script `k_ptar_bendak_ud` (tar_m02ae), script `k_ptar_dueler_ud` (tar_m02ae) and 2 more | `tar02_deadeye021` (tar_m02ae), `tar02_duelann021` (tar_m02ae), `tar02_duelorg021` (tar_m02ae), script `k_ptar_duellost` (tar_m03aa, tar_m03ab +4) and 2 more | **TRUE**: gives items `g_i_medeqpmnt01`. Picks lines in `tar02_duelann021`, `tar02_duelorg021`, `tar02_deadeye021` |
| 173 | `Tar_YunGend` | Number | 20, 30, 40, 50, 99 | `tar02_yungenda21` (tar_m02ad, tar_m02ae), script `k_ptar_crtpty_en` (tar_m02ad), script `k_ptar_yun20x` (tar_m03aa, tar_m03ab +4), script `k_ptar_yun30x` (tar_m03aa, tar_m03ab +4) and 3 more | `tar02_yungenda21` (tar_m02ad, tar_m02ae), script `k_ptar_02ab_en` (tar_m02ab), script `k_ptar_crtpty_en` (tar_m02ad), script `k_ptar_yun20` (tar_m03aa, tar_m03ab +4) and 4 more | **99**: spawns `tar02_partyf`, `tar02_partym`, `tar02_partytlkf` +4; removes `tar02_alienprisoner`, `tar02_sithcommander`, `tar02_sithtrooper` +1; gives XP. Picks lines in `tar02_yungenda21` |
| 174 | `Tar_Sarna` | Number | 20, 30, 40, 50, 99 | `tar02_sarna021` (tar_m02ad, tar_m02ae), script `k_ptar_crtpty_en` (tar_m02ad), script `k_ptar_sarna20x` (tar_m03aa, tar_m03ab +4), script `k_ptar_sarna30x` (tar_m03aa, tar_m03ab +4) and 3 more | `tar02_sarna021` (tar_m02ad, tar_m02ae), script `k_ptar_02ab_en` (tar_m02ab), script `k_ptar_crtpty_en` (tar_m02ad), script `k_ptar_sarna20` (tar_m03aa, tar_m03ab +4) and 5 more | **99**: spawns `tar02_partyf`, `tar02_partym`, `tar02_partytlkf` +4; removes `tar02_alienprisoner`, `tar02_sithcommander`, `tar02_sithtrooper` +1; gives XP. Picks lines in `tar02_sarna021` |
| 175 | `Tar_Gana` | Number | 10, 20, 30, counts up | `tar02_gana021` (tar_m02ae), script `k_ptar_cleangana` (tar_m02ac), script `k_ptar_gana10x` (tar_m03aa, tar_m03ab +4), script `k_ptar_gana20x` (tar_m02ac, tar_m03aa +5) and 3 more | `tar02_gana021` (tar_m02ae), `tar02_gana02ac_d` (tar_m02ac), script `k_ptar_a02ac_en` (tar_m02ac), script `k_ptar_cleangana` (tar_m02ac) and 6 more | **20**: spawns `tar02_gana02ac`, `tar02_levinthug`, `tar02_gana21`; removes `GanaLavin021`, `tar02_levinthug`. **30**: gives XP. Picks lines in `tar02_gana021`, `tar02_gana02ac_d` |
| 176 | `Tar_Dia` | Number | 10, 20, 30, 40, 77, 88, 98, 99 | `tar02_dia022` (tar_m02aa), `tar03_holdan031` (tar_m03ae), `tar03_zax031` (tar_m03ae), script `k_ptar_dia20x` (tar_m03aa, tar_m03ab +4) and 8 more | `tar02_dia022` (tar_m02aa), `tar03_holdan031` (tar_m03ae), `tar03_zax031` (tar_m03ae), script `k_ptar_dia10` (tar_m03aa, tar_m03ab +4) and 9 more | Picks lines in `tar03_zax031`, `tar02_dia022`, `tar03_holdan031` |
| 177 | `Tar_Holdan` | Number | 10, 20 | `tar03_holdan031` (tar_m03ae), script `k_ptar_holdan10x` (tar_m03aa, tar_m03ab +4), script `k_ptar_holdan20x` (tar_m03aa, tar_m03ab +4), script `k_ptar_holdanend` (tar_m03aa, tar_m03ab +4) | `tar03_holdan031` (tar_m03ae), script `k_ptar_holdan10` (tar_m03aa, tar_m03ab +4), script `k_ptar_holdan20` (tar_m03aa, tar_m03ab +4), script `k_ptar_holdboun` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar03_holdan031` |
| 178 | `Tar_DiaBounty` | Boolean | TRUE | `tar02_dia022` (tar_m02aa), `tar03_zax031` (tar_m03ae), script `k_ptar_dia20x` (tar_m03aa, tar_m03ab +4), script `k_ptar_zaxbx` (tar_m03aa, tar_m03ab +4) and 1 more | `tar02_dia022` (tar_m02aa), `tar03_holdan031` (tar_m03ae), script `k_ptar_diabountr` (tar_m03aa, tar_m03ab +4), script `k_ptar_holdboun` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar03_holdan031`, `tar02_dia022` |
| 179 | `Tar_Janice` | Boolean | TRUE | script `k_ptar_janicex`† (tar_m02ab, tar_m03aa +5) | script `k_ptar_janice`† (tar_m02ab, tar_m03aa +5) | Only in scripts nothing runs |
| 180 | `Tar_JaniceDl1` | Boolean | TRUE | `tar02_janice021` (tar_m02ab), script `k_ptar_janicdl1x` (tar_m03aa, tar_m03ab +4) | `tar02_janice021` (tar_m02ab), script `k_ptar_janicedl1` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_janice021` |
| 181 | `Tar_JaniceDl2` | Boolean | TRUE | `tar02_janice021` (tar_m02ab), script `k_ptar_janicdl2x` (tar_m03aa, tar_m03ab +4) | `tar02_janice021` (tar_m02ab), script `k_ptar_janicdl2` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_janice021` |
| 182 | `Tar_JaniceSw` | Boolean | TRUE | script `k_ptar_janiceswx`† (tar_m02ab, tar_m03aa +5) | script `k_ptar_janicesw`† (tar_m02ab, tar_m03aa +5) | Only in scripts nothing runs |
| 183 | `Tar_JaniceMB` | Boolean | TRUE | `tar02_janice021` (tar_m02ab), script `k_ptar_janicembx` (tar_m03aa, tar_m03ab +4) | – | Never read |
| 184 | `Tar_JaniceInv` | Boolean | – | – | script `k_ptar_janiceinv`† (tar_m02ab, tar_m03aa +5) | Only in scripts nothing runs |
| 185 | `Tar_JaniceDro` | Number | 15, 20, 30 | `tar02_janice021` (tar_m02ab), script `k_ptar_jandro15x` (tar_m03aa, tar_m03ab +4), script `k_ptar_jandro20x` (tar_m03aa, tar_m03ab +4), script `k_ptar_jandro30x` (tar_m03aa, tar_m03ab +4) | `tar02_janice021` (tar_m02ab), script `k_ptar_jandro10` (tar_m03aa, tar_m03ab +4), script `k_ptar_jandro15`† (tar_m02ab, tar_m03aa +5), script `k_ptar_jandro20-`† (tar_m02ab, tar_m03aa +5) | Picks lines in `tar02_janice021` |
| 186 | `Tar_LargoBoun` | Number | 10, 20, 30, 99 | `tar02_scaredm021` (tar_m02ad), `tar03_zax031` (tar_m03ae), script `k_ptar_deadlargo` (tar_m02ad), script `k_ptar_largo10x` (tar_m03aa, tar_m03ab +4) and 4 more | `tar02_scaredm021` (tar_m02ad), `tar03_zax031` (tar_m03ae), script `k_ptar_largo10` (tar_m03aa, tar_m03ab +4), script `k_ptar_largo20` (tar_m03aa, tar_m03ab +4) and 1 more | Picks lines in `tar03_zax031`, `tar02_scaredm021` |
| 187 | `Tar_BullMerc` | Number | 2 | script `k_ptar_bulmer_ud` (tar_m02ab, tar_m02ac), script `k_ptar_bulmerc02` (tar_m03aa, tar_m03ab +4) | `tar02_bullmerc21` (tar_m02ac), script `k_ptar_bulmerc03` (tar_m02ab, tar_m03aa +5) | Picks lines in `tar02_bullmerc21` |
| 188 | `Tar_GortonBoun` | Number | 10, 20 | script `k_ptar_gortndead`† (tar_m02ab, tar_m03aa +7), script `k_ptar_ssbountie`† (tar_m02aa, tar_m02ab +11) | script `k_ptar_gortbou10`† (tar_m02ab, tar_m03aa +5), script `k_ptar_gortonbou`† (tar_m02ab, tar_m03aa +5) | Only in scripts nothing runs |
| 189 | `Tar_GortonAl` | Boolean | TRUE | `tar02_gorton21` (tar_m02ab), script `k_ptar_gorton01x` (tar_m03aa, tar_m03ab +4) | `tar02_gorton21` (tar_m02ab), script `k_ptar_gorton01` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar02_gorton21` |
| 190 | `Tar_SelBoun` | Number | 10, 20, 99 | `tar03_zax031` (tar_m03ae), script `k_ptar_selboun99` (tar_m03aa, tar_m03ab +4), script `k_ptar_seldeath` (tar_m03ab), script `k_ptar_zaxbx` (tar_m03aa, tar_m03ab +4) and 2 more | `tar03_selven031` (tar_m03ab), `tar03_zax031` (tar_m03ae), script `k_ptar_selboun10` (tar_m03aa, tar_m03ad +3), script `k_ptar_selboun20` (tar_m03aa, tar_m03ab +4) and 2 more | **10**: journal `tar_selvenbounty 66`. Picks lines in `tar03_zax031`, `tar03_selven031` |
| 191 | `Tar_Gelrood` | Number | counts up | `tar03_gelrood031` (tar_m03ae), script `k_ptar_gelrood01` (tar_m03aa, tar_m03ab +4) | `tar03_gelrood031` (tar_m03ae), script `k_ptar_gelrood01` (tar_m03aa, tar_m03ab +4) |  |
| 240 | `Tar_Matrik` | Number | 10, 20, 30, 40, 99 | `tar03_matrik031` (tar_m03ad), `tar03_zax031` (tar_m03ae), script `k_ptar_matdeath` (tar_m03ad), script `k_ptar_matrik10x` (tar_m03aa, tar_m03ab +3) and 6 more | `tar03_matrik031` (tar_m03ad), `tar03_zax031` (tar_m03ae), script `k_ptar_matrik20` (tar_m03aa, tar_m03ab +3), script `k_ptar_matrik30` (tar_m03aa, tar_m03ab +4) and 3 more | Picks lines in `tar03_zax031`, `tar03_matrik031` |
| 241 | `Tar_ZaxQuestion` | Boolean | TRUE | `tar03_zax031` (tar_m03ae), script `k_ptar_zaxqx` (tar_m03aa, tar_m03ab +4) | `tar03_zax031` (tar_m03ae), script `k_ptar_zaxqf` (tar_m03aa, tar_m03ab +4) | Picks lines in `tar03_zax031` |
| 242 | `Tar_ZaxBounty` | Boolean | TRUE | `tar03_zax031` (tar_m03ae), script `k_ptar_zaxbx` (tar_m03aa, tar_m03ab +4), script `k_ptar_ssbountie`† (tar_m02aa, tar_m02ab +11) | `tar02_scaredm021` (tar_m02ad), `tar03_matrik031` (tar_m03ad), `tar03_zax031` (tar_m03ae), script `k_ptar_bendak_ud` (tar_m02ae) and 5 more | **FALSE**: journal `tar_largobounty 65`. **TRUE**: journal `tar_bendakbounty 66`, `tar_largobounty 66`, `tar_diabounty 66` +1. Picks lines in `tar03_zax031`, `tar03_matrik031`, `tar02_scaredm021` |
| 243 | `Tar_ZaxCollect` | Boolean | – | – | – | **Unused** |
| 253 | `Tar_GadonMission` | Boolean | TRUE | `tar11_gadon112` (tar_m11aa) | `tar11_gadon112` (tar_m11aa), script `k_ptar_a03ae_en` (tar_m03ae), script `k_ptar_bekalert` (tar_m03aa), script `k_ptar_gadmis01` (tar_m10aa, tar_m10ab +1) and 2 more | **FALSE**: starts conversation; switches the controlled character; opens or locks doors. **TRUE**: gives XP. Picks lines in `tar11_gadon112` |
| 254 | `Tar_MissLook` | Number | 1 | `tar11_gadon112` (tar_m11aa), script `k_ptar_misslook` (tar_m10aa, tar_m10ab +1), script `k_ptar_lkmission`† (tar_m04aa) | script `k_ptar_m03ae_ce` (tar_m03ae) |  |
| 272 | `Tar_VulkarElevator` | Number | 1, 2 | `tar10_aacompdlg` (lev_m40aa, lev_m40ab +4), `tar10_computer` (tar_m10aa), `tar10_heatpanel` (tar_m10ab), script `k_tar_elevunlock` (tar_m10ac) and 2 more | `tar10_vulkelev` (tar_m10aa), script `k_ptar_turtrig` (tar_m10aa), script `k_ptar_vulkelev1` (tar_m10ab, tar_m10ac), script `k_ptar_vulkelev2`† (tar_m10aa, tar_m10ab +1) | **2**: changes sides `tar10_thermturret`. Picks lines in `tar10_vulkelev` |
| 275 | `Tar_VulkarComputer` | Number | worked out | `tar10_mainpanel` (tar_m10ab), script `k_ptar_vulkcom1x`† (tar_m10ab) | `tar10_mainpanel` (tar_m10ab), script `k_ptar_vulkcom00`† (tar_m10ab), script `k_ptar_vulkcom10`† (tar_m10ab), script `k_ptar_vulkcom1x`† (tar_m10ab) and 2 more |  |
| 277 | `Tar_PazVulk` | Number | – | – | – | **Unused** |
| 280 | `Tar_KandonMission` | Boolean | TRUE | `tar10_kandon01` (tar_m10ac), script `k_ptar_kandon1` (tar_m03aa, tar_m10aa) | `tar11_zaerdra111` (tar_m11aa), script `k_ptar_03aa_en` (tar_m03aa), script `k_ptar_a10ac_en` (tar_m10ac), script `k_ptar_a11aa_en` (tar_m11aa) and 2 more | **TRUE**: spawns `tar11_hidbek112`, `tar11_hidbek117`, `tar11_hidbek118`; removes; starts conversation. Picks lines in `tar11_zaerdra111` |
| 285 | `TAR_DUELIST_START` | Location | worked out | `tar02_duelorg021` (tar_m02ae) | script `k_ptar_dueler_ud` (tar_m02ae) |  |
| 287 | `Tar_DavSlaveInfo` | Boolean | TRUE | `tar08_davslav82` (tar_m08aa), `tar08_davslav84` (tar_m08aa) | `tar08_davslav82` (tar_m08aa), `tar08_davslav84` (tar_m08aa) | Picks lines in `tar08_davslav82`, `tar08_davslav84` |
| 289 | `Tar_HawkSec` | Boolean | TRUE | `k_ptar_davcomp` (tar_m08aa), `tar08_hudrow081` (tar_m08aa) | `k_ptar_davcom2` (tar_m08aa), `tar08_aacompdlg` (tar_m08aa), script `k_ptar_hangopen`† (tar_m08aa) | **TRUE**: opens or locks doors. Picks lines in `k_ptar_davcom2`, `tar08_aacompdlg` |
| 290 | `Tar_HudrowFree` | Boolean | TRUE | `tar08_hudrow081` (tar_m08aa), script `k_ptar_hudfree` (tar_m08aa), script `k_ptar_hudrowfrx`† (tar_m08aa) | script `k_ptar_hudfree` (tar_m08aa), script `k_ptar_hudrowfre`† (tar_m08aa) | **FALSE**: starts conversation `tar08_hudrow081`; switches the controlled character; starts or stops a fight |
| 297 | `Tar_Rukil` | Number | 10, 15, 20, 30, 40, 50 | `tar04_igear` (tar_m04aa), `tar04_rukil` (tar_m04aa), script `k_ptar_rukiltake`† (tar_m04aa) | `tar04_gendar041` (tar_m04aa), `tar04_igear` (tar_m04aa), `tar04_rukil` (tar_m04aa), `tar04_shaleena` (tar_m04aa) and 3 more | **20**: starts conversation; switches the controlled character; sets `tar_igearquest`. **at least 20**: journal `tar_promisedland 22`, `tar_promisedland 25`. **50**: starts conversation. Picks lines in `tar04_rukil`, `tar04_igear`, `tar04_shaleena` and 1 more |
| 304 | `TAR_CANDINCANTINA` | Boolean | TRUE | script `k_ptar_winrace`† (tar_m03aa) | – | Only in scripts nothing runs |
| 308 | `TAR_DUELCUT_START1` | Location | worked out | `tar02_duelann022` (tar_m02ae), `tar02_duelstart` (tar_m02ae) | `tar02_duelann022` (tar_m02ae) |  |
| 309 | `TAR_DUELCUT_START2` | Location | worked out | `tar02_duelann022` (tar_m02ae), `tar02_duelstart` (tar_m02ae) | `tar02_duelann022` (tar_m02ae) |  |
| 354 | `TAR_GAMMOREANS_RUN` | Number | counts up | script `k_ptar_gamrun_ud`† (tar_m05aa) | script `k_ptar_gamrun_ud`† (tar_m05aa) | **over 1**: removes; gives XP. Only in scripts nothing runs |
| 365 | `TAR_HOMEINTRUDER` | Boolean | FALSE, TRUE | script `k_ptar_homint_en` (tar_m02aa, tar_m02ad), script `k_ptar_homint_ex` (tar_m02aa, tar_m02ad) | `tar02_alien4` (tar_m02aa), `tar02_alien` (tar_m02aa), `tar02_child` (tar_m02aa, tar_m02ad), `tar02_man` (tar_m02aa, tar_m02ad) and 1 more | Picks lines in `tar02_child`, `tar02_man`, `tar02_woman` and 2 more |
| 449 | `Tar_Destroyed` | Boolean | TRUE | `tar08_ramp` (tar_m08aa) | `k_hbas_dialog`, `k_hmis_dialog`, script `k_hmis_tardest` (lev_m40aa) | Picks lines in `k_hbas_dialog`, `k_hmis_dialog` |
| 538 | `Tar_SummonGadon` | Boolean | TRUE | `tar11_zaerdra111` (tar_m11aa) | `tar11_gadon112` (tar_m11aa) | Picks lines in `tar11_gadon112` |
| 542 | `TAR_CANDMEET` | Number | 1, 2 | `tar03_cand031` (tar_m02ae, tar_m03ae), script `k_ptar_candjav` (tar_m02aa), script `k_ptar_spwcan_en` (tar_m03ae) | `tar03_cand031` (tar_m02ae, tar_m03ae), script `k_ptar_spwcan_en` (tar_m03ae) | **1**: spawns `tar03_cander031`; sets `TAR_CANDSPAWN`. Picks lines in `tar03_cand031` |
| 561 | `TAR_VULKARBASE_OPEN` | Boolean | TRUE | script `k_ptar_a10aa_en` (tar_m10aa) | `tar03_mission031` (tar_m03ae), `tar03_zax031` (tar_m03ae), script `k_ptar_03aa_en` (tar_m03aa) | **TRUE**: opens or locks doors. Picks lines in `tar03_mission031`, `tar03_zax031` |
| 571 | `TAR_CANDSPAWN` | Boolean | TRUE | script `k_ptar_spawncand` (tar_m02ae, tar_m03ae), script `k_ptar_spwcan_en` (tar_m03ae) | script `k_ptar_spawncand` (tar_m02ae, tar_m03ae), script `k_ptar_spwcan_en` (tar_m03ae) | **FALSE**: starts conversation; spawns `tar03_cander031`; switches the controlled character |
| 578 | `TAR_DUELINPROGRESS` | Boolean | FALSE, TRUE | `tar02_duelann021` (tar_m02ae), `tar02_duelann022` (tar_m02ae), `tar02_duelorg021` (tar_m02ae), `tar02_duelstart` (tar_m02ae) and 5 more | `tar02_child` (tar_m02ae), `tar02_deadeye021` (tar_m02ae), `tar02_duelann021` (tar_m02ae), `tar02_duelfem` (tar_m02ae) and 20 more | **TRUE**: starts conversation; sets `TAR_DUELLOST`, `TAR_DUELOVER`, `Tar_Duel` +1. Picks lines in `tar02_marl021`, `tar02_ice021`, `tar02_gerlon021` and 19 more |
| 582 | `TAR_SITHARMOR` | Boolean | worked out | script `k_ptar_m02ad_aci` (tar_m02ad), script `k_ptar_sitharm` | script `k_ptar_m02ad_aci` (tar_m02ad), script `k_ptar_sitharm`, script `k_ptar_unlocklow` (tar_m02ab), script `k_ptar_nopapers`† (tar_m02ab) |  |
| 593 | `TAR_SITHARMORPLOT` | Number | 1, 2 | `tar02_sarna021` (tar_m02ae), `tar02_sithintero` (tar_m02ad), `tar02_yungenda21` (tar_m02ae) | script `k_ptar_a02ae_en` (tar_m02ae) | **1**: removes `Sarna021`, `YunGenda021` |
| 613 | `Tar_SwoopRaceCounter` | Number | 3, counts up | `tar03_announcer` (tar_m03af), script `k_ptar_racecheat` (tar_m03af) | `tar03_anglu` (tar_m03af), `tar03_announcer` (tar_m03af), `tar03_doba` (tar_m03af), `tar03_mechanic` (tar_m03af) and 4 more | **5**: plays movie `01g`; starts conversation; sets `TAR_RACEMOVIE`. Picks lines in `tar03_mechanic`, `tar03_anglu`, `tar03_doba` and 2 more |
| 614 | `Tar_SwoopStatus` | Number | 0–2 | `tar03_mechanic` (tar_m03af), script `k_ptar_postswoop` (tar_m03af), script `k_ptar_racecheat` (tar_m03af), script `k_ptar_swooplose`† (tar_m03af) and 1 more | `tar03_mechanic` (tar_m03af), script `k_ptar_postswoop` (tar_m03af) | **1**: starts conversation; harms characters. Picks lines in `tar03_mechanic` |
| 615 | `Tar_SwoopNew` | Boolean | TRUE | `tar03_mechanic` (tar_m03af) | `tar03_anglu` (tar_m03af), `tar03_doba` (tar_m03af), `tar03_phirk` (tar_m03af), `tar03_redros` (tar_m03af) | Picks lines in `tar03_anglu`, `tar03_doba`, `tar03_phirk` and 1 more |
| 626 | `Tar_NeedUniform` | Boolean | TRUE | `tar02_sithguard` (tar_m02ab) | `tar02_sarna021` (tar_m02ae), `tar02_yungenda21` (tar_m02ae) | Picks lines in `tar02_sarna021`, `tar02_yungenda21` |
| 730 | `TAR_CALOBARFIGHT` | Number | counts up | script `k_ptar_calvic_ud` (tar_m03ae) | script `k_ptar_calvic_ud` (tar_m03ae) |  |
| 737 | `TAR_BEKBASEOPEN` | Boolean | TRUE | `tar03_hidbekguar` (tar_m03aa) | script `k_ptar_bekalert` (tar_m03aa), script `k_ptar_bektoggle` (tar_m03aa) | **FALSE**: starts conversation; switches the controlled character; opens or locks doors |
| 753 | `Tar_TwitchPay` | Boolean | TRUE | `tar02_duelorg021` (tar_m02ae) | `tar02_duelorg021` (tar_m02ae) | Picks lines in `tar02_duelorg021` |
| 754 | `TAR_TRASHTRAPON` | Number | 0, 1, counts up | script `k_ptar_05aa_hb` (tar_m05aa), script `k_ptar_trashstr` (tar_m05aa), script `k_ptar_drdmove`† (tar_m05aa), script `k_ptar_tctrap`† (tar_m05aa) | script `k_ptar_05aa_hb` (tar_m05aa) | **over 12**: harms characters |
| 756 | `Tar_SithPatrolDroid` | Boolean | TRUE | `tar09_aacompdlg` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa), script `k_ptar_milcomp01`† (tar_m09aa) | `tar09_aacompdlg` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa), script `k_ptar_milcompa`† (tar_m09aa), script `k_ptar_milcompb`† (tar_m09aa) and 1 more | Picks lines in `tar09_lowcompdlg`, `tar09_aacompdlg` |
| 757 | `Tar_SithGunTurret` | Boolean | TRUE | `tar09_aacompdlg` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa), script `k_ptar_milcomp02`† (tar_m09aa) | `tar09_aacompdlg` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa), script `k_ptar_milcompa`† (tar_m09aa), script `k_ptar_milcompb`† (tar_m09aa) and 1 more | Picks lines in `tar09_lowcompdlg`, `tar09_aacompdlg` |
| 759 | `Tar_SwoopDouble` | Boolean | FALSE, TRUE | `tar03_mechanic` (tar_m03af), script `k_ptar_racecheat` (tar_m03af) | `tar03_mechanic` (tar_m03af) | Picks lines in `tar03_mechanic` |
| 760 | `TAR_SITHBASEALARM` | Boolean | TRUE | script `k_ptar_leverused`† (tar_m09aa) | script `k_ptar_leverused`† (tar_m09aa) | **FALSE**: spawns `tar09_wardrd`; starts or stops a fight. Only in scripts nothing runs |
| 761 | `TAR_SWOOP_MIN` | Number | worked out | script `heartbeat` (tar_m03mg) | script `heartbeat` (tar_m03mg), script `k_ptar_postswoop` (tar_m03af) |  |
| 762 | `TAR_SWOOP_SEC` | Number | worked out | script `heartbeat` (tar_m03mg) | script `heartbeat` (tar_m03mg), script `k_ptar_postswoop` (tar_m03af) |  |
| 763 | `TAR_SWOOP_MSEC` | Number | worked out | script `heartbeat` (tar_m03mg) | script `heartbeat` (tar_m03mg), script `k_ptar_postswoop` (tar_m03af) |  |
| 764 | `TAR_SWOOP_MIN_BEAT` | Number | 0, counts down, worked out | script `k_ptar_postswoop` (tar_m03af), script `k_ptar_racefirst` (tar_m03af) | script `heartbeat` (tar_m03mg), script `k_ptar_postswoop` (tar_m03af), script `k_ptar_racefirst` (tar_m03af) |  |
| 765 | `TAR_SWOOP_SEC_BEAT` | Number | 30, 38, counts down, counts up, worked out | script `k_ptar_postswoop` (tar_m03af), script `k_ptar_racefirst` (tar_m03af) | script `heartbeat` (tar_m03mg), script `k_ptar_postswoop` (tar_m03af), script `k_ptar_racefirst` (tar_m03af) |  |
| 766 | `TAR_SWOOP_MSEC_BEAT` | Number | 0, 43, counts down, counts up | script `k_ptar_postswoop` (tar_m03af), script `k_ptar_racefirst` (tar_m03af) | script `heartbeat` (tar_m03mg), script `k_ptar_postswoop` (tar_m03af), script `k_ptar_racefirst` (tar_m03af) |  |
| 767 | `TAR_SWOOP_RUN` | Boolean | FALSE, TRUE | script `heartbeat` (tar_m03mg), script `k_ptar_postswoop` (tar_m03af) | script `k_ptar_postswoop` (tar_m03af) | **TRUE**: starts conversation; harms characters; sets `TAR_SWOOP_ACCEL`, `TAR_SWOOP_MIN_BEAT`, `TAR_SWOOP_MSEC_BEAT` +2 |
| 768 | `TAR_SWOOP_ACCEL` | Number | 7, counts up | `tar03_announcer` (tar_m03af), script `k_ptar_postswoop` (tar_m03af), script `k_ptar_racefirst` (tar_m03af) | `tar03_announcer` (tar_m03af), script `k_ptar_postswoop` (tar_m03af), script `onfire` (tar_m03mg) |  |
| 774 | `Tar_DavikGas` | Boolean | TRUE | script `k_ptar_davgas`† (tar_m08aa) | script `k_ptar_davgasx`† (tar_m08aa) | Only in scripts nothing runs |
| 776 | `Tar_SithInterrogation` | Boolean | TRUE | `tar02_sithintero` (tar_m02ad) | `tar02_sithintero` (tar_m02ad) | Picks lines in `tar02_sithintero` |
| 799 | `TAR_POOLDROID` | Boolean | TRUE | `tar10_pooldroid2` (tar_m10aa), `tar10_pooldroid` (tar_m10aa) | `tar10_pooldroid2` (tar_m10aa), `tar10_pooldroid` (tar_m10aa) | Picks lines in `tar10_pooldroid`, `tar10_pooldroid2` |
| 800 | `TAR_RAMDROID` | Boolean | TRUE | `tar10_vulkjunkdr` (tar_m10ac) | `tar10_vulkjunkdr` (tar_m10ac) | Picks lines in `tar10_vulkjunkdr` |
| 804 | `TAR_FIRST_SWOOP_USE` | Boolean | TRUE | script `k_sup_gohawk` | script `k_ptar_tranhelp2` (tar_m04aa), script `k_ptar_transhelp` (tar_m03aa), script `k_sup_gohawk` | **FALSE**: journal `k_rapidtransit 99` |
| 813 | `TAR_BEKGUARDSPAWNED` | Boolean | TRUE | script `k_ptar_a11aa_en` (tar_m11aa) | script `k_ptar_a11aa_en` (tar_m11aa) | **FALSE**: spawns `tar11_hidbek112`, `tar11_hidbek117`, `tar11_hidbek118`; gives XP |
| 814 | `TAR_GORTONONELINER` | Boolean | FALSE, TRUE | `tar02_gorton21` (tar_m02ab), script `k_ptar_gortlk_en` (tar_m02ab), script `k_ptar_gorton_ud` (tar_m02ab) | `tar02_gorton21` (tar_m02ab) | Picks lines in `tar02_gorton21` |
| 819 | `TAR_RANCOREATING` | Boolean | FALSE, TRUE | `tar05_pile_dlg` (tar_m05ab), script `k_ptar_pile_hb` (tar_m05ab) | script `k_ptar_pile_hb` (tar_m05ab), script `k_ptar_rancor_hb` (tar_m05ab), script `k_ptar_rancoreat`† (tar_m05ab) | **FALSE**: starts conversation; gives XP; opens or locks doors |
| 825 | `TAR_ARENANPCS` | Number | worked out | `tar02_duelorg021` (tar_m02ae) | `tar02_duelann021` (tar_m02ae), script `k_ptar_duelend2`† (tar_m02ae) | **over 0**: changes the party. **over 1**: changes the party. **over 2**: changes the party. **over 3**: changes the party. **over 4**: changes the party. 3 more cases |
| 826 | `TAR_ARENANPC0` | Number | 0–6, counts up | `tar02_duelorg021` (tar_m02ae) | `tar02_duelann021` (tar_m02ae), script `k_ptar_duelend2`† (tar_m02ae) | Also reached by [a built name](#names-put-together-at-run-time) |
| 827 | `TAR_ARENANPC1` | Number | 0–6, counts up | `tar02_duelorg021` (tar_m02ae) | `tar02_duelann021` (tar_m02ae), script `k_ptar_duelend2`† (tar_m02ae) | Also reached by [a built name](#names-put-together-at-run-time) |
| 837 | `TAR_ESTATEEXPLOSIONS` | Boolean | TRUE | `tar08_calo082` (tar_m08aa) | script `k_ptar_08aa_hb` (tar_m08aa) | **TRUE**: harms characters |
| 852 | `tar_upelev` | Boolean | TRUE | script `k_ptar_alertsith` (tar_m02ab), script `k_ptar_lowopen`† (tar_m02ab) | script `k_ptar_alertsith` (tar_m02ab), script `k_ptar_racstr_en` (tar_m02ab), script `k_ptar_lowopen`† (tar_m02ab) | **FALSE**: spawns `tar02_ithbrutal`, `tar02_racistboy`, `tar02_racistgirl`; gives XP. **TRUE**: starts conversation `tar02_ithbrutal`; switches the controlled character; starts or stops a fight |
| 873 | `TAR_HENDARHELP` | Boolean | TRUE | `tar04_outman045` (tar_m04aa), `tar04_outwom043` (tar_m04aa) | `tar04_outwom043` (tar_m04aa) | Picks lines in `tar04_outwom043` |
| 874 | `TAR_PAPERSSHOWN` | Boolean | TRUE | `tar02_sithguard` (tar_m02ab) | `tar02_sithguard` (tar_m02ab), script `k_ptar_alertsith` (tar_m02ab) | **TRUE**: starts conversation; switches the controlled character; spawns `tar02_ithbrutal`, `tar02_racistboy`, `tar02_racistgirl`. Picks lines in `tar02_sithguard` |
| 902 | `Tar_StrongBox` | Number | 0, counts up | `tar03_passwords` (tar_m03ab) | `tar03_passwords` (tar_m03ab), script `k_ptar_boxused` (tar_m03ab) | **under 3**: starts conversation. Picks lines in `tar03_passwords` |
| 905 | `Tar_Gurney_Talk` | Boolean | TRUE | `tar02_gurney021` (tar_m02ac) | `tar02_gurney021` (tar_m02ac), script `k_ptar_gurscold` (tar_m02ac) | Picks lines in `tar02_gurney021` |
| 916 | `Tar_Kadir_Rude` | Boolean | FALSE, TRUE | `tar02_janitor` (tar_m02aa) | `tar02_janitor` (tar_m02aa) | Picks lines in `tar02_janitor` |
| 917 | `Tar_SithDroid` | Boolean | TRUE | `tar09_aacompdlg` (tar_m09aa), `tar09_comp2` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa), script `k_ptar_baddrd_ud` (tar_m09aa) | `tar09_aacompdlg` (tar_m09aa), `tar09_comp2` (tar_m09aa), `tar09_comp` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa) | Picks lines in `tar09_comp`, `tar09_comp2`, `tar09_aacompdlg` and 1 more |
| 927 | `Tar_Gadon_Eyes` | Boolean | TRUE | `tar11_gadon112` (tar_m11aa) | `tar11_gadon112` (tar_m11aa) | Picks lines in `tar11_gadon112` |
| 928 | `Tar_Healer` | Boolean | TRUE | `tar04_outwom044` (tar_m04aa) | script `k_ptar_healer`† (tar_m04aa) |  |
| 942 | `TAR_BEKSHOSTILE` | Boolean | TRUE | `tar11_hidbek111` (tar_m11aa), `tar11_hidbek112` (tar_m11aa), `tar11_zaerdra111` (tar_m11aa), script `k_ptar_lockdoor` (tar_m11aa) | script `k_ptar_03aa_en` (tar_m03aa), script `k_ptar_lockdoor2` (tar_m11aa) | **FALSE**: starts conversation. **TRUE**: turns hostile `tar03_hiddenbek` |
| 954 | `Tar_Cand_T3` | Boolean | TRUE | `tar03_cand031` (tar_m02ae, tar_m03ae) | `tar02_janice021` (tar_m02ab) | Picks lines in `tar02_janice021` |
| 955 | `Tar_T3_Mention` | Boolean | TRUE | `tar02_janice021` (tar_m02ab) | `tar02_janice021` (tar_m02ab) | Picks lines in `tar02_janice021` |
| 966 | `TAR_BREJIKCORPSE` | Location | worked out | script `k_ptar_brejik_ud` (tar_m03af) | `tar03_bastila` (tar_m03af) |  |
| 987 | `Tar_Sith_XP` | Boolean | TRUE | script `k_ptar_acquire` (tar_m02ad) | script `k_ptar_acquire` (tar_m02ad) | **FALSE**: gives XP |
| 990 | `TAR_GHOULSPAWNS` | Number | counts up | script `k_ptar_a04aa_en` (tar_m04aa), script `k_ptar_respawn` (tar_m04aa) | script `k_ptar_a04aa_en` (tar_m04aa), script `k_ptar_respawn` (tar_m04aa) | **at most 20**: spawns `tar04_rakghou001`, `tar04_rakghoulr` |
| 995 | `Tar_LastHolo` | Number | 0–6 | script `tar03_holo1` (tar_m03ad), script `tar03_holo2` (tar_m03ad), script `tar03_holo3` (tar_m03ad), script `tar03_holo4` (tar_m03ad) and 2 more | script `tar03_holo1` (tar_m03ad), script `tar03_holo2` (tar_m03ad), script `tar03_holo3` (tar_m03ad), script `tar03_holo4` (tar_m03ad) and 2 more | **0**: opens or locks doors. **1**: opens or locks doors. **2**: opens or locks doors. **3**: opens or locks doors. **5**: starts conversation `Tar_HoloOpen`; opens or locks doors. 1 more cases |
| 996 | `Tar_HoloActive` | Boolean | TRUE | script `tar03_holo1` (tar_m03ad), script `tar03_holo2` (tar_m03ad), script `tar03_holo3` (tar_m03ad), script `tar03_holo4` (tar_m03ad) and 2 more | script `tar03_holo1` (tar_m03ad), script `tar03_holo2` (tar_m03ad), script `tar03_holo3` (tar_m03ad), script `tar03_holo4` (tar_m03ad) and 2 more | **FALSE**: starts conversation; sets `Tar_LastHolo`. **TRUE**: starts conversation `Tar_Holoexplod` |
| 998 | `tar_durosdead` | Boolean | TRUE | script `tar09_wall1` (tar_m09aa), script `tar09_wall2` (tar_m09aa), script `tar09_wall3` (tar_m09aa), script `tar09_wall4` (tar_m09aa) and 1 more | `tar09_duros` (tar_m09aa), `tar09_durosx` (tar_m09aa), script `tar09_wall1` (tar_m09aa), script `tar09_wall2` (tar_m09aa) and 3 more | Picks lines in `tar09_duros`, `tar09_durosx` |
| 999 | `tar_durosfree` | Boolean | TRUE | script `tar09_wall1` (tar_m09aa), script `tar09_wall2` (tar_m09aa), script `tar09_wall3` (tar_m09aa), script `tar09_wall4` (tar_m09aa) and 1 more | `tar09_duros` (tar_m09aa), script `tar09_wall1` (tar_m09aa), script `tar09_wall2` (tar_m09aa), script `tar09_wall3` (tar_m09aa) and 2 more | Picks lines in `tar09_duros` |
| 1004 | `tar_droid` | Number | 10, 15, 20 | `tar02_janice021` (tar_m02ab), script `k_ptar_m4h8kl_en` (tar_m02ab) | `tar02_janice021` (tar_m02ab), script `k_ptar_m4h8_ud` (tar_m02ab), script `k_ptar_droid10`† (tar_m02ab) | Picks lines in `tar02_janice021` |
| 1014 | `TAR_DANCEGOOD` | Boolean | FALSE, TRUE | `tar03_lynsekla` (tar_m03ae), script `k_ptar_dancerear`† (tar_m03ae) | `tar03_lynsekla` (tar_m03ae) | Picks lines in `tar03_lynsekla` |
| 1015 | `TAR_DISGUISEXP` | Boolean | TRUE | `tar02_sithguard` (tar_m02ab) | `tar02_sithguard` (tar_m02ab) | Picks lines in `tar02_sithguard` |
| 1030 | `TAR_DAVGAS` | Number | worked out | `tar08_aacompdlg` (tar_m08aa) | `tar08_aacompdlg` (tar_m08aa) | Picks lines in `tar08_aacompdlg` |
| 1039 | `TAR_SITHDROIDSHACKED` | Boolean | TRUE | `tar09_aacompdlg` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa) | `tar09_aacompdlg` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa) | Picks lines in `tar09_lowcompdlg`, `tar09_aacompdlg` |
| 1132 | `TAR_08AAREVEALED` | Boolean | TRUE | `tar08_aacompdlg` (tar_m08aa) | `tar08_aacompdlg` (tar_m08aa) | Picks lines in `tar08_aacompdlg` |
| 1133 | `TAR_09AAREVEALED` | Boolean | TRUE | `tar09_aacompdlg` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa) | `tar09_aacompdlg` (tar_m09aa), `tar09_lowcompdlg` (tar_m09aa) | Picks lines in `tar09_aacompdlg`, `tar09_lowcompdlg` |
| 1134 | `TAR_10AAREVEALED` | Boolean | TRUE | `tar10_aacompdlg` (tar_m10aa) | `tar10_aacompdlg` (tar_m10aa) | Picks lines in `tar10_aacompdlg` |
| 1135 | `TAR_10ACREVEALED` | Boolean | TRUE | `tar10_accompdlg` (tar_m10ac) | `tar10_accompdlg` (tar_m10ac) | Picks lines in `tar10_accompdlg` |
| 1136 | `TAR_11AAREVEALED` | Boolean | TRUE | `tar11_aacompdlg` (tar_m11aa) | `tar11_aacompdlg` (tar_m11aa) | Picks lines in `tar11_aacompdlg` |
| 1162 | `TAR_STARTED` | Boolean | TRUE | script `k_pebn_pophawk` (tar_m02af) | script `k_pebn_pophawk` (tar_m02af) | **TRUE**: removes `carth` |
| 1164 | `TAR_RACEMOVIE` | Boolean | TRUE | script `heartbeat` (tar_m03mg) | script `heartbeat` (tar_m03mg) | **FALSE**: plays movie `01g` |

### Dantooine

171 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 3 | `DAN_PLANET_PLOT` | Number | 0, 2, 3 | `dan13_vandar` (danm13), `lev40_bast400` (lev_m40aa), `lev40_saul403` (lev_m40aa), script `test15`† (danm14aa) | `dan13_deesra` (danm13), `dan13_vandar` (danm13), `dan13_vrook` (danm13), `dan13_zhar` (danm13) and 11 more | **over 1**: sets `DAN_VANDARP_DONE`, `DAN_VROOKP_DONE`. **at least 2**: starts conversation. **3**: sets `MAN_TYVARKD_DONE`, `MAN_GONTOD_DONE`, `MAN_MERCD_DONE`. Picks lines in `man26_hulas`, `dan13_vrook`, `man26_gonto` and 6 more. See the value guide |
| 4 | `DAN_ROMANCE_PLOT` | Number | 0–7 | `dan13_ahlan` (danm13), `dan14_cutscene` (danm14ad), `dan16_nurik` (danm16), `dan16_rahasia` (danm16) and 2 more | `dan13_ahlan` (danm13), `dan13_belaya` (danm13), `dan13_crattis` (danm13), `dan13_vandar` (danm13) and 36 more | **over 0**: removes `dan13_ahlan`; gives XP; gives items `dan14_diary`. **3**: sets `DAN_BELAYAS_DONE`, `DAN_CRATISS_DONE`, `DAN_VANDARS_DONE` +2. **over 3**: sets `DAN_KARAL_DONE`. **4**: spawns `dan13_c869`, `dan13_elise`, `dan13_juhani` +4; sets `DAN_BELAYAS_DONE`, `DAN_CRATISS_DONE`, `DAN_VANDARS_DONE` +3. **7**: removes `dan14_mdroid`; sets `DAN_BELAYAS_DONE`, `DAN_VANDARS_DONE`, `DAN_CRATISS_DONE` +2. 3 more cases. Picks lines in `dan14_sdroid`, `dan13_vandar`, `dan14_mdroid` and 7 more. See the value guide |
| 5 | `DAN_JEDI_PLOT` | Number | 0–7 | `dan13_vandar` (danm13), `dan13_zhar` (danm13), `dan14_juhani` (danm14ac), script `k_pdan_14juh_d` (danm14ac) and 6 more | `dan13_belaya` (danm13), `dan13_crattis` (danm13), `dan13_deesra` (danm13), `dan13_dorak` (danm13) and 37 more | **0**: starts conversation; switches the controlled character; changes the party. **1**: starts conversation `carth`; changes the party; switches the controlled character. **at most 1**: changes the party; sets `DAN_CARTH_AT_JEDI`; repositions characters. **over 1**: starts conversation `k_hbas_dialog`; changes the party; sets `DAN_CRATISF_DONE`. **at most 4**: starts conversation `k_hbas_dialog`. 6 more cases. Picks lines in `dan13_deesra`, `dan13_vandar`, `dan14_bolook` and 14 more. See the value guide |
| 6 | `DAN_JUHANI_PLOT` | Number | 0–3 | `dan13_zhar` (danm13), `dan14_juhani` (danm14ac), script `k_pdan_14juh_d` (danm14ac), script `test1` (danm14aa) and 2 more | `dan13_belaya` (danm13), `dan13_juhani` (danm13), `dan13_tareelok` (danm13), `dan13_vandar` (danm13) and 22 more | **over 1**: sets `DAN_JEDI_PLOT`. **2**: starts conversation; switches the controlled character; changes the party. **under 2**: sets `DAN_RANDOM`. **3**: spawns `dan13_c869`, `dan13_elise`, `dan13_juhani` +4; sets `DAN_BELAYAJ_DONE`, `DAN_VANDARJ_DONE`, `DAN_JUHANI_DONE` +3. Picks lines in `lev40_carth`, `unk41_guide_dlg`, `dan13_vandar` and 10 more. See the value guide |
| 7 | `DAN_CASUS_PLOT` | Number | 0, 2, 3 | `dan14_sdroid` (danm14ad, danm16), `dan15_sdroid` (danm16), `dan16_nurik` (danm16), script `k_pdan_14b_itmaq` (danm14ab) and 3 more | `dan14_sdroid` (danm14ad, danm16), `dan15_sdroid` (danm16), `dan16_nurik` (danm16), `dan16_rahasia` (danm16) and 2 more | Picks lines in `dan16_nurik`, `dan14_sdroid`, `dan16_rahasia` and 1 more |
| 8 | `DAN_STARMAP_DONE` | Boolean | TRUE | `dan15_bastila` (danm15), script `test` (danm15), script `k_pdan_15_strmp`† (danm15) | `dan13_vandar` (danm13), `dan13_vrook` (danm13), `dan14_adam` (danm14aa), script `k_pdan_13_area` (danm13) and 6 more | **FALSE**: changes the party. **TRUE**: starts conversation; switches the controlled character; gives XP. Picks lines in `dan13_vandar`, `dan14_adam`, `dan13_vrook` |
| 9 | `DAN_JUHANI_DONE` | Boolean | TRUE | `dan13_juhani` (danm13), script `k_pdan_juhani20`† | `dan13_juhani` (danm13), script `k_pdan_juhani20`† | Picks lines in `dan13_juhani` |
| 10 | `DAN_VANDARJ_DONE` | Boolean | TRUE | `dan13_vandar` (danm13) | `dan13_vandar` (danm13) | Picks lines in `dan13_vandar` |
| 11 | `DAN_VANDARS_DONE` | Boolean | TRUE | `dan13_vandar` (danm13), script `k_pdan_romance22`†, script `k_pdan_romance23`†, script `k_pdan_romance24`† | `dan13_vandar` (danm13), script `k_pdan_romance22`†, script `k_pdan_romance23`†, script `k_pdan_romance24`† | Picks lines in `dan13_vandar` |
| 12 | `DAN_VANDARR_DONE` | Boolean | TRUE | `dan13_vandar` (danm13) | `dan13_vandar` (danm13), script `k_pdan_planet16`†, script `k_pdan_planet18`† (danm13) | **TRUE**: sets `DAN_VANDAR_DONE`. Picks lines in `dan13_vandar` |
| 13 | `DAN_ZHARJ_DONE` | Boolean | TRUE | `dan13_zhar` (danm13) | `dan13_zhar` (danm13), script `k_pdan_jedi12`† | Picks lines in `dan13_zhar` |
| 14 | `DAN_ZHARL_DONE` | Boolean | TRUE | `dan13_zhar` (danm13), script `k_pdan_jedi38`† | `dan13_belaya` (danm13), `dan13_deesra` (danm13), `dan13_zhar` (danm13), script `k_pdan_jedi12`† and 1 more | Picks lines in `dan13_deesra`, `dan13_zhar`, `dan13_belaya` |
| 15 | `DAN_CRATISJ_DONE` | Boolean | TRUE | `dan13_crattis` (danm13) | `dan13_crattis` (danm13) | Picks lines in `dan13_crattis` |
| 16 | `DAN_CRATISL_DONE` | Boolean | TRUE | `dan13_crattis` (danm13) | `dan13_crattis` (danm13) | Picks lines in `dan13_crattis` |
| 17 | `DAN_KARAL_DONE` | Boolean | TRUE | script `k_pdan_romance10`†, script `k_pdan_romance11`† | script `k_pdan_romance10`†, script `k_pdan_romance11`† | Only in scripts nothing runs |
| 18 | `DAN_AHLAN_DONE` | Boolean | TRUE | `dan14_mdroid` (danm14ab), script `k_pdan_romance26`† | `dan14_mdroid` (danm14ab), script `k_pdan_romance26`† | Picks lines in `dan14_mdroid` |
| 19 | `DAN_ESTATE_DONE` | Boolean | TRUE | `dan14_sdroid` (danm14ad, danm16), `dan15_sdroid` (danm16) | `dan14_sdroid` (danm14ad, danm16), `dan15_sdroid` (danm16) | Picks lines in `dan14_sdroid`, `dan15_sdroid` |
| 20 | `DAN_WHITE_DONE` | Boolean | TRUE | `dan15_compw` (danm15) | `dan15_compw` (danm15) | Picks lines in `dan15_compw` |
| 21 | `DAN_BLACK_DONE` | Boolean | TRUE | `dan15_compb` (danm15) | `dan15_compb` (danm15) | Picks lines in `dan15_compb` |
| 22 | `DAN_MEET_DONE` | Boolean | TRUE | `dan16_nurik` (danm16), `dan16_rahasia` (danm16) | – | Never read |
| 23 | `DAN_HATE_DONE` | Boolean | FALSE, TRUE | `dan16_nurik` (danm16), `dan16_rahasia` (danm16) | `dan16_rahasia` (danm16), script `k_pdan_romance16`† | Picks lines in `dan16_rahasia` |
| 24 | `DAN_SHEN_DONE` | Boolean | TRUE | `dan16_shen` (danm16) | `dan16_rahasia` (danm16) | Picks lines in `dan16_rahasia` |
| 25 | `DAN_LEAVE_DONE` | Boolean | TRUE | `dan16_shen` (danm16) | script `k_pdan_14d_area` (danm14ad), script `k_pman_scene01` (danm14ad), script `k_pdan_romance20`† | **TRUE**: spawns `dan14_rahasia`, `dan14_shen`; removes `pdan_swdroid`; starts conversation |
| 26 | `DAN_VISION_DONE` | Boolean | TRUE | `bastila` (danm13), `dan15_bastila` (danm15) | script `k_pdan_15_init01` (danm15) | **FALSE**: starts conversation `dan15_bastila`; gives XP; sets `DAN_BASTILA_ZONE` |
| 27 | `DAN_CRYSTAL_DONE` | Boolean | TRUE | `bastila` (danm13) | – | Never read |
| 28 | `DAN_PLAINS_DONE` | Boolean | TRUE | `bastila` (danm13), `carth` (danm13), script `k_pdan_planet05`† | – | Never read |
| 29 | `DAN_DOOR_DONE` | Boolean | TRUE | `bastila` (danm13), `dan15_bastila` (danm15), script `k_pdan_bastial05`† | – | Never read |
| 30 | `DAN_BELAYAS_DONE` | Boolean | TRUE | `dan13_belaya` (danm13), script `k_pdan_romance04`†, script `k_pdan_romance05`†, script `k_pdan_romance06`† | `dan13_belaya` (danm13), script `k_pdan_romance04`†, script `k_pdan_romance05`†, script `k_pdan_romance06`† | Picks lines in `dan13_belaya` |
| 31 | `DAN_BELAYAT_DONE` | Boolean | TRUE | `dan13_belaya` (danm13) | `dan13_belaya` (danm13) | Picks lines in `dan13_belaya` |
| 32 | `DAN_BELAYAJ_DONE` | Boolean | TRUE | `dan13_belaya` (danm13), script `k_pdan_belaya13`† (danm13), script `k_pdan_juhani02`† | `dan13_belaya` (danm13), script `k_pdan_juhani02`†, script `k_pdan_vandar07`† (danm13) | Picks lines in `dan13_belaya` |
| 33 | `DAN_DROID_DONE` | Boolean | – | – | – | **Unused** |
| 34 | `DAN_CRATISF_DONE` | Boolean | TRUE | `dan13_crattis` (danm13) | `dan13_crattis` (danm13) | Picks lines in `dan13_crattis` |
| 35 | `DAN_CRATISS_DONE` | Boolean | TRUE | `dan13_crattis` (danm13), script `k_pdan_romance07`†, script `k_pdan_romance08`†, script `k_pdan_romance09`† | `dan13_crattis` (danm13), script `k_pdan_romance07`†, script `k_pdan_romance08`†, script `k_pdan_romance09`† | Picks lines in `dan13_crattis` |
| 36 | `DAN_KARALF_DONE` | Boolean | TRUE | `dan13_karal` (danm13) | `dan13_karal` (danm13) | Picks lines in `dan13_karal` |
| 37 | `DAN_ESTATEC_DONE` | Boolean | TRUE | `dan14_sdroid` (danm14ad, danm16), `dan15_sdroid` (danm16) | `dan16_nurik` (danm16) | Picks lines in `dan16_nurik` |
| 38 | `DAN_JUHANIQ_DONE` | Boolean | TRUE | `dan13_zhar` (danm13), script `test1` (danm14aa) | `dan13_jdroid` (danm13), `dan13_zhar` (danm13), script `k_pdan_juhani15`† | Picks lines in `dan13_zhar`, `dan13_jdroid` |
| 39 | `DAN_COMMENT_DONE` | Boolean | TRUE | script `k_pdan_cander01`† | – | Only in scripts nothing runs |
| 40 | `DAN_DROIDS_DONE` | Boolean | TRUE | `carth` (danm13), script `k_pdan_cander02`† | – | Never read |
| 41 | `DAN_BODY_DONE` | Boolean | TRUE | script `k_pdan_cander03`† | – | Only in scripts nothing runs |
| 42 | `DAN_MISSC_DONE` | Boolean | TRUE | script `k_pdan_mission01`† | – | Only in scripts nothing runs |
| 43 | `DAN_MISSB_DONE` | Boolean | TRUE | script `k_pdan_mission02`† | – | Only in scripts nothing runs |
| 44 | `DAN_ZAALK_DONE` | Boolean | TRUE | script `k_pdan_jedi28`† | script `k_pdan_jedi28`† | Only in scripts nothing runs |
| 45 | `DAN_BELAYAM_DONE` | Boolean | TRUE | `dan13_belaya` (danm13) | `dan13_belaya` (danm13) | Picks lines in `dan13_belaya` |
| 46 | `DAN_MEETS_DONE` | Boolean | FALSE, TRUE | `dan16_shen` (danm16) | `dan16_shen` (danm16) | Picks lines in `dan16_shen` |
| 47 | `DAN_VANDARP_DONE` | Boolean | TRUE | `dan13_vandar` (danm13) | `dan13_vandar` (danm13) | Picks lines in `dan13_vandar` |
| 48 | `DAN_ZHARD_DONE` | Boolean | FALSE | script `k_pdan_jedi19`† | script `k_pdan_jedi31`† | Only in scripts nothing runs |
| 49 | `DAN_ZHARC_DONE` | Boolean | TRUE | script `k_pdan_jedi32`† | script `k_pdan_jedi32`† | Only in scripts nothing runs |
| 50 | `DAN_ZHARH_DONE` | Boolean | FALSE, TRUE | script `k_pdan_jedi16`†, script `k_pdan_jedi19`† | script `k_pdan_jedi14`†, script `k_pdan_jedi30`† | Only in scripts nothing runs |
| 51 | `DAN_VROOKJ_DONE` | Boolean | TRUE | `dan13_vrook` (danm13) | `dan13_vrook` (danm13) | Picks lines in `dan13_vrook` |
| 52 | `DAN_VROOKR_DONE` | Boolean | TRUE | script `k_pdan_planet14`† | script `k_pdan_planet14`† | Only in scripts nothing runs |
| 53 | `DAN_VROOKP_DONE` | Boolean | TRUE | `dan13_vrook` (danm13) | `dan13_vrook` (danm13) | Picks lines in `dan13_vrook` |
| 54 | `DAN_NEMOF_DONE` | Boolean | TRUE | `dan14_nemo` (danm14aa) | `dan14_nemo` (danm14aa) | Picks lines in `dan14_nemo` |
| 55 | `DAN_NEMOJ_DONE` | Boolean | TRUE | `dan14_nemo` (danm14aa) | `dan14_nemo` (danm14aa) | Picks lines in `dan14_nemo` |
| 56 | `DAN_NEMOR_DONE` | Boolean | TRUE | script `k_pdan_romance38`†, script `k_pdan_romance39`†, script `k_pdan_romance40`† | script `k_pdan_romance38`†, script `k_pdan_romance39`†, script `k_pdan_romance40`† | Only in scripts nothing runs |
| 57 | `DAN_CRATISI_DONE` | Boolean | TRUE | `dan13_crattis` (danm13) | `dan13_crattis` (danm13) | Picks lines in `dan13_crattis` |
| 58 | `DAN_SOLD_DONE` | Boolean | – | – | script `k_pdan_jedi11`† | Only in scripts nothing runs |
| 59 | `DAN_EGGS_DONE` | Boolean | – | – | script `k_pdan_jedi15`† | Only in scripts nothing runs |
| 60 | `DAN_GARF_DONE` | Boolean | TRUE | `dan14_settlerm` (danm14aa) | `dan14_settlerm` (danm14aa), script `k_pdan_init_gar` (danm14aa) | **FALSE**: starts conversation; switches the controlled character; starts or stops a fight. Picks lines in `dan14_settlerm` |
| 61 | `DAN_GARL_DONE` | Boolean | TRUE | `dan14_settlerm` (danm14aa) | `dan14_settlerf` (danm14aa), script `k_pdan_14a_area` (danm14aa) | **FALSE**: spawns `dan13_yuthura`, `dan13_zzshari`, `dan14_c8692` +3; removes `dan14_settlerf`, `dan14_settlerm`. Picks lines in `dan14_settlerf` |
| 62 | `DAN_BASTILA_ZONE` | Number | 0, 1, 4–6, 10 | `bastila` (danm13), `dan15_bastila` (danm15), script `k_pdan_15_init01` (danm15), script `k_pdan_door02` (danm15) and 6 more | `bastila` (danm13), `dan15_bastila` (danm15), script `k_pdan_bastial05`† | **1**: sets `DAN_PLAINS_DONE`. **2**: sets `DAN_CRYSTAL_DONE`. **4**: sets `DAN_VISION_DONE`. **5**: sets `DAN_DOOR_DONE`. Picks lines in `bastila`, `dan15_bastila` |
| 63 | `DAN_CANDER_ZONE` | Number | 0 | script `k_pdan_cander01`†, script `k_pdan_cander02`†, script `k_pdan_cander03`† | script `k_pdan_cander01`†, script `k_pdan_cander02`†, script `k_pdan_cander03`† | **1**: sets `DAN_COMMENT_DONE`. **2**: sets `DAN_DROIDS_DONE`. **3**: sets `DAN_BODY_DONE`. Only in scripts nothing runs |
| 64 | `DAN_CARTH_ZONE` | Number | 0, 2–4 | `bastila` (danm13), `carth` (danm13), script `k_pdan_npcint01` (danm14aa), script `k_pdan_trig1301` (danm13) and 1 more | `bastila` (danm13), `carth` (danm13), script `k_pdan_carth04`† | **1**: sets `DAN_DOOR_DONE`. **2**: sets `DAN_PLAINS_DONE`. **3**: sets `DAN_DROIDS_DONE`. Picks lines in `carth`, `bastila` |
| 65 | `DAN_MISSION_ZONE` | Number | 0 | script `k_pdan_mission01`†, script `k_pdan_mission02`† | script `k_pdan_mission01`†, script `k_pdan_mission02`† | **1**: sets `DAN_MISSC_DONE`. **2**: sets `DAN_MISSB_DONE`. Only in scripts nothing runs |
| 66 | `DAN_ZAALBAR_ZONE` | Number | – | – | script `k_pdan_jedi28`† | **1**: sets `DAN_ZAALK_DONE`. Only in scripts nothing runs |
| 67 | `DAN_RANDOM` | Number | random | script `k_pdan_random21`† (danm14aa), script `k_pdan_random22`† (danm14aa), script `k_pdan_random23`† (danm14aa), script `k_pdan_random24`† (danm14aa) and 16 more | script `k_pdan_random21`† (danm14aa), script `k_pdan_random22`† (danm14aa), script `k_pdan_random23`† (danm14aa), script `k_pdan_random24`† (danm14aa) and 16 more | Only in scripts nothing runs |
| 224 | `DAN_VROOKB_DONE` | Boolean | TRUE | `dan13_vrook` (danm13) | `dan13_vrook` (danm13) | Picks lines in `dan13_vrook` |
| 225 | `DAN_NEMOB_DONE` | Boolean | – | – | `dan13_vrook` (danm13) | **TRUE**: sets `DAN_VROOKB_DONE`. Picks lines in `dan13_vrook`. Never set: always 0 |
| 226 | `DAN_VANDARM_DONE` | Boolean | TRUE | `dan13_vandar` (danm13) | `dan13_vandar` (danm13) | Picks lines in `dan13_vandar` |
| 274 | `DAN_DIARY_DONE` | Boolean | TRUE | script `k_pdan_14b_itmaq` (danm14ab) | script `k_pdan_14b_area` (danm14ab) | **FALSE**: gives XP |
| 291 | `DAN_JUHANI_ANGER` | Number | 7, 8, counts down, counts up | script `k_pdan_anger01`†, script `k_pdan_anger02`†, script `k_pdan_anger03`†, script `k_pdan_anger04`† and 1 more | script `k_pdan_anger02`†, script `k_pdan_anger03`†, script `k_pdan_anger04`†, script `k_pdan_anger08`† and 11 more | **5**: sets `DAN_ANGER5_DONE`. **6**: sets `DAN_ANGER6_DONE`. **7**: sets `DAN_ANGER7_DONE`. Only in scripts nothing runs |
| 292 | `DAN_LIEM_DONE` | Boolean | – | – | script `k_pdan_anger06`† | Only in scripts nothing runs |
| 293 | `DAN_LIED_DONE` | Boolean | – | – | script `k_pdan_anger07`† | Only in scripts nothing runs |
| 294 | `DAN_ANGER5_DONE` | Boolean | TRUE | script `k_pdan_anger17`† | script `k_pdan_anger17`† | Only in scripts nothing runs |
| 295 | `DAN_ANGER6_DONE` | Boolean | TRUE | script `k_pdan_anger18`† | script `k_pdan_anger18`† | Only in scripts nothing runs |
| 296 | `DAN_ANGER7_DONE` | Boolean | TRUE | script `k_pdan_anger19`† | script `k_pdan_anger19`† | Only in scripts nothing runs |
| 303 | `DAN_VANDARF_DONE` | Boolean | – | – | – | **Unused** |
| 307 | `DAN_BASTM_DONE` | Boolean | – | – | script `k_pdan_13_area` (danm13), script `k_pdan_trig1306` (danm13) | **FALSE**: starts conversation; sets `DAN_BASTILA_ZONE`; repositions characters. Never set: always 0 |
| 310 | `DAN_VANDAR_DONE` | Boolean | TRUE | script `k_pdan_planet18`† (danm13) | script `k_pdan_trig1303` (danm13), script `k_pdan_planet18`† (danm13) | **FALSE**: starts conversation; switches the controlled character; gives XP |
| 317 | `DAN_MAND_STATE` | Number | 1, counts up | `dan14_jon` (danm14aa), script `k_pdan_mand51`, script `k_pdan_mand54` (danm14ac), script `k_pdan_mand55` (danm14ab) | `dan13_crattis` (danm13), `dan13_karal` (danm13), `dan13_tareelok` (danm13), `dan13_vandar` (danm13) and 12 more | **over 1**: gives items. **4**: spawns `dan14_sherruk`, `dan14ac_duros03`, `dan14ac_duros04` +2; starts conversation; gives XP. **under 5**: spawns `dan13_yuthura`, `dan13_zzshari`, `dan14_c8692` +3; removes `dan14_settlerf`, `dan14_settlerm`; gives items. Picks lines in `dan13_karal`, `dan14_jon`, `dan13_crattis` and 6 more |
| 321 | `DAN_JON_STATE` | Number | 1–3 | `dan14_jon` (danm14aa) | `dan14_jon` (danm14aa), `dan14_settlerm` (danm14aa) | Picks lines in `dan14_jon`, `dan14_settlerm` |
| 324 | `DAN_JUHANIF_DONE` | Boolean | TRUE | `dan14_juhani` (danm14ac) | `dan14_juhani` (danm14ac) | Picks lines in `dan14_juhani` |
| 326 | `DAN_ELISEF_DONE` | Boolean | TRUE | `dan14_elise` (danm14aa) | `dan14_elise` (danm14aa) | Picks lines in `dan14_elise` |
| 327 | `DAN_ELISE_PLOT` | Number | 1–6 | `dan14_c869` (danm14ad), `dan14_elise` (danm14aa), script `k_pdan_elise10` (danm13), script `k_pdan_droid03`† and 1 more | `dan13_elise` (danm13), `dan14_elise` (danm14aa), script `k_pdan_13_area` (danm13), script `k_pdan_14a_area` (danm14aa) and 2 more | **1**: spawns `dan14_c869`; gives XP; switches encounters. **4**: spawns `dan13_c869`, `dan13_elise`, `dan13_juhani` +10; sets `DAN_ELISE_COMPOUND`. **5**: spawns `dan13_c869`, `dan13_elise`, `dan13_juhani` +10; sets `DAN_ELISE_COMPOUND`. **at least 6**: spawns `dan13_c869`, `dan13_elise`, `dan13_juhani` +10; removes `dan14_elise`, `dan14aa_speeder`. Picks lines in `dan14_elise`, `dan13_elise`. See the value guide |
| 364 | `DAN_ELISEH_DONE` | Boolean | TRUE | `dan14_elise` (danm14aa) | `dan14_elise` (danm14aa) | Picks lines in `dan14_elise` |
| 379 | `DAN_BOLOOKF_DONE` | Boolean | TRUE | `dan14_bolook` (danm14ac), script `k_pdan_murder01`†, script `k_pdan_murder02`† | `dan14_bolook` (danm14ac), script `k_pdan_murder01`†, script `k_pdan_murder02`† | Picks lines in `dan14_bolook` |
| 380 | `DAN_HAND_STATE` | Number | 1–6 | script `k_pdan_murder47`†, script `k_pdan_murder48`†, script `k_pdan_murder49`†, script `k_pdan_murder50`† and 2 more | script `k_pdan_murder03`†, script `k_pdan_murder04`†, script `k_pdan_murder14`†, script `k_pdan_murder15`† and 11 more | **1**: sets `DAN_IDROID_STATE`. **2**: sets `DAN_IDROID_STATE`. **3**: sets `DAN_IDROID_STATE`. **4**: sets `DAN_IDROID_STATE`. **5**: sets `DAN_IDROID_STATE`. 1 more cases. Only in scripts nothing runs |
| 381 | `DAN_RICK_STATE` | Number | 1–6 | script `k_pdan_murder30`†, script `k_pdan_murder31`†, script `k_pdan_murder32`†, script `k_pdan_murder33`† and 2 more | script `k_pdan_murder03`†, script `k_pdan_murder14`†, script `k_pdan_murder15`†, script `k_pdan_murder16`† and 10 more | **1**: sets `DAN_IDROID_STATE`. **2**: sets `DAN_IDROID_STATE`. **3**: sets `DAN_IDROID_STATE`. **4**: sets `DAN_IDROID_STATE`. **5**: sets `DAN_IDROID_STATE`. 1 more cases. Only in scripts nothing runs |
| 382 | `DAN_BOLOOK_STATE` | Number | 0–6 | `dan14_bolook` (danm14ac), script `k_pdan_murder05`†, script `k_pdan_murder09`†, script `k_pdan_murder11`† | `dan14_bolook` (danm14ac), `dan14_handon` (danm14ac), `dan14_idroid` (danm14ac), `dan14_rickard` (danm14ac) and 4 more | Picks lines in `dan14_idroid`, `dan14_bolook`, `dan14_handon` and 1 more |
| 383 | `DAN_IDROID_STATE` | Number | 1–6 | script `k_pdan_murder39`†, script `k_pdan_murder40`†, script `k_pdan_murder41`†, script `k_pdan_murder42`† and 3 more | script `k_pdan_murder04`†, script `k_pdan_murder15`†, script `k_pdan_murder16`†, script `k_pdan_murder17`† and 14 more | **4**: sets `DAN_IDROIDB_DONE`. Only in scripts nothing runs |
| 385 | `DAN_HANDONF_DONE` | Boolean | TRUE | `dan14_handon` (danm14ac) | `dan14_bolook` (danm14ac), `dan14_handon` (danm14ac) | Picks lines in `dan14_bolook`, `dan14_handon` |
| 386 | `DAN_RICKARDF_DONE` | Boolean | TRUE | `dan14_rickard` (danm14ac) | `dan14_bolook` (danm14ac), `dan14_rickard` (danm14ac) | Picks lines in `dan14_bolook`, `dan14_rickard` |
| 387 | `DAN_IDROIDF_DONE` | Boolean | TRUE | `dan14_idroid` (danm14ac) | `dan14_idroid` (danm14ac) | Picks lines in `dan14_idroid` |
| 388 | `DAN_IDROIDB_DONE` | Boolean | TRUE | script `k_pdan_murder45`† | `dan14_bolook` (danm14ac), script `k_pdan_murder26`†, script `k_pdan_murder45`† | Picks lines in `dan14_bolook` |
| 390 | `DAN_LOCATION` | Number | 1 | script `temp_transition1` (danm14ab) | – | Never read |
| 410 | `DAN_HANDONG_DONE` | Boolean | TRUE | script `k_pdan_murder53`† | script `k_pdan_murder18`†, script `k_pdan_murder53`†, script `k_pdan_murder71`† | Only in scripts nothing runs |
| 557 | `DAN_BOLOOK_ANGER` | Number | counts up | `dan14_bolook` (danm14ac) | `dan14_bolook` (danm14ac) |  |
| 558 | `DAN_BOLOOK_PERS` | Boolean | FALSE, TRUE | `dan14_bolook` (danm14ac), script `k_pdan_murder73`† | `dan14_bolook` (danm14ac) | Picks lines in `dan14_bolook` |
| 570 | `DAN_JEDI_CODE` | Boolean | TRUE | `dan13_zhar` (danm13) | `dan13_belaya` (danm13), `dan13_deesra` (danm13), `dan13_dorak` (danm13), `dan13_vandar` (danm13) and 1 more | Picks lines in `dan13_deesra`, `dan13_dorak`, `dan13_vandar` and 2 more |
| 576 | `DAN_SAND_REFUSE` | Boolean | TRUE | `dan16_nurik` (danm16) | `dan14_sdroid` (danm14ad, danm16), `dan15_sdroid` (danm16), script `k_pdan_14b_area` (danm14ab), script `k_pdan_14d_area` (danm14ad) | **FALSE**: gives XP. **TRUE**: removes `dan14aa_casus`, `dan14_sdroid`. Picks lines in `dan14_sdroid`, `dan15_sdroid` |
| 594 | `DAN_ELISE_TOLD` | Boolean | TRUE | `dan14_elise` (danm14aa) | – | Never read |
| 596 | `DAN_ZHARR_DONE` | Boolean | TRUE | `dan13_zhar` (danm13) | `dan13_zhar` (danm13) | Picks lines in `dan13_zhar` |
| 597 | `DAN_VROOKS_DONE` | Boolean | TRUE | `dan13_vrook` (danm13) | `dan13_vrook` (danm13) | Picks lines in `dan13_vrook` |
| 601 | `Dan_RakDroid_Forge` | Boolean | TRUE | `dan15_ancientdrd` (danm15) | `dan15_ancientdrd` (danm15) | Picks lines in `dan15_ancientdrd` |
| 602 | `Dan_RakDroid_Time` | Boolean | TRUE | `dan15_ancientdrd` (danm15) | `dan15_ancientdrd` (danm15) | Picks lines in `dan15_ancientdrd` |
| 603 | `Dan_RakDroid_Build` | Boolean | TRUE | `dan15_ancientdrd` (danm15) | `dan15_ancientdrd` (danm15) | Picks lines in `dan15_ancientdrd` |
| 607 | `DAN_RUINS_GONE` | Boolean | TRUE | `dan13_vandar` (danm13) | `dan14_adam` (danm14aa), script `k_pdan_14a_area` (danm14aa) | **TRUE**: removes `dan14_nemo`; opens or locks doors. Picks lines in `dan14_adam` |
| 638 | `Dan_DorakHistory` | Number | counts up | `dan13_dorak` (danm13) | `dan13_dorak` (danm13), script `k_pdan_dorak_d` (danm13), script `k_pdan_hist1-4`† (danm13) | **0**: starts conversation; gives XP. Picks lines in `dan13_dorak` |
| 640 | `DAN_LIFE_DONE` | Boolean | TRUE | `dan15_compb` (danm15) | `dan15_compb` (danm15), `dan15_compw` (danm15), script `dan15_opendoor` (danm15), script `k_pdan_door1504` (danm15) | **TRUE**: opens or locks doors; harms characters. Picks lines in `dan15_compb` |
| 641 | `DAN_DEATH_DONE` | Boolean | TRUE | `dan15_compw` (danm15) | `dan15_compb` (danm15), `dan15_compw` (danm15), script `dan15_opendoor` (danm15), script `k_pdan_door1504` (danm15) | **TRUE**: opens or locks doors; harms characters. Picks lines in `dan15_compw` |
| 652 | `DAN_JUHANI_STATE` | Number | 1, 2 | `dan14_juhani` (danm14ac) | `dan14_juhani` (danm14ac) | Picks lines in `dan14_juhani` |
| 664 | `DAN_KARALK_DONE` | Boolean | TRUE | `dan13_karal` (danm13) | `dan13_karal` (danm13) | Picks lines in `dan13_karal` |
| 665 | `DAN_KARALC_DONE` | Boolean | TRUE | `dan13_karal` (danm13) | `dan13_karal` (danm13) | Picks lines in `dan13_karal` |
| 666 | `DAN_KARALS_DONE` | Boolean | TRUE | `dan13_karal` (danm13) | `dan13_karal` (danm13) | Picks lines in `dan13_karal` |
| 667 | `DAN_CRATISC_DONE` | Boolean | TRUE | `dan13_crattis` (danm13) | `dan13_crattis` (danm13) | Picks lines in `dan13_crattis` |
| 668 | `DAN_CRATISK_DONE` | Boolean | TRUE | `dan13_crattis` (danm13) | `dan13_crattis` (danm13) | Picks lines in `dan13_crattis` |
| 671 | `DAN_VANDARB_DONE` | Boolean | TRUE | `dan13_vandar` (danm13) | `dan13_vandar` (danm13) | Picks lines in `dan13_vandar` |
| 672 | `DAN_VROOKBB_DONE` | Boolean | TRUE | `dan13_vrook` (danm13) | `dan13_vrook` (danm13) | Picks lines in `dan13_vrook` |
| 702 | `DAN_DORAK_DONE` | Boolean | FALSE, TRUE | `dan13_dorak` (danm13), `dan13_zhar` (danm13) | `dan13_dorak` (danm13), `dan13_zhar` (danm13) | Picks lines in `dan13_dorak`, `dan13_zhar` |
| 703 | `DAN_PATH_STATE` | Number | 1–3 | `dan13_dorak` (danm13) | `dan13_dorak` (danm13), `dan13_zhar` (danm13) | **over 0**: gives items `g_w_lghtsbr01`, `g_w_lghtsbr03`, `g_w_lghtsbr04`. **1**: gives items `g_w_lghtsbr01`. **2**: gives items `g_w_lghtsbr04`. **3**: gives items `g_w_lghtsbr03`. Picks lines in `dan13_dorak` |
| 704 | `DAN_BLUE_STATE` | Number | 0, counts up | `dan13_dorak` (danm13) | `dan13_dorak` (danm13) | **other checks**: sets `DAN_PATH_STATE` |
| 705 | `DAN_YELLOW_STATE` | Number | 0, counts up | `dan13_dorak` (danm13) | `dan13_dorak` (danm13) | **other checks**: sets `DAN_PATH_STATE` |
| 706 | `DAN_GREEN_STATE` | Number | 0, counts up | `dan13_dorak` (danm13) | `dan13_dorak` (danm13) | **other checks**: sets `DAN_PATH_STATE` |
| 709 | `DAN_SABER_DONE` | Boolean | FALSE, TRUE | `dan13_dorak` (danm13), `dan13_zhar` (danm13) | `dan13_zhar` (danm13) | Picks lines in `dan13_zhar` |
| 714 | `DAN_ELISE_COMPOUND` | Boolean | TRUE | `dan14_elise` (danm14aa) | script `k_pdan_13_area` (danm13), script `k_pdan_14a_area` (danm14aa) | **TRUE**: spawns `dan13_c869`, `dan13_elise`, `dan13_juhani` +10; removes `dan14_elise`, `dan14aa_speeder` |
| 735 | `DAN_TEMP` | Boolean | FALSE, TRUE | script `k_pdan_temp01` (danm13), script `k_pdan_temp02`† (danm13) | script `k_pdan_temp02`† (danm13) |  |
| 739 | `DAN_TEMP2` | Boolean | TRUE | `dan13_zhar` (danm13) | `dan13_zhar` (danm13) | Picks lines in `dan13_zhar` |
| 779 | `DAN_NSENT` | Boolean | TRUE | `dan16_comp1` (danm16), `dan16_comp` (danm16) | `dan16_comp1` (danm16), `dan16_comp` (danm16) | **FALSE**: turns hostile `dan16_room1`, `dan16_room2`, `dan16_room3` +2. **TRUE**: changes sides `dan16_room1`, `dan16_room2`, `dan16_room3` +2; starts or stops a fight. Picks lines in `dan16_comp1`, `dan16_comp` |
| 780 | `DAN_SSENT` | Boolean | TRUE | `dan16_comp2` (danm16), `dan16_comp` (danm16) | `dan16_comp2` (danm16), `dan16_comp` (danm16) | **FALSE**: turns hostile `dan16_room1`, `dan16_room2`, `dan16_room3` +2. **TRUE**: changes sides `dan16_room1`, `dan16_room2`, `dan16_room3` +2; starts or stops a fight. Picks lines in `dan16_comp2`, `dan16_comp` |
| 781 | `DAN_CONDUIT1` | Boolean | – | – | `dan16_comp1` (danm16) | Picks lines in `dan16_comp1`. Never set: always 0 |
| 782 | `DAN_CONDUIT2` | Boolean | – | – | `dan16_comp2` (danm16) | Picks lines in `dan16_comp2`. Never set: always 0 |
| 806 | `DAN_CARTH_AT_JEDI` | Boolean | FALSE, TRUE | `carth` (danm13), script `k_pdan_13_load` (danm13) | `k_hcar_dialog`, script `k_pdan_13_load` (danm13), script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4), script `where_is_carth` (danm13) | **FALSE**: changes the party; repositions characters. Picks lines in `k_hcar_dialog` |
| 807 | `DAN_BASTILA_AT_JEDI` | Boolean | FALSE, TRUE | `dan13_vandar` (danm13), script `k_pdan_13_load` (danm13) | `k_hbas_dialog`, script `k_pdan_13_load` (danm13), script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) | **FALSE**: changes the party. Picks lines in `k_hbas_dialog` |
| 822 | `DAN_JUHANI_JOINED` | Boolean | TRUE | `dan13_vandar` (danm13) | script `k_pdan_13_area` (danm13) | **FALSE**: spawns `dan13_c869`, `dan13_elise`, `dan13_juhani` +4 |
| 823 | `DAN_ZHAR_TRAIN` | Boolean | FALSE, TRUE | `dan13_zhar` (danm13), script `k_pdan_zhar_d` (danm13) | `dan13_zhar` (danm13) | Picks lines in `dan13_zhar` |
| 840 | `DAN_EXTRA_XP` | Number | 0 | `dan13_dorak` (danm13) | `dan13_dorak` (danm13) |  |
| 843 | `DAN_EXTRA_XP2` | Number | 0 | `dan13_dorak` (danm13) | `dan13_dorak` (danm13) |  |
| 858 | `DAN_RAHA_AGREE` | Boolean | TRUE | `dan16_rahasia` (danm16) | `dan16_shen` (danm16) | Picks lines in `dan16_shen` |
| 864 | `DAN_EXTRA` | Boolean | – | – | `dan13_dorak` (danm13) | **TRUE**: gives XP. Never set: always 0 |
| 879 | `DAN_STUNT00` | Boolean | FALSE, TRUE | `cut00_convers` (stunt_00), `dan13_zhar` (danm13) | `cut00_convers` (stunt_00) | **FALSE**: moves the player to `ebo_m12aa`; sets `K_CURRENT_PLANET`. **TRUE**: moves the player to `Danm13` |
| 883 | `Dan_Speeder` | Boolean | TRUE | `dan14_idroid` (danm14ac) | `dan14_bolook` (danm14ac), `dan14_handon` (danm14ac) | Picks lines in `dan14_handon`, `dan14_bolook` |
| 884 | `Dan_wife` | Boolean | TRUE | `dan14_handon` (danm14ac) | `dan14_bolook` (danm14ac), `dan14_handon` (danm14ac) | Picks lines in `dan14_handon`, `dan14_bolook` |
| 885 | `Dan_Cheat` | Boolean | TRUE | `dan14_idroid` (danm14ac) | `dan14_bolook` (danm14ac), `dan14_rickard` (danm14ac) | Picks lines in `dan14_bolook`, `dan14_rickard` |
| 886 | `Dan_rickaccuse` | Boolean | TRUE | `dan14_bolook` (danm14ac) | `dan14_bolook` (danm14ac) | Picks lines in `dan14_bolook` |
| 887 | `Dan_handaccuse` | Boolean | TRUE | `dan14_bolook` (danm14ac) | `dan14_bolook` (danm14ac) | Picks lines in `dan14_bolook` |
| 888 | `Dan_Blaster` | Boolean | TRUE | `dan14_handon` (danm14ac) | `dan14_bolook` (danm14ac), `dan14_idroid` (danm14ac) | Picks lines in `dan14_idroid`, `dan14_bolook` |
| 889 | `Dan_stolen` | Boolean | TRUE | `dan14_idroid` (danm14ac) | `dan14_bolook` (danm14ac) | Picks lines in `dan14_bolook` |
| 890 | `Dan_blood` | Boolean | TRUE | `dan14_idroid` (danm14ac) | `dan14_bolook` (danm14ac) | Picks lines in `dan14_bolook` |
| 891 | `Dan_notvictim` | Boolean | TRUE | `dan14_idroid` (danm14ac), `dan14_rickard` (danm14ac) | `dan14_bolook` (danm14ac) | Picks lines in `dan14_bolook` |
| 892 | `Dan_Rickrelate` | Boolean | TRUE | `dan14_idroid` (danm14ac), `dan14_rickard` (danm14ac) | `dan14_bolook` (danm14ac) | Picks lines in `dan14_bolook` |
| 893 | `Dan_handrelate` | Boolean | TRUE | `dan14_handon` (danm14ac), `dan14_idroid` (danm14ac) | `dan14_bolook` (danm14ac), `dan14_handon` (danm14ac) | Picks lines in `dan14_handon`, `dan14_bolook` |
| 903 | `DAN_BOLOOK_WEST` | Boolean | TRUE | script `k_pdan_trigmurd1` (danm14ac) | `dan14_bolook` (danm14ac) | **TRUE**: sets `DAN_BOLOOKF_DONE`. Picks lines in `dan14_bolook` |
| 904 | `DAN_SOL_DONE` | Boolean | TRUE | `dan13_solaa` (danm13) | `dan13_solaa` (danm13) | Picks lines in `dan13_solaa` |
| 906 | `DAN_SOLAA_NUM` | Number | counts up | script `k_pdan_solaaend` (danm13) | `dan13_solaa` (danm13), script `k_pdan_solaaend` (danm13) | Picks lines in `dan13_solaa` |
| 911 | `DAN_TAREEJ_DONE` | Boolean | – | – | – | **Unused** |
| 914 | `DAN_CORT_START` | Boolean | TRUE | `k_player_dialog` (danm13) | – | Never read |
| 935 | `DAN_TEST_ARMOR` | Boolean | – | – | – | **Unused** |
| 1031 | `DAN_CSENT` | Boolean | TRUE | `dan16_comp` (danm16) | `dan16_comp` (danm16) | **FALSE**: turns hostile `dan16_room1`, `dan16_room2`, `dan16_room3` +2. **TRUE**: changes sides `dan16_room1`, `dan16_room2`, `dan16_room3` +2; starts or stops a fight. Picks lines in `dan16_comp` |
| 1032 | `DAN_TSENT` | Boolean | TRUE | `dan16_comp` (danm16) | `dan16_comp` (danm16) | **FALSE**: turns hostile `dan16_room1`, `dan16_room2`, `dan16_room3` +2. **TRUE**: changes sides `dan16_room1`, `dan16_room2`, `dan16_room3` +2; starts or stops a fight. Picks lines in `dan16_comp` |
| 1033 | `DAN_RSENT` | Boolean | TRUE | `dan16_comp` (danm16) | `dan16_comp` (danm16) | **FALSE**: turns hostile `dan16_room1`, `dan16_room2`, `dan16_room3` +2. **TRUE**: changes sides `dan16_room1`, `dan16_room2`, `dan16_room3` +2; starts or stops a fight. Picks lines in `dan16_comp` |
| 1034 | `DAN_SC` | Boolean | TRUE | `dan16_comp` (danm16) | `dan16_comp` (danm16) | Picks lines in `dan16_comp` |
| 1035 | `DAN_CS` | Boolean | TRUE | `dan16_comp` (danm16) | `dan16_comp` (danm16) | Picks lines in `dan16_comp` |
| 1036 | `DAN_ST` | Boolean | TRUE | `dan16_comp` (danm16) | `dan16_comp` (danm16) | Picks lines in `dan16_comp` |
| 1037 | `DAN_RE` | Boolean | TRUE | `dan16_comp` (danm16) | `dan16_comp` (danm16) | Picks lines in `dan16_comp` |
| 1060 | `DAN_JUHANI_FIGHT` | Boolean | FALSE, TRUE | script `k_pdan_14juh_d` (danm14ac), script `k_pdan_juhani27` (danm14ac) | script `k_dan_death` (danm14ac) |  |
| 1083 | `Dan_FalseAccuse` | Boolean | TRUE | `dan14_bolook` (danm14ac) | `dan14_bolook` (danm14ac) | Picks lines in `dan14_bolook` |
| 1100 | `DAN_CARTH_BACKUP` | Boolean | TRUE | `carth` (danm13) | script `k_pdan_13_load` (danm13) | **FALSE**: changes the party; sets `DAN_CARTH_AT_JEDI`; repositions characters |
| 1103 | `Dan_Deesra` | Boolean | TRUE | `dan13_deesra` (danm13) | `dan13_deesra` (danm13) | Picks lines in `dan13_deesra` |
| 1145 | `DAN_AREA1` | Boolean | TRUE | `dan16_comp` (danm16), `k_pman_comp01` (danm16) | `dan16_comp` (danm16), `k_pman_comp01` (danm16) | Picks lines in `dan16_comp`, `k_pman_comp01` |
| 1160 | `DAN_BELAYA_DEFECT` | Boolean | TRUE | `dan13_belaya` (danm13) | script `k33b_openacademy` (korr_m33ab), script `k_pkor_trgspnbly` (korr_m33ab) | **TRUE**: spawns `kor33b_belaya`; gives XP |
| 1175 | `DAN_RAHASHIA_DARK` | Number | – | – | – | Only used with [the wrong command](#wrong-command-for-the-type) |
| 1176 | `DAN_RAHASHIA_LIGHT` | Boolean | TRUE | `dan16_rahasia` (danm16) | `dan16_rahasia` (danm16) | **FALSE**: shifts alignment |

### Ebon Hawk

38 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 490 | `Ebo_Jolee` | Boolean | TRUE | `ebo_carth` (ebo_m40ad), script `k_pebo_joleex` (ebo_m12aa, ebo_m41aa) | `ebo_carth` (ebo_m40ad), script `k_pebo_jolee` (ebo_m12aa, ebo_m41aa) | Picks lines in `ebo_carth` |
| 491 | `Ebo_Canderous` | Boolean | TRUE | `ebo_carth` (ebo_m40ad), script `k_pebo_candx` (ebo_m12aa, ebo_m41aa) | `ebo_carth` (ebo_m40ad), script `k_pebo_cand` (ebo_m12aa, ebo_m41aa) | Picks lines in `ebo_carth` |
| 492 | `Ebo_HK47` | Boolean | TRUE | `ebo_carth` (ebo_m40ad), script `k_pebo_hk47x` (ebo_m12aa, ebo_m41aa) | `ebo_carth` (ebo_m40ad), script `k_pebo_hk47` (ebo_m12aa, ebo_m41aa) | Picks lines in `ebo_carth` |
| 493 | `Ebo_T3M4` | Boolean | TRUE | `ebo_carth` (ebo_m40ad), script `k_pebo_t3m4x` (ebo_m12aa, ebo_m41aa) | `ebo_carth` (ebo_m40ad), script `k_pebo_t3m4` (ebo_m12aa, ebo_m41aa) | Picks lines in `ebo_carth` |
| 552 | `Ebon_Vision` | Number | 1, 2, 99 | `ebo_bast_vision` (ebo_m12aa), script `k_ebn_vision1x` (ebo_m41aa), script `k_ebn_vision2x` (ebo_m41aa), script `k_ebn_vision99x` (ebo_m41aa) | `ebn12_galaxymap` (ebo_m12aa), `ebo_bast_vision` (ebo_m12aa), `k_hbas_dialog`, `stunt12` (stunt_12) and 9 more | Picks lines in `ebo_bast_vision`, `k_hbas_dialog` |
| 713 | `Ebn_Bast_ForceTalk` | Number | 1, 3, 99 | `k_hbas_dialog`, script `k_pebn_basttalk2` (ebo_m12aa), script `k_pebn_basttalk` (ebo_m41aa) | `k_hbas_dialog` | Picks lines in `k_hbas_dialog` |
| 718 | `EBO_SASHA_PLOT` | Number | 2–4 | `ebo46_sasha` (ebo_m12aa), script `k_ebo_sasha40x` (danm13), script `k_pebo_sasha01` (danm13), script `k_pebo_sasha02` (danm13) and 1 more | `ebo46_lurarka` (danm13), `ebo46_sasha` (ebo_m12aa), `k_hbas_dialog`, `k_hcan_dialog` and 11 more | Picks lines in `ebo46_lurarka`, `k_hcar_dialog`, `k_hbas_dialog` and 7 more |
| 720 | `EBO_SASHA_NAME` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_sashaname` (danm13) | `ebo46_lurarka` (danm13), `ebo46_sasha` (ebo_m12aa), script `k_pebo_lurarka01` (ebo_m12aa), script `k_pebo_lurarka02` (ebo_m12aa) and 5 more | Picks lines in `ebo46_sasha`, `ebo46_lurarka` |
| 721 | `EBO_SASH_LANG` | Boolean | – | – | – | **Unused** |
| 722 | `EBO_SASHA_MANLOREY` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_manlorey` (danm13) | `ebo46_lurarka` (danm13), `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13) and 10 more | Picks lines in `ebo46_sasha`, `ebo46_lurarka` |
| 723 | `EBO_SASHA_STORY` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_story` (danm13) | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 9 more | Picks lines in `ebo46_sasha` |
| 724 | `EBO_SASHA_SEENOW` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_seenow` (danm13) | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 10 more | Picks lines in `ebo46_sasha` |
| 725 | `EBO_SASHA_STARBIG` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_starbig` (danm13) | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 10 more | Picks lines in `ebo46_sasha` |
| 726 | `EBO_SASHA_NINES` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_nines` (danm13) | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 11 more | Picks lines in `ebo46_sasha` |
| 727 | `EBO_SASHA_BADS` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_bads` (danm13) | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 9 more | Picks lines in `ebo46_sasha` |
| 728 | `EBO_SASHA_YUM` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_yum` (danm13) | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 9 more | Picks lines in `ebo46_sasha` |
| 729 | `EBO_LURARKA` | Number | 1–5 | `ebo46_lurarka` (danm13, ebo_m12aa), script `k_pebo_lurarka06` (ebo_m12aa), script `k_pebo_lurarka07` (ebo_m12aa), script `k_pebo_lurarka10` (ebo_m12aa) and 1 more | `ebo46_lurarka` (danm13, ebo_m12aa), `ebo46_sasha` (ebo_m12aa), script `k_pdan_13_exit` (danm13), script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) and 4 more | **4**: starts conversation; spawns `LurArka`, `Sasha`, `g_pebn_mystery`. **at least 4**: removes `LurArka`. Picks lines in `ebo46_sasha`, `ebo46_lurarka` |
| 732 | `EBO_GIZKA_PLOT` | Number | 1, 99 | `ebo46_gizka` (ebo_m12aa), `ebo46_jorulkurax` (tat_m17ab), `ebo46_nubassa` (manm26ad) | `ebo46_gizka` (ebo_m12aa), `ebo46_nubassa` (manm26ad), `unk41_carth` (ebo_m41aa), script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) and 1 more | **1**: spawns `g_gizka016`; gives XP; sets `GizkaMultiplier`. Picks lines in `ebo46_nubassa`, `unk41_carth` |
| 736 | `EBO_LURZE_CODE` | Boolean | TRUE | `ebo46_lurze` (korr_m33aa) | `ebo46_lurze` (korr_m33aa), script `k_pebn_spice` (ebo_m12aa, ebo_m41aa) | **TRUE**: starts conversation; opens or locks doors. Picks lines in `ebo46_lurze` |
| 738 | `EBO_RAKATA_TALK` | Boolean | TRUE | `ebo46_rakata2` (ebo_m46ab) | `tat17_04celis_01` (tat_m17ae) | Picks lines in `tat17_04celis_01` |
| 747 | `EBO_PUZZLE1` | Boolean | TRUE | `ebo46_rakata2` (ebo_m46ab) | `ebo46_rakata2` (ebo_m46ab) | Picks lines in `ebo46_rakata2` |
| 748 | `EBO_PUZZLE2` | Boolean | TRUE | `ebo46_rakata2` (ebo_m46ab) | `ebo46_rakata2` (ebo_m46ab) | Picks lines in `ebo46_rakata2` |
| 749 | `EBO_PUZZLE3` | Boolean | TRUE | `ebo46_rakata2` (ebo_m46ab) | `ebo46_rakata2` (ebo_m46ab) | Picks lines in `ebo46_rakata2` |
| 750 | `EBO_PC_RIDDLE` | Number | counts up | `ebo46_rakata2` (ebo_m46ab) | `ebo46_rakata2` (ebo_m46ab) | Picks lines in `ebo46_rakata2` |
| 751 | `EBO_PUZZLE4` | Boolean | – | – | `ebo46_rakata2` (ebo_m46ab) | Picks lines in `ebo46_rakata2`. Never set: always 0 |
| 752 | `EBO_RIDDLE5` | Boolean | TRUE | `ebo46_rakata2` (ebo_m46ab) | `ebo46_rakata2` (ebo_m46ab) | Picks lines in `ebo46_rakata2` |
| 836 | `ebo_num_fighters` | Number | 0, counts down, counts up | script `k_pebo_mgheart` (m12ab), script `k_pebo_mgload` (m12ab), script `k_pebo_sthcreate` (m12ab), script `k_pebo_sthdeath2` (m12ab) and 6 more | script `k_pebo_sthcreate` (m12ab), script `k_pebo_sthdeath2` (m12ab), script `k_pebo_sthdeath3` (m12ab), script `k_pebo_sthdeath4` (m12ab) and 3 more |  |
| 857 | `ebo_turret_done` | Boolean | FALSE, TRUE | script `k_pebo_mgheart` (m12ab), script `k_pebo_mgload` (m12ab), script `k_pebo_sthdeath2` (m12ab), script `k_pebo_sthdeath3` (m12ab) and 4 more | script `k_pebo_mgheart` (m12ab) | **TRUE**: moves the player to `STUNT_35`, `ebo_m12aa`, `ebo_m40ad`; sets `K_HK47_SIMULATION`, `K_RANDOM_MINI_GAME`, `K_SPACE_SKYBOX_ON` +3 |
| 869 | `EBO_MYSTERY_BOX` | Number | 5, 10, 99 | `ebo46_lurze` (korr_m33aa), `ebo46_rakata2` (ebo_m46ab), `pebn_mystery` (ebo_m12aa), `tat17_04celis_01` (tat_m17ae) and 1 more | `pebn_mystery` (ebo_m12aa, ebo_m41aa), `tat17_04celis_01` (tat_m17ae), script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) | **5**: spawns `LurArka`, `Sasha`, `g_pebn_mystery`; removes `EBO_MysteryBox`. **99**: removes `EBO_MysteryBox`. Picks lines in `tat17_04celis_01`, `pebn_mystery` |
| 894 | `GizkaMultiplier` | Number | counts up | script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) | script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) |  |
| 900 | `Ebo_Sasha_State` | Number | 10, 20, 40, 99 | `ebo46_lurarka` (ebo_m12aa), `ebo46_sasha` (ebo_m12aa), `ebo_supplies` (ebo_m12aa), script `k_ebo_sasha40x` (danm13) and 2 more | `ebo_supplies` (ebo_m12aa), `ebo_zal` (ebo_m12aa), `k_hbas_dialog`, `k_hcan_dialog` and 11 more | **0**: starts conversation `ebo_zal`. **at least 20**: starts conversation. **at least 40**: spawns `LurArka`, `Sasha`, `g_pebn_mystery`. **under 40**: starts conversation. **under 99**: spawns `LurArka`, `Sasha`, `g_pebn_mystery`. Picks lines in `k_hcar_dialog`, `ebo_zal`, `k_hbas_dialog` and 7 more |
| 901 | `Ebo_TriggerCount` | Number | counts up | `ebo_sashtrig` (ebo_m12aa) | `ebo_sashtrig` (ebo_m12aa), script `k_pebo_suptrig` (ebo_m12aa) | Picks lines in `ebo_sashtrig` |
| 912 | `EBO_HYPER_FIXED` | Boolean | FALSE, TRUE | script `k_pebn_engine` (ebo_m41aa), script `k_pebn_hyper01` (ebo_m41aa), script `test` (ebo_m41aa) | `ebn12_galaxymap` (ebo_m41aa), `ebo41_hyper` (ebo_m41aa), `unk41_carth` (ebo_m41aa), script `k_pebn_hyper01` (ebo_m41aa) and 1 more | **FALSE**: starts conversation `ebo41_tell`, `ebo41_hyper`; switches the controlled character; removes. **TRUE**: starts conversation `ebo41_hyper`. Picks lines in `ebo41_hyper`, `ebn12_galaxymap`, `unk41_carth` |
| 972 | `EBO_SASHA_ALLSAFE` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13) | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 10 more | Picks lines in `ebo46_sasha` |
| 973 | `EBO_SASHA_SUNHIGH` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_sunhigh` (danm13) | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 10 more | Picks lines in `ebo46_sasha` |
| 974 | `Ebo_Sasha_Lang` | Boolean | TRUE | `ebo46_sasha` (ebo_m12aa), script `k_pebo_allsafe` (danm13), script `k_pebo_bads` (danm13), script `k_pebo_manlorey` (danm13) and 6 more | `ebo46_lurarka` (danm13), `ebo46_sasha` (ebo_m12aa), script `k_pebo_lurarka08` (ebo_m12aa), script `k_pebo_lurarka09` (ebo_m12aa) and 4 more | Picks lines in `ebo46_sasha`, `ebo46_lurarka` |
| 1089 | `M12AB_START_SYNC` | Number | 0–2 | script `k_heartbeat` (m12ab), script `k_pebo_mgload` (m12ab) | script `k_heartbeat` (m12ab) |  |
| 1090 | `M12AB_END_SYNC` | Boolean | FALSE, TRUE | script `k_pebo_hawkhit` (m12ab), script `k_pebo_mgload` (m12ab) | script `k_pebo_hawkhit` (m12ab) | **FALSE**: changes sounds or music |

### Tatooine

72 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 440 | `tat_SwoopRacer` | Boolean | TRUE | `tat17_04celis_01` (tat_m17ae) | `man26_sithswp1` (manm26ab), `man26_sithswp2` (manm26ab), `tat17_03dorak_01` (tat_m17ad), `tat17_03fazza_01` (tat_m17ad) and 17 more | Picks lines in `tat17_04sfanf_01`, `tat17_04sfanm_01`, `tat17_07gandr_01` and 18 more |
| 441 | `tat_TanisDead` | Boolean | TRUE | script `k_ptat_tanisuser` (tat_m18aa) | `tat17_03dorak_01` (tat_m17ad), `tat17_03komad_01` (tat_m17ad), script `k_ptat17ad_enter` (tat_m17ad) | **TRUE**: removes `tat17_03tanis_01`. Picks lines in `tat17_03dorak_01`, `tat17_03komad_01` |
| 442 | `tat_TanisGiveUp` | Boolean | TRUE | `tat18_10tanis_01` (tat_m18aa) | `tat17_03dorak_01` (tat_m17ad), `tat17_03komad_01` (tat_m17ad), `tat17_03tanis_01` (tat_m17ad) | Picks lines in `tat17_03dorak_01`, `tat17_03komad_01`, `tat17_03tanis_01` |
| 443 | `tat_TrustGammNot` | Boolean | TRUE | `tat17_03dorak_01` (tat_m17ad), `tat17_03tanis_01` (tat_m17ad) | `tat17_03gurke_01` (tat_m17ad) | Picks lines in `tat17_03gurke_01` |
| 444 | `tat_GammGone` | Boolean | TRUE | `tat17_03gurke_01` (tat_m17ad), `tat18_12gurke_01` (tat_m18aa) | `tat17_03dorak_01` (tat_m17ad), `tat17_03gurke_01` (tat_m17ad), `tat17_03komad_01` (tat_m17ad), `tat17_03narka_01` (tat_m17ad) and 2 more | Picks lines in `tat17_03ugzak_01`, `tat17_03dorak_01`, `tat17_03komad_01` and 3 more |
| 445 | `tat_GammBribe` | Boolean | TRUE | `tat18_12gurke_01` (tat_m18aa) | `tat17_03dorak_01` (tat_m17ad), `tat17_03gurke_01` (tat_m17ad), `tat17_03komad_01` (tat_m17ad), `tat17_03narka_01` (tat_m17ad) and 2 more | Picks lines in `tat17_03ugzak_01`, `tat17_03dorak_01`, `tat17_03gurke_01` and 3 more |
| 494 | `tat_RaceComplete` | Number | 1–3 | script `k_ptat_17ae_area` (tat_m17ae), script `k_ptat_raceset_1`† (tat_m17ae), script `k_ptat_raceset_2`† (tat_m17ae), script `k_ptat_raceset_3`† (tat_m17ae) | `man26_swpreg` (manm26ab), `tat17_04celis_01` (tat_m17ae), `tat17_04garm_01` (tat_m17ae), `tat17_04nico_01` (tat_m17ae) and 9 more | **3**: starts conversation; spawns `tat17_xracer_01`; removes. Picks lines in `tat17_04celis_01`, `tat17_04nico_01`, `tat17_04sfanf_01` and 9 more |
| 495 | `tat_TalkTanis` | Boolean | TRUE | `tat17_03tanis_01` (tat_m17ad) | `tat18_10tanis_01` (tat_m18aa) | Picks lines in `tat18_10tanis_01` |
| 496 | `tat_MadTanis` | Boolean | TRUE | `tat17_03tanis_01` (tat_m17ad) | `tat18_10tanis_01` (tat_m18aa) | Picks lines in `tat18_10tanis_01` |
| 514 | `tat_AskAboutHunt` | Boolean | TRUE | `tat17_03fazza_01` (tat_m17ad), `tat17_03tanis_01` (tat_m17ad) | `tat17_03fazza_01` (tat_m17ad), `tat17_03tanis_01` (tat_m17ad) | Picks lines in `tat17_03tanis_01`, `tat17_03fazza_01` |
| 520 | `tat_TuskenSuit` | Boolean | FALSE, TRUE | `tat20_06jawa_01` (tat_m20aa), `tat20_09chief_01` (tat_m20aa), `tat20_09first_01` (tat_m20aa), `tat20_griff` (tat_m20aa) and 12 more | `tat18_10tanis_01` (tat_m18aa), `tat18_11komad_01` (tat_m18ac), `tat18_13craw1_01` (tat_m18aa), `tat18_13craw2_01` (tat_m18aa) and 8 more | **FALSE**: starts or stops a fight. Picks lines in `tat18_10tanis_01`, `tat18_13craw1_01`, `tat18_13craw2_01` and 1 more |
| 522 | `tat_TuskenMad` | Boolean | TRUE | `tat18_14sandg_01` (tat_m18ab), `tat20_06jawa_01` (tat_m20aa), `tat20_09chief_01` (tat_m20aa), `tat20_09first_01` (tat_m20aa) and 6 more | `tat18_tusken` (tat_m18ab), script `k_ptat18aa_acqui` (tat_m18aa), script `k_ptat18aa_heart` (tat_m18aa), script `k_ptat18ab_heart` (tat_m18ab) and 4 more | **FALSE**: sets `tat_TuskenSuit`; starts or stops a fight. **TRUE**: removes; sets `tat_TuskenSuit`; starts or stops a fight. Picks lines in `tat18_tusken` |
| 523 | `tat_TuskenJob` | Boolean | TRUE | `tat20_09chief_01` (tat_m20aa) | `tat17_10czerk_01` (tat_m17ag), `tat17_10greet_01` (tat_m17ag), `tat18_tusken` (tat_m18ab), script `k_ptat18aa_acqui` (tat_m18aa) and 3 more | **TRUE**: removes. Picks lines in `tat17_10greet_01`, `tat17_10czerk_01`, `tat18_tusken` |
| 529 | `tat_JawaCaptive` | Number | 1–3 | `tat20_06jawa_01` (tat_m20aa), `tat20_09chief_01` (tat_m20aa) | `tat20_06jawa_01` (tat_m20aa), `tat20_09chief_01` (tat_m20aa) | Picks lines in `tat20_06jawa_01`, `tat20_09chief_01` |
| 530 | `tat_IzizCaptive` | Number | 1–3 | `tat17_11iziz_01` (tat_m17aa), `tat20_06jawa_01` (tat_m20aa), `tat20_09chief_01` (tat_m20aa) | `tat17_07jawag_01` (tat_m17af), `tat17_08yuka_01` (tat_m17ac), `tat17_11iziz_01` (tat_m17aa), `tat20_09chief_01` (tat_m20aa) and 1 more | Picks lines in `tat20_09chief_01`, `tat17_07jawag_01`, `tat17_11iziz_01` and 1 more |
| 531 | `tat_GriffCaptive` | Number | 1–3 | `tat20_09chief_01` (tat_m20aa), `tat20_griff` (tat_m20aa), script `k_ptat_griffport`† (tat_m17ab) | `tat20_09chief_01` (tat_m20aa), `tat20_griff` (tat_m20aa), script `k_ptat_freedgrif` (tat_m17ab), script `k_ptat_jailgriff` (tat_m17ab) and 2 more | Picks lines in `tat20_griff`, `tat20_09chief_01` |
| 532 | `tat_MissCaptive` | Number | 1–3 | `tat17_10czerk_01` (tat_m17ag), `tat20_09chief_01` (tat_m20aa), `tat20_griff` (tat_m20aa) | `tat20_09chief_01` (tat_m20aa) | Picks lines in `tat20_09chief_01` |
| 535 | `tat_KraytDead` | Boolean | TRUE | `tat18_11komad_01` (tat_m18ac), `tat18_bantha` (tat_m18ac), script `k_ptat_kraytuser`† (tat_m18aa, tat_m18ac) | `kor33_bartender` (korr_m33aa), `tat17_03dorak_01` (tat_m17ad), `tat17_03fazza_01` (tat_m17ad), `tat17_03gurke_01` (tat_m17ad) and 8 more | **FALSE**: starts conversation `tat18_scream`. Picks lines in `tat18_11komad_01`, `tat17_11iziz_01`, `tat17_03dorak_01` and 6 more |
| 537 | `tat_KraytFight` | Boolean | – | – | script `k_ptat_scream` (tat_m18aa, tat_m18ac) | **FALSE**: starts conversation `tat18_scream`. Never set: always 0 |
| 551 | `tat_GriffGreeta` | Boolean | TRUE | `tat17_griff` (tat_m17ab), `tat20_griff` (tat_m20aa), script `k_ptat_griffshop`† (tat_m17ab) | script `k_ptat17ag_enter` (tat_m17ag) | **TRUE**: spawns `tat17_griff_01`; gives XP |
| 564 | `tat_TuskenDead` | Boolean | TRUE | `tat20_09chief_01` (tat_m20aa), script `k_ptat_cheifuser` (tat_m20aa) | `tat17_01cust_01` (tat_m17ab), `tat17_05mecha_01` (tat_m17aa), `tat17_07junix_01` (tat_m17af), `tat17_11iziz_01` (tat_m17aa) and 4 more | **FALSE**: harms characters. **TRUE**: removes `tat18_14sandg_01`; changes sides. Picks lines in `tat17_11iziz_01`, `tat17_05mecha_01`, `tat18_11komad_01` and 3 more |
| 575 | `tat_GriffPort` | Boolean | TRUE | `tat20_griff` (tat_m20aa), script `k_ptat_griffport`† (tat_m17ab) | script `k_ptat17ab_enter` (tat_m17ab) | **TRUE**: starts conversation; spawns `tat17_griff_02`, `tat17_mission`; gives XP |
| 580 | `tat_NotPaid` | Boolean | FALSE, TRUE | `tat17_04celis_01` (tat_m17ae), script `k_ptat_17ae_area` (tat_m17ae), script `k_ptat_raceset_1`† (tat_m17ae), script `k_ptat_raceset_2`† (tat_m17ae) and 1 more | `tat17_04celis_01` (tat_m17ae) | Picks lines in `tat17_04celis_01` |
| 598 | `tat_LostLastRace` | Boolean | FALSE, TRUE | `tat17_04celis_01` (tat_m17ae), script `k_ptat_17ae_area` (tat_m17ae), script `k_ptat_raceset_x`† (tat_m17ae) | `man26_swpreg` (manm26ab), `tat17_04celis_01` (tat_m17ae), `tat17_04sfanf_01` (tat_m17ae), `tat17_04sfanm_01` (tat_m17ae) | Picks lines in `man26_swpreg`, `tat17_04celis_01`, `tat17_04sfanf_01` and 1 more |
| 599 | `tat_StarmapFound` | Boolean | TRUE | `tat18_starspeak` (tat_m18ac), script `k_ptat_starcut` (kas_m25aa, korr_m39aa) | `tat17_01cust_01` (tat_m17ab), `tat17_03dorak_01` (tat_m17ad), `tat17_03gurke_01` (tat_m17ad), `tat17_03tanis_01` (tat_m17ad) and 11 more | **TRUE**: switches encounters; sets `K_KALO_BANDON`. Picks lines in `tat17_03tanis_01`, `tat17_08yuka_01`, `tat17_11iziz_01` and 11 more |
| 610 | `tat_KomadPissed` | Boolean | TRUE | script `k_ptat_komadpiss`† (tat_m18ac) | – | Only in scripts nothing runs |
| 611 | `tat_TanisSaved` | Boolean | TRUE | `tat18_10tanis_01` (tat_m18aa) | `tat17_03tanis_01` (tat_m17ad) | Picks lines in `tat17_03tanis_01` |
| 621 | `tat_MetKomadLodge` | Boolean | TRUE | `tat17_03komad_01` (tat_m17ad) | `tat17_03dorak_01` (tat_m17ad), `tat17_03fazza_01` (tat_m17ad), `tat18_11komad_01` (tat_m18ac) | Picks lines in `tat18_11komad_01`, `tat17_03fazza_01`, `tat17_03dorak_01` |
| 633 | `tat_QueedleState` | Number | 1, 2 | script `k_pman_26b_area` (manm26ab), script `k_pman_lostset_q`†, script `k_pman_raceset_1`† | `man26_casandra` (manm26ab), `man26_hukta` (manm26ab), `man26_queedle` (manm26ab), `man26_regcomp` (manm26ab) and 8 more | Picks lines in `man26_queedle`, `man26_swpreg`, `man26_hukta` and 9 more |
| 681 | `tat_YukaStruggle` | Boolean | TRUE | `tat17_08yuka_01` (tat_m17ac) | `tat17_08yuka_01` (tat_m17ac) | Picks lines in `tat17_08yuka_01` |
| 682 | `tat_YukaWookiees` | Boolean | TRUE | `tat17_08yuka_01` (tat_m17ac) | `tat17_08yuka_01` (tat_m17ac) | Picks lines in `tat17_08yuka_01` |
| 683 | `TAT_SWOOP_OPP` | Number | 0–3 | `tat17_04celis_01` (tat_m17ae), script `k_ptat_17ae_area` (tat_m17ae) | script `k_ptat_17ae_area` (tat_m17ae) | **1**: journal `tat17ae_swoopracing 20`; sets `tat_LostLastRace`, `tat_NotPaid`, `tat_RaceComplete`. **2**: journal `tat17ae_swoopracing 30`; sets `tat_LostLastRace`, `tat_NotPaid`, `tat_RaceComplete` |
| 684 | `TAT_SWOOP_MIN` | Number | 0, worked out | script `heartbeat` (tat_m17mg), script `k_ptat_17ae_area` (tat_m17ae) | script `k_ptat_17ae_area` (tat_m17ae) |  |
| 685 | `TAT_SWOOP_SEC` | Number | 0, worked out | script `heartbeat` (tat_m17mg), script `k_ptat_17ae_area` (tat_m17ae) | script `k_ptat_17ae_area` (tat_m17ae) |  |
| 686 | `TAT_SWOOP_MSEC` | Number | 0, worked out | script `heartbeat` (tat_m17mg), script `k_ptat_17ae_area` (tat_m17ae) | script `k_ptat_17ae_area` (tat_m17ae) |  |
| 687 | `TAT_BEST_MIN` | Number | 0, worked out | script `k_ptat_17ae_area` (tat_m17ae) | script `k_ptat_17ae_area` (tat_m17ae) |  |
| 688 | `tat_NewsBlocks` | Number | 0, counts up | `kas22_xglobal_01` (kas_m22aa), `tat17_news_01` (tat_m17aa) | `kas22_xglobal_01` (kas_m22aa), `tat17_news_01` (tat_m17aa) | Picks lines in `tat17_news_01`, `kas22_xglobal_01` |
| 689 | `TAT_BEST_SEC` | Number | 0, worked out | script `k_ptat_17ae_area` (tat_m17ae) | script `k_ptat_17ae_area` (tat_m17ae) |  |
| 690 | `TAT_BEST_MSEC` | Number | 0, worked out | script `k_ptat_17ae_area` (tat_m17ae) | script `k_ptat_17ae_area` (tat_m17ae) |  |
| 691 | `tat_LinesChecked` | Number | 0, counts up | `kas22_xglobal_01` (kas_m22aa), `tat17_news_01` (tat_m17aa) | `kas22_xglobal_01` (kas_m22aa), `tat17_news_01` (tat_m17aa) | Picks lines in `tat17_news_01`, `kas22_xglobal_01` |
| 692 | `TAT_SWOOP_DONE` | Boolean | FALSE | script `k_ptat_17ae_area` (tat_m17ae) | – | Never read |
| 693 | `tat_SandWarrior` | Number | 1, 2 | `tat20_09chief_01` (tat_m20aa) | `tat20_09chief_01` (tat_m20aa) | Picks lines in `tat20_09chief_01` |
| 695 | `tat_SharinaPaidFull` | Boolean | TRUE | `tat17_03shari_01` (tat_m17aa) | script `k_pdan_14a_area` (danm14aa) | **TRUE**: spawns `dan13_yuthura`, `dan13_zzshari`, `dan14_c8692` +3 |
| 699 | `tat_SandHistory` | Number | 1–6 | `tat20_xstory_01` (tat_m20aa) | `tat20_xstory_01` (tat_m20aa) | Picks lines in `tat20_xstory_01` |
| 707 | `tat_SharinaAccused` | Boolean | TRUE | `tat17_03shari_01` (tat_m17aa) | `tat17_03gurke_01` (tat_m17ad) | Picks lines in `tat17_03gurke_01` |
| 708 | `tat_OneDroidDead` | Boolean | TRUE | script `k_ptat_onedroidb`† (tat_m18aa) | – | Only in scripts nothing runs |
| 710 | `tat_KomadHuntEnd` | Boolean | TRUE | `tat18_11komad_01` (tat_m18ac) | – | Never read |
| 711 | `tat_KraytMap` | Boolean | TRUE | `tat17_11iziz_01` (tat_m17aa), `tat20_09chief_01` (tat_m20aa), script `k_ptat20aa_acqui` (tat_m20aa) | `tat18_xkrayttra2` (tat_m18ab), `tat18_xkrayttran` (tat_m18aa), script `k_ptat17ad_enter` (tat_m17ad), script `k_ptat_kraytran2` (tat_m18ab) and 1 more | **FALSE**: starts conversation; switches the controlled character; starts or stops a fight. **TRUE**: removes `tat17_03komad_01`; gives XP. Picks lines in `tat18_xkrayttran`, `tat18_xkrayttra2` |
| 712 | `tat_KomadDead` | Boolean | TRUE | `tat18_11komad_01` (tat_m18ac), script `k_ptat_komaduser` (tat_m18ac) | script `k_pkas22aa_enter` (kas_m22aa) |  |
| 775 | `tat_AmbushDead` | Number | counts up | script `k_ptat_sambuser` (tat_m18aa) | `tat18_13craw1_01` (tat_m18aa), `tat18_13craw2_01` (tat_m18aa), script `k_ptat_mineruser` (tat_m18aa), script `k_ptat_sambuser` (tat_m18aa) | **4**: starts conversation `tat18_tuskamb`; starts or stops a fight. **8**: starts conversation `tat18_tuskamb`; starts or stops a fight. **at least 12**: changes sides. Picks lines in `tat18_13craw1_01`, `tat18_13craw2_01` |
| 805 | `tat_DuneSea` | Boolean | TRUE | script `k_ptat18aa_enter` (tat_m18aa) | script `k_ptat17ad_enter` (tat_m17ad), script `k_ptat18aa_enter` (tat_m18aa) | **TRUE**: removes `tat17_03tanis_01` |
| 808 | `tat_AreaLocator` | Number | 4 | script `k_ptat20aa_enter` (tat_m20aa) | – | Never read |
| 831 | `tat_playerhasraced` | Boolean | TRUE | `tat17_04celis_01` (tat_m17ae), `tat17_04race_01` (tat_m17ae) | `tat17_04race_01` (tat_m17ae) | Picks lines in `tat17_04race_01` |
| 865 | `tat_oneofficialrace` | Boolean | TRUE | `tat17_04celis_01` (tat_m17ae) | `tat17_04celis_01` (tat_m17ae) | Picks lines in `tat17_04celis_01` |
| 866 | `tat_freeracegiven` | Boolean | TRUE | `tat17_04celis_01` (tat_m17ae) | `tat17_04celis_01` (tat_m17ae) | Picks lines in `tat17_04celis_01` |
| 870 | `tat_fazzpazzstate` | Number | counts up | `tat17_0xpazaa_01` (tat_m17ad) | `tat17_0xpazaa_01` (tat_m17ad) | Picks lines in `tat17_0xpazaa_01` |
| 871 | `tat_kashpazstate` | Number | counts up | script `k_pkas_aliepaz_x` (kas_m22aa) | `kas22_xxpazaa_01` (kas_m22aa), script `k_pkas_aliepaz_x` (kas_m22aa), script `k_pkas_aliepaz_c`† (kas_m22aa) | Picks lines in `kas22_xxpazaa_01` |
| 877 | `tat_HunterDead` | Boolean | TRUE | `tat18_hunter_01` (tat_m18ac) | `tat18_11komad_01` (tat_m18ac) | Picks lines in `tat18_11komad_01` |
| 878 | `tat_talkconserve` | Boolean | TRUE | `tat17_xconser_01` (tat_m17aa) | `tat17_10czerk_01` (tat_m17ag) | **FALSE**: journal `tat17ag_sandbounty 10`, `tat17ag_sandbounty 5`. **TRUE**: journal `tat17ag_sandbounty 15`, `tat17ag_sandbounty 7` |
| 880 | `tat_DaysoTiff` | Boolean | TRUE | `tat17_xconser_02` (tat_m17ag) | script `k_ptat_daysotalk` (tat_m17aa) | **TRUE**: starts conversation; spawns `tat17_xconser_01`; removes |
| 907 | `tat_GammoreansDead` | Boolean | TRUE | `tat18_12gurke_01` (tat_m18aa), script `k_ptat_gurkeuser`† (tat_m18aa), script `k_ptat_pig_dead1`† (tat_m18aa) | `tat17_03dorak_01` (tat_m17ad), `tat17_03komad_01` (tat_m17ad), `tat17_03shari_01` (tat_m17aa), `tat17_03tanis_01` (tat_m17ad) and 2 more | **TRUE**: removes `tat17_03gurke_01`, `tat17_03narka_01`, `tat17_03ugzak_01`. Picks lines in `tat17_03shari_01`, `tat17_03dorak_01`, `tat17_03komad_01` and 1 more |
| 915 | `TAT_GREET_GRIFF` | Boolean | TRUE | script `k_ptat17ag_enter` (tat_m17ag) | `tat17_10greet_01` (tat_m17ag), script `k_ptat17ag_enter` (tat_m17ag), script `k_ptat_greettalk` (tat_m17ag) | **TRUE**: starts conversation; removes. Picks lines in `tat17_10greet_01` |
| 929 | `tat_OfficialRace` | Boolean | FALSE, TRUE | `tat17_04celis_01` (tat_m17ae), `tat17_04sfanf_01` (tat_m17ae), `tat17_04sfanm_01` (tat_m17ae) | `tat17_04celis_01` (tat_m17ae), `tat17_04sfanf_01` (tat_m17ae), `tat17_04sfanm_01` (tat_m17ae), script `k_ptat_17ae_area` (tat_m17ae) and 1 more | **TRUE**: starts conversation. Picks lines in `tat17_04celis_01`, `tat17_04sfanf_01`, `tat17_04sfanm_01` |
| 934 | `tat_KomadDune` | Boolean | – | – | – | **Unused** |
| 947 | `tat_DuneSeaEnc` | Number | 1–5 | script `k_ptat_tuskenc10` (tat_m18aa), script `k_ptat_tuskenc11` (tat_m18aa), script `k_ptat_tuskenc12` (tat_m18aa), script `k_ptat_tuskenc13` (tat_m18aa) and 5 more | `tat18aa_tuskenc` (tat_m18aa), `tat18ab_tuskenc` (tat_m18ab) |  |
| 948 | `tat_WraidHerd` | Number | 0–2 | script `k_ptat18aa_enter` (tat_m18aa) | script `k_ptat18aa_enter` (tat_m18aa) | **0**: spawns `tat18_wraid01`, `tat18_wraid21`. **1**: spawns `tat18_wraid02`, `tat18_wraid22`. **2**: spawns `tat18_wraid03`, `tat18_wraid23` |
| 991 | `tat_chokedczerka` | Boolean | TRUE | `tat17_07offic_01` (tat_m17af) | `tat17_07offic_01` (tat_m17af), `tat17_07offic_02` (tat_m17af) | Picks lines in `tat17_07offic_01`, `tat17_07offic_02` |
| 1056 | `tat_ZaalbarTaken` | Boolean | FALSE, TRUE | `kas23_chuunda_01` (kas_m23ad), `kas23_freyyr_01` (kas_m23ad) | `lev40_carth` (ebo_m40aa), `unk41_carth` (unk_m41aa), `unk41_mission` (unk_m41aa), script `k_pebn_pophawk` (ebo_m12aa, ebo_m40aa +4) and 1 more | **FALSE**: changes the party. Picks lines in `lev40_carth`, `unk41_carth`, `unk41_mission` |
| 1058 | `TAT_CALO_TRIGGER_SET` | Boolean | FALSE, TRUE | script `k_trg_calonord2` (tat_m18ac), script `tat_test` (tat_m18ac) | script `k_trg_calonord2` (tat_m18ac), script `tat_test` (tat_m18ac) | **FALSE**: spawns `bp_calo_ambush`, `ambush_speeder2`, `calo_leg_cover` +7; sets `K_KALO_BANDON`, `TAT_BANDON_TRIG_SET`. **TRUE**: starts conversation; sets `TAT_BANDON_TRIG_SET` |
| 1059 | `TAT_BANDON_TRIG_SET` | Boolean | FALSE, TRUE | script `k_trg_calonord2` (tat_m18ac), script `tat_test` (tat_m18ac) | script `tat_test` (tat_m18ac) | **TRUE**: starts conversation |
| 1098 | `Tat_VornDroid_Mess` | Boolean | TRUE | `tat18_vorndroid` (tat_m18ab) | `tat18_vornbike` (tat_m18ab) | Picks lines in `tat18_vornbike` |
| 1161 | `PTAT_SPN_TUSKAN` | Number | counts up | script `k_ptat_fightcon` (tat_m18aa) | script `k_def_sandnew` (tat_m18aa), script `k_ptat_fightcon` (tat_m18aa) | **under 6**: spawns `tat18_tusken010` |

### Kashyyyk

32 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 223 | `kas_SpawnGorwook` | Boolean | FALSE, TRUE | `kas23_chuunda_01` (kas_m23ad), script `k_pkas22ab_enter` (kas_m22ab) | script `k_pkas22ab_enter` (kas_m22ab), script `k_pkas_doneaud` (kas_m23aa) | **FALSE**: spawns `kas22_chorraw_02`, `kas22_xxpost_01`; removes `kas22_chorraw_01`, `kas22_gorwook_01`, `kas22_wookcho_01` +1; sets `G_KashyyykSlaver`. **TRUE**: spawns `kas22_gorwook_01`; starts conversation; removes |
| 271 | `kas_HelpedFreyyr` | Boolean | TRUE | `kas25_freyyr_01` (kas_m25aa) | `kas23_chuunda_01` (kas_m23ad), `kas24_gorwook_01` (kas_m24aa), script `k_pkas22ab_enter` (kas_m22ab), script `k_pkas22ad_enter` (kas_m23ad) and 4 more | **FALSE**: spawns `kas22_xxpost_01`; removes `kas22_gorwook_01`, `kas22_wookg2_01`; sets `G_KashyyykSlaver`. **TRUE**: spawns `kas22_chorraw_02`, `kas24_baskettalk`, `kas23_freyyr_01`; removes `kas22_chorraw_01`, `kas22_gorwook_01`, `kas22_wookcho_01` +1; starts conversation. Picks lines in `kas23_chuunda_01`, `kas24_gorwook_01` |
| 273 | `kas_FreyyrDead` | Boolean | TRUE | script `k_pkas_freyyuse2` (kas_m23ad), script `k_pkas_freyyuser` | `k_hzaa_dialog`, `kas23_chuunda_01` (kas_m23ad), `kas23_postzaa_01` (kas_m23ad), `kas23_wookfem_01` (kas_m23aa) and 10 more | **FALSE**: sets `G_KashyyykSlaver`. **TRUE**: spawns `kas22_xgczerk_01`, `kas22_xxpost_01`, `kas22_capczer_01` +4; removes `kas22_gorwook_01`, `kas22_wookg2_01`, `kas22_janos_01`; starts conversation. Picks lines in `k_hzaa_dialog`, `kas23_wookfem_01`, `kas23_chuunda_01` and 4 more |
| 276 | `kas_ComputerTalk` | Boolean | TRUE | `kas25_comp_01` (kas_m25aa) | `kas23_chuunda_01` (kas_m23ad), `kas23_freyyr_01` (kas_m23ad), `kas25_freyyr_01` (kas_m25aa), script `k_pkas_nocomtalk`† (kas_m23ad) | Picks lines in `kas23_freyyr_01`, `kas25_freyyr_01`, `kas23_chuunda_01` |
| 278 | `kas_JaarakBolts` | Boolean | TRUE | `kas23_worrroz_01` (kas_m23ac), script `k_pkas_jaraakblt`† (kas_m23ac) | `kas23_jaarak_01` (kas_m23ab), `kas23_woorwil_01` (kas_m23ab), `kas23_worrroz_01` (kas_m23ac) | Picks lines in `kas23_worrroz_01`, `kas23_woorwil_01`, `kas23_jaarak_01` |
| 279 | `kas_ChuundarDead` | Boolean | TRUE | script `k_pkas_chuunuser` (kas_m23ad) | `k_hzaa_dialog`, `kas22_czerkas_01` (kas_m22aa), `kas22_eli_01` (kas_m22aa), `kas22_wookg1_01` (kas_m22ab) and 47 more | **FALSE**: starts conversation; spawns `g_Ziagrom`, `g_davink`, `g_jagi` +4; sets `K_MESSENGER_AVAILABLE`, `K_MESS_BASTILA`, `K_MESS_CANDEROUS` +5. **TRUE**: journal `kas22_EliMatton 80`; removes `kas22_wookcorpse`, `kas22_czguard_01`, `kas22_czguard_02` +3; spawns `kas22_rebczer_01`, `kas22_rebczer_02`, `kas22_rebczer_03` +10. Picks lines in `k_hzaa_dialog`, `kas23_jaarak_01`, `tat17_news_01` and 23 more |
| 281 | `kas_JaarakDead` | Boolean | TRUE | `kas23_worrroz_01` (kas_m23ac) | `kas23_wookfem_01` (kas_m23aa), `kas23_wookgef_01` (kas_m23aa), `kas23_wookgem_01` (kas_m23aa), `kas23_woorwil_01` (kas_m23ab) and 2 more | **TRUE**: removes `kas23_jarak_01`. Picks lines in `kas23_wookgef_01`, `kas23_wookgem_01`, `kas23_wookfem_01` and 2 more |
| 282 | `kas_JaarakFree` | Boolean | TRUE | `kas23_worrroz_01` (kas_m23ac) | `kas23_jaarak_01` (kas_m23ab), `kas23_wookfem_01` (kas_m23aa), `kas23_wookgef_01` (kas_m23aa), `kas23_wookgem_01` (kas_m23aa) and 2 more | Picks lines in `kas23_wookgef_01`, `kas23_wookgem_01`, `kas23_wookfem_01` and 3 more |
| 284 | `kas_PoachersDead` | Number | counts up | `kas24_pgener_01` (kas_m24aa), script `k_pkas_pattack`† (kas_m24aa) | `kas24_pgener_01` (kas_m24aa), `kas24_poffice_01` (kas_m24aa), script `k_pkas_dernuser` (kas_m24aa), script `k_pkas_pattack`† (kas_m24aa) | **5**: journal `kas24_removepoachers 40`, `kas24_tachpoaching 50`; starts conversation; gives XP. Picks lines in `kas24_pgener_01`, `kas24_poffice_01` |
| 288 | `kas_EmittersOff` | Number | counts up | `kas24_emitter_01` (kas_m24aa) | `kas24_emitter_01` (kas_m24aa) | **2**: journal `kas24_removepoachers 40`, `kas24_tachpoaching 50`; starts conversation; gives XP |
| 298 | `kas_RorworrMiss` | Boolean | TRUE | `kas23_wookgef_01` (kas_m23aa), `kas23_wookgem_01` (kas_m23aa) | `kas23_wookgef_01` (kas_m23aa), `kas23_wookgem_01` (kas_m23aa) |  |
| 300 | `kas_DroidTalk` | Boolean | TRUE | `kas24_droid_01` (kas_m24aa) | `kas22_eli_01` (kas_m22aa), script `k_pkas_droidtalk`† (kas_m24aa) | Picks lines in `kas22_eli_01` |
| 301 | `kas_ChuundReward` | Boolean | TRUE | `kas23_chuunda_01` (kas_m23ad) | `kas23_wookgua_01` (kas_m23aa) | Picks lines in `kas23_wookgua_01` |
| 470 | `kas_TalkChuundar` | Boolean | TRUE | `kas23_chuunda_01` (kas_m23ad) | `kas22_chorraw_01` (kas_m22ab), `kas22_wookg1_01` (kas_m22ab), `kas22_wookg2_01` (kas_m22ab), script `k_pkas_guardtrig` (kas_m22ab) and 4 more | **FALSE**: starts conversation `22aa_zaalb02_01`, `22aa_zaalb01_01`; switches the controlled character; removes. **TRUE**: removes. Picks lines in `kas22_chorraw_01`, `kas22_wookg1_01`, `kas22_wookg2_01` |
| 475 | `kas_MandalorPlot` | Number | 1–3 | script `k_pkas_manduser2` (kas_m25aa), script `k_pkas_manduser` (kas_m25aa), script `k_pkas25aa_heart`† (kas_m25aa) | script `k_pkas_mandenc` (kas_m25aa), script `k_pkas_manduser2` (kas_m25aa), script `k_pkas_manduser` (kas_m25aa), script `k_pkas25aa_heart`† (kas_m25aa) | **0**: spawns `kas25_mandalor01`, `kas25_mandalor02`; removes. **over 0**: spawns `kas25_mandalor02`; removes. **over 1**: removes. **2**: spawns `kas25_mandcomm`, `kas25_mandswoop`, `kas25_mandswoop2` +1. **under 4**: spawns `kas25_mandalor02`; removes |
| 481 | `kas_GuardTold` | Boolean | TRUE | `kas24_pgener_01` (kas_m24aa) | `kas24_pgener_01` (kas_m24aa) | Picks lines in `kas24_pgener_01` |
| 498 | `kas_ZaalbarPris` | Boolean | – | – | `k_hmis_dialog` | Picks lines in `k_hmis_dialog`. Never set: always 0 |
| 600 | `kas_ZaalbarParty` | Boolean | TRUE | `kas22_wookg2_01` (kas_m22ab) | `kas23_chuunda_01` (kas_m23ad) | Picks lines in `kas23_chuunda_01` |
| 612 | `kas_DefenseDroid` | Number | – | – | – | **Unused** |
| 624 | `kas_JaarakConfessed` | Boolean | TRUE | `kas23_jaarak_01` (kas_m23ab) | `kas23_woorwil_01` (kas_m23ab) | Picks lines in `kas23_woorwil_01` |
| 636 | `kas_PoacherJob` | Boolean | FALSE, TRUE | `kas24_emitter_01` (kas_m24aa), `kas24_pgener_01` (kas_m24aa), `kas24_poffice_01` (kas_m24aa), `kas24_xcontai_01` (kas_m24aa) | `kas24_jolee_02` (kas_m24aa), `kas24_poffice_01` (kas_m24aa), script `k_pkas25aa_enter` (kas_m25aa), script `k_pkas_yespoach`† (kas_m24aa) | **FALSE**: changes sides; gives XP. **TRUE**: turns hostile; gives XP. Picks lines in `kas24_poffice_01`, `kas24_jolee_02` |
| 639 | `kas_StarMap` | Boolean | TRUE | `kas25_comp_01` (kas_m25aa) | `kas22_chorraw_01` (kas_m22ab), `kas22_janos_01` (kas_m22aa), `kas22_xkomad_01` (kas_m22aa), `kas22_xxjanos_02` (kas_m22aa) and 6 more | Picks lines in `kas23_wookfem_01`, `kas22_chorraw_01`, `kas23_freyyr_01` and 6 more |
| 719 | `kas_ToldPoachers` | Boolean | TRUE | `kas24_jolee_02` (kas_m24aa) | `kas24_force_01` (kas_m24aa), `kas24_poffice_01` (kas_m24aa) | Picks lines in `kas24_poffice_01`, `kas24_force_01` |
| 812 | `KAS_HURT_PLOT` | Boolean | TRUE | `kas25_hurt_01` (kas_m25aa) | script `k_pkas25aa_acqui` (kas_m25aa) | **TRUE**: journal `kas25_mandalorians 60`, `kas25_mandalorians 50` |
| 897 | `kas_ComputerDown` | Boolean | TRUE | `kas25_comp_01` (kas_m25aa) | `kas25_comp_01` (kas_m25aa), script `k_pkas_starmap` (kas_m25aa) | **FALSE**: starts conversation. **TRUE**: journal `k_starforge 10`, `k_starforge 20`, `k_starforge 30` +2; sets `K_STAR_MAP_KASHYYYK`, `K_STAR_MAP_KORRIBAN`, `K_STAR_MAP_MANAAN` +5. Picks lines in `kas25_comp_01` |
| 919 | `kas_freyyrstate` | Number | 1–3, counts up | `kas25_freyyr_01` (kas_m25aa), script `k_pkas_toldincre`† (kas_m25aa) | `kas25_freyyr_01` (kas_m25aa), script `k_pkas_toldincre`† (kas_m25aa) | Picks lines in `kas25_freyyr_01` |
| 924 | `kas_elikilled` | Boolean | TRUE | `kas22_eli_01` (kas_m22aa) | `kas22_dasol_01` (kas_m22aa) | Picks lines in `kas22_dasol_01` |
| 946 | `Kas_Force_Emitter` | Boolean | TRUE | `kas24_pgener_01` (kas_m24aa) | `kas24_pgener_01` (kas_m24aa) | Picks lines in `kas24_pgener_01` |
| 992 | `kas_CzerkaSteal` | Boolean | TRUE | `kas24_xcontai_01` (kas_m24aa) | `kas24_xcontai_01` (kas_m24aa) | Picks lines in `kas24_xcontai_01` |
| 1099 | `KAS_RULAN_NPC` | Number | 3 | `k_pkas_rulan2` (kas_m24aa) | `k_pkas_rulan2` (kas_m24aa), `kas_ter_conv` (kas_m24aa) | Picks lines in `k_pkas_rulan2` |
| 1105 | `kas_jolee_revan` | Boolean | TRUE | `kas24_jolee_02` (kas_m24aa) | `kas24_jolee_02` (kas_m24aa) | Picks lines in `kas24_jolee_02` |
| 1156 | `kas_JoleeKatarn` | Number | counts up | script `k_pkas_katarnuse` (kas_m24aa) | script `k_pkas_katarnuse` (kas_m24aa) |  |

### Manaan

199 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 68 | `MAN_PLANET_PLOT` | Number | 1–4 | `man26_echmerc2` (manm26aa), `man26_repdip` (manm26ae), `man28_comp` (manm28ad), `man28_puzzle` (manm28ad) | `dan13_crattis` (danm13), `kas22_eli_01` (kas_m22aa), `kas22_xglobal_01` (kas_m22aa), `kor33_bartender` (korr_m33aa) and 85 more | **over 2**: removes `man28_inssel`; sets `MAN_ECHANIT_DONE`. **3**: starts conversation; gives XP. **at least 3**: moves the player to `manm28aa`, `manm28ac`; removes `man28_merc`, `man26_repint`, `man26_sithpris`; starts conversation `man26_repdipt`. **under 3**: starts conversation; switches the controlled character; removes `man28_firixa01`, `man28_firixa02`. **4**: journal `man_planet 60`; gives XP; sets `MAN_PORT_ZONE`, `tat_NewsBlocks`, `tat_LinesChecked` +2. 2 more cases. Picks lines in `man26_repdip`, `tat17_news_01`, `kas22_xglobal_01` and 55 more. See the value guide |
| 69 | `MAN_MURDER_PLOT` | Number | 1, 3–5 | `man26_trial` (manm26aa), script `k_pman_26a_area`, script `k_pman_26d_area`† | `k_hjol_dialog`, `man26_elora` (manm26aa), `man26_gonto` (danm13, manm26aa), `man26_ignus` (manm26ae) and 36 more | **0**: spawns `man26_elora`, `g_davink`, `g_jordo` +3; starts conversation; sets `K_MESS_JOLEE`. **3**: sets `MAN_SITHDIF_DONE`. **under 3**: starts conversation; gives XP. **4**: sets `MAN_SITHDIF_DONE`. **5**: sets `MAN_SITHDIF_DONE`. Picks lines in `man26_selamb2`, `man26_seljud1`, `k_hjol_dialog` and 12 more. See the value guide |
| 70 | `MAN_RODIAN_PLOT` | Number | 2 | script `k_pman_murder53`† | script `k_pman_murder45`†, script `k_pman_rodian01`†, script `k_pman_rodian02`†, script `k_pman_rodian03`† and 1 more | **1**: sets `MAN_RODIANF_DONE`. Only in scripts nothing runs |
| 71 | `MAN_MISSING_PLOT` | Number | 2–4 | `man27_shasa` (manm27aa) | `man26_duan` (manm26aa), `man26_echmerc2` (manm26aa), `man26_gluupor` (manm26ae), `man26_gonto` (danm13, manm26aa) and 19 more | **2**: gives XP. **under 2**: starts conversation; switches the controlled character; starts or stops a fight. **3**: sets `MAN_YORTALM_DONE`. Picks lines in `man26_shaelas`, `man26_seljud1`, `man26_gonto` and 18 more |
| 72 | `MAN_DAKOTAF_DONE` | Boolean | TRUE | script `k_pman_murder01`† | script `k_pman_murder01`† | Only in scripts nothing runs |
| 73 | `MAN_DUANF_DONE` | Boolean | TRUE | `man26_duan` (manm26aa) | `man26_duan` (manm26aa) | Picks lines in `man26_duan` |
| 74 | `MAN_ECHANIR_DONE` | Boolean | – | – | `man26_echmerc2` (manm26aa) | Picks lines in `man26_echmerc2`. Never set: always 0 |
| 75 | `MAN_ECHANIF_DONE` | Boolean | TRUE | `man26_echmerc2` (manm26aa) | `man26_echmerc2` (manm26aa) | Picks lines in `man26_echmerc2` |
| 76 | `MAN_ARBITER_DONE` | Boolean | FALSE, TRUE | `man26_seljud1` (manm26aa), `man26_selward` (manm26aa), `man26_trial` (manm26aa), script `complever`† (manm26ae) and 1 more | `man26_bigcomp` (manm26ae), `man26_duan` (manm26aa), `man26_echmerc2` (manm26aa), `man26_elora` (manm26aa) and 18 more | **FALSE**: starts conversation. **TRUE**: sets `MAN_TYVARKM_DONE`; opens or locks doors. Picks lines in `man26_seljud1`, `man26_repdip`, `man26_tyvark` and 17 more |
| 77 | `MAN_ELORAFN_DONE` | Boolean | TRUE | `man26_elora` (manm26aa) | `man26_elora` (manm26aa) | Picks lines in `man26_elora` |
| 78 | `MAN_FIRITHR_DONE` | Boolean | – | – | script `k_pman_pazaak02`† | Only in scripts nothing runs |
| 79 | `MAN_RODIANF_DONE` | Boolean | TRUE | script `k_pman_rodian01`† | script `k_pman_rodian01`† | Only in scripts nothing runs |
| 80 | `MAN_ECHANIT_DONE` | Boolean | TRUE | `man26_echmerc2` (manm26aa) | `man26_echmerc2` (manm26aa) | Picks lines in `man26_echmerc2` |
| 81 | `MAN_GONTOR_DONE` | Boolean | – | – | `man26_gonto` (danm13, manm26aa) | Picks lines in `man26_gonto`. Never set: always 0 |
| 82 | `MAN_MANDAL_DONE` | Boolean | TRUE | `man26_manmerc` (manm26aa) | `man26_manmerc` (manm26aa) | Picks lines in `man26_manmerc` |
| 83 | `MAN_NILKOF_DONE` | Boolean | – | – | script `k_pman_planet16`† | Only in scripts nothing runs |
| 84 | `MAN_NILKOQ_DONE` | Boolean | TRUE | `man26_nilko` (manm26aa) | `man26_echmerc2` (manm26aa), `man26_gonto` (danm13, manm26aa), `man26_irimerc` (manm26aa), `man26_manmerc` (manm26aa) and 4 more | Picks lines in `man26_irimerc`, `man26_gonto`, `man26_manmerc` and 4 more |
| 85 | `MAN_PORTF_DONE` | Boolean | TRUE | `man26_selport` (manm26ac) | `man26_selport` (manm26ac) | Picks lines in `man26_selport` |
| 86 | `MAN_PORT_ZONE` | Boolean | FALSE, TRUE | `man26_selport` (manm26ac), script `k_pman26d_enter` (manm26ad), script `k_pman_locked03` (manm26ac), script `k_pman_26c_area`† and 1 more | `man26_selport` (manm26ac), script `k_pman_locked03` (manm26ac), script `k_pman_port01` | **FALSE**: opens or locks doors. **TRUE**: opens or locks doors; sets `MAN_PORTF_DONE`. Picks lines in `man26_selport` |
| 87 | `MAN_REPDIQ_DONE` | Boolean | TRUE | `man26_repdip` (manm26ae) | `man26_repdip` (manm26ae), script `k_pman_planet22`† | Picks lines in `man26_repdip` |
| 88 | `MAN_REPRET_DONE` | Boolean | FALSE | script `k_pman_misc20`† | script `k_pman_misc02`† | Only in scripts nothing runs |
| 89 | `MAN_TYVARKT_DONE` | Boolean | FALSE | `man26_repsol2` (manm26ae) | script `k_pman_misc03`†, script `k_pman_misc04`†, script `k_pman_misc05`† | **TRUE**: sets `MAN_RANDOM` |
| 90 | `MAN_REPSPYC_DONE` | Boolean | TRUE | script `k_pman_murder17`† | script `k_pman_murder17`† | Only in scripts nothing runs |
| 91 | `MAN_CRIME_DONE` | Boolean | TRUE | `man26_selauth` (manm26aa, manm26ab), `man26_selport` (manm26ac), `man26_sithyell` (manm26ab) | `man26_selauth` (manm26aa, manm26ab) | Picks lines in `man26_selauth` |
| 92 | `MAN_SHALASF_DONE` | Boolean | – | – | script `k_pman_missing06`† | Only in scripts nothing runs |
| 93 | `MAN_SHALASQ_DONE` | Boolean | TRUE | `man26_shaelas` (manm26aa) | `man26_duan` (manm26aa), `man26_echmerc2` (manm26aa), `man26_gluupor` (manm26ae), `man26_gonto` (danm13, manm26aa) and 14 more | **TRUE**: spawns `man27_seljed5`; gives XP. Picks lines in `man26_seljud1`, `man26_selarb`, `man26_gonto` and 11 more |
| 94 | `MAN_SITHACF_DONE` | Boolean | – | – | – | **Unused** |
| 95 | `MAN_REPACF_DONE` | Boolean | TRUE | `man26_repac` (manm26aa) | `man26_repac` (manm26aa) | Picks lines in `man26_repac` |
| 96 | `MAN_SITHF_DONE` | Boolean | TRUE | `man26_sithsolar` (manm26ac, manm26ae) | `man26_sithsolar` (manm26ac, manm26ae) | Picks lines in `man26_sithsolar` |
| 97 | `MAN_SITHB1_DONE` | Boolean | TRUE | script `k_pman_misc10`† | script `k_pman_misc10`† | Only in scripts nothing runs |
| 98 | `MAN_SITHB2_DONE` | Boolean | TRUE | script `k_pman_misc09`† | script `k_pman_misc09`† | Only in scripts nothing runs |
| 99 | `MAN_DOOR_DONE` | Boolean | – | – | script `k_pman_missing11`† | Only in scripts nothing runs |
| 100 | `MAN_OPEN_DONE` | Boolean | – | – | script `k_pman_missing11`†, script `k_pman_missing12`† | Only in scripts nothing runs |
| 101 | `MAN_SITHT_DONE` | Boolean | TRUE | `man26_sithyell` (manm26ab) | `man26_sithyell` (manm26ab) | Picks lines in `man26_sithyell` |
| 102 | `MAN_SUNRYJF_DONE` | Boolean | TRUE | `man26_sunry` (manm26aa) | `man26_sunry` (manm26aa), script `k_pman_murdera10`† (manm26ac, manm26ae) | **FALSE**: sets `MAN_SUNRYF_DONE`. Picks lines in `man26_sunry` |
| 103 | `MAN_SUNRYF_DONE` | Boolean | TRUE | `man26_sunry` (manm26aa) | `man26_sunry` (manm26aa), script `k_pman_murdera10`† (manm26ac, manm26ae) | Picks lines in `man26_sunry` |
| 104 | `MAN_TYVARKD_DONE` | Boolean | TRUE | `man26_tyvark` (manm26ae) | `man26_tyvark` (manm26ae) | Picks lines in `man26_tyvark` |
| 105 | `MAN_SECRET_DONE` | Boolean | TRUE | `man26_sunry` (manm26aa) | `man26_sunry` (manm26aa), script `k_pman_murder27`†, script `k_pman_murder28`† | Picks lines in `man26_sunry` |
| 106 | `MAN_CONFESS_DONE` | Boolean | TRUE | `man26_sunry` (manm26aa) | `man26_trial` (manm26aa), script `k_pman_murder27`† | Picks lines in `man26_trial` |
| 107 | `MAN_VIGLOF_DONE` | Boolean | TRUE | `man26_viglo` (manm26aa) | `man26_viglo` (manm26aa) | Picks lines in `man26_viglo` |
| 108 | `MAN_YUKAF_DONE` | Boolean | TRUE | script `k_pman_swoop07`†, script `k_pman_swoop08`† | script `k_pman_swoop07`†, script `k_pman_swoop08`† | Only in scripts nothing runs |
| 109 | `MAN_ZORIISF_DONE` | Boolean | – | – | script `k_pman_swoop11`†, script `k_pman_swoop12`† | Only in scripts nothing runs |
| 110 | `MAN_REWARD_DONE` | Boolean | TRUE | script `k_pman_planet26`† | – | Only in scripts nothing runs |
| 111 | `MAN_ELORAFT_DONE` | Boolean | TRUE | `man26_elora` (manm26aa) | `man26_elora` (manm26aa) | Picks lines in `man26_elora` |
| 112 | `MAN_REPS_DONE` | Boolean | – | – | script `k_pman_murder33`† | Only in scripts nothing runs |
| 113 | `MAN_SITHS_DONE` | Boolean | TRUE | script `k_pman_missing14`† | script `k_pman_missing13`† | Only in scripts nothing runs |
| 114 | `MAN_FIRITHI_DONE` | Boolean | – | – | script `k_pman_murder35`† | Only in scripts nothing runs |
| 115 | `MAN_FIRITHH_DONE` | Boolean | TRUE | script `k_pman_murder36`† | script `k_pman_murder34`† | Only in scripts nothing runs |
| 116 | `MAN_MERCD_DONE` | Boolean | TRUE | `man26_merc1` (manm26aa) | `man26_merc1` (manm26aa) | Picks lines in `man26_merc1` |
| 117 | `MAN_GONTOI_DONE` | Boolean | TRUE | `man26_gonto` (danm13, manm26aa) | `man26_gonto` (danm13, manm26aa) | Picks lines in `man26_gonto` |
| 118 | `MAN_GONTOH_DONE` | Boolean | TRUE | `man26_gonto` (danm13, manm26aa) | `man26_gonto` (danm13, manm26aa) | Picks lines in `man26_gonto` |
| 119 | `MAN_DAKOTA_STATE` | Number | – | – | script `k_pman_murder02`†, script `k_pman_murder03`†, script `k_pman_murder04`† | Only in scripts nothing runs |
| 120 | `MAN_DUAN_STATE` | Number | 1, 3 | script `k_pman_misc71`†, script `k_pman_misc75`† | script `k_pman_drinkd`† (manm26aa), script `k_pman_missing03`†, script `k_pman_missing04`†, script `k_pman_missing05`† | Only in scripts nothing runs |
| 121 | `MAN_LIVEA_STATE` | Number | 1, 2 | `man28_sur2` (manm28ab), script `k_pman_misc51`† | `man28_sur2` (manm28ab), script `k_pman_planet06`† | Picks lines in `man28_sur2` |
| 122 | `MAN_LIVEB_STATE` | Number | 1–4 | `man28_sur3` (manm28ac), `man28ac_comp01` (manm28ac), script `k_pman_press06` (manm28ac) | `man28_sur3` (manm28ac), script `k_pman_press06` (manm28ac) | Picks lines in `man28_sur3` |
| 123 | `MAN_JENNA_STATE` | Number | – | – | script `k_pman_murder13`†, script `k_pman_murder14`†, script `k_pman_murder15`†, script `k_pman_murder16`† | Only in scripts nothing runs |
| 124 | `MAN_VIGLO_STATE` | Number | 1, 3 | script `k_pman_misc72`†, script `k_pman_misc76`† | script `k_pman_misc15`†, script `k_pman_misc16`†, script `k_pman_misc17`† | Only in scripts nothing runs |
| 125 | `MAN_RANDOM` | Number | random | `man26_merc1` (manm26aa), `man26_repkol1` (manm26ac, manm26ad +1), `man26_repkol2` (manm26ac, manm26ad), `man26_sithkol2` (manm26ac, manm26ad) and 25 more | `man26_merc1` (manm26aa), `man26_repkol1` (manm26ac, manm26ad +1), `man26_repkol2` (manm26ac, manm26ad), `man26_sithkol2` (manm26ac, manm26ad) and 14 more | Picks lines in `man26_travel`, `man26_repkol1`, `man26_merc1` and 4 more |
| 227 | `MAN_IRIDORS_DONE` | Boolean | TRUE | `man26_irimerc` (manm26aa) | `man26_shaelas` (manm26aa) | Picks lines in `man26_shaelas` |
| 228 | `MAN_KILLS_DONE` | Boolean | TRUE | `man27_shasa` (manm27aa), script `k_pman_sasha_d` (manm27aa) | `man26_shaelas` (manm26aa) | Picks lines in `man26_shaelas` |
| 229 | `MAN_SHALASC_DONE` | Boolean | TRUE | `man26_shaelas` (manm26aa) | `man26_shaelas` (manm26aa) | Picks lines in `man26_shaelas` |
| 230 | `MAN_AFFAIR_DONE` | Boolean | FALSE, TRUE | `man26_gonto` (danm13, manm26aa), `man26_trial` (manm26aa) | script `k_pman_murder40`†, script `k_pman_murder9u`† |  |
| 231 | `MAN_GONTOM_DONE` | Boolean | TRUE | `man26_gonto` (danm13, manm26aa) | `man26_sunry` (manm26aa) | Picks lines in `man26_sunry` |
| 232 | `MAN_MIND_DONE` | Boolean | TRUE | script `k_pman_misc36`† | script `k_pman_misc35`† | Only in scripts nothing runs |
| 233 | `MAN_SITHFF_DONE` | Boolean | – | – | – | **Unused** |
| 234 | `MAN_AUTOM_DONE` | Boolean | FALSE, TRUE | script `k_pman_swoop32`†, script `k_pman_swoop33`† | script `k_pman_swoop30`†, script `k_pman_swoop31`†, script `k_pman_swoop37`† | Only in scripts nothing runs |
| 235 | `MAN_AUTOF_DONE` | Boolean | – | – | script `k_pman_swoop36`† | Only in scripts nothing runs |
| 236 | `MAN_YORTALH_DONE` | Boolean | FALSE, TRUE | `man26_yortal` (manm26ab), script `k_pman_missing32`† | script `k_pman_missing31`† |  |
| 237 | `MAN_YORTALS_DONE` | Boolean | – | – | – | **Unused** |
| 238 | `MAN_YORTALM_DONE` | Boolean | TRUE | `man26_yortal` (manm26ab) | `man26_yortal` (manm26ab) | Picks lines in `man26_yortal` |
| 239 | `MAN_QUEEDLE_DONE` | Boolean | – | – | script `k_pman_swoop15`† | Only in scripts nothing runs |
| 244 | `MAN_HUKTAL_DONE` | Boolean | FALSE | script `k_pman_swoop04`† | script `k_pman_swoop04`† | Only in scripts nothing runs |
| 245 | `MAN_SWOOPR_DONE` | Boolean | FALSE | script `k_pman_swoop25`† | script `k_pman_swoop25`† | Only in scripts nothing runs |
| 246 | `MAN_AUTOGM_DONE` | Boolean | TRUE | script `k_pman_swoop32`†, script `k_pman_swoop33`† | script `k_pman_swoop31`† | Only in scripts nothing runs |
| 247 | `MAN_AUTOGF_DONE` | Boolean | – | – | script `k_pman_swoop36`† | Only in scripts nothing runs |
| 248 | `MAN_SITHSMF_DONE` | Boolean | TRUE | script `k_pman_misc46`† | script `k_pman_misc46`† | Only in scripts nothing runs |
| 249 | `MAN_SITHSFF_DONE` | Boolean | TRUE | script `k_pman_swoop34`† | – | Only in scripts nothing runs |
| 250 | `MAN_SITHSC_DONE` | Boolean | TRUE | script `k_pman_misc47`† | script `k_pman_misc47`† | Only in scripts nothing runs |
| 255 | `MAN_SHASAQ_DONE` | Boolean | – | – | – | **Unused** |
| 299 | `MAN_SITHMEF_DONE` | Boolean | TRUE | `man26_sithneg` (manm26aa, manm26ab) | `man26_sithneg` (manm26aa, manm26ab) | Picks lines in `man26_sithneg` |
| 314 | `MAN_DOCK_STATE` | Number | counts up | script `k_pman_26d_area`† | script `k_pman_26d_area`† | **0**: spawns `man26d_strshpa`, `man26d_strshpb`, `man26d_strshpc`; removes `man26d_strshpa`, `man26d_strshpb`, `man26d_strshpc`; gives XP. **1**: removes `man26d_strshpa`, `man26d_strshpb`, `man26d_strshpc`; gives XP. **2**: removes `man26d_strshpa`, `man26d_strshpb`, `man26d_strshpc`; gives XP. **3**: spawns `man26d_strshpa`, `man26d_strshpb`, `man26d_strshpc`; removes `man26d_strshpa`, `man26d_strshpb`, `man26d_strshpc`; gives XP. **4**: spawns `man26d_strshpa`, `man26d_strshpb`, `man26d_strshpc`; gives XP. 1 more cases. Only in scripts nothing runs |
| 359 | `MAN_SHALASH_DONE` | Boolean | FALSE, TRUE | `man26_shaelas` (manm26aa) | `man26_shaelas` (manm26aa) | Picks lines in `man26_shaelas` |
| 360 | `MAN_VOLUME_A` | Number | 0, 3, counts down, counts up | `man28_puzzle` (manm28ad), script `test004` (manm28ad), script `test005`† (manm28ad) | `man28_puzzle` (manm28ad), script `k_pman_28ad_area` (manm28ad), script `test004` (manm28ad), script `test005`† (manm28ad) | Picks lines in `man28_puzzle` |
| 361 | `MAN_VOLUME_B` | Number | 0, 5, counts down, counts up | `man28_puzzle` (manm28ad) | `man28_puzzle` (manm28ad), script `k_pman_28ad_area` (manm28ad) | Picks lines in `man28_puzzle` |
| 415 | `MAN_HAS_CHUM` | Boolean | TRUE | script `k_pman_body01`† | – | Only in scripts nothing runs |
| 416 | `MAN_OFF_TUR` | Boolean | – | – | – | **Unused** |
| 417 | `MAN_OFF_SEN` | Boolean | TRUE | `k_pman_comp01` (danm16, manm28aa +1), `man28aa_comp01` (manm28aa) | `man28aa_comp01` (manm28aa) | Picks lines in `man28aa_comp01` |
| 418 | `MAN_OFF_PAT` | Boolean | – | – | – | **Unused** |
| 419 | `MAN_SWOOPREG` | Boolean | TRUE | script `k_pman_swoop41`† | script `k_pman_swoop39`†, script `k_pman_swoop40`† | Only in scripts nothing runs |
| 435 | `MAN_PRESS_ON` | Boolean | FALSE, TRUE | `man28_sur3` (manm28ac), `man28ac_comp01` (manm28ac), script `k_pman_press06` (manm28ac) | `man28ac_comp01` (manm28ac), script `k_pman_area_28a`, script `k_pman_comp34`†, script `k_pman_press04`† (manm28ac) | **FALSE**: starts conversation; switches the controlled character; starts or stops a fight. **TRUE**: harms characters; sets `MAN_PRESS_STATE`. Picks lines in `man28ac_comp01` |
| 436 | `MAN_PRESS_STATE` | Number | 0, counts up | script `k_pman_area_28a`, script `k_pman_comp33`† | script `k_pman_area_28a` |  |
| 460 | `MAN_REPHACK_DONE` | Boolean | TRUE | script `k_pman_planet47`† | `man26_reptech` (manm26ac, manm26ae) | **TRUE**: sets `MAN_REPTECH2_DONE`. Picks lines in `man26_reptech` |
| 461 | `MAN_SITHPASS_DONE` | Boolean | TRUE | `man26_repint` (manm26ae) | `man26_repint` (manm26ae), `man26_reptech` (manm26ac, manm26ae), `man26_sithdip` (manm26ab), `man27_sithlieu` (manm27aa) | Picks lines in `man26_sithdip`, `man26_reptech`, `man26_repint` and 1 more |
| 462 | `MAN_INTERR_DONE` | Boolean | TRUE | `man26_repint` (manm26ae) | `man26_repint` (manm26ae) | Picks lines in `man26_repint` |
| 463 | `MAN_THRESHOLD` | Number | 0, counts up | `man26_repint` (manm26ae), script `k_pman_planet62`† | `man26_repint` (manm26ae), script `k_pman_planet50`†, script `k_pman_planet51`†, script `k_pman_planet62`† | Picks lines in `man26_repint` |
| 465 | `MAN_PERS_DONE` | Boolean | FALSE, TRUE | `man26_repint` (manm26ae) | `man26_repint` (manm26ae), script `k_pman_planet62`† | **TRUE**: sets `MAN_THRESHOLD`. Picks lines in `man26_repint` |
| 466 | `MAN_TORTA_STATE` | Number | 0, counts up | `man26_repint` (manm26ae) | `man26_repint` (manm26ae) | Picks lines in `man26_repint` |
| 467 | `MAN_TORTB_STATE` | Number | 0, counts up | `man26_repint` (manm26ae) | `man26_repint` (manm26ae) | Picks lines in `man26_repint` |
| 468 | `MAN_TORTC_STATE` | Number | 0, counts up | `man26_repint` (manm26ae) | `man26_repint` (manm26ae) | Picks lines in `man26_repint` |
| 469 | `MAN_PTRAP_DONE` | Boolean | TRUE | `man28_sur3` (manm28ac) | script `k_pman_comp35`† |  |
| 471 | `MAN_SUNAFF_DONE` | Boolean | FALSE, TRUE | `man26_elora` (manm26aa), `man26_firith` (manm26ae), `man26_gonto` (danm13, manm26aa), `man26_ignus` (manm26ae) and 1 more | `man26_elora` (manm26aa), `man26_sunry` (manm26aa) | Picks lines in `man26_elora`, `man26_sunry` |
| 472 | `MAN_SUNAFFD_DONE` | Boolean | TRUE | `man26_elora` (manm26aa), `man26_sunry` (manm26aa) | `man26_elora` (manm26aa), `man26_firith` (manm26ae), `man26_ignus` (manm26ae), `man26_sunry` (manm26aa) and 1 more | **FALSE**: sets `MAN_SUNAFF_DONE`. Picks lines in `man26_trial`, `man26_elora`, `man26_sunry` |
| 473 | `MAN_ELORAS_DONE` | Boolean | TRUE | `man26_firith` (manm26ae) | `man26_firith` (manm26ae), `man26_trial` (manm26aa) | Picks lines in `man26_firith`, `man26_trial` |
| 474 | `MAN_IGNUSL_DONE` | Boolean | TRUE | `man26_ignus` (manm26ae) | `man26_ignus` (manm26ae), `man26_trial` (manm26aa) | Picks lines in `man26_ignus`, `man26_trial` |
| 502 | `MAN_TRIAL_JUDNUM` | Number | 0–5 | `man26_trial` (manm26aa) | `man26_selarb` (manm26aa), `man26_trial` (manm26aa) | Picks lines in `man26_selarb`, `man26_trial` |
| 503 | `MAN_SELJUD1_STATE` | Number | 0, counts down, counts up | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial`. See the value guide |
| 504 | `MAN_SELJUD2_STATE` | Number | 0, counts down, counts up | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial` |
| 505 | `MAN_SELJUD3_STATE` | Number | 0, counts down, counts up | `man26_trial` (manm26aa), script `k_pman_murder84`† | `man26_trial` (manm26aa), script `k_pman_murder84`† | Picks lines in `man26_trial` |
| 506 | `MAN_SELJUD4_STATE` | Number | 0, counts down, counts up | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial` |
| 507 | `MAN_SELJUD5_STATE` | Number | 0, counts down, counts up | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial` |
| 511 | `MAN_GLUUPEV_DONE` | Boolean | TRUE | `man26_gluupor` (manm26ae) | `man26_gluupor` (manm26ae), `man26_sunry` (manm26aa), `man26_trial` (manm26aa), script `k_pman_rodian07`† (manm26ac, manm26ae) | Picks lines in `man26_trial`, `man26_sunry`, `man26_gluupor` |
| 512 | `MAN_QUESTION_STATE` | Number | 0, counts up | `man26_trial` (manm26aa) | `man26_trial` (manm26aa), script `k_pman_murder9a`†, script `k_pman_murder9u`† | Picks lines in `man26_trial` |
| 515 | `MAN_TRIALARG1` | Boolean | TRUE | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial` |
| 516 | `MAN_TRIALARG2` | Boolean | TRUE | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial` |
| 517 | `MAN_TRIALARG3` | Boolean | TRUE | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial` |
| 518 | `MAN_TRIALARG4` | Boolean | TRUE | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial` |
| 519 | `MAN_TRIALARG5` | Boolean | TRUE | `man26_trial` (manm26aa) | `man26_trial` (manm26aa) | Picks lines in `man26_trial` |
| 544 | `MAN_TYVARKM_DONE` | Boolean | TRUE | `man26_tyvark` (manm26ae) | `man26_tyvark` (manm26ae) | Picks lines in `man26_tyvark` |
| 589 | `MAN_SWOOP_DONE` | Boolean | FALSE | script `k_pman_26b_area` (manm26ab) | – | Never read |
| 590 | `MAN_SWOOP_MIN` | Number | 0, worked out | script `heartbeat` (manm26mg), script `k_pman_26b_area` (manm26ab) | script `k_pman_26b_area` (manm26ab) |  |
| 591 | `MAN_SWOOP_SEC` | Number | 0, worked out | script `heartbeat` (manm26mg), script `k_pman_26b_area` (manm26ab) | script `k_pman_26b_area` (manm26ab) |  |
| 592 | `MAN_SWOOP_MSEC` | Number | 0, worked out | script `heartbeat` (manm26mg), script `k_pman_26b_area` (manm26ab) | script `k_pman_26b_area` (manm26ab) |  |
| 595 | `MAN_SHORTCUT` | Boolean | TRUE | script `k_pman_at02` | script `k_pman_lock01` (manm28aa) | **FALSE**: starts conversation `man28_door1`. **TRUE**: starts conversation |
| 604 | `MAN_HRAKERT_DONE` | Boolean | FALSE, TRUE | `man28_merc` (manm28aa), script `k_pman_27_areae` (manm27aa) | `man28_merc` (manm28aa) | Picks lines in `man28_merc` |
| 606 | `MAN_SITHBASE` | Boolean | – | – | `man26_repamb` (manm26ac, manm26ae), `man26_sithamb` (manm26ac) | Picks lines in `man26_repamb`, `man26_sithamb`. Never set: always 0 |
| 616 | `MAN_REPTECH1_DONE` | Boolean | TRUE | `man26_repint` (manm26ae), `man26_reptech` (manm26ac, manm26ae) | `man26_repint` (manm26ae), `man26_reptech` (manm26ac, manm26ae) | Picks lines in `man26_reptech`, `man26_repint` |
| 617 | `MAN_REPTECH2_DONE` | Boolean | TRUE | `man26_reptech` (manm26ac, manm26ae) | `man26_reptech` (manm26ac, manm26ae) | Picks lines in `man26_reptech` |
| 619 | `MAN_INTER_NUM` | Number | 0, counts up | `man26_repint` (manm26ae) | `man26_repint` (manm26ae) | Picks lines in `man26_repint` |
| 622 | `MAN_COMP_DONE` | Boolean | TRUE | script `k_pman_comp11`† | script `k_pman_comp10`† | Only in scripts nothing runs |
| 623 | `MAN_YORTALF_DONE` | Boolean | TRUE | `man26_yortal` (manm26ab) | `man26_yortal` (manm26ab) | Picks lines in `man26_yortal` |
| 631 | `man_HuktaThreatened` | Boolean | TRUE | `man26_hukta` (manm26ab) | `man26_hukta` (manm26ab), `man26_swpreg` (manm26ab) | Picks lines in `man26_hukta`, `man26_swpreg` |
| 632 | `man_ManaanRaceState` | Number | 1–3 | script `k_pman_26b_area` (manm26ab), script `k_pman_raceset_1`†, script `k_pman_raceset_2`†, script `k_pman_raceset_3`† and 1 more | `dan13_karal` (danm13), `kas22_eli_01` (kas_m22aa), `kas22_xglobal_01` (kas_m22aa), `kor33_czerkarep` (korr_m33aa) and 35 more | **over 0**: gives XP. **1**: journal `Man26ab_swoopraces 60`. **2**: journal `Man26ab_swoopraces 80`; sets `man_HuktaMad`. **3**: gives XP; sets `tat_NewsBlocks`, `tat_LinesChecked`, `MAN_TYVARKS_DONE` +3. Picks lines in `man26_swpreg`, `man26_swoop1`, `man26_swoop1a` and 30 more |
| 634 | `man_PlayerLostLast` | Boolean | FALSE, TRUE | `man26_swpreg` (manm26ab), script `k_pman_26b_area` (manm26ab), script `k_pman_lostset_q`†, script `k_pman_lostset_y`† | `man26_swoop1` (manm26ab), `man26_swoop1a` (manm26ab), `man26_swoop1q` (manm26ab), `man26_swoop1r` (manm26ab) and 3 more | Picks lines in `tat17_04celis_01`, `man26_swoop1`, `man26_swoop2` and 4 more |
| 637 | `MAN_HRAKERT_START` | Boolean | TRUE | `man28_merc` (manm28aa), script `k_pdan_28a_area` (manm28aa) | `man26_repdip` (manm26ae), script `k_pman_area_26e` (manm26ae), script `k_pman_door11`, script `k_pman_roland03` (manm26ae) | **TRUE**: starts conversation `man26_repdipt`; switches the controlled character; gives XP. Picks lines in `man26_repdip` |
| 642 | `man_QueedleUpgrade` | Boolean | TRUE | `man26_queedle` (manm26ab) | `man26_queedle` (manm26ab), script `k_pman_26b_area` (manm26ab) | **TRUE**: sets `tat_QueedleState`. Picks lines in `man26_queedle` |
| 643 | `man_HuktaMad` | Boolean | TRUE | script `k_pman_26b_area` (manm26ab), script `k_pman_raceset_3`† | `man26_hukta` (manm26ab) | Picks lines in `man26_hukta` |
| 658 | `MAN_SITHBASE_SEALED` | Boolean | TRUE | script `k_pman_27_init01` | `man26_merch` (manm26ad), `man26_nilko` (manm26aa), `man26_sel1` (manm26ac), `man26_sel2` (manm26ab) and 19 more | **FALSE**: starts conversation; switches the controlled character; starts or stops a fight. **TRUE**: removes `man26_sithdip`, `pman_sithwar`, `man26_repint` +2; starts conversation; changes the party. Picks lines in `man26_selamb2`, `man26_selport`, `man26_merch` and 10 more |
| 662 | `MAN_TYVARKS_DONE` | Boolean | TRUE | `man26_tyvark` (manm26ae), script `k_pman_misc59` (manm26ac) | `man26_tyvark` (manm26ae), script `k_pman_misc59` (manm26ac) | Picks lines in `man26_tyvark` |
| 663 | `MAN_TYVARKC_DONE` | Boolean | TRUE | `man26_tyvark` (manm26ae), script `k_pman_misc60` (manm26ac) | `man26_tyvark` (manm26ae), script `k_pman_misc60` (manm26ac) | Picks lines in `man26_tyvark` |
| 669 | `MAN_YORTALK_DONE` | Boolean | TRUE | `man26_yortal` (manm26ab) | `man26_yortal` (manm26ab) | Picks lines in `man26_yortal` |
| 670 | `MAN_YORTALC_DONE` | Boolean | TRUE | `man26_yortal` (manm26ab) | `man26_yortal` (manm26ab) | Picks lines in `man26_yortal` |
| 673 | `MAN_MIN_QUEED` | Number | – | – | – | **Unused** |
| 674 | `MAN_SEC_QUEED` | Number | – | – | – | **Unused** |
| 675 | `MAN_MSEC_QUEED` | Number | – | – | – | **Unused** |
| 676 | `MAN_SWOOP_OPP` | Number | 0–4 | `man26_swpreg` (manm26ab), script `k_pman_26b_area` (manm26ab), script `k_pman_opp05`† (manm26ab) | script `k_pman_26b_area` (manm26ab) | **1**: journal `Man26ab_swoopraces 50`; gives XP; sets `man_PlayerLostLast`, `man_ManaanRaceState`, `tat_QueedleState`. **2**: journal `Man26ab_swoopraces 50`, `Man26ab_swoopraces 60`; gives XP; sets `man_PlayerLostLast`, `man_ManaanRaceState`. **3**: journal `Man26ab_swoopraces 60`, `Man26ab_swoopraces 80`; gives XP; sets `man_HuktaMad`, `man_PlayerLostLast`, `man_ManaanRaceState`. **4**: journal `Man26ab_swoopraces 80`; gives XP; sets `man_PlayerLostLast`, `man_ManaanRaceState` |
| 677 | `MAN_BEST_MIN` | Number | worked out | script `k_pman_26b_area` (manm26ab) | script `k_pman_26b_area` (manm26ab) |  |
| 678 | `MAN_BEST_SEC` | Number | worked out | script `k_pman_26b_area` (manm26ab) | script `k_pman_26b_area` (manm26ab) |  |
| 679 | `MAN_BEST_MSEC` | Number | worked out | script `k_pman_26b_area` (manm26ab) | script `k_pman_26b_area` (manm26ab) |  |
| 741 | `MAN_WATER_A` | Boolean | FALSE, TRUE | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 4 more | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 6 more | **FALSE**: sets `MAN_WATER_D`, `MAN_WATER_B`, `MAN_WATER_C` +2; opens or locks doors. **TRUE**: sets `MAN_WATER_B`, `MAN_WATER_C`, `MAN_WATER_D` +2. Picks lines in `man27_warning005`, `man27_warning006`, `man27_warning` and 3 more. Also reached by [a built name](#names-put-together-at-run-time) |
| 742 | `MAN_WATER_B` | Boolean | FALSE, TRUE | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 3 more | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 5 more | **FALSE**: sets `MAN_WATER_A`, `MAN_WATER_C`, `MAN_WATER_D` +2; opens or locks doors. **TRUE**: sets `MAN_WATER_A`, `MAN_WATER_C`, `MAN_WATER_D` +2. Picks lines in `man27_warning005`, `man27_warning006`, `man27_warning` and 3 more. Also reached by [a built name](#names-put-together-at-run-time) |
| 743 | `MAN_WATER_C` | Boolean | FALSE, TRUE | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 4 more | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 6 more | **FALSE**: sets `MAN_WATER_A`, `MAN_WATER_B`, `MAN_WATER_D` +2; opens or locks doors. **TRUE**: sets `MAN_WATER_A`, `MAN_WATER_B`, `MAN_WATER_D` +2. Picks lines in `man27_warning005`, `man27_warning006`, `man27_warning` and 3 more. Also reached by [a built name](#names-put-together-at-run-time) |
| 744 | `MAN_WATER_D` | Boolean | FALSE, TRUE | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 5 more | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 7 more | **FALSE**: sets `MAN_WATER_A`, `MAN_WATER_B`, `MAN_WATER_C` +2; opens or locks doors. **TRUE**: sets `MAN_WATER_A`, `MAN_WATER_B`, `MAN_WATER_C` +2. Picks lines in `man27_warning005`, `man27_warning006`, `man27_warning` and 3 more. Also reached by [a built name](#names-put-together-at-run-time) |
| 745 | `MAN_WATER_E` | Boolean | FALSE, TRUE | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 3 more | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 5 more | **FALSE**: sets `MAN_WATER_A`, `MAN_WATER_B`, `MAN_WATER_C` +2; opens or locks doors. **TRUE**: sets `MAN_WATER_A`, `MAN_WATER_B`, `MAN_WATER_C` +2. Picks lines in `man27_warning005`, `man27_warning006`, `man27_warning` and 3 more. Also reached by [a built name](#names-put-together-at-run-time) |
| 746 | `MAN_WATER_F` | Boolean | FALSE, TRUE | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 3 more | `man27_warning002` (manm27aa), `man27_warning003` (manm27aa), `man27_warning004` (manm27aa), `man27_warning005` (manm27aa) and 5 more | **FALSE**: sets `MAN_WATER_A`, `MAN_WATER_B`, `MAN_WATER_C` +2; opens or locks doors. **TRUE**: sets `MAN_WATER_A`, `MAN_WATER_B`, `MAN_WATER_C` +2. Picks lines in `man27_warning005`, `man27_warning006`, `man27_warning` and 3 more. Also reached by [a built name](#names-put-together-at-run-time) |
| 789 | `MAN_SSPARK1` | Boolean | TRUE | `man27_comp02` (manm27aa) | `man27_comp02` (manm27aa) | Picks lines in `man27_comp02` |
| 790 | `MAN_SSPARK2` | Boolean | TRUE | `man27_comp02` (manm27aa) | `man27_comp02` (manm27aa) | Picks lines in `man27_comp02` |
| 791 | `MAN_SSPARK3` | Boolean | TRUE | `man27_comp02` (manm27aa), `man27_comp03` (manm27aa), script `k_pman_spark07`† (manm27aa) | `man27_comp02` (manm27aa), `man27_comp03` (manm27aa) | Picks lines in `man27_comp03`, `man27_comp02` |
| 792 | `MAN_SDROID1` | Boolean | – | – | – | **Unused** |
| 793 | `MAN_SDROID2` | Boolean | – | – | – | **Unused** |
| 801 | `MAN_FDROID` | Boolean | – | – | `k_pman_comp01` (manm27aa) | Never set: always 0 |
| 802 | `MAN_RDROID` | Boolean | TRUE | `k_pman_comp01` (manm27aa), `man27_comp03` (manm27aa) | `k_pman_comp01` (manm27aa), `man27_comp03` (manm27aa) | Picks lines in `man27_comp03` |
| 815 | `MAN_GAS1` | Boolean | TRUE | `k_pman_comp01` (danm16, manm27aa +2) | `k_pman_comp01` (danm16, manm27aa +2) | Picks lines in `k_pman_comp01` |
| 816 | `MAN_GAS2` | Boolean | TRUE | `k_pman_comp01` (danm16, manm27aa +2) | `k_pman_comp01` (danm16, manm27aa +2) | Picks lines in `k_pman_comp01` |
| 830 | `MAN_ENTER` | Boolean | FALSE, TRUE | script `k_pman_enter4` (manm26ad), script `k_pman_enter5` (manm26ad), script `k_pman_enter6` (manm26ad), script `k_pman_enter7` (manm26ad) and 4 more | – | Never read |
| 850 | `MAN_GONTON` | Number | counts up | `man26_gonto` (danm13, manm26aa) | `man26_gonto` (danm13, manm26aa) | **at least 9**: sets `G_Paz_JustPlayed`. **at least 10**: sets `G_Paz_JustPlayed`. Picks lines in `man26_gonto` |
| 918 | `MAN_GO_TO_JAIL` | Boolean | FALSE, TRUE | `man26_sithyell` (manm26ab), script `k_pman_jail03` (manm26aa) | script `k_pman_jail03` (manm26aa) | **TRUE**: starts conversation `man26_selauth` |
| 933 | `MAN_OFFICIAL_RACE` | Boolean | FALSE, TRUE | `man26_swpreg` (manm26ab), script `k_pman_26b_area` (manm26ab) | script `k_pman_26b_area` (manm26ab) | **FALSE**: starts conversation. **TRUE**: starts conversation |
| 952 | `Man_Force_Comment` | Boolean | TRUE | `man26_selport` (manm26ac) | `man26_selport` (manm26ac) | Picks lines in `man26_selport` |
| 953 | `MAN_JOLAN_NUM` | Number | counts up | script `k_pman_jolanend` (manm26ac) | `man26_jolan` (manm26ac), script `k_pman_jolanend` (manm26ac) | **10**: sets `G_Paz_JustPlayed`. **over 10**: sets `G_Paz_JustPlayed`. Picks lines in `man26_jolan` |
| 958 | `MAN_SITH_FIELD` | Boolean | TRUE | `man27_comp02` (manm27aa) | `man27_comp02` (manm27aa) | Picks lines in `man27_comp02` |
| 960 | `MAN_JUST_RACED` | Boolean | FALSE, TRUE | `man26_return` (manm26ab), `man26_swpreg` (manm26ab), `man26_zoffice_01` (manm26ab), script `k_pman_26b_area` (manm26ab) | `man26_swpreg` (manm26ab), `man26_zoffice_01` (manm26ab) | Picks lines in `man26_swpreg`, `man26_zoffice_01` |
| 961 | `MAN_COMP_STATE` | Number | 0–6 | `man26_bigcomp` (manm26ae) | `man26_bigcomp` (manm26ae) | Picks lines in `man26_bigcomp` |
| 993 | `MAN_TEMP` | Boolean | FALSE, TRUE | script `k_pman_temp01` (manm26ab) | `man26_selarrest` (manm26ab), `man27_sithlieu` (manm27aa), script `k_pman_temp01` (manm26ab) | Picks lines in `man26_selarrest`, `man27_sithlieu` |
| 994 | `MAN_CARD_GIVEN` | Boolean | TRUE | `man26_bigcomp` (manm26ae) | `man26_bigcomp` (manm26ae) | Picks lines in `man26_bigcomp` |
| 1000 | `MAN_STEAM_OFF` | Boolean | TRUE | `man27_comp02` (manm27aa), script `k_pman_steam11` (manm27aa) | script `k_pman_steam02` (manm27aa), script `k_pman_steam03` (manm27aa) | **FALSE**: gives XP; harms characters |
| 1005 | `MAN_STARMAP_FOUND` | Boolean | TRUE | script `demo_trig03` (manm28ad) | script `k_pman_area_26e` (manm26ae), script `k_pman_at01`, script `k_pman_at02`, script `k_pman_post01` (manm26ae) | **FALSE**: moves the player to `manm28aa`, `manm28ac`; starts conversation; sets `MAN_SHORTCUT`. **TRUE**: starts conversation; switches the controlled character; spawns `man26_cutdrd01`, `man26_cutdrd02`, `man26_cutdrd03` +2 |
| 1006 | `MAN_TRIAL2_START` | Boolean | FALSE, TRUE | script `k_pman_26a_area`, script `k_pman_post07` (manm26ae) | script `k_pman_26a_area` | **TRUE**: starts conversation; repositions characters |
| 1007 | `MAN_EXILED` | Boolean | TRUE | `man26_pcexile` (manm26aa) | script `k_pman26d_enter` (manm26ad), script `k_pman_post10` (manm26aa) | **TRUE**: moves the player to `ebo_m12aa`; opens or locks doors |
| 1008 | `MAN_PCTRIAL` | Boolean | TRUE | `man26_pcexile` (manm26aa) | `man26_selarb` (manm26aa) | Picks lines in `man26_selarb` |
| 1009 | `MAN_PROVOKE` | Boolean | FALSE, TRUE | `man26_pcexile` (manm26aa), `man26_selarb` (manm26aa), script `k_pman_pc02`† (manm26aa) | script `k_pman_pc01`† (manm26aa) |  |
| 1010 | `MAN_THREAT` | Boolean | TRUE | `man26_pcexile` (manm26aa) | `man26_selarb` (manm26aa) | Picks lines in `man26_selarb` |
| 1011 | `MAN_SARBITER` | Boolean | TRUE | `man26_selarb` (manm26aa) | `man26_selarb` (manm26aa) | **TRUE**: repositions characters. Picks lines in `man26_selarb` |
| 1012 | `MAN_JUDGES` | Boolean | TRUE | script `k_pman_pc15`† (manm26aa) | `man26_selarb` (manm26aa) | Picks lines in `man26_selarb` |
| 1013 | `MAN_PROOF` | Boolean | TRUE | `man26_selarb` (manm26aa) | `man26_pcexile` (manm26aa), `man26_seljud1` (manm26aa) | Picks lines in `man26_pcexile`, `man26_seljud1` |
| 1016 | `MAN_INFO` | Boolean | TRUE | `man26_repdip` (manm26ae) | `man26_nilko` (manm26aa), `man26_selarb` (manm26aa) | Picks lines in `man26_nilko`, `man26_selarb` |
| 1040 | `MAN_SE` | Boolean | TRUE | `man27_comp02` (manm27aa) | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | **FALSE**: turns hostile `Drdmktwo`, `man27_adroid01`, `man27_room1` +1. **TRUE**: changes sides `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; starts or stops a fight. Picks lines in `man27_comp02` |
| 1041 | `MAN_SEO` | Boolean | TRUE | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | **FALSE**: turns hostile `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; changes sides `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; starts or stops a fight. Picks lines in `man27_comp02` |
| 1042 | `MAN_SC` | Boolean | TRUE | `man27_comp02` (manm27aa) | `man27_comp02` (manm27aa) | Picks lines in `man27_comp02` |
| 1043 | `MAN_FC` | Boolean | TRUE | `man27_comp02` (manm27aa) | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | **FALSE**: turns hostile `Drdmktwo`, `man27_adroid01`, `man27_room1` +1. **TRUE**: changes sides `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; starts or stops a fight. Picks lines in `man27_comp02` |
| 1044 | `MAN_FCO` | Boolean | TRUE | `man27_comp02` (manm27aa) | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | **FALSE**: turns hostile `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; changes sides `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; starts or stops a fight. Picks lines in `man27_comp02` |
| 1045 | `MAN_ST` | Boolean | TRUE | `man27_comp02` (manm27aa), script `k_pman_steam11` (manm27aa) | `man27_comp02` (manm27aa) | Picks lines in `man27_comp02` |
| 1046 | `MAN_DI` | Boolean | TRUE | `man27_comp02` (manm27aa) | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | **FALSE**: turns hostile `Drdmktwo`, `man27_adroid01`, `man27_room1` +1. **TRUE**: changes sides `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; starts or stops a fight. Picks lines in `man27_comp02` |
| 1047 | `MAN_DIO` | Boolean | TRUE | `man27_comp02` (manm27aa) | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | **FALSE**: turns hostile `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; changes sides `Drdmktwo`, `man27_adroid01`, `man27_room1` +1; starts or stops a fight. Picks lines in `man27_comp02` |
| 1048 | `MAN_LOWCOMP` | Boolean | FALSE, TRUE | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa), script `k_pman_comp19` (manm27aa) | `man27_comp02` (manm27aa) | Picks lines in `man27_comp02` |
| 1049 | `MAN_TOPCOMP` | Boolean | FALSE | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | script `k_pman_comp25`† (manm27aa) |  |
| 1108 | `MAN_TEMP2` | Boolean | TRUE | `man26_selarrest` (manm26ab) | `man26_yortal` (manm26ab) | Picks lines in `man26_yortal` |
| 1119 | `MAN_AREA1` | Boolean | TRUE | `k_pman_comp01` (manm28aa) | `k_pman_comp01` (manm28aa) | Picks lines in `k_pman_comp01` |
| 1146 | `MAN_AREA2` | Boolean | TRUE | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | `k_pman_comp01` (manm27aa), `man27_comp02` (manm27aa) | Picks lines in `k_pman_comp01`, `man27_comp02` |
| 1158 | `MAN_SHOP` | Number | counts up | script `k_pman_shop01` (manm26ae) | `man26_repsol2` (manm26ae), script `k_pman_shop01` (manm26ae) | **1**: gives XP. **2**: gives XP. **3**: gives XP. **under 3**: starts conversation; gives XP. Picks lines in `man26_repsol2` |

### Korriban

130 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 197 | `KOR_KNOW_ACADEMY` | Number | 1 | `kor33_bartender` (korr_m33aa), `kor33_czerkarep` (korr_m33aa), `kor33_mechanic` (korr_m33aa), `kor33_portauth` (korr_m33aa) and 2 more | `kor33_bartender` (korr_m33aa), `kor33_czerkarep` (korr_m33aa), `kor33_mechanic` (korr_m33aa), `kor33_portauth` (korr_m33aa) | Picks lines in `kor33_bartender`, `kor33_czerkarep`, `kor33_portauth` and 1 more |
| 198 | `KOR_KNOW_EXCAV` | Number | 1 | `kor33_bartender` (korr_m33aa), `kor33_czerkarep` (korr_m33aa), `kor33_mechanic` (korr_m33aa), `kor33_pilot1` (korr_m33aa) | `kor33_bartender` (korr_m33aa), `kor33_czerkarep` (korr_m33aa), `kor33_mechanic` (korr_m33aa), `kor33_portauth` (korr_m33aa) and 2 more | Picks lines in `kor33_bartender`, `kor35_kelal`, `kor33_czerkarep` and 2 more |
| 199 | `KOR_KNOW_SHYRACK` | Number | 1 | script `k_pkor_tdshyrack`† (korr_m33aa) | script `k_pkor_knshyrack`† (korr_m33aa) | Only in scripts nothing runs |
| 200 | `KOR_SITHJOIN` | Number | 1, 2 | `kor35_utharwynn` (korr_m35aa), script `k_pkor_testsdone`† (korr_m35aa) | `k33_academyguard` (korr_m33ab), `kor33_mekfight2` (korr_m33ab), `kor35_sithguard` (korr_m35aa), script `k33b_openacademy` (korr_m33ab) and 5 more | **over 0**: removes `kor33_mekel`, `kor33_mekfight1`, `kor33_mekfight2` +2; gives XP; opens or locks doors. Picks lines in `kor35_sithguard`, `k33_academyguard`, `kor33_mekfight2` |
| 201 | `KOR_SITHTEST` | Number | 1, 6, 9, 10 | `kor35_utharwynn` (korr_m35aa), script `k35_ud_yuthura` (korr_m35aa), script `k35_ud_sithstudn`† (korr_m35aa), script `k_pkor_endacad`† (korr_m35aa) and 3 more | `kor33_alien` (korr_m33aa), `kor33_citizenf` (korr_m33aa), `kor33_citizenm` (korr_m33aa), `kor33_czerkarep` (korr_m33aa) and 9 more | Picks lines in `kor35_utharwynn`, `kor33_alien`, `kor33_citizenf` and 7 more |
| 202 | `KOR_KNDFCELL` | Boolean | TRUE | script `k_pkor_tddfcell`† (korr_m36aa) | – | Only in scripts nothing runs |
| 203 | `KOR_YUTHURA1` | Number | 1–3 | `kor33_yuthura` (korr_m33aa), script `k35_init_uthar` (korr_m35aa), script `k35_ud_yuthura` (korr_m35aa), script `k_pkor_endacad`† (korr_m35aa) and 8 more | `kor33_yuthura` (korr_m33aa), `kor35_sithguard` (korr_m35aa), `kor35_utharwynn` (korr_m35aa), script `k_pkor_guard01`† (korr_m36aa) and 2 more | Picks lines in `kor35_utharwynn`, `kor35_sithguard`, `kor33_yuthura` |
| 204 | `KOR_TALK_MECH` | Boolean | – | – | – | **Unused** |
| 205 | `KOR_TALK_PORT` | Boolean | – | – | – | **Unused** |
| 206 | `KOR_PORT_OPEN` | Boolean | TRUE | `kor33_portauth` (korr_m33aa) | `kor33_portauth` (korr_m33aa) | Picks lines in `kor33_portauth` |
| 207 | `KOR_FREIGHT_RAND` | Number | 1–5 | `kor33_customer` (korr_m33aa), `kor33_czerkagrd` (korr_m33aa), `kor33_freightcap` (korr_m33aa) | `kor33_customer` (korr_m33aa), `kor33_czerkagrd` (korr_m33aa), `kor33_freightcap` (korr_m33aa) | Picks lines in `kor33_customer`, `kor33_czerkagrd`, `kor33_freightcap` |
| 208 | `KOR_TALK_PILOT1` | Boolean | TRUE | `kor33_pilot1` (korr_m33aa) | `kor33_pilot1` (korr_m33aa) | Picks lines in `kor33_pilot1` |
| 209 | `KOR_TALK_PILOT2` | Boolean | TRUE | `kor33_pilot2` (korr_m33aa) | `kor33_pilot2` (korr_m33aa) | Picks lines in `kor33_pilot2` |
| 210 | `KOR_TALK_CZERKA` | Number | 1, 2 | `kor33_czerkarep` (korr_m33aa) | `kor33_czerkarep` (korr_m33aa) | Picks lines in `kor33_czerkarep` |
| 211 | `KOR_KEL_DOUBT` | Number | 1–5 | `kor35_kelal` (korr_m35aa), `kor35_lashowe` (korr_m35aa), `kor35_utharwynn` (korr_m35aa) | `kor35_kelal` (korr_m35aa), `kor35_lashowe` (korr_m35aa), `kor35_utharwynn` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa) and 2 more | **4**: spawns `dan13_c869`, `dan13_elise`, `dan13_juhani` +4. Picks lines in `kor35_utharwynn`, `kor35_yuthuraban`, `kor35_kelal` and 1 more |
| 212 | `KOR_YUTHURA2` | Number | 1–3 | `kor35_yuthuraban` (korr_m35aa) | `kor35_yuthuraban` (korr_m35aa), `kor39_utharwynn` (korr_m39aa), `kor39_yuthura` (korr_m39aa), script `k_pkor_yuthura01`† (korr_m35aa) and 1 more | Picks lines in `kor35_yuthuraban`, `kor39_yuthura`, `kor39_utharwynn` |
| 213 | `KOR_KEL_TALK` | Boolean | – | – | – | **Unused** |
| 214 | `KOR_SITH_TALK` | Number | random | script `k_pkor_sith15`† (korr_m35aa) | script `k_pkor12`† (korr_m35aa) | Only in scripts nothing runs |
| 215 | `KOR_SITH_HOSTILE` | Number | 1–3 | script `k_pkor_uthar03`† (korr_m35aa), script `k_pkor_uthar04`† (korr_m35aa), script `k_pkor_uthar05`† (korr_m35aa) | script `k35_ud_yuthura` (korr_m35aa) | **3**: starts conversation; sets `KOR_SITHTEST`, `KOR_YUTHURA1`; repositions characters. **4**: starts conversation; sets `KOR_SITHTEST`; repositions characters |
| 216 | `KOR_DAK_LEAVE` | Boolean | TRUE | `kor36_dakvesser` (korr_m36aa) | script `k_pkor_33arenter` (korr_m33aa), script `k_pkor_ud_dak` (korr_m36aa), script `k_pkor_cantina`† (korr_m36aa) | **TRUE**: spawns `kor33a_dakvesser` |
| 217 | `KOR_TOMB_STATUE` | Number | – | – | – | **Unused** |
| 218 | `KOR_PILLARL` | Number | 24, counts down, counts up | `kor39_pillar` (korr_m39aa), script `k_pkor_tranltom`† (korr_m39aa), script `k_pkor_tranltor`† (korr_m39aa), script `k_pkor_tranmtol`† (korr_m39aa) and 1 more | `kor39_pillar` (korr_m39aa), script `k_pkor_leftmid`† (korr_m39aa), script `k_pkor_leftright`† (korr_m39aa), script `k_pkor_midleft`† (korr_m39aa) and 5 more | Picks lines in `kor39_pillar` |
| 219 | `KOR_PILLARM` | Number | 0, counts down, counts up | `kor39_pillar` (korr_m39aa), script `k_pkor_tranltom`† (korr_m39aa), script `k_pkor_tranmtol`† (korr_m39aa), script `k_pkor_tranmtor`† (korr_m39aa) and 1 more | `kor39_pillar` (korr_m39aa), script `k_pkor_leftmid`† (korr_m39aa), script `k_pkor_midleft`† (korr_m39aa), script `k_pkor_midright`† (korr_m39aa) and 5 more | Picks lines in `kor39_pillar` |
| 220 | `KOR_PILLARR` | Number | 0, counts down, counts up | `kor39_pillar` (korr_m39aa), script `k_pkor_tranltor`† (korr_m39aa), script `k_pkor_tranmtor`† (korr_m39aa), script `k_pkor_tranrtol`† (korr_m39aa) and 1 more | `kor39_pillar` (korr_m39aa), script `k_pkor_pilltalk` (korr_m39aa), script `k_pkor_leftright`† (korr_m39aa), script `k_pkor_midright`† (korr_m39aa) and 6 more | **24**: starts conversation; switches the controlled character; starts or stops a fight. Picks lines in `kor39_pillar` |
| 221 | `KOR_PILLAR_START` | Boolean | FALSE, TRUE | `kor39_pillar` (korr_m39aa) | `kor39_pillar` (korr_m39aa) | **FALSE**: sets `KOR_PILLARL`, `KOR_PILLARM`, `KOR_PILLARR` |
| 222 | `KOR_PILLAR_USE` | Boolean | TRUE | script `k_pkor_used02`† (korr_m39aa) | script `k_pkor_used01`† (korr_m39aa) | Only in scripts nothing runs |
| 256 | `KOR33_YUTHURA` | Boolean | – | – | – | **Unused** |
| 257 | `KOR35_UTHAR_TALK` | Boolean | – | – | – | **Unused** |
| 258 | `KOR37_WARDROID_DEAD` | Boolean | – | – | – | **Unused** |
| 259 | `KOR37_SARC_OPEN` | Boolean | – | – | – | **Unused** |
| 260 | `KOR37_SHIELD5C` | Boolean | – | – | – | **Unused** |
| 261 | `KOR37_SHIELD4H` | Boolean | – | – | – | **Unused** |
| 262 | `KOR37_SHIELD3H` | Boolean | – | – | – | **Unused** |
| 263 | `KOR37_SHIELD2E` | Boolean | – | – | – | **Unused** |
| 264 | `KOR37_SHIELD1C` | Boolean | – | – | – | **Unused** |
| 265 | `KOR37_DROIDHOSTILE` | Boolean | – | – | – | **Unused** |
| 266 | `KOR38B_DROID_DEAD` | Boolean | – | – | – | **Unused** |
| 267 | `KOR38B_TOMB_STATUE` | Boolean | – | – | – | **Unused** |
| 268 | `KOR39_GONG1` | Boolean | – | – | – | **Unused** |
| 269 | `KOR39_GONG2` | Boolean | – | – | – | **Unused** |
| 270 | `KOR39_GONG3` | Boolean | – | – | – | **Unused** |
| 283 | `KOR_DANEL` | Number | 1–5 | `k_hcar_dialog`, `k_hdustil_dialog` (korr_m35aa), `k_hjordo_dialog`, script `k_qa`† | `k_hcar_dialog`, `k_hdustil_dialog` (korr_m35aa), `kor35_duelcomp` (korr_m35aa), script `k_kor_swoop_01` (korr_m33aa) and 20 more | **1**: starts conversation; spawns `g_davink`, `g_jordo`, `g_lena` +2; sets `K_MESS_CARTH`. **2**: spawns `kor35_dustil`, `k35_uthar_ftlckr`; sets `KOR_DUSTIL_SPAWN`. **3**: starts conversation `kor35_carth`. Picks lines in `k_hcar_dialog`, `k_hdustil_dialog`, `kor35_duelcomp` |
| 311 | `KOR33_SHAARDAN` | Number | 1–6 | `kor33_shaardan` (korr_m33aa), `kor35_utharwynn` (korr_m35aa), `kor37_shaardan` (korr_m37aa), script `k37_ud_shaardan` (korr_m37aa) and 1 more | `kor35_shaardan` (korr_m35aa), `kor35_utharwynn` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa), `kor37_shaardan` (korr_m37aa) and 3 more | **at least 4**: removes `kor35_shaardan`. Picks lines in `kor35_utharwynn`, `kor37_shaardan`, `kor35_shaardan` and 1 more |
| 315 | `KOR33_MEKEL_REVEAL` | Boolean | TRUE | `kor33_mekel` (korr_m33ab) | `kor33_mekfight1` (korr_m33ab), `kor33_mekfight2` (korr_m33ab), `kor33_mekfight3` (korr_m33ab), `kor35_mekel` (korr_m35aa) and 1 more | Picks lines in `kor35_mekel`, `kor33_mekfight1`, `kor33_mekfight2` and 1 more |
| 318 | `KOR33_MEDALLION` | Boolean | TRUE | `k33_academyguard` (korr_m33ab), script `k33_acg_mdlknwn` (korr_m33aa) | script `k33_thug_spawn` (korr_m33aa), script `k33b_murder_spwn` (korr_m33aa) | **TRUE**: spawns `k33b_siththug1`, `k33b_siththug2`, `k33b_siththug3` +5; gives XP |
| 377 | `KOR_KNOW_YUTHURA` | Boolean | TRUE | `k33_academyguard` (korr_m33ab), `kor33_czerkarep` (korr_m33aa), `kor33_prospectf` (korr_m33aa), `kor33_prospectm` (korr_m33aa) and 1 more | `kor33_yuthura` (korr_m33aa) | Picks lines in `kor33_yuthura` |
| 378 | `KOR_SHAARDAN_SWORD` | Number | 1–3 | `kor35_utharwynn` (korr_m35aa), `kor37_shaardan` (korr_m37aa) | `kor35_utharwynn` (korr_m35aa), script `k35_trg_shaakill` (korr_m35aa), script `k35_trg_shaaswrd` (korr_m35aa), script `k_pkor_ud_shaard` (korr_m35aa) and 1 more | **2**: repositions characters. Picks lines in `kor35_utharwynn` |
| 384 | `KOR38A_REPAIRDICE` | Number | counts up | `k38a_assassindrd` (korr_m38aa) | `k38a_assassindrd` (korr_m38aa) | Picks lines in `k38a_assassindrd` |
| 391 | `KOR38B_MEKEL_TORTURE` | Number | counts up | `kor38b_jorakuln` (korr_m38ab) | `kor38b_jorakuln` (korr_m38ab) | Picks lines in `kor38b_jorakuln` |
| 395 | `KOR_LASHOWE_HATE` | Boolean | FALSE, TRUE | `kor33_lashowe` (korr_m33aa) | `kor35_lashowe` (korr_m35aa), `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_lashowe`, `kor35_utharwynn` |
| 400 | `KOR_YUTHURA_REFUSE` | Boolean | TRUE | `kor33_yuthura` (korr_m33aa) | `kor33_yuthura` (korr_m33aa) | Picks lines in `kor33_yuthura` |
| 403 | `KOR_KNOW_FREEDON` | Boolean | TRUE | `kor35_sithfreed1` (korr_m35aa), `kor36_sithfreed2` (korr_m36aa) | `kor35_lashowe` (korr_m35aa), `kor35_sithfreed1` (korr_m35aa), `kor36_sithfreed2` (korr_m36aa), `kor37_freedonnad` (korr_m37aa) | Picks lines in `kor37_freedonnad`, `kor35_sithfreed1`, `kor36_sithfreed2` and 1 more |
| 404 | `KOR_DROID_HINT` | Number | 0, counts up | `k38a_assassindrd` (korr_m38aa) | `k38a_assassindrd` (korr_m38aa) | Picks lines in `k38a_assassindrd` |
| 405 | `KOR_HINT_COUNT` | Number | counts up | `k38a_assassindrd` (korr_m38aa) | `k38a_assassindrd` (korr_m38aa) |  |
| 406 | `KOR_KNOW_JORAK` | Boolean | TRUE | `kor35_lashowe` (korr_m35aa), `kor35_sithstudf` (korr_m35aa), `kor35_sithstudm` (korr_m35aa) | `kor35_sithteach2` (korr_m35aa), `kor38b_jorakuln` (korr_m38ab), script `k_pkor_knjorak2` (korr_m38ab) | Picks lines in `kor38b_jorakuln`, `kor35_sithteach2` |
| 407 | `KOR39_SITH_HOSTILE` | Number | 1–3, 6 | `kor39_utharwynn` (korr_m39aa), script `k39_ud_uthar` (korr_m39aa), script `k39_ud_yuthura` (korr_m39aa) | script `k39_ud_uthar` (korr_m39aa), script `k39_ud_yuthura` (korr_m39aa) | **1**: starts conversation; switches the controlled character; starts or stops a fight. **2**: starts conversation; switches the controlled character; starts or stops a fight. **3**: opens or locks doors. **4**: opens or locks doors |
| 408 | `KOR_PRESTIGE` | Number | 4 | script `k_pkor_tempprest`† (korr_m35aa) | – | Only in scripts nothing runs |
| 411 | `KOR_WHO_DAK` | Number | 1–3 | `k_hjuh_dialog`, `kor36_dakvesser` (korr_m36aa), script `k_hjuh_d02` (korr_m36aa) | `k_hjuh_dialog`, `kor36_dakvesser` (korr_m36aa), script `k_hjuh_d01` (korr_m36aa), script `k36_dak_juhanitk`† (korr_m36aa) | Picks lines in `kor36_dakvesser`, `k_hjuh_dialog` |
| 412 | `KOR_REBEL_SITH` | Number | 1, 2 | `kor34_thaliamay` (korr_m34aa), `kor35_duelcomp` (korr_m35aa), `kor35_sithstudf` (korr_m35aa), `kor35_sithstudm` (korr_m35aa) and 3 more | `kor34_thaliamay` (korr_m34aa), `kor35_duelcomp` (korr_m35aa), `kor35_lashowe` (korr_m35aa), `kor35_sithteach1` (korr_m35aa) and 1 more | Picks lines in `kor35_yuthuraban`, `kor34_thaliamay`, `kor35_sithteach1` and 2 more |
| 420 | `KOR_SITH_PRESTIGE` | Number | 5, counts up | `kor35_utharwynn` (korr_m35aa), script `k35_uth_presyuth`† (korr_m35aa), script `k_pkor_oocpresti`† (korr_m35aa) | `kor35_adrenas` (korr_m35aa), `kor35_hijata` (korr_m35aa), `kor35_lashowe` (korr_m35aa), `kor35_mekel` (korr_m35aa) and 13 more | Picks lines in `kor35_utharwynn`, `kor35_lashowe`, `kor35_yuthuraban` and 10 more |
| 421 | `KOR_SITH_CODE` | Number | 1, 2 | `kor35_utharwynn` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa), script `k35_uth_presyuth`† (korr_m35aa), script `k_pkor_tdcode2`† (korr_m35aa) | `kor35_kelal` (korr_m35aa), `kor35_mekel` (korr_m35aa), `kor35_utharwynn` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa) | Picks lines in `kor35_yuthuraban`, `kor35_utharwynn`, `kor35_kelal` and 1 more |
| 422 | `KOR_BETRAYAL` | Number | 1–3 | `kor35_utharwynn` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa) | `kor35_utharwynn` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa), `kor39_utharwynn` (korr_m39aa) | Picks lines in `kor35_utharwynn`, `kor35_yuthuraban`, `kor39_utharwynn` |
| 423 | `KOR_LASHOWE_PLOT` | Number | 1–6 | `kor35_lashowe` (korr_m35aa), `kor35_utharwynn` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa), `kor36_lashowe` (korr_m36aa) and 2 more | `kor35_lashowe` (korr_m35aa), `kor35_utharwynn` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa), script `k35_ud_lashowe` (korr_m35aa) and 4 more | **2**: spawns `kor36_lashowe`; gives XP. **at least 5**: removes `kor35_lashowe`. Picks lines in `kor35_utharwynn`, `kor35_yuthuraban`, `kor35_lashowe` |
| 424 | `KOR_YUTH_POISON` | Boolean | FALSE, TRUE | `kor35_adrenas` (korr_m35aa), `kor35_yuthuraban` (korr_m35aa) | `kor35_yuthuraban` (korr_m35aa), `kor39_utharwynn` (korr_m39aa), `kor39_yuthura` (korr_m39aa) | Picks lines in `kor35_yuthuraban`, `kor39_utharwynn`, `kor39_yuthura` |
| 425 | `KOR_UTHAR_POISON` | Boolean | TRUE | `kor35_utharbed` (korr_m35aa), script `k35_cot_device`† (korr_m35aa) | `kor39_utharwynn` (korr_m39aa), script `k_pkor_cotconv` (korr_m35aa) | **FALSE**: starts conversation. Picks lines in `kor39_utharwynn` |
| 426 | `KOR_KNOW_UTHAR` | Boolean | TRUE | `kor35_utharwynn` (korr_m35aa) | `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_utharwynn` |
| 427 | `KOR_FINAL_TEST` | Number | 1–7 | `kor39_utharwynn` (korr_m39aa), `kor39_yuthura` (korr_m39aa) | `dan13_crattis` (danm13), `dan13_karal` (danm13), `kas22_eli_01` (kas_m22aa), `kas22_xglobal_01` (kas_m22aa) and 36 more | **over 0**: removes `k33b_siththug1`, `k33b_siththug2`, `k33b_siththug3` +4; sets `KOR_MURDER_DEAD`. **over 3**: changes the party; gives XP; sets `KOR_ADD_PARTY`, `tat_YukaStruggle`, `tat_NewsBlocks` +4. **4**: removes `kor35_adrenas`, `kor35_utharwynn`, `kor35_yuthura` +1; spawns `kor36_endsith1`, `kor36_endsith2`, `kor36_endsith3`; gives XP. **5**: removes `kor35_adrenas`, `kor35_utharwynn`. **6**: removes `kor35_adrenas`, `kor35_yuthura`; repositions characters. 2 more cases. Picks lines in `tat17_news_01`, `kas22_xglobal_01`, `kor35_sithstudf` and 27 more. See the value guide |
| 428 | `KOR_RENEGADE_TALK` | Boolean | – | – | – | **Unused** |
| 429 | `KOR_RENEGADE_DEAD` | Boolean | – | – | – | **Unused** |
| 430 | `KOR_ROGUE_DROID` | Number | 1–3 | `k38a_assassindrd` (korr_m38aa), `kor35_utharwynn` (korr_m35aa), script `k38a_ud_roguedrd` (korr_m38aa), script `k35_uth_!presdrd`† (korr_m35aa) | `kor35_sithstudf` (korr_m35aa), `kor35_sithstudm` (korr_m35aa), `kor35_utharwynn` (korr_m35aa), `kor36_sithassass` (korr_m36aa) and 1 more | **at least 3**: removes `kor36_sithassass`. Picks lines in `kor35_utharwynn`, `kor35_sithstudf`, `kor35_sithstudm` and 1 more |
| 431 | `KOR_JORAK_MEET` | Boolean | TRUE | `kor38b_jorakuln` (korr_m38ab) | `kor35_sithstudf` (korr_m35aa), `kor35_sithstudm` (korr_m35aa), `kor35_sithteach2` (korr_m35aa), `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_utharwynn`, `kor35_sithstudf`, `kor35_sithstudm` and 1 more |
| 432 | `KOR_MEKEL_DEAD` | Boolean | – | – | `kor35_yuthuraban` (korr_m35aa) | Picks lines in `kor35_yuthuraban`. Never set: always 0 |
| 433 | `KOR_RENEGADE_DEAL` | Number | 1–3 | `kor34_thaliamay` (korr_m34aa), `kor35_utharwynn` (korr_m35aa), script `k35_ud_thalia` (korr_m34aa), script `k_pkor_ud_34reb2` (korr_m34aa) and 3 more | `kor35_lashowe` (korr_m35aa), `kor35_sithstudf` (korr_m35aa), `kor35_sithstudm` (korr_m35aa), `kor35_sithteach1` (korr_m35aa) and 3 more | Picks lines in `kor35_utharwynn`, `kor35_sithstudf`, `kor35_sithstudm` and 3 more |
| 434 | `KOR_TUKATA_DEAD` | Number | – | – | – | **Unused** |
| 437 | `KOR_TUKATAQUEEN` | Boolean | TRUE | script `k36_ud_tukqueen` (korr_m36aa) | script `k36_ud_tukhen1` (korr_m36aa), script `k36_ud_tukhen2` (korr_m36aa), script `k_pkor_38b_enter` (korr_m38ab) | **TRUE**: starts conversation; switches the controlled character; removes `kor38b_tukataqun` |
| 439 | `KOR_KNOW_LASH` | Boolean | TRUE | `kor35_lashowe` (korr_m35aa) | `kor35_lashowe` (korr_m35aa) | Picks lines in `kor35_lashowe` |
| 448 | `KOR_DUEL_NUM` | Number | counts up | `kor35_duelcomp` (korr_m35aa) | `kor35_duelcomp` (korr_m35aa) | Picks lines in `kor35_duelcomp` |
| 450 | `KOR_THRESHOLD` | Number | 0, counts down, counts up | `kor35_victim` (korr_m35aa) | `kor35_torturer` (korr_m35aa), `kor35_victim` (korr_m35aa) | Picks lines in `kor35_victim`, `kor35_torturer` |
| 451 | `KOR_TORTURE_DRUG` | Boolean | TRUE | `kor35_victim` (korr_m35aa) | `kor35_torturer` (korr_m35aa), `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_utharwynn`, `kor35_torturer` |
| 452 | `KOR_TORTURE_TELL` | Boolean | TRUE | `kor35_victim` (korr_m35aa) | `kor35_torturer` (korr_m35aa), `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_utharwynn`, `kor35_torturer` |
| 453 | `KOR_KNOW_DRUG` | Boolean | TRUE | `kor35_victim` (korr_m35aa) | `kor35_victim` (korr_m35aa) | Picks lines in `kor35_victim` |
| 464 | `KOR_TUKATA_GONE` | Boolean | TRUE | script `k36_ud_tukhen1` (korr_m36aa), script `k36_ud_tukhen2` (korr_m36aa), script `k36_ud_tukqueen` (korr_m36aa) | `kor36_lashowe` (korr_m36aa) | Picks lines in `kor36_lashowe` |
| 486 | `KOR_START_FINAL` | Number | 1–3 | `kor35_utharwynn` (korr_m35aa), script `k39_mod_enter` (korr_m39aa), script `k39_ud_uthar` (korr_m39aa), script `k39_ud_yuthura` (korr_m39aa) | script `k35_ud_uthar` (korr_m35aa), script `k39_mod_enter` (korr_m39aa), script `k_pkor_at39_entr` (korr_m39aa) | **1**: starts conversation; spawns `kor39_utharwynn`, `kor39_yuthura`; switches the controlled character. **under 1**: gives XP. See the value guide |
| 487 | `KOR_ENTER_ARMORY` | Boolean | FALSE, TRUE | script `k35_ent_armory` (korr_m35aa), script `k35_exit_armory` (korr_m35aa) | script `k35_ud_sithguard`† (korr_m35aa) | **TRUE**: repositions characters |
| 488 | `KOR_FREEDON_SWORD` | Boolean | TRUE | `kor35_utharwynn` (korr_m35aa) | `kor35_sithfreed1` (korr_m35aa), `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_utharwynn`, `kor35_sithfreed1` |
| 541 | `KOR_LASHOWE_TUK` | Boolean | TRUE | `kor36_lashowe` (korr_m36aa) | `kor36_lashowe` (korr_m36aa) | **FALSE**: spawns `kor36_tukatahen1`, `kor36_tukatahen2`, `kor36_tukataquee` |
| 543 | `KOR_DUSTIL_SPAWN` | Boolean | TRUE | script `kor35_enter` (korr_m35aa) | script `kor35_enter` (korr_m35aa) | **FALSE**: spawns `kor35_dustil`, `k35_uthar_ftlckr` |
| 545 | `KOR_MEKEL_LIGHT` | Boolean | TRUE | `kor38b_mekel` (korr_m38ab) | script `kor35_enter` (korr_m35aa) | **TRUE**: removes `kor35_mekel` |
| 550 | `KOR_MEKEL_SPARED` | Boolean | TRUE | `kor38b_mekel` (korr_m38ab) | `kor35_mekel` (korr_m35aa) | Picks lines in `kor35_mekel` |
| 608 | `KOR_TORT_END` | Number | 1–4 | `kor35_torturer` (korr_m35aa), `kor35_utharwynn` (korr_m35aa), script `k_pkor_tortdone`† (korr_m35aa) | `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_utharwynn` |
| 618 | `KOR_ASSASS_SFG` | Number | counts up | `k38a_assassindrd` (korr_m38aa) | `k38a_assassindrd` (korr_m38aa) | Picks lines in `k38a_assassindrd` |
| 620 | `KOR_PRISONERS_FREE` | Boolean | TRUE | `kor35_sithduel` (korr_m35aa), script `kor35_enter` (korr_m35aa) | `kor35_duelcomp` (korr_m35aa), script `k_pkor_!released`† (korr_m35aa) | Picks lines in `kor35_duelcomp` |
| 653 | `KOR_LASHOWE_VALLEY` | Boolean | TRUE | script `k36_ud_lashowe` (korr_m36aa) | `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_utharwynn` |
| 661 | `KOR_BELAYA` | Boolean | TRUE | script `k_pkor_ud_belaya` (korr_m33ab) | `dan13_vandar` (danm13), `dan13_vrook` (danm13), script `k_pdan_vandar07`† (danm13) | **TRUE**: sets `DAN_VANDARB_DONE`, `DAN_VROOKBB_DONE`. Picks lines in `dan13_vrook`, `dan13_vandar` |
| 715 | `KOR_SWORD_PLACED` | Boolean | TRUE | `k37_statue` (korr_m37aa) | `kor37_freedonnad` (korr_m37aa) | Picks lines in `kor37_freedonnad` |
| 717 | `KOR_VICTIM_UNCON` | Boolean | TRUE | `kor35_victim` (korr_m35aa) | script `k_pkor_unconscio`† (korr_m35aa) |  |
| 734 | `KOR_PRESTIGE_END` | Boolean | TRUE | `kor35_utharwynn` (korr_m35aa) | script `k_pkor_trg35end` (korr_m35aa) | **TRUE**: starts conversation `kor35_trg_endmod`; gives XP |
| 787 | `KOR_DOOR39` | Number | 1, 2 | script `k_pkor_fail_vall` (korr_m39aa), script `k_pkor_faildoor2` (korr_m39aa) | `kor39_doors` (korr_m39aa) | Picks lines in `kor39_doors` |
| 794 | `KOR_DOOR38B` | Number | 1, 2 | script `k_pkor_faildoor1` (korr_m38ab), script `k_pkor_faildoor2` (korr_m38ab) | `kor38b_doors` (korr_m38ab) | Picks lines in `kor38b_doors` |
| 795 | `KOR_DOOR38A` | Number | 1 | script `k_pkor_faildoor1` (korr_m38aa) | `kor38a_doors` (korr_m38aa) | Picks lines in `kor38a_doors` |
| 796 | `KOR_DOOR37` | Number | 1, 2 | script `k_pkor_faildoor1` (korr_m37aa), script `k_pkor_faildoor2` (korr_m37aa) | `kor37_doors` (korr_m37aa) | Picks lines in `kor37_doors` |
| 811 | `KOR_WAR_DEAD` | Number | counts up | script `k_pkor_38auddrd` (korr_m38aa) | script `k38a_init_wardrd` (korr_m38aa), script `k_pkor_38auddrd` (korr_m38aa) | **under 12**: gives XP |
| 818 | `KOR_TOLD_JORAK` | Boolean | TRUE | `kor35_utharwynn` (korr_m35aa) | `kor35_sithteach2` (korr_m35aa), `kor35_utharwynn` (korr_m35aa) | Picks lines in `kor35_utharwynn`, `kor35_sithteach2` |
| 821 | `KOR_CEILING_DEATH` | Boolean | TRUE | script `k_pkor_udceiling` (korr_m39aa) | script `k_pkor_pcdeath` (korr_m39aa) |  |
| 853 | `KOR_PAZTOLL` | Number | counts down, counts up | script `k_pkor_tolpazend` (korr_m33aa) | `kor33_toll` (korr_m33aa), script `k_pkor_tolpazend` (korr_m33aa) | Picks lines in `kor33_toll` |
| 854 | `kor_PazUp` | Number | 99 | `kor33_toll` (korr_m33aa) | `kor33_toll` (korr_m33aa) | Picks lines in `kor33_toll` |
| 859 | `KOR_DROID_NOSTUN` | Boolean | FALSE, TRUE | script `k_pkor_activate` (korr_m37aa), script `k_pkor_deactivat`† (korr_m37aa) | – | Never read |
| 863 | `KOR_PILLAR_CHANCE` | Boolean | TRUE | `kor39_pillar` (korr_m39aa) | `kor39_pillar` (korr_m39aa) | Picks lines in `kor39_pillar` |
| 909 | `KOR_END_HOSTILE` | Boolean | TRUE | `kor36_endsith1` (korr_m36aa) | script `k33b_openacademy` (korr_m33ab), script `k35_ud_captive5` (korr_m35aa), script `k36_pkor_enter` (korr_m36aa), script `k_kor_swoop_01` (korr_m33aa) and 34 more | **FALSE**: changes sides `kor35_studfight1`, `kor35_studfight2`; gives XP; opens or locks doors. **TRUE**: removes `kor35_captive9`, `kor35_duelcomp`, `kor35_sithduel` +2; gives XP; switches encounters |
| 910 | `KOR_END_DEAD` | Number | counts up | script `k_pkor_ud_endaca` (korr_m36aa) | script `k_pkor_ud_endaca` (korr_m36aa) |  |
| 913 | `KOR_TEREN_DEAD` | Number | – | – | – | **Unused** |
| 920 | `KOR_REMOVE_PC0` | Number | 0–3, 10–12, worked out | `kor35_utharwynn` (korr_m35aa) | script `kor35_enter` (korr_m35aa) | Also reached by [a built name](#names-put-together-at-run-time) |
| 921 | `KOR_REMOVE_PC1` | Number | – | – | script `kor35_enter` (korr_m35aa) | Also reached by [a built name](#names-put-together-at-run-time) |
| 922 | `KOR_ADD_PARTY` | Boolean | TRUE | script `kor35_enter` (korr_m35aa) | script `k36_pkor_enter` (korr_m36aa), script `k_pkor_areaenter` (korr_m34aa) | **TRUE**: opens or locks doors |
| 923 | `KOR_REMOVE_PCS` | Number | worked out | `kor35_utharwynn` (korr_m35aa) | script `kor35_enter` (korr_m35aa) | **over 0**: changes the party. **over 1**: changes the party. **over 2**: changes the party. **over 3**: changes the party. **over 4**: changes the party. 3 more cases |
| 925 | `KOR_REMOVE_PC2` | Number | – | – | script `kor35_enter` (korr_m35aa) | Also reached by [a built name](#names-put-together-at-run-time) |
| 930 | `KOR_DOOR33A` | Number | 1, 2 | script `k_pkor_33drconv` (korr_m33aa), script `k_pkor_usesign` (korr_m33aa) | `kor33a_doorlock` (korr_m33aa) | Picks lines in `kor33a_doorlock` |
| 936 | `KOR_THUG_DEATH` | Number | 4, counts up | `kor33_siththug1` (korr_m33aa), script `k_pkor_ud_thug` (korr_m33aa) | script `k33b_murder_init` (korr_m33aa), script `k_pkor_ud_thug` (korr_m33aa) |  |
| 949 | `KOR_RENSITH_DEAD` | Number | counts up | script `k35_ud_thalia` (korr_m34aa), script `k_pkor_ud_34reb2` (korr_m34aa), script `k_pkor_ud_34rebl` (korr_m34aa) | script `k35_ud_thalia` (korr_m34aa), script `k_pkor_ud_34reb2` (korr_m34aa), script `k_pkor_ud_34rebl` (korr_m34aa) |  |
| 1003 | `KOR_MEKEL_KILLED` | Number | 1, 2 | `kor35_utharwynn` (korr_m35aa), `kor38b_jorakuln` (korr_m38ab), script `k38b_ud_mekel` (korr_m38ab) | `kor35_utharwynn` (korr_m35aa), script `kor35_enter` (korr_m35aa) | **at least 1**: removes `kor35_mekel`. Picks lines in `kor35_utharwynn` |
| 1017 | `KOR_KNOW_WEAPONS` | Boolean | TRUE | `kor33_weapons` (korr_m33aa) | `kor33_weapons` (korr_m33aa) | Picks lines in `kor33_weapons` |
| 1055 | `KOR_MURDER_DEAD` | Boolean | TRUE | script `k_pkor_33arenter` (korr_m33aa), script `k_pkor_ud_murder` (korr_m33aa) | script `k33b_openacademy` (korr_m33ab) |  |
| 1070 | `KOR_PILLAR_END` | Boolean | TRUE | `kor39_pillar` (korr_m39aa) | – | Never read |
| 1097 | `KOR_PC_INTERROGATE` | Boolean | TRUE | `kor35_torturer` (korr_m35aa) | script `k35_plc_startvic` (korr_m35aa), script `k_pkor_faceinter` (korr_m35aa), script `k_pkor_ud_tortur` (korr_m35aa) | **TRUE**: starts conversation `kor35_victim`, `kor35_nocons` |
| 1109 | `KOR_CAVE_ACTIVE` | Boolean | FALSE, TRUE | script `k_pkor_eastset` (korr_m34aa), script `k_pkor_westset` (korr_m34aa) | script `k_pkor_shyneact` (korr_m34aa), script `k_pkor_shynwact` (korr_m34aa), script `k_pkor_shyseact` (korr_m34aa), script `k_pkor_shyswact` (korr_m34aa) and 18 more | **FALSE**: spawns `k34_enc_shywyrm`, `k34_enc_dire`; gives XP; switches encounters. **TRUE**: spawns `k34_enc_shywyrm`, `k34_enc_dire`; gives XP; switches encounters |
| 1144 | `KOR_YUTH_YIELD` | Boolean | TRUE | script `k39_ud_yuthura` (korr_m39aa) | `kor39_yuthura` (korr_m39aa) | Picks lines in `kor39_yuthura` |
| 1149 | `KOR_DOOR33B` | Number | 1, 2 | script `k_pkor_33bdrfail` (korr_m33ab) | `k33b_dor_academy` (korr_m33ab) | Picks lines in `k33b_dor_academy` |
| 1153 | `KOR_THUG_TALK` | Boolean | FALSE, TRUE | `kor33_siththug1` (korr_m33aa), script `k_pkor_ud_thug` (korr_m33aa) | script `k_pkor_ud_comwk` (korr_m33aa) |  |
| 1154 | `KOR_UTHAR_TALK` | Boolean | FALSE, TRUE | `kor35_utharwynn` (korr_m35aa) | script `k_pkor_ud_wander` (korr_m35aa), script `k_pkor_ud_wandst` (korr_m35aa) |  |
| 1163 | `KOR_PC_SITH` | Boolean | TRUE | `kor39_utharwynn` (korr_m39aa) | script `k39_ud_uthar` (korr_m39aa) |  |

### Leviathan

36 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 302 | `Lev_Escape` | Number | 1–6 | `lev40_carth` (ebo_m40aa, lev_m40aa), script `k_plev_escplot1` (lev_m40ab), script `k_plev_escplot2` (lev_m40ab), script `k_plev_escplot3` (lev_m40ab) and 3 more | `lev40_bast400` (lev_m40aa), `lev40_brigcomp` (lev_m40aa), `lev40_carth` (lev_m40aa), `lev40_detcompdlg` (lev_m40aa) and 17 more | **1**: spawns `p_mission`, `lev_sithtroop004`; switches the controlled character; starts conversation `lev40_mission`. **2**: spawns `p_t3m4`, `lev40_shopdroid`, `lev40_t3tech`; switches the controlled character; starts conversation `lev40_t3cs_dlg`. **3**: spawns `p_jolee`, `lev_sithtroop003`; switches the controlled character; starts conversation. **4**: spawns `p_cand`; switches the controlled character; gives items. **5**: spawns `p_juhani`, `lev40_jutech`, `lev40_juhjedi`; switches the controlled character; starts conversation. 1 more cases. Picks lines in `lev40_bast400`, `lev40_saul403`, `lev40_sithcomman`. See the value guide |
| 305 | `Lev_TortureBetray` | Boolean | FALSE, TRUE | `lev40_saul403` (lev_m40aa), script `k_plev_tortbetfa` (lev_m40ab), script `k_plev_tortbettr` (lev_m40ab) | `lev40_bast400` (lev_m40aa), `lev40_saul403` (lev_m40aa), script `k_plev_betrayed` (lev_m40ab) | Picks lines in `lev40_bast400`, `lev40_saul403` |
| 306 | `Lev_Rescue` | Boolean | TRUE | `lev40_brigcomp` (lev_m40aa), `lev40_detcompdlg` (lev_m40aa), script `k_plev_rescuex` (lev_m40ab), script `k_plev_setel1_en` (lev_m40aa) | `lev40_bast400` (lev_m40aa), `lev40_brigcomp` (lev_m40aa), `lev40_detcompdlg` (lev_m40aa), `lev40_saul403` (lev_m40aa) and 1 more | Picks lines in `lev40_brigcomp`, `lev40_bast400`, `lev40_detcompdlg` and 1 more |
| 316 | `Lev_Elev40.12` | Boolean | TRUE | `lev40_elevcomp` (lev_m40aa, lev_m40ab) | `lev40_elevcomp` (lev_m40aa, lev_m40ab) | Picks lines in `lev40_elevcomp` |
| 319 | `lev_armory` | Boolean | TRUE | `lev40_comp14` (lev_m40ab), script `k_plev_comp141x`† (lev_m40ab) | `lev40_comp14` (lev_m40ab), script `k_plev_comp143`† (lev_m40ab) | Picks lines in `lev40_comp14` |
| 320 | `lev_storage` | Boolean | TRUE | `lev40_comp14` (lev_m40ab), `lev40_droid17b` (lev_m40ab), script `k_plev_comp142x`† (lev_m40ab) | `lev40_comp14` (lev_m40ab), `lev40_droid17b` (lev_m40ab), script `k_plev_comp143`† (lev_m40ab) | Picks lines in `lev40_comp14`, `lev40_droid17b` |
| 322 | `Lev_secDroidInact` | Boolean | TRUE | `lev40_comp22` (lev_m40ab) | script `k_plev_comp221`† (lev_m40ab), script `k_plev_comp223`† (lev_m40ab), script `k_plev_comp243`† (lev_m40ab) |  |
| 323 | `lev_secTurretInact` | Boolean | TRUE | `lev40_comp22` (lev_m40ab) | script `k_plev_comp222`† (lev_m40ab), script `k_plev_comp223`† (lev_m40ab), script `k_plev_comp243`† (lev_m40ab) |  |
| 409 | `LEV_ELEVATOR` | Number | 1, 2 | `lev40_brigcomp` (lev_m40aa), `lev40_comp25` (lev_m40ab, lev_m40ad), `lev40_detcompdlg` (lev_m40aa), script `k_plev_setel1_en` (lev_m40aa) | `plev_elev_dlg` (lev_m40aa, lev_m40ab), script `k_plev_candship` (lev_m40aa), script `k_plev_candtlk` (lev_m40aa), script `k_plev_brdgvalid`† (lev_m40aa, lev_m40ab) and 3 more | **1**: starts conversation; switches the controlled character. Picks lines in `plev_elev_dlg` |
| 413 | `Lev_MalakVision` | Number | counts up | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac), script `k_plev_malakinc`† (lev_m40ac) | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac), script `k_plev_malak2_e2` (lev_m40ac), script `k_plev_malak1`† (lev_m40ac) and 3 more | **over 0**: starts conversation `lev40_darthmala2`, `lev40_darthmalak`; spawns `lev40_darthmalak`. Picks lines in `lev40_darthmala2`, `lev40_darthmalak` |
| 414 | `LEV_LEVEL` | Number | 1, 2 | script `k_plev_40aa_en` (lev_m40aa), script `k_plev_40ab_en` (lev_m40ab) | script `k_plev_brdgvalid`† (lev_m40aa, lev_m40ab), script `k_plev_cellvalid`† (lev_m40aa, lev_m40ab) |  |
| 476 | `Lev_MalTalk` | Number | counts up | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | Picks lines in `lev40_darthmala2`, `lev40_darthmalak` |
| 477 | `Lev_MalBetray` | Boolean | TRUE | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | Picks lines in `lev40_darthmala2`, `lev40_darthmalak` |
| 478 | `Lev_BastTalk` | Number | – | – | – | **Unused** |
| 479 | `Lev_MalJedi` | Boolean | TRUE | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | Picks lines in `lev40_darthmala2`, `lev40_darthmalak` |
| 480 | `Lev_MalDream` | Boolean | TRUE | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac), script `yav47_comp03`† (liv_m99aa) | `k_hcan_dialog`, `k_hcar_dialog`, `k_hjol_dialog`, `k_hjuh_dialog` and 24 more | **TRUE**: sets `T_CANDR`. Picks lines in `k_hcan_dialog`, `k_hjuh_dialog`, `kor33_yuthura` and 21 more |
| 482 | `Lev_BasLie` | Boolean | TRUE | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | Picks lines in `lev40_darthmala2`, `lev40_darthmalak` |
| 483 | `Lev_bascounc` | Boolean | TRUE | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | Picks lines in `lev40_darthmala2`, `lev40_darthmalak` |
| 484 | `Lev_BasMission` | Boolean | TRUE | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | Picks lines in `lev40_darthmala2`, `lev40_darthmalak` |
| 629 | `LEV_SPACESUIT` | Boolean | FALSE, TRUE, worked out | script `k_plev_airinopen` (lev_m40ad), script `k_plev_airouopen` (lev_m40ad), script `k_plev_airouopn2` (lev_m40ad), script `k_plev_space_en` (lev_m40ad) and 2 more | script `k_plev_airinopen` (lev_m40ad), script `k_plev_airouopen` (lev_m40ad), script `k_plev_airouopn2` (lev_m40ad), script `k_plev_closeair1` (lev_m40ab, lev_m40ad) and 2 more | **FALSE**: sets `LEV_SPACEWALK`; opens or locks doors; harms characters. **TRUE**: opens or locks doors; sets `LEV_SPACEWALK`; repositions characters |
| 716 | `Lev_MalBetray_2` | Boolean | TRUE | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | `lev40_darthmala2` (lev_m40ac), `lev40_darthmalak` (lev_m40ac) | Picks lines in `lev40_darthmala2`, `lev40_darthmalak` |
| 773 | `LEV_SPACEWALK` | Number | 0, 45 | script `k_plev_airinopen` (lev_m40ad), script `k_plev_airouopen` (lev_m40ad), script `k_plev_airouopn2` (lev_m40ad), script `k_plev_space_en` (lev_m40ad) and 1 more | script `k_plev_space_hb` (lev_m40ad) |  |
| 777 | `LEV_BRIDGEDEFENSE` | Number | 3 | script `k_plev_injoffic1`† (lev_m40ab) | script `k_plev_40ad_en` (lev_m40ad) |  |
| 797 | `lev_portgas` | Boolean | TRUE | `lev40_brigcompn` (lev_m40aa), `lev40_brigcompp` (lev_m40aa) | `lev40_brigcompn` (lev_m40aa), `lev40_brigcompp` (lev_m40aa) | Picks lines in `lev40_brigcompn`, `lev40_brigcompp` |
| 798 | `lev_starboardgas` | Boolean | TRUE | `lev40_brigcomps` (lev_m40aa), `lev40_brigcompst` (lev_m40aa) | `lev40_brigcomps` (lev_m40aa), `lev40_brigcompst` (lev_m40aa) | Picks lines in `lev40_brigcomps`, `lev40_brigcompst` |
| 851 | `LEV_AIRLOCKOPEN` | Number | 0, 4, counts up | `lev40_airlockdlg` (lev_m40ac), script `k_plev_40ac_hb` (lev_m40ac) | script `k_plev_40ac_hb` (lev_m40ac) | **over 0**: harms characters |
| 860 | `LEV_BRIDGEOPEN` | Boolean | TRUE | `lev40_comp25` (lev_m40ad), script `k_plev_brdgopen`† (lev_m40ad) | script `k_plev_40ab_en` (lev_m40ab) | **TRUE**: opens or locks doors |
| 862 | `Lev_ramdroid` | Boolean | TRUE | `lev40_droid17b` (lev_m40ab) | `lev40_droid17b` (lev_m40ab) | Picks lines in `lev40_droid17b` |
| 1002 | `LEV_SPIKES` | Number | -1, 0, worked out | `lev40_aacompdlg` (lev_m40aa), `lev40_brigcompp` (lev_m40aa), `lev40_brigcompst` (lev_m40aa), script `k_plev_40aa_en` (lev_m40aa) and 1 more | script `k_plev_resspikes` (lev_m40aa) | **at least 0**: removes; gives items `g_i_progspike01`. **over 0**: removes; gives items `g_i_progspike01` |
| 1050 | `LEV_RIOTS` | Number | worked out | `lev40_aacompdlg` (lev_m40aa), `lev40_brigcompn` (lev_m40aa), `lev40_brigcompp` (lev_m40aa) | `lev40_aacompdlg` (lev_m40aa), `lev40_brigcompn` (lev_m40aa), `lev40_brigcompp` (lev_m40aa) | Picks lines in `lev40_aacompdlg` |
| 1080 | `LEV_SAULDEAD` | Boolean | TRUE | `lev40_saul402` (lev_m40ad) | script `k_plev_40ab_en` (lev_m40ab), script `k_plev_sithspwna` (lev_m40ab), script `k_plev_sithspwnb` (lev_m40ab) | **TRUE**: spawns `g_sithtroop06`, `n_darkjedif`, `n_darkjedim`; sets `LEV_REPOP40AB` |
| 1081 | `LEV_REPOP40AB` | Boolean | TRUE | script `k_plev_40ab_en` (lev_m40ab) | script `k_plev_40ab_en` (lev_m40ab) | **FALSE**: spawns `n_darkjedif`, `n_darkjedim` |
| 1122 | `LEV_ALIGNMENT` | Number | worked out | script `k_stu_setdark`† (stunt_31b) | – | Only in scripts nothing runs |
| 1137 | `LEV_40AAREVEALED` | Boolean | TRUE | `lev40_aacompdlg` (lev_m40aa) | `lev40_aacompdlg` (lev_m40aa) | Picks lines in `lev40_aacompdlg` |
| 1138 | `LEV_40ABREVEALED` | Boolean | TRUE | `lev40_abcompdlg` (lev_m40ab) | `lev40_abcompdlg` (lev_m40ab) | Picks lines in `lev40_abcompdlg` |
| 1159 | `LEV_MALAK_SPAWN` | Boolean | TRUE | script `lev40_area_enter` (lev_m40ac) | script `lev40_area_enter` (lev_m40ac) | **FALSE**: spawns `lev40_darthmala2`, `lev40_darthmalak` |

### Unknown World

79 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 332 | `unk_BlackRakata` | Boolean | TRUE | script `k_punk_blrak01`† (unk_m41aa, unk_m44aa) | script `k_punk_blrak01x`† (unk_m41aa, unk_m44aa) | Only in scripts nothing runs |
| 333 | `UNK_RakataTemple` | Boolean | TRUE | script `k_punk_blrak04`† (unk_m44aa), script `k_punk_redrak04`† (unk_m44aa) | – | Only in scripts nothing runs |
| 334 | `unk_redvill` | Number | 1, 99 | `unk41_endb` (unk_m41ad), `unk41_endr` (unk_m41ad), `unk42_redelder` (unk_m42aa), `unk42_redhistory` (unk_m42aa) and 7 more | `unk42_redelder` (unk_m42aa), script `k_punk_grdchl_en` (unk_m42aa), script `k_punk_rakatk_en` (unk_m41ab), script `k_punk_redvill01` (unk_m41ab, unk_m44aa) and 4 more | **1**: sets `UNK_GUARD`. **99**: starts conversation. Picks lines in `unk42_redelder` |
| 355 | `UNK_RedTemple` | Number | 1, 99 | script `k_punk_redrak04`† (unk_m41aa), script `k_punk_redvill20`† (unk_m41ab, unk_m42aa +1) | script `k_punk_redvill02`† (unk_m41ab, unk_m42aa +1), script `k_punk_redvill04`† (unk_m41ab, unk_m42aa), script `k_punk_sithatk`† (unk_m41aa) | **1**: harms characters. Only in scripts nothing runs |
| 356 | `UNK_BlackTemple` | Number | 1, 99 | script `k_punk_blrak04`† (unk_m41aa), script `k_punk_blvill20`† (unk_m43aa) | – | Only in scripts nothing runs |
| 358 | `Unk_RedConch` | Boolean | TRUE | script `k_punk_redvill30`† (unk_m41ab, unk_m42aa +1) | script `k_punk_redvill03`† (unk_m41ab, unk_m42aa) | Only in scripts nothing runs |
| 362 | `unk_blackholocron` | Boolean | TRUE | `unk42_redcomp` (unk_m42aa), script `k_punk_blackholo` (unk_m44ab), script `k_punk_blvill30` (unk_m41ac, unk_m42aa) | `unk43_blackrak01` (unk_m41ac), `unk43_blackrak03` (unk_m41ac), script `k_punk_blvill04` (unk_m41ab, unk_m42aa), script `k_punk_holotrue`† (unk_m42aa) and 1 more | Picks lines in `unk43_blackrak01`, `unk43_blackrak03` |
| 363 | `UNK_injuredSith` | Number | 10, 20, 30, 99 | script `k_punk_injsith10`† (unk_m44aa), script `k_punk_injsith20`† (unk_m44aa), script `k_punk_injsith30`† (unk_m44aa), script `k_punk_injsith99`† (unk_m44aa) | script `k_punk_injsith1`† (unk_m44aa), script `k_punk_injsith2-`† (unk_m44aa), script `k_punk_injsith2`† (unk_m44aa), script `k_punk_injsith3`† (unk_m44aa) | Only in scripts nothing runs |
| 389 | `Unk_ZaalbarInsane` | Boolean | TRUE | `unk41_mission` (unk_m41aa) | `k_sta_jedi001` (sta_m45aa), script `k_psta_init_zaal` (sta_m45aa) | **TRUE**: starts conversation `k_sta_zaalbar`; changes the party; switches the controlled character. Picks lines in `k_sta_jedi001` |
| 438 | `UNK_USEDDARKSIDE` | Boolean | TRUE | script `k_punk_41blkr_ud`† (unk_m41aa) | script `k_punk_41blkr_ud`† (unk_m41aa) | Only in scripts nothing runs |
| 489 | `UNK_TEMPLEALARM` | Number | 4, counts up | script `k_punk_patrol_hb` (unk_m44aa) | script `k_punk_patrol_hb` (unk_m44aa) | **at most 0**: sets local flags |
| 568 | `UNK_BLACKHOSTILE` | Boolean | TRUE | `unk41_blackrak` (unk_m41aa, unk_m41ac), `unk41_endb` (unk_m41ad), `unk41_endr` (unk_m41ad), `unk42_redelder` (unk_m42aa) and 9 more | `unk41_guide_dlg` (unk_m41ad), `unk41_holo` (unk_m41ab), `unk42_redelder` (unk_m42aa), `unk42_redhistory` (unk_m42aa) and 14 more | **FALSE**: spawns `unk41_rakguideb`, `unk41_rakguideb2`, `unk41_rakguideb3` +4; removes `g_brakatan02`, `g_brakatan04`, `g_brakatan05` +2; starts conversation `unk41_endb`, `unk41_rakplot`, `unk41_rakfan`. **TRUE**: removes `entering`, `plottalk`, `unk41_blkwand001` +2; spawns `unk41_rakguide2`, `unk41_rakguide3`, `unk41_rakguide4` +4; starts conversation `unk41_endr`. Picks lines in `unk42_redelder`, `unk42_redhistory`, `unk41_holo` and 1 more |
| 625 | `UNK_SHIPPARTS` | Boolean | TRUE | script `k_pebn_engine` (ebo_m41aa), script `k_punk_shipparts` (unk_m41ab, unk_m43aa) | `unk42_redelder` (unk_m42aa), `unk42_redhistory` (unk_m42aa), script `k_pebn_hyper01` (ebo_m41aa), script `k_pebn_remove` (ebo_m41aa) and 2 more | **FALSE**: starts conversation `ebo41_hyper`. **TRUE**: starts conversation `ebo41_tell`, `ebo41_hyper`; switches the controlled character; removes. Picks lines in `unk42_redhistory`, `unk42_redelder` |
| 628 | `UNK_COLDOFF` | Boolean | TRUE | script `k_punk_coldoff` (unk_m44ab) | script `k_punk_44ab_hb`† (unk_m44ab) | **FALSE**: harms characters |
| 654 | `Unk_Black_Temple` | Boolean | TRUE | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_templex` (unk_m41ac) | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_endblack` (unk_m41ac), script `k_punk_temple` (unk_m41ac) | Picks lines in `unk43_theone`, `unk42_redelder` |
| 655 | `Unk_Black_Ship` | Boolean | TRUE | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_shipx` (unk_m41ac) | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_endblack` (unk_m41ac), script `k_punk_ship` (unk_m41ac) | Picks lines in `unk43_theone`, `unk42_redelder` |
| 656 | `Unk_Black_RedRak` | Boolean | TRUE | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_redrakx` (unk_m41ac) | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_endblack` (unk_m41ac), script `k_punk_redrak` (unk_m41ac) | Picks lines in `unk43_theone`, `unk42_redelder` |
| 657 | `Unk_black_repair` | Boolean | TRUE | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_repairx` (unk_m41ac) | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_endblack` (unk_m41ac), script `k_punk_repair` (unk_m41ac) | Picks lines in `unk43_theone`, `unk42_redelder` |
| 659 | `Unk_RedHostile` | Boolean | TRUE | `unk41_endb` (unk_m41ad), `unk41_endr` (unk_m41ad), `unk42_redelder` (unk_m42aa), `unk42_redhistory` (unk_m42aa) and 8 more | `unk41_blackrak` (unk_m41aa, unk_m41ac), `unk41_guide_dlg` (unk_m41ad), `unk41_rakfan` (unk_m43aa), `unk42_breed01` (unk_m42aa) and 22 more | **FALSE**: removes `entering`, `plottalk`, `unk41_blkwand001` +2; starts conversation `unk41_blackrak`; switches the controlled character. **TRUE**: spawns `unk41_rakguideb`, `unk41_rakguideb2`, `unk41_rakguideb3` +3; starts conversation `unk42_breedx`, `unk41_endb`; switches the controlled character. Picks lines in `unk43_theone`, `unk41_blackrak`, `unk41_rakfan` and 6 more |
| 660 | `Unk_One_Dead` | Boolean | TRUE | script `k_punk_one_ud` (unk_m43aa) | `unk42_redrak02` (unk_m42aa), `unk42_redrak03` (unk_m42aa), `unk42_redrak04` (unk_m42aa), script `k_punk_blackdead` (unk_m41ab) and 2 more | **TRUE**: starts conversation; switches the controlled character. Picks lines in `unk42_redrak02`, `unk42_redrak03`, `unk42_redrak04` |
| 680 | `UNK_TEMPLEREADY` | Boolean | TRUE | `unk42_redelder` (unk_m42aa), `unk43_theone` (unk_m43aa), script `k_punk_jump41ad` (unk_m41ac) | script `k_punk_41ad_en` (unk_m41ad), script `k_punk_templecs` (unk_m41ad), script `k_punk_tempno`† (unk_m42aa) | **TRUE**: spawns `unk41_rakguide2`, `unk41_rakguide3`, `unk41_rakguide4` +8; starts conversation; switches the controlled character |
| 694 | `UNK_BASTILA_CS` | Boolean | TRUE | script `k_punk_bastcs_en` (unk_m44ac) | script `k_punk_exit` (unk_m44ac) | **TRUE**: moves the player to `unk_m44aa` |
| 696 | `UNK_DISRUPT_OFF` | Boolean | TRUE | `unk44_comp` (unk_m44ac), script `test` (ebo_m41aa) | `ebn12_galaxymap` (ebo_m41aa), `k_hbas_dialog`, `unk44_comp` (unk_m44ac), script `k_hbas_check01` (unk_m44ac) | **TRUE**: journal `k_starforge 70`, `k_starforge 75`, `unk_trapped 98` +1; opens or locks doors. Picks lines in `k_hbas_dialog`, `unk44_comp`, `ebn12_galaxymap` |
| 697 | `UNK_SHIELD_OFF` | Boolean | TRUE | `unk44_comp` (unk_m44ac), script `test` (unk_m44ac), script `k_punk_lever`† (unk_m44aa) | `k_hbas_dialog`, `unk44_comp` (unk_m44ac), script `k_hbas_check01` (unk_m44ac), script `k_punk_41ad_en` (unk_m41ad) and 1 more | **TRUE**: journal `k_starforge 70`, `k_starforge 75`, `unk_trapped 98` +1; removes `unk41_tplshield`; opens or locks doors. Picks lines in `k_hbas_dialog`, `unk44_comp` |
| 740 | `Unk_Red_Talk` | Boolean | TRUE | `unk42_redelder` (unk_m42aa) | `unk41_blackrak` (unk_m41aa, unk_m41ac), `unk42_redelder` (unk_m42aa), script `k_punk_41ac_en` (unk_m41ac), script `k_punk_ambush` (unk_m41ac) | **TRUE**: removes `entering`, `plottalk`, `unk41_blkwand001` +2; starts conversation `unk41_blackrak`; switches the controlled character. Picks lines in `unk41_blackrak`, `unk42_redelder` |
| 778 | `UNK_PARTYSHOWDOWN` | Number | 1, 2 | `unk41_carth` (unk_m41aa), `unk41_mission` (unk_m41aa), script `k_punk_41aa_en` (unk_m41aa), script `k_punk_misdie`† (unk_m41aa) | script `k_punk_41aa_en` (unk_m41aa) | **0**: changes the party |
| 788 | `Punk_stargem` | Boolean | TRUE | `unk44_lib_dlg` (unk_m44ab) | script `k_punk_44enter` (unk_m44aa) | **TRUE**: opens or locks doors |
| 838 | `UNK_RAKATAGUARDSTATUS` | Number | 1 | script `k_punk_jump43`† (unk_m41ac) | `unk43_blackrak01` (unk_m41ac), `unk43_blackrak03` (unk_m41ac) | Picks lines in `unk43_blackrak01`, `unk43_blackrak03` |
| 855 | `Unk_ProtDroidCrazy` | Boolean | TRUE | `unk_comp2` (unk_m44aa) | `unk_comp2` (unk_m44aa) | Picks lines in `unk_comp2` |
| 856 | `Unk_ProtDroidShield` | Boolean | TRUE | `unk_comp2` (unk_m44aa) | `unk_comp2` (unk_m44aa) | Picks lines in `unk_comp2` |
| 867 | `UNK_Blackholocron2` | Boolean | TRUE | `unk43_theone` (unk_m43aa) | `unk43_theone` (unk_m43aa) | Picks lines in `unk43_theone` |
| 872 | `UNK_TILES` | Boolean | TRUE | script `k_punk_floor01` (unk_m44ab), script `k_punk_floor02` (unk_m44ab), script `k_punk_floor03` (unk_m44ab), script `k_punk_floor04` (unk_m44ab) and 5 more | script `k_punk_floor01` (unk_m44ab), script `k_punk_floor02` (unk_m44ab), script `k_punk_floor03` (unk_m44ab), script `k_punk_floor04` (unk_m44ab) and 7 more | **FALSE**: starts conversation `unk44_sparty`; switches the controlled character; removes. **TRUE**: removes; sets `UNK_SWITCH_DONE` |
| 881 | `UNK_GUARD` | Boolean | TRUE | script `k_punk_guard`† (unk_m42aa) | script `k_punk_guard`† (unk_m42aa) | Only in scripts nothing runs |
| 896 | `UNK_THEONE` | Boolean | TRUE | `unk43_theone` (unk_m43aa), script `k_punk_theone04` (unk_m42aa), script `test` (unk_m43aa) | script `k_punk_41ad_en` (unk_m41ad), script `k_punk_ambush` (unk_m41ac), script `k_punk_fight01` (unk_m41aa), script `k_punk_move` (unk_m41ac) | **TRUE**: spawns `g_rancor03`, `unk41_redrak1`, `unk41_redrak2` +1; removes `g_brakatan02`, `g_brakatan04`, `g_brakatan05` +5; starts conversation `unk41_move`, `unk41_fight` |
| 908 | `UNK_SWITCH_DONE` | Boolean | FALSE, TRUE | script `k_punk_sparty` (unk_m44ab) | script `k_punk_sparty` (unk_m44ab), script `k_punk_sparty02`† (unk_m44ab) | **FALSE**: starts conversation `unk44_sparty`; switches the controlled character; removes |
| 931 | `UNK_GUARD_DOWN` | Boolean | TRUE | script `k_def_userdef02` (unk_m44ab) | script `k_def_userdef02` (unk_m44ab) | **TRUE**: opens or locks doors |
| 932 | `UNK_PARTY_DOWN` | Boolean | FALSE, TRUE | script `k_punk_44ac_en` (unk_m44ac), script `k_punk_party_die`† (unk_m44ac) | script `k_punk_party_die`† (unk_m44ac) | **TRUE**: starts conversation; starts or stops a fight |
| 940 | `UNK_PUZD_STATE` | Number | 0–14 | script `k_punk_puzd15`† (unk_m41ad), script `k_punk_puzd16`† (unk_m41ad), script `k_punk_puzd17`† (unk_m41ad), script `k_punk_puzd18`† (unk_m41ad) and 11 more | script `k_punk_puzd01`† (unk_m41ad), script `k_punk_puzd02`† (unk_m41ad), script `k_punk_puzd03`† (unk_m41ad), script `k_punk_puzd04`† (unk_m41ad) and 10 more | Only in scripts nothing runs |
| 941 | `UNK_PUZD_FINAL` | Number | 0–3 | script `k_punk_puzd15`† (unk_m41ad), script `k_punk_puzd30`† (unk_m41ad), script `k_punk_puzd31`† (unk_m41ad), script `k_punk_puzd32`† (unk_m41ad) and 1 more | script `k_punk_puzd31`† (unk_m41ad), script `k_punk_puzd32`† (unk_m41ad), script `k_punk_puzd33`† (unk_m41ad), script `k_punk_puzzle03`† (unk_m41ad) | **3**: sets `UNK_PUZF_FINAL`. Only in scripts nothing runs |
| 943 | `UNK_PUZE_STATE` | Number | 0–14 | script `k_punk_puze15`† (unk_m41ad), script `k_punk_puze16`† (unk_m41ad), script `k_punk_puze17`† (unk_m41ad), script `k_punk_puze18`† (unk_m41ad) and 11 more | script `k_punk_puze01`† (unk_m41ad), script `k_punk_puze02`† (unk_m41ad), script `k_punk_puze03`† (unk_m41ad), script `k_punk_puze04`† (unk_m41ad) and 10 more | Only in scripts nothing runs |
| 944 | `UNK_PUZE_FINAL` | Number | 0–5 | script `k_punk_puze15`† (unk_m41ad), script `k_punk_puze30`† (unk_m41ad), script `k_punk_puze31`† (unk_m41ad), script `k_punk_puze32`† (unk_m41ad) and 3 more | script `k_punk_puze31`† (unk_m41ad), script `k_punk_puze32`† (unk_m41ad), script `k_punk_puze33`† (unk_m41ad), script `k_punk_puze35`† (unk_m41ad) and 2 more | **3**: sets `UNK_PUZF_FINAL`. Only in scripts nothing runs |
| 945 | `UNK_PUZF_FINAL` | Number | 1, 2 | script `k_punk_puzzle03`† (unk_m41ad), script `k_punk_puzzle07`† (unk_m41ad) | script `k_punk_puzzle05`† (unk_m41ad), script `k_punk_puzzle06`† (unk_m41ad) | Only in scripts nothing runs |
| 956 | `UNK_PUZG_DONE` | Boolean | TRUE | script `k_punk_puzzle08`† (unk_m41ad) | script `k_punk_puzzle09`† (unk_m41ad) | Only in scripts nothing runs |
| 957 | `UNK_TEMP` | Boolean | FALSE, TRUE | script `pass` (unk_m41ac), script `pass03`† (unk_m41ac) | script `pass03`† (unk_m41ac) | **TRUE**: repositions characters |
| 965 | `UNK_TEMP2` | Boolean | FALSE, TRUE | script `k_punk_move` (unk_m41ac), script `pass` (unk_m41ac) | script `pass` (unk_m41ac) | **FALSE**: starts conversation; switches the controlled character; sets `UNK_TEMP` |
| 1018 | `UNK_EG` | Boolean | TRUE | script `k_punk_comp02` (unk_m44aa) | script `k_punk_comp01` (unk_m44aa) |  |
| 1019 | `UNK_WG` | Boolean | TRUE | `unk_comp` (unk_m44aa) | `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa) | **FALSE**: turns hostile `unk44_sithptla`, `unk44_sithptlb`, `unk44_sithptlc` +2. **TRUE**: changes sides `unk44_sithptla`, `unk44_sithptlb`, `unk44_sithptlc` +2; starts or stops a fight. Picks lines in `unk_comp` |
| 1020 | `UNK_NC` | Boolean | TRUE | `unk_comp` (unk_m44aa) | `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa) | **FALSE**: turns hostile `unk44_sithptla`, `unk44_sithptlb`, `unk44_sithptlc` +2. **TRUE**: changes sides `unk44_sithptla`, `unk44_sithptlb`, `unk44_sithptlc` +2; starts or stops a fight. Picks lines in `unk_comp` |
| 1021 | `UNK_SC` | Boolean | TRUE | `unk_comp` (unk_m44aa) | `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa) | **FALSE**: turns hostile `unk44_sithptla`, `unk44_sithptlb`, `unk44_sithptlc` +2. **TRUE**: changes sides `unk44_sithptla`, `unk44_sithptlb`, `unk44_sithptlc` +2; starts or stops a fight. Picks lines in `unk_comp` |
| 1022 | `UNK_NCOMP` | Boolean | FALSE, TRUE | `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa), script `k_punk_comptalk2` (unk_m44aa) | `unk_comp` (unk_m44aa) | Picks lines in `unk_comp` |
| 1023 | `UNK_SCOMP` | Boolean | FALSE, TRUE | `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa), script `k_punk_comptalk` (unk_m44aa) | `unk_comp` (unk_m44aa) | Picks lines in `unk_comp` |
| 1024 | `UNK_NCO` | Boolean | TRUE | `unk_comp` (unk_m44aa) | `unk_comp` (unk_m44aa) | Picks lines in `unk_comp` |
| 1025 | `UNK_SCO` | Boolean | TRUE | `unk_comp` (unk_m44aa) | `unk_comp` (unk_m44aa) | Picks lines in `unk_comp` |
| 1026 | `UNK_PTO` | Boolean | TRUE | `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa) | `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa) | Picks lines in `unk_comp`, `unk_comp2` |
| 1027 | `UNK_NCD` | Boolean | TRUE | `unk_comp` (unk_m44aa) | `unk_comp` (unk_m44aa) | Picks lines in `unk_comp` |
| 1028 | `UNK_SCD` | Boolean | TRUE | `unk_comp` (unk_m44aa) | `unk_comp` (unk_m44aa) | Picks lines in `unk_comp` |
| 1029 | `UNK_OB` | Boolean | TRUE | `unk_comp` (unk_m44aa) | `unk_comp` (unk_m44aa) | Picks lines in `unk_comp` |
| 1057 | `UNK_REDTALK` | Boolean | TRUE | script `k_punk_jump42`† (unk_m41ab) | script `k_punk_one_ud` (unk_m43aa) | **FALSE**: journal `unk_trapped 32`. **TRUE**: journal `unk_trapped 30` |
| 1082 | `UNK_TEMP3` | Boolean | TRUE | `unk41_carth` (ebo_m41aa) | `unk41_carth` (ebo_m41aa) | Picks lines in `unk41_carth` |
| 1095 | `Unk_One_Spoke` | Boolean | TRUE | `unk43_theone` (unk_m43aa), script `k_punk_theone04` (unk_m42aa) | `unk41_holo` (unk_m41ab), `unk42_redelder` (unk_m42aa) | Picks lines in `unk42_redelder`, `unk41_holo` |
| 1096 | `UNK_STORY` | Number | 1–6 | `unk43_rakstory` (unk_m43aa) | `unk43_rakstory` (unk_m43aa), script `k_punk_story14`† (unk_m43aa) | Picks lines in `unk43_rakstory` |
| 1110 | `UNK_TEMP4` | Boolean | FALSE, TRUE | script `k_punk_41aa_en` (unk_m41aa), script `k_punk_encount` (unk_m41aa) | script `k_punk_41aa_en` (unk_m41aa), script `k_punk_encount` (unk_m41aa) | **FALSE**: removes. **TRUE**: spawns `unk41_blk6`; sets `UNK_TEMP12` |
| 1111 | `UNK_TEMP5` | Boolean | TRUE | `unk41_blackrak` (unk_m41ac), script `k_punk_ambush` (unk_m41ac), script `k_punk_final07` (unk_m41ac) | script `k_punk_41ac_en` (unk_m41ac), script `k_punk_ambush` (unk_m41ac) |  |
| 1112 | `UNK_TEMP6` | Boolean | TRUE | `unk41_blackrak` (unk_m41ac), script `k_punk_ambush` (unk_m41ac), script `k_punk_final02` (unk_m43aa) | script `k_punk_41ac_en` (unk_m41ac), script `k_punk_ambush` (unk_m41ac) | **FALSE**: removes `entering`, `plottalk`, `unk41_blkwand001` +2; starts conversation `unk41_blackrak`; switches the controlled character. **TRUE**: turns hostile; sets `UNK_BLACKHOSTILE`; starts or stops a fight |
| 1113 | `UNK_TEMP7` | Boolean | TRUE | script `unk42_cage01` (unk_m42aa), script `unk42_cage02` (unk_m42aa), script `unk42_cage03` (unk_m42aa) | script `unk42_cage01` (unk_m42aa), script `unk42_cage02` (unk_m42aa), script `unk42_cage03` (unk_m42aa) | **FALSE**: starts conversation `unk42_breedx`. **TRUE**: starts conversation |
| 1114 | `UNK_TEMP8` | Boolean | TRUE | `unk42_breedx` (unk_m42aa) | script `unk42_cage01` (unk_m42aa), script `unk42_cage02` (unk_m42aa), script `unk42_cage03` (unk_m42aa) | **FALSE**: starts conversation `unk42_breedx`; sets `UNK_TEMP7`. **TRUE**: changes sides `unk42_breed01`, `unk42_breed02`, `unk42_breed03` |
| 1115 | `UNK_TEMP9` | Boolean | FALSE, TRUE | script `k_punk_41ad_en` (unk_m41ad), script `k_punk_ranctrig` (unk_m41ad) | script `k_punk_41ad_en` (unk_m41ad), script `k_punk_ranctrig` (unk_m41ad) | **FALSE**: removes. **TRUE**: spawns `g_rancor03`, `g_rancor02` |
| 1116 | `UNK_TEMP10` | Boolean | FALSE, TRUE | script `k_punk_41ab_en` (unk_m41ab), script `k_punk_ranctrig` (unk_m41ab) | script `k_punk_41ab_en` (unk_m41ab), script `k_punk_ranctrig` (unk_m41ab) | **FALSE**: removes. **TRUE**: spawns `g_rancor02` |
| 1117 | `Unk_Prisoner` | Number | 1–3 | `unk42_redelder` (unk_m42aa), `unk43_redpris` (unk_m43aa) | `unk42_redelder` (unk_m42aa), `unk43_redpris` (unk_m43aa) | Picks lines in `unk42_redelder`, `unk43_redpris` |
| 1118 | `UNK_RESEARCH` | Number | 1–3 | `unk42_redbreed01` (unk_m42aa), `unk44_lib_dlg` (unk_m44ab) | `unk42_redbreed01` (unk_m42aa), `unk42_redbreed02` (unk_m42aa), `unk42_redbreed03` (unk_m42aa), `unk44_lib_dlg` (unk_m44ab) | Picks lines in `unk42_redbreed01`, `unk44_lib_dlg`, `unk42_redbreed02` and 1 more |
| 1120 | `UNK_AREA` | Number | 1–13 | script `k_punk_area01` (unk_m44ac), script `k_punk_area02` (unk_m44ac), script `k_punk_area03` (unk_m44ac), script `k_punk_area04` (unk_m44ac) and 9 more | `unk44_evilbast2` (unk_m44ac), `unk44_evilbast` (unk_m44ac) | Picks lines in `unk44_evilbast`, `unk44_evilbast2` |
| 1121 | `UNK_SPAWN` | Boolean | FALSE, TRUE | `unk41_blackrak` (unk_m41ac), script `k_punk_41ac_en` (unk_m41ac) | script `k_punk_41ac_en` (unk_m41ac) | **TRUE**: spawns `unk41_blkwand001`, `unk41_blkwandere`, `unk41_rakplot` +1 |
| 1142 | `UNK_GUIDE` | Boolean | TRUE | script `k_punk_41ad_en` (unk_m41ad) | script `k_punk_41ad_en` (unk_m41ad) | **FALSE**: spawns `unk41_rakguide2`, `unk41_rakguide3`, `unk41_rakguide4` +8 |
| 1143 | `Unk_Ambush_Temp` | Boolean | FALSE, TRUE | `unk41_blackrak` (unk_m41ac), script `k_punk_ambush` (unk_m41ac) | script `k_punk_ambush` (unk_m41ac) |  |
| 1147 | `UNK_AREA1` | Boolean | TRUE | `k_pman_comp01` (unk_m44aa), `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa) | `k_pman_comp01` (unk_m44aa), `unk_comp2` (unk_m44aa), `unk_comp` (unk_m44aa) | Picks lines in `k_pman_comp01`, `unk_comp`, `unk_comp2` |
| 1148 | `UNK_RAKPLOT` | Boolean | TRUE | `unk43_rakplot` (unk_m41ac) | script `k_punk_mand06` (unk_m41ad) | **FALSE**: journal `unk_invis 15`. **TRUE**: journal `unk_invis 20` |
| 1155 | `UNK_TEMP11` | Boolean | TRUE | script `k_punk_newfight` (unk_m41aa) | – | Never read |
| 1157 | `UNK_TEMP12` | Boolean | TRUE | script `k_punk_41aa_en` (unk_m41aa) | script `k_punk_41aa_en` (unk_m41aa) |  |
| 1171 | `UNK_RAK_TEMPLE_OK` | Boolean | TRUE | `unk41_guide_dlg` (unk_m41ad) | `unk42_redelder` (unk_m42aa) | Picks lines in `unk42_redelder` |

### Star Forge

33 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 401 | `Sta_BastTalk` | Number | counts up | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac), script `k_sta_basttalk_x`† (sta_m45ac), script `k_sta_basttalxx`† (sta_m45ac) | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac), script `k_psta_ud_bastil` (sta_m45ac), script `k_sta_basttalk_x`† (sta_m45ac) and 1 more | **1**: starts conversation; starts or stops a fight. **2**: starts conversation; starts or stops a fight. **3**: starts conversation; starts or stops a fight. Picks lines in `k_sta_bastila`, `k_sta_bastlast` |
| 402 | `Sta_BastConversion` | Number | counts up | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac), script `k_sta_bastcon+50`† (sta_m45ac) | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac), script `k_sta_bastcon+50`† (sta_m45ac), script `k_sta_bastcrit`† (sta_m45ac) and 1 more | Picks lines in `k_sta_bastila`, `k_sta_bastlast` |
| 574 | `STA_MALAK_START` | Boolean | FALSE, TRUE | `k_sta_darthmalak` (sta_m45ac), `k_sta_doorcomp` (sta_m45ac), script `k_psta_malakfgt1`† (sta_m45ac) | `k_sta_gen_assass` (sta_m45ac), `k_sta_gen_mk2` (sta_m45ac), `k_sta_gen_mk4` (sta_m45ac), `k_sta_gen_probe` (sta_m45ac) and 5 more | **TRUE**: harms characters. Picks lines in `k_sta_generator`, `k_sta_gen_assass`, `k_sta_gen_mk2` and 4 more |
| 581 | `STA_GENERATORS` | Number | 6, counts up | `k_sta_doorcomp` (sta_m45ac), `k_sta_gen_assass` (sta_m45ac), `k_sta_gen_mk2` (sta_m45ac), `k_sta_gen_mk4` (sta_m45ac) and 9 more | `k_sta_gen_assass` (sta_m45ac), `k_sta_gen_mk2` (sta_m45ac), `k_sta_gen_mk4` (sta_m45ac), `k_sta_gen_probe` (sta_m45ac) and 8 more |  |
| 583 | `STA_GEN_BLASTER` | Boolean | TRUE | script `k_psta_genblast`† (sta_m45ac) | script `k_psta_isgenblas`† (sta_m45ac) | Only in scripts nothing runs |
| 584 | `STA_GEN_EXPLOSIVE` | Boolean | TRUE | script `k_psta_genexpl`† (sta_m45ac) | script `k_psta_genexchrg`† (sta_m45ac), script `k_psta_isgenexpl`† (sta_m45ac) | Only in scripts nothing runs |
| 585 | `STA_GEN_OFF` | Boolean | TRUE | `k_sta_doorcomp` (sta_m45ac) | script `k_psta_isgenoff`† (sta_m45ac) |  |
| 586 | `STA_GEN_DESTROYED` | Boolean | TRUE | script `k_psta_gendest`† (sta_m45ac) | script `k_psta_genexchrg`† (sta_m45ac), script `k_psta_isgenblas`† (sta_m45ac), script `k_psta_isgendest`† (sta_m45ac), script `k_psta_isgenexpl`† (sta_m45ac) and 3 more | **TRUE**: removes. Only in scripts nothing runs |
| 587 | `STA_GEN_FRIEND` | Boolean | TRUE | script `k_psta_genfriend`† (sta_m45ac) | script `k_psta_isgenfrnd`† (sta_m45ac) | Only in scripts nothing runs |
| 588 | `STA_GEN_NEW` | Boolean | – | – | script `k_psta_ud_assdrd` (sta_m45ac), script `k_psta_ud_mk2drd` (sta_m45ac), script `k_psta_ud_mk4drd` (sta_m45ac), script `k_psta_ud_prbdrd` (sta_m45ac) and 3 more | **FALSE**: gives items `g_i_progspike01`. Never set: always 0 |
| 755 | `STA_MALAK_TALK` | Number | counts up | `k_sta_darthmalak` (sta_m45ad), `sta_firstjedi_co` (sta_m45ad) | `k_sta_darthmalak` (sta_m45ad), `sta_firstjedi_co` (sta_m45ad), script `k_psta_ud_mal7` (sta_m45ad), script `k_psta_ud_mal2`† (sta_m45ad) and 6 more | **1**: starts conversation; switches the controlled character; starts or stops a fight. **2**: starts conversation; switches the controlled character; sets `STA_MALAK_JEDI`. Picks lines in `k_sta_darthmalak`, `sta_firstjedi_co` |
| 758 | `STA_MALAK_JEDI` | Number | 1–8 | `k_sta_darthmalak` (sta_m45ad), `sta_firstjedi_co` (sta_m45ad), script `k_psta_malakdrn`† (sta_m45ad), script `k_psta_ud_malak`† (sta_m45ac, sta_m45ad) | `k_sta_cutscene` (sta_m45ad), script `k_psta_ud_mal7` (sta_m45ad), script `sta_malak_drain` (sta_m45ad), script `k_psta_maltalk2`† (sta_m45ad) and 6 more | **0**: starts conversation. **at most 1**: starts conversation; switches the controlled character; starts or stops a fight. **at most 2**: starts conversation; switches the controlled character; starts or stops a fight. **at most 3**: starts conversation; switches the controlled character; starts or stops a fight. **at most 4**: starts conversation; switches the controlled character; starts or stops a fight. 3 more cases. Picks lines in `k_sta_cutscene` |
| 769 | `STA_MALAK_DEAD` | Boolean | TRUE | `k_sta_darthmalak` (sta_m45ad), `sta_firstjedi_co` (sta_m45ad), script `k_psta_ud_mal7` (sta_m45ad), script `k_psta_ud_mal2`† (sta_m45ad) and 5 more | `k_sta_bastila` (sta_m45aa), script `k_psta_areaenter` (sta_m45aa), script `k_psta_init_cart` (sta_m45aa), script `k_psta_spn_basti` (sta_m45aa) and 1 more | **TRUE**: spawns `sta_bastila`, `sta_carth`; removes `Carth`, `sta45a_Sith01`, `sta45a_Sith02` +6; changes the party. Picks lines in `k_sta_bastila` |
| 770 | `STA_BASTILA_DEAD` | Boolean | TRUE | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac), script `k_psta_ud_bastil` (sta_m45ac) | script `k_scene_start` (stunt_57) | **FALSE**: spawns `bastila00c` |
| 783 | `STA_DOOR45D` | Number | 1, 2 | script `k_psta_fail_elev` (sta_m45ad), script `k_psta_fail_end` (sta_m45ad) | `sta45d_doors` (sta_m45ad) | Picks lines in `sta45d_doors` |
| 784 | `STA_DOOR45C` | Number | 1, 2 | script `k_psta_fail_bast` (sta_m45ac), script `k_psta_fail_elev` (sta_m45ac) | `sta45c_doors` (sta_m45ac), script `k_psta_door1` (sta_m45ac) | Picks lines in `sta45c_doors` |
| 785 | `STA_DOOR45B` | Number | 1, 2 | script `k_psta_fail_lock` (sta_m45ab), script `k_psta_faillock2` (sta_m45ab) | `sta45b_doors` (sta_m45ab), script `k_psta_door1` (sta_m45ab) | Picks lines in `sta45b_doors` |
| 786 | `STA_DOOR45A` | Number | 1, 2 | script `k_psta_fail_elev` (sta_m45aa), script `k_psta_fail_loc2` (sta_m45aa), script `k_psta_fail_lock` (sta_m45aa) | `sta45a_doors` (sta_m45aa) | Picks lines in `sta45a_doors` |
| 820 | `STA_BASTILA_LEAVE` | Boolean | – | – | – | **Unused** |
| 839 | `STA_SITH_RUN` | Boolean | TRUE | `k_sta_jedidark` (sta_m45aa) | script `k_psta_ud_sithvc` (sta_m45aa), script `k_psta_ud_sith2`† (sta_m45aa), script `k_psta_ud_sith3`† (sta_m45aa) | **TRUE**: starts or stops a fight |
| 842 | `STA_SITH_DEAD` | Number | counts up | script `k_psta_ud_sith` (sta_m45ac) | script `k_psta_initbas2x` (sta_m45ac), script `k_psta_initbast2` (sta_m45ac), script `k_psta_ud_sith` (sta_m45ac) |  |
| 844 | `STA_ASSASSIN_DROID` | Number | 1 | `k_sta_darthmalak` (sta_m45ac) | – | Never read |
| 845 | `STA_MARK2_DROID` | Number | 1 | `k_sta_darthmalak` (sta_m45ac) | – | Never read |
| 846 | `STA_WAR_DROID` | Number | 1 | `k_sta_darthmalak` (sta_m45ac) | – | Never read |
| 847 | `STA_SPYDER_DROID` | Number | 1 | `k_sta_darthmalak` (sta_m45ac) | – | Never read |
| 848 | `STA_PROBE_DROID` | Number | 1 | `k_sta_darthmalak` (sta_m45ac) | – | Never read |
| 849 | `STA_MARK4_DROID` | Number | 1 | `k_sta_darthmalak` (sta_m45ac) | – | Never read |
| 876 | `STA_DROID_STAND` | Boolean | FALSE, TRUE | `k_sta_doorcomp` (sta_m45ac), `k_sta_gen_assass` (sta_m45ac), `k_sta_gen_mk2` (sta_m45ac), `k_sta_gen_mk4` (sta_m45ac) and 7 more | script `k_psta_ud_assdrd` (sta_m45ac), script `k_psta_ud_mk2drd` (sta_m45ac), script `k_psta_ud_mk4drd` (sta_m45ac), script `k_psta_ud_prbdrd` (sta_m45ac) and 2 more |  |
| 895 | `STA_BAST_MOVIE` | Boolean | TRUE | `k_hbas_dialog`, script `k_swg_bastmovie` (sta_m45ac) | `k_hbas_dialog`, script `k_swg_bastmovie` (sta_m45ac) | **FALSE**: moves the player to `STUNT_51a` |
| 898 | `STA_JEDI_ATTACK` | Number | 4, 6, 10 | `k_sta_jedidark` (sta_m45aa), script `k_psta_sithkilla`† (sta_m45aa), script `k_psta_sithkillc`† (sta_m45aa) | script `k_psta_ud_jedi1` (sta_m45aa), script `k_psta_ud_jedi2` (sta_m45aa), script `k_psta_ud_jedi3` (sta_m45aa), script `k_psta_ud_sith2`† (sta_m45aa) and 1 more | **6**: harms characters. **8**: harms characters. **10**: harms characters |
| 989 | `STA_MALAK_DRAIN` | Boolean | FALSE, TRUE | `k_sta_darthmalak` (sta_m45ad), `k_sta_jedi` (sta_m45ad), `sta_firstjedi_co` (sta_m45ad), script `k_psta_ud_mal7` (sta_m45ad) and 5 more | script `k_psta_ud_mal7` (sta_m45ad), script `sta_malak_drain` (sta_m45ad), script `k_psta_ud_mal2`† (sta_m45ad), script `k_psta_ud_mal3`† (sta_m45ad) and 4 more | **TRUE**: starts conversation; starts or stops a fight |
| 1067 | `STA_BASTSITH` | Boolean | TRUE | script `k_psta_areaenter` (sta_m45ac) | script `k_psta_areaenter` (sta_m45ac) | **FALSE**: spawns `sta_bastila`, `sta_sith1`, `sta_sith2` +1 |
| 1069 | `STA_BASTILA_STUNT` | Boolean | TRUE | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac) | `k_sta_bastila` (sta_m45ac), `k_sta_bastlast` (sta_m45ac) | Picks lines in `k_sta_bastila`, `k_sta_bastlast` |

### Yavin Station

11 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 1172 | `YAV_SUVAM` | Number | 0–6 | `yav47_suvam` (liv_m99aa), script `qa_yavin_setup`† (liv_m99aa), script `yav47_comp12`† (liv_m99aa), script `yav47_comp13`† (liv_m99aa) and 5 more | `yav47_suvam` (liv_m99aa), script `yav47_gizka08` (liv_m99aa), script `yav47_gizka09` (liv_m99aa), script `yav50_en` (liv_m99aa) and 2 more | **0**: starts conversation `yav47_suvam`; switches the controlled character; sets `YAV_SUVAMH`. **over 0**: starts conversation `yav47_gizkas`. **1**: sets `YAV_SUVAMA`. **2**: starts conversation `yav47_suvam`; switches the controlled character; spawns `yav47_trand01`, `yav47_trand02`. **3**: starts conversation `yav47_suvam`; switches the controlled character; removes `yav47_gizka`. 2 more cases. Picks lines in `yav47_suvam` |
| 1173 | `YAV_SUVAMS` | Boolean | TRUE | `yav47_suvam` (liv_m99aa) | `yav47_suvam` (liv_m99aa) | Picks lines in `yav47_suvam` |
| 1174 | `YAV_SUVAM_NUM` | Number | 0, 9, 10, counts up | `yav47_suvam` (liv_m99aa), script `yav47_comp04`† (liv_m99aa), script `yav47_comp05`† (liv_m99aa), script `yav47_comp06`† (liv_m99aa) | `yav47_suvam` (liv_m99aa) | **at least 10**: starts pazaak; opens a shop; sets `G_Paz_JustPlayed`. **under 10**: starts pazaak; opens a shop. Picks lines in `yav47_suvam` |
| 1177 | `YAV_SUVAMP` | Boolean | TRUE | `yav47_suvam` (liv_m99aa) | `yav47_suvam` (liv_m99aa) | Picks lines in `yav47_suvam` |
| 1178 | `YAV_SUVAMA` | Boolean | FALSE, TRUE | `yav47_suvam` (liv_m99aa), script `yav50_en` (liv_m99aa), script `qa_yavin_setup`† (liv_m99aa) | `yav47_suvam` (liv_m99aa), script `yav50_panel` (liv_m99aa), script `qa_yavin_nums`† (liv_m99aa) | **TRUE**: starts conversation `yav47_suvam`; switches the controlled character; opens or locks doors. Picks lines in `yav47_suvam` |
| 1179 | `YAV_SUVAMD` | Boolean | TRUE | `yav47_suvam` (liv_m99aa) | `yav47_suvam` (liv_m99aa) | **FALSE**: opens a shop. **TRUE**: opens a shop. Picks lines in `yav47_suvam` |
| 1180 | `YAV_GIZKA` | Number | 0–3 | script `yav50_en` (liv_m99aa) | script `yav47_gizka08` (liv_m99aa), script `yav47_gizka09` (liv_m99aa), script `yav50_en` (liv_m99aa) | **1**: starts conversation `yav47_gizkas`. **2**: starts conversation `yav47_gizkas`. **under 3**: spawns `yav47_gizka` |
| 1181 | `YAV_SUVAMG` | Boolean | TRUE | `yav47_gizka` (liv_m99aa) | `yav47_suvam` (liv_m99aa) | Picks lines in `yav47_suvam` |
| 1182 | `YAV_TEMP1` | Boolean | FALSE, TRUE | script `test` (liv_m99aa) | script `test` (liv_m99aa) |  |
| 1183 | `YAV_SUVAMH` | Boolean | FALSE, TRUE | `yav47_gizkas` (liv_m99aa), `yav47_suvam` (liv_m99aa), script `yav50_en` (liv_m99aa), script `yav50_panel` (liv_m99aa) and 1 more | script `yav50_suvcustom` (liv_m99aa) | **FALSE**: sets `YAV_SUVAMZ` |
| 1184 | `YAV_SUVAMZ` | Boolean | FALSE, TRUE | script `yav50_suvcustom` (liv_m99aa) | script `yav50_suvcustom` (liv_m99aa) |  |

### Minigames

6 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 192 | `MIN_RACE_GEAR` | Number | -6–0, 6, counts up, worked out | script `heartbeat` (manm26mg, tar_m03mg +1), script `oncreate` (manm26mg, tar_m03mg +1), script `onfire` (manm26mg, tar_m03mg +1) | script `accelpad` (manm26mg, tar_m03mg +1), script `heartbeat` (manm26mg, tar_m03mg +1), script `obstacle` (manm26mg, tar_m03mg +1), script `onfire` (manm26mg, tar_m03mg +1) | **-6**: sets `MIN_TIME_HOUR`, `MIN_TIME_MIL`, `MIN_TIME_MIN` +1. **-5**: sets `MIN_TIME_HOUR`, `MIN_TIME_MIL`, `MIN_TIME_MIN` +1. **over -1**: moves the player to `tar_m03af`, `manm26ab`, `tat_m17ae`; plays movie `01g`; sets minigame speed. **0**: sets minigame speed. **under 6**: moves the player to `tar_m03af`, `manm26ab`, `tat_m17ae`; sets minigame speed; sets `TAR_SWOOP_RUN`. 6 more cases. See the value guide |
| 193 | `MIN_TIME_HOUR` | Number | worked out | script `heartbeat` (manm26mg, tar_m03mg +1) | script `heartbeat` (manm26mg, tar_m03mg +1) |  |
| 194 | `MIN_TIME_MIN` | Number | worked out | script `heartbeat` (manm26mg, tar_m03mg +1) | script `heartbeat` (manm26mg, tar_m03mg +1) |  |
| 195 | `MIN_TIME_SEC` | Number | worked out | script `heartbeat` (manm26mg, tar_m03mg +1) | script `heartbeat` (manm26mg, tar_m03mg +1) |  |
| 196 | `MIN_TIME_MIL` | Number | worked out | script `heartbeat` (manm26mg, tar_m03mg +1) | script `heartbeat` (manm26mg, tar_m03mg +1) |  |
| 731 | `MIN_TENTH_GEAR` | Number | worked out | script `heartbeat` (manm26mg, tar_m03mg +1) | script `heartbeat` (manm26mg, tar_m03mg +1) |  |

### Everything else

12 globals.

| # | Name | Type | Values set | Set by | Checked by | What it changes |
|---:|---|---|---|---|---|---|
| 1 | `MAIN_PLOT` | Number | – | – | – | **Unused** |
| 2 | `MAIN_DAY` | Boolean | – | – | – | **Unused** |
| 497 | `01_TEST` | Boolean | – | – | – | **Unused** |
| 559 | `DUEL_TIMER` | Number | counts up | script `k_ptar_a02ae_en` (tar_m02ae) | `tar02_duelorg021` (tar_m02ae), script `k_ptar_a02ae_en` (tar_m02ae), script `k_ptar_duel06c`† (tar_m02ae) | Picks lines in `tar02_duelorg021` |
| 650 | `fgdfghf` | Boolean | – | – | – | **Unused** |
| 651 | `vbcvbv` | Boolean | – | – | – | **Unused** |
| 772 | `DEMO_FIELD_DONE` | Boolean | – | – | – | **Unused** |
| 950 | `CUTSCENE_NPC_1` | Number | – | – | – | **Unused** |
| 951 | `CUTSCENE_NPC_2` | Number | – | – | – | **Unused** |
| 1073 | `RulanSpawn` | Boolean | TRUE | script `k_pkas24aa_enter` (kas_m24aa) | script `k_pkas24aa_enter` (kas_m24aa) | **FALSE**: spawns `Rulan`, `Grarwwaar`, `plc_firepit` |
| 1084 | `CREDITPLAY` | Boolean | FALSE, TRUE | `end_55a` (stunt_55a), `m41ad_c01` (stunt_57), script `k_scene_start` (stunt_55a, stunt_57) | script `k_endgame` (stunt_55a, stunt_57) |  |
| 1170 | `test_test` | Number | – | – | – | **Unused** |

## Module names

| Module | Area |
|---|---|
| `danm13` | Dantooine - Jedi Enclave |
| `danm14aa` | Dantooine - Courtyard |
| `danm14ab` | Dantooine - Matale Grounds |
| `danm14ac` | Dantooine - Grove |
| `danm14ad` | Dantooine - Sandral Grounds |
| `danm14ae` | Dantooine - Crystal Cave |
| `danm15` | Dantooine - Ruins |
| `danm16` | Dantooine - Sandral Estate |
| `ebo_m12aa` | Ebon Hawk |
| `ebo_m40aa` | Ebon Hawk |
| `ebo_m40ad` | Ebon Hawk |
| `ebo_m41aa` | Ebon Hawk |
| `ebo_m46ab` | Prison |
| `end_m01aa` | Endar Spire - Command Module |
| `end_m01ab` | Endar Spire - Starboard Section |
| `kas_m22aa` | Kashyyyk - Czerka Landing Port |
| `kas_m22ab` | Kashyyyk - The Great Walkway |
| `kas_m23aa` | Kashyyyk - Village of Rwookrrorro |
| `kas_m23ab` | Kashyyyk - Woorwill's Home |
| `kas_m23ac` | Kashyyyk - Worrroznor's Home |
| `kas_m23ad` | Kashyyyk - Hall of the Chieftain |
| `kas_m24aa` | Kashyyyk - Upper Shadowlands |
| `kas_m25aa` | Kashyyyk - Lower Shadowlands |
| `korr_m33aa` | Korriban - Dreshdae |
| `korr_m33ab` | Korriban - Sith Academy Entrance |
| `korr_m34aa` | Korriban - Shyrack Caves |
| `korr_m35aa` | Korriban - Sith Academy |
| `korr_m36aa` | Korriban - Valley of Dark Lords |
| `korr_m37aa` | Korriban - Tomb of Ajunta Pall |
| `korr_m38aa` | Korriban - Tomb of Marka Ragnos |
| `korr_m38ab` | Korriban - Tomb of Tulak Hord |
| `korr_m39aa` | Korriban - Tomb of Naga Sadow |
| `lev_m40aa` | Leviathan - Prison Block |
| `lev_m40ab` | Leviathan - Command Deck |
| `lev_m40ac` | Leviathan - Hangar |
| `lev_m40ad` | Leviathan - Bridge |
| `liv_m99aa` | Yavin Station |
| `m12ab` | Ebon Hawk - Turret |
| `manm26aa` | Manaan - Ahto West |
| `manm26ab` | Manaan - Ahto East |
| `manm26ac` | Manaan - West Central |
| `manm26ad` | Manaan - Docking Bay |
| `manm26ae` | Manaan - East Central |
| `manm26mg` | Manaan - Swoop Track |
| `manm27aa` | Manaan - Sith Base |
| `manm28aa` | Manaan - Hrakert Station |
| `manm28ab` | Manaan - Sea Floor |
| `manm28ac` | Manaan - Kolto Control |
| `manm28ad` | Manaan - Hrakert Rift |
| `sta_m45aa` | Star Forge - Deck 1 |
| `sta_m45ab` | Star Forge - Deck 2 |
| `sta_m45ac` | Star Forge - Command Center |
| `sta_m45ad` | Star Forge - Viewing Platform |
| `stunt_00` | Untitled |
| `stunt_03a` | m40ad |
| `stunt_06` | m40ad |
| `stunt_07` | Untitled |
| `stunt_12` | Untitled |
| `stunt_14` | Untitled |
| `stunt_16` | Untitled |
| `stunt_18` | Untitled |
| `stunt_19` | Untitled |
| `stunt_31b` | Untitled |
| `stunt_34` | Untitled |
| `stunt_35` | Untitled |
| `stunt_42` | M12aa |
| `stunt_44` | M12aa |
| `stunt_50a` | Untitled |
| `stunt_51a` | Untitled |
| `stunt_54a` | Untitled |
| `stunt_55a` | Untitled |
| `stunt_56a` | Untitled |
| `stunt_57` | Untitled |
| `tar_m02aa` | Taris - South Apartments |
| `tar_m02ab` | Taris - Upper City North |
| `tar_m02ac` | Taris - Upper City South |
| `tar_m02ad` | Taris - North Apartments |
| `tar_m02ae` | Taris - Upper City Cantina |
| `tar_m02af` | Taris - Hideout |
| `tar_m03aa` | Taris - Lower City |
| `tar_m03ab` | Taris - Lower City Apartments |
| `tar_m03ad` | Taris - Lower City Apartments |
| `tar_m03ae` | Taris - Javyar's Cantina |
| `tar_m03af` | Taris - Swoop Platform |
| `tar_m03mg` | Taris - Swoop Track |
| `tar_m04aa` | Taris - Undercity |
| `tar_m05aa` | Taris - Lower Sewers |
| `tar_m05ab` | Taris - Upper Sewers |
| `tar_m08aa` | Taris - Davik's Estate |
| `tar_m09aa` | Taris - Sith Base |
| `tar_m09ab` | Taris - Sith Base |
| `tar_m10aa` | Taris - Black Vulkar Base |
| `tar_m10ab` | Taris - Black Vulkar Base |
| `tar_m10ac` | Taris - Black Vulkar Base |
| `tar_m11aa` | Taris - Hidden Bek Base |
| `tar_m11ab` | Taris - Hidden Bek Base |
| `tat_m17aa` | Tatooine - Anchorhead |
| `tat_m17ab` | Tatooine - Docking Bay |
| `tat_m17ac` | Tatooine - Droid Shop |
| `tat_m17ad` | Tatooine - Hunting Lodge |
| `tat_m17ae` | Tatooine - Swoop Registration |
| `tat_m17af` | Tatooine - Cantina |
| `tat_m17ag` | Tatooine - Czerka Office |
| `tat_m17mg` | Tatooine - Swoop Track |
| `tat_m18aa` | Tatooine - Dune Sea |
| `tat_m18ab` | Tatooine - Sand People Territory |
| `tat_m18ac` | Tatooine - Eastern Dune Sea |
| `tat_m20aa` | Tatooine - Sand People Enclave |
| `unk_m41aa` | Unknown World - Central Beach |
| `unk_m41ab` | Unknown World - South Beach |
| `unk_m41ac` | Unknown World - North Beach |
| `unk_m41ad` | Unknown World - Temple Exterior |
| `unk_m42aa` | Unknown World - Elder Settlement |
| `unk_m43aa` | Unknown World - Rakatan Settlement |
| `unk_m44aa` | Unknown World - Temple Main Floor |
| `unk_m44ab` | Unknown World - Temple Catacombs |
| `unk_m44ac` | Unknown World - Temple Summit |

## How this was worked out

- Every script in the shipped Steam copy was read: 13,139 files, 8,666 of them different. So were 19,020 links from dialogues to scripts.
- The rules and limits come from checking how the game itself behaves.
- One script (`k_pdan_13_area`) could not be followed all the way through, and nine others contain a call that could not be reached. A use inside those parts could be missing.
- The value guides were written by reading the scripts and dialogue around each value. The full table was generated and not checked row by row.
- A script marked as run by nothing is one whose name appears in no shipped file or script. The restored content mod may bring some back.
