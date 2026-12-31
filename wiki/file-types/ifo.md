# IFO

An IFO file describes a module of *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): which area it loads, where the player starts, the hours of day and night, and the module's scripts. It is a [GFF](gff.md) file with the type `IFO `.

Each module has one, always named `module.ifo`. What is in the area comes from its [ARE](are.md) and [GIT](git.md) files.

## Main Fields

| Field | Type | Description |
|-------|------|-------------|
| `Mod_Area_list` | List | The module's area. Each entry has one field, `Area_Name` (ResRef), the name of the area's files |
| `Mod_Name` | CExoLocString | Name of the module |
| `Mod_Tag` | CExoString | Tag of the module. TSL changes it to lower case |
| `Mod_IsSaveGame` | BYTE | 1 in a [saved game](#saved-games), otherwise 0 |

The games only load the first entry in `Mod_Area_list`, and all of their own modules have exactly one. The area doesn't need to have the same name as the module. In TSL, for example, `404DXN` loads the area `400dxn`.

## Entry Point

This is where the player arrives.

| Field | Type | Description |
|-------|------|-------------|
| `Mod_Entry_Area` | ResRef | Area to start in. Always the same as `Area_Name` in the games' files |
| `Mod_Entry_X`, `Mod_Entry_Y`, `Mod_Entry_Z` | FLOAT | Position, in meters |
| `Mod_Entry_Dir_X`, `Mod_Entry_Dir_Y` | FLOAT | Direction the player faces. 0, 1 is along the Y axis and 1, 0 is along the X axis |

A [waypoint](utw.md) replaces the position and direction when the player arrives through a door or trigger that names one, or through a script that passes one to `StartNewModule`. If the module has no waypoint with that tag, the player arrives at the entry point.

If something is in the way, the games look for a free spot up to 20 meters away. If they don't find one, the player arrives at the exact position anyway.

## Time of Day

| Field | Type | Description |
|-------|------|-------------|
| `Mod_DawnHour` | BYTE | Hour of dawn. 6 in nearly all of the games' files |
| `Mod_DuskHour` | BYTE | Hour of dusk. 18 in nearly all of the games' files |
| `Mod_MinPerHour` | BYTE | Real minutes that an hour of game time lasts. 2 in nearly all of the games' files. 0 counts as 5 |
| `Mod_StartYear`, `Mod_StartMonth`, `Mod_StartDay`, `Mod_StartHour` | DWORD, BYTE, BYTE, BYTE | Date and time. Only read from [saved games](#saved-games) |

It is dawn for the whole of the dawn hour and dusk for the whole of the dusk hour. The hours between them are day, and the rest are night. If both fields have the same value, it is always day.

The time carries on from one module to the next, so the start fields in a module's own file do nothing.

The time of day decides which of the area's [music and background sounds](git.md#music-and-background-sound) play. Scripts can check it with `GetIsDay`, `GetIsNight`, `GetIsDawn` and `GetIsDusk`, and change the time with `SetTime`.

## Scripts

Each field is a ResRef that holds the name of a script. Leave it empty for no script.

| Field | When it runs |
|-------|--------------|
| `Mod_OnModLoad` | The module has loaded. This includes loading a saved game |
| `Mod_OnClientEntr` | The player's character has loaded into the module |
| `Mod_OnHeartbeat` | Every 6 seconds, while the module is running |
| `Mod_OnAcquirItem` | A creature gets an item |
| `Mod_OnUnAqreItem` | A creature loses an item |
| `Mod_OnActvtItem` | A script calls `EventActivateItem` and sends the event to the module. Using an item doesn't run it |
| `Mod_OnEquipItem` | A creature equips an item. None of the games' files have this field |
| `Mod_OnPlrDying` | A player character is dying |
| `Mod_OnPlrDeath` | A player character dies |
| `Mod_OnPlrLvlUp` | A player character gains a level |
| `Mod_OnPlrRest` | A player character rests |
| `Mod_OnSpawnBtnDn` | The player asks to respawn after dying |
| `Mod_OnUsrDefined` | A script sends the module a user-defined event |
| `Mod_OnClientLeav` | Meant for when the player leaves the module. Nothing was found that runs it |
| `Mod_OnModStart` | Meant for when the module starts. Nothing was found that runs it |

The games themselves mostly use `Mod_OnModLoad`, `Mod_OnClientEntr` and `Mod_OnAcquirItem`. They never use `Mod_OnModStart`, `Mod_OnPlrLvlUp` or `Mod_OnPlrRest`.

Many of KotOR's files, and a few of TSL's, name `nw_o0_death`, `nw_o0_dying` and `nw_o0_respawn`. Neither game includes these scripts, so the fields do nothing.

In an item script, `GetModuleItemAcquired` or `GetModuleItemLost` returns the item. `GetEnteringObject` returns the player's character in `Mod_OnClientEntr`.

## Other Fields

These are in the games' files but don't need to be changed:

| Field | Type | Description |
|-------|------|-------------|
| `Mod_ID` | VOID | Identifier made when the module was created |
| `Mod_Creator_ID` | INT | Always 2 |
| `Mod_Version` | DWORD | Always 3 |
| `Mod_Description` | CExoLocString | Description of the module |
| `Mod_StartMovie` | ResRef | Movie name. Always empty. It isn't one of the movies that the games play before a module loads. Use `StartNewModule` in a script for those |
| `Mod_XPScale` | BYTE | Always 10. Has no effect on experience |
| `Mod_VO_ID` | CExoString | Short code for the module, such as `m45aa`. Not read |
| `Mod_Hak` | CExoString | Always empty. Not read |
| `Expansion_Pack` | WORD | Always 0. Not read |
| `Mod_GVar_List` | List | Always empty. Not read |
| `Mod_Expan_List`, `Mod_CutSceneList` | List | Always empty |

## Saved Games

A [saved game](sav.md#module-saves) has its own `Module.ifo` for each module it keeps. It has most of the fields above, with `Mod_IsSaveGame` set to 1 and the current date and time in the start fields. It adds these:

| Field | Type | Description |
|-------|------|-------------|
| `Mod_StartMinute`, `Mod_StartSecond`, `Mod_StartMiliSec` | WORD | The rest of the current time |
| `Mod_PlayerList` | List | The character being played, as a full creature |
| `Mod_Tokens` | List | Custom tokens set by scripts, numbered 10 and up. Each entry has `Mod_TokensNumber` (DWORD) and `Mod_TokensValue` (CExoString) |
| `SWVarTable`, `VarTable` | Struct, List | The module's local variables |
| `Mod_NextObjId0`, `Mod_NextObjId1` | DWORD | Next number to give to a new object |

It also holds events that are waiting to run. The scripts are saved too, so changing them in a module's own IFO file has no effect on a module that is already saved.
