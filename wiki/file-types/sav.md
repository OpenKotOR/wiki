# SAV (Save Game) ERF File Format

A saved game in *Star Wars: Knights of the Old Republic* (KotOR I) and *The Sith Lords* (KotOR II) is a folder, not a single file. The `.sav` file in it, `SAVEGAME.sav`, is an [ERF](erf.md) archive holding the state of every module visited so far, the inventory, the companions and faction standings. The party table, global variables and load-menu details sit beside it as loose [GFF](gff.md) files.

## Save Folder

Each save has its own folder inside `saves`.

### Folder Names

The folder name is a six-digit number, a hyphen with a space on each side, and a name:

| Kind | Folder |
|------|--------|
| Quick save | `000000 - QUICKSAVE` |
| Autosave | `000001 - AUTOSAVE` |
| Manual save | `000002 - Game1`, `000003 - Game2` and so on |

For manual saves, the number after `Game` is one less than the folder number. The name the player types is not part of the folder name; it is stored in `savenfo.res`.

### Files in the Folder

| File | Type | Contents |
|------|------|----------|
| `savenfo.res` | [GFF](gff.md), `NFO ` | Details shown in the load menu |
| `PARTYTABLE.res` | [GFF](gff.md), `PT  ` | Party, credits, experience, journal, Pazaak cards, galaxy map and message logs |
| `GLOBALVARS.res` | [GFF](gff.md), `GVT ` | Global script variables |
| `SAVEGAME.sav` | [ERF](erf.md), `MOD V1.0` | Module states, inventory, companions and factions |
| `Screen.tga` | [TGA](tga.md) | Load-menu picture, 256 × 256, 24-bit. Not written for autosaves |
| `pifo.ifo` | [GFF](gff.md), `IFO ` | The player character. Written only for autosaves |

## savenfo.res

| Field | Type | Description |
|-------|------|-------------|
| `AREANAME` | CExoString | Area name shown in the menu |
| `LASTMODULE` | CExoString | Module to load |
| `TIMEPLAYED` | DWORD | Time played, in seconds |
| `CHEATUSED` | BYTE | 1 if cheats were used. KotOR II also adds 2 if it detects a modded game |
| `SAVEGAMENAME` | CExoString | Name the player gave the save |
| `GAMEPLAYHINT` | BYTE | Position in the gameplay hints shown on load screens |
| `STORYHINT` | BYTE | Position in the story hints. KotOR I only |
| `LIVE1` to `LIVE6` | CExoString | Names of installed live content |
| `LIVECONTENT` | BYTE | One bit for each installed live content slot; slot 1 is the lowest bit |
| `PORTRAIT0` to `PORTRAIT2` | ResRef | Portraits of the characters in the active party. Only as many as there are characters |

KotOR II adds:

| Field | Type | Description |
|-------|------|-------------|
| `TIMESTAMP` | DWORD64 | System time of the save |
| `PCNAME` | CExoString | Player character's name |
| `SAVENUMBER` | DWORD | Save number |
| `STORYHINT0` to `STORYHINT9` | BYTE | Replace `STORYHINT` |

### Autosave Fields

An autosave is made on the way into a module, before that module loads, so `LASTMODULE` is the module being entered. It has no `SAVEGAMENAME`, `LIVE1` to `LIVE6` or `LIVECONTENT`, and adds:

| Field | Type | Description |
|-------|------|-------------|
| `PCAUTOSAVE` | BYTE | Always 1 |
| `SCREENSHOT` | CExoString | Load-screen image to show in place of `Screen.tga` |
| `AUTOSAVEPARAMS` | Struct | What the game needs to finish the move into the module |

`AUTOSAVEPARAMS` contains:

| Field | Type | Description |
|-------|------|-------------|
| `LOADMUSIC` | CExoString | Load-screen music |
| `STARTWAYPOINT` | CExoString | Waypoint to arrive at |
| `MOVIE1` to `MOVIE6` | CExoString | Movies to play first |
| `TIME_YEAR` | DWORD | Game time: year |
| `TIME_MONTH`, `TIME_DAY`, `TIME_HOUR` | BYTE | Game time: month, day and hour |
| `TIME_MINUTE`, `TIME_SECOND`, `TIME_MILLISECOND` | WORD | Game time: minute, second and millisecond |
| `TIME_PAUSEDAY`, `TIME_PAUSETIME` | DWORD | Paused day and time |
| `STATUSSUMMARY` | Struct | Pending on-screen notices, such as items received and experience gained |

The `AutoSaveOnEnter` column of [`modulesave.2da`](../odyssey-engine/2da/modulesave.md) controls when an autosave is made: `force` always makes one, `no` never does, and `yes` makes one only if an autosave is due. A module with no value in that column is always autosaved.

## PARTYTABLE.res

GFF labels hold 16 characters, so some names below are cut short in the file itself.

| Field | Type | Description |
|-------|------|-------------|
| `PT_GOLD` | DWORD | Credits |
| `PT_XP_POOL` | INT | Party experience |
| `PT_PLAYEDSECONDS` | DWORD | Time played, in seconds |
| `PT_CONTROLLED_NP` | INT | Companion being played as, or -1 for the main character |
| `PT_SOLOMODE` | BYTE | 1 if solo mode is on |
| `PT_CHEAT_USED` | BYTE | 1 if cheats were used |
| `PT_NUM_MEMBERS` | BYTE | Number of companions in the active party |
| `PT_MEMBERS` | List | Active companions: `PT_MEMBER_ID` (INT), `PT_IS_LEADER` (BYTE) |
| `PT_AVAIL_NPCS` | List | One entry for each companion slot, 9 in KotOR I and 12 in KotOR II: `PT_NPC_AVAIL` (BYTE), `PT_NPC_SELECT` (BYTE) |
| `PT_AISTATE`, `PT_FOLLOWSTATE` | INT | Party behaviour settings |
| `GlxyMap` | Struct | Galaxy map; see below |
| `PT_PAZAAKCARDS` | List | Copies owned of each Pazaak side card, as `PT_PAZAAKCOUNT` (INT): 18 cards in KotOR I, 23 in KotOR II. One extra entry at the end repeats `PT_CHEAT_USED` as a BYTE |
| `PT_PAZSIDELIST` | List | The 10 cards in the side deck, as `PT_PAZSIDECARD` (INT); -1 is an empty place |
| `PT_TUT_WND_SHOWN` | VOID | Tutorial windows already shown: 6 bytes in KotOR I, 33 in KotOR II |
| `PT_LAST_GUI_PNL` | INT | Last menu panel opened |
| `PT_FB_MSG_LIST` | List | Feedback log: `PT_FB_MSG_MSG` (CExoString), `PT_FB_MSG_TYPE` (DWORD), `PT_FB_MSG_COLOR` (BYTE) |
| `PT_DLG_MSG_LIST` | List | Dialogue log: `PT_DLG_MSG_SPKR` (CExoString), `PT_DLG_MSG_MSG` (CExoString) |
| `PT_COST_MULT_LIS` | List | Price multiplier for each row of [`baseitems.2da`](../odyssey-engine/2da/baseitems.md), as `PT_COST_MULT_VAL` (FLOAT) |
| `JNL_SortOrder` | INT | [Journal sort order](jrl.md#order-in-the-journal): 0 for date, 1 for name, 2 for priority, 3 for planet |
| `JNL_Entries` | List | Journal entries; see below |

Companion numbers are rows of [`npc.2da`](../odyssey-engine/2da/npc.md).

### Galaxy Map

| Field | Type | Description |
|-------|------|-------------|
| `GlxyMapNumPnts` | DWORD | Number of planets, always 16 |
| `GlxyMapPlntMsk` | DWORD | Lower 16 bits: planet is available. Upper 16 bits: planet can be selected |
| `GlxyMapSelPnt` | INT | Selected planet, or -1 for none |

### Journal Entries

The two journal fields are left out when the journal is empty.

| Field | Type | Description |
|-------|------|-------------|
| `JNL_PlotID` | CExoString | Tag of the quest in the [journal file](jrl.md) |
| `JNL_State` | INT | Number of the quest's current entry |
| `JNL_Date` | DWORD | Game day the entry was added |
| `JNL_Time` | DWORD | Game time the entry was added |

### KotOR II Fields

| Field | Type | Description |
|-------|------|-------------|
| `PT_PCNAME` | CExoString | Player character's name |
| `PT_ITEM_COMPONEN` | DWORD | Components |
| `PT_ITEM_CHEMICAL` | DWORD | Chemicals |
| `PT_SWOOP1` to `PT_SWOOP3` | DWORD | Swoop racing values |
| `PT_NUM_PUPPETS` | BYTE | Number of puppets in the active party |
| `PT_PUPPETS` | List | Active puppets: `PT_PUPPET_ID` (INT) |
| `PT_AVAIL_PUPS` | List | One entry for each of the 3 puppet slots: `PT_PUP_AVAIL` (BYTE), `PT_PUP_SELECT` (BYTE) |
| `PT_INFLUENCE` | List | Influence with each of the 12 companions: `PT_NPC_INFLUENCE` (INT) |
| `PT_COM_MSG_LIST` | List | Another message log: `PT_COM_MSG_MSG` (CExoString), `PT_COM_MSG_TYPE` (DWORD), `PT_COM_MSG_COOR` (BYTE) |

KotOR II also stores some single values inside list entries instead of at the top level. An editor that rebuilds these lists has to keep them:

- The last `PT_PAZSIDELIST` entry also holds `FORFEITVIOL` and `FORFEITCONDS` (both INT).
- The last `PT_COST_MULT_LIS` entry also holds `PT_DISABLEMAP` and `PT_DISABLEREGEN` (both INT), and the pending on-screen notices.

## GLOBALVARS.res

Names and values are stored apart. The first value in a block belongs to the first name in the matching list, and so on.

| Variable type | Names (List of `Name`) | Values |
|---------------|------------------------|--------|
| Boolean | `CatBoolean` | `ValBoolean` (VOID): one bit each, highest bit of each byte first |
| Number | `CatNumber` | `ValNumber` (VOID): one signed byte each |
| Location | `CatLocation` | `ValLocation` (VOID): 24 bytes each, six floats for position and then orientation. Always 2400 bytes |
| String | `CatString` | `ValString` (List): a `String` (CExoString) each |

`ValNumber` has one byte for each number in the list. `ValBoolean` is the number of booleans divided by 8, rounded down, plus 1 byte. For example, 809 booleans take 102 bytes.

Quest states are not kept here; they are in the journal in `PARTYTABLE.res`. See [Script Variables](../odyssey-engine/script-variables/index.md) for the variables themselves.

## SAVEGAME.sav

The archive follows the standard [ERF layout](erf.md). Its header reads `MOD V1.0`, not `SAV V1.0`, and nothing in it is compressed.

| Resource | Type | Contents |
|----------|------|----------|
| `{module}.sav` | [ERF](erf.md) | State of one visited module, such as `END_M01AA.sav` |
| `INVENTORY.res` | [GFF](gff.md), `INV ` | Items in the party inventory |
| `REPUTE.fac` | [GFF](gff.md), `FAC ` | Factions and their standings |
| `AVAILNPC0.utc` to `AVAILNPC8.utc` | [UTC](utc.md) | Companions who have joined. Up to `AVAILNPC11.utc` in KotOR II |
| `AVAILPUP0.utc` to `AVAILPUP2.utc` | [UTC](utc.md) | Puppets. KotOR II only |
| `PC.utc` | [UTC](utc.md) | The main character, stored when the player switches to playing as a companion |

### Module Saves

Each `{module}.sav` is another `MOD V1.0` archive with three resources:

| Resource | Contents |
|----------|----------|
| `{area}.git` | [Everything placed in the area](git.md), in its current state: creatures, doors, placeables, triggers, sounds, stores and items, along with the area's local variables |
| `{area}.are` | The area's [properties](are.md), carried over from the module |
| `Module.ifo` | [Module properties](ifo.md#saved-games), game time, queued events, module local variables and the player character |

`Module.ifo` has `Mod_IsSaveGame` set to 1. The character being played, with statistics, feats and powers, is the entry in its `Mod_PlayerList`.

Walkmeshes, layouts and visibility files are not saved. The game reads them from its own files, as it does scripts and dialogues.

[`modulesave.2da`](../odyssey-engine/2da/modulesave.md) decides which modules are kept:

| Column | Effect |
|--------|--------|
| `IncludeInSave` | 0 means the module's state is never stored, so it starts afresh on each visit. A module with no row is stored |
| `SaveGroup` | Puts modules into numbered groups |
| `DeleteSaveGroupOnEnter` | Entering this module deletes the stored state of every module in that group |

### INVENTORY.res

The file has one field, `ItemList`. Credits are in `PARTYTABLE.res`, and equipped items are stored with the character wearing them.

Items are stored in full. There is no reference to the item's template, so changing a `.uti` file does not change copies already in a save.

| Field | Type | Description |
|-------|------|-------------|
| `BaseItem` | INT | Row of [`baseitems.2da`](../odyssey-engine/2da/baseitems.md) |
| `Tag` | CExoString | Item tag |
| `LocalizedName` | CExoLocString | Name |
| `Description`, `DescIdentified` | CExoLocString | Descriptions |
| `StackSize` | WORD | Number in the stack |
| `Charges`, `MaxCharges` | BYTE | Charges left and maximum |
| `Cost`, `AddCost` | DWORD | Cost in credits. The games only read `AddCost` |
| `Upgrades` | DWORD | Installed upgrades |
| `UpgradeLevel` | BYTE | KotOR II only |
| `UpgradeSlot0` to `UpgradeSlot5` | INT | KotOR II only. A slot is left out when its value is 0 |
| `ModelVariation` | BYTE | Model variation |
| `BodyVariation`, `TextureVar` | BYTE | Only for base items with model type 1 |
| `PropertiesList` | List | Item properties |
| `Identified` | BYTE | Always 1 |
| `Plot`, `Stolen`, `Dropable`, `Pickpocketable`, `NonEquippable`, `NewItem`, `DELETING` | BYTE | Flags, 0 or 1 |
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position |
| `XOrientation`, `YOrientation`, `ZOrientation` | FLOAT | Orientation |

The same item fields are used wherever a save stores an item.

### REPUTE.fac

See [FAC](fac.md) for how the games use these values.

| Field | Type | Description |
|-------|------|-------------|
| `FactionList` | List | The factions |
| `RepList` | List | Standings between factions: `FactionID1`, `FactionID2` and `FactionRep` (all DWORD). Pairs with a standing of 100 are left out |

## Saving

1. The current module is stored, unless `modulesave.2da` excludes it.
2. `PARTYTABLE.res` and `GLOBALVARS.res` are written.
3. `savenfo.res` is written.
4. The stored modules, inventory, companions and factions are packed into `SAVEGAME.sav`.

## Loading

1. `SAVEGAME.sav` is unpacked into the game's working folder, `gameinprogress`.
2. `PARTYTABLE.res` and `GLOBALVARS.res` are read.
3. The module named in `LASTMODULE` is loaded.

## Editing Saves

- Back up the whole save folder, not just `SAVEGAME.sav`.
- Credits, experience, influence and quests are in `PARTYTABLE.res`; script state is in `GLOBALVARS.res`. Neither needs the archive to be opened.
- To change the current character, edit `Mod_PlayerList` in the `Module.ifo` of the module named in `LASTMODULE`. For an autosave, edit `pifo.ifo`.
- Area changes made by a mod do not appear in modules the player has already visited, because the saved `.git` and `.are` are used instead of the module's own.
- KotOR I and KotOR II saves are not interchangeable. The file layout is the same, but the fields, companions and modules differ.
