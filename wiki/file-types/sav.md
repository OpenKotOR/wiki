# SAV (Save Game) ERF File Format

The SAV (Save Game) file format is a specialized ERF (Encapsulated Resource File) archive used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to store complete save game states. SAV files contain all the necessary data to restore a game session, including player character data, world state, inventory, quest progress, and module-specific information.

## Overview

SAV files are ERF archives that package together multiple game resource files into a single save game archive. They serve as containers for all the data needed to restore a game session exactly as it was when saved, including:

- Player character data and statistics
- Party member information
- Inventory and equipment
- Quest progress and journal entries
- Global variables and game state
- Module-specific area data
- World state and object positions
- Script states and variables

## File Structure

SAV files follow the standard [ERF format](erf.md) structure with specific content for save game data. The ERF format is detailed in the [ERF documentation](erf.md).

## Core Save Game Files

### Essential Files

| File Name | Type | Description |
|-----------|------|-------------|
| `savenfo` | [GFF](gff.md) | Save game metadata and preview information |
| `pifo` | [GFF](gff.md) | Party information and member data |
| `pc` | [GFF](gff.md) | Player character data and statistics |
| `globalVars` | [GFF](gff.md) | Global variables and game state |
| `inventory` | [GFF](gff.md) | Player inventory and equipment |

### Module-Specific Files

| File Name | Type | Description |
|-----------|------|-------------|
| `{modulename}.sav` | [ERF](erf.md) | Module-specific save data (e.g., `end_m01aa.sav`) |
| `{modulename}.ifo` | [GFF](gff.md) | Module information and state |
| `{modulename}.are` | [GFF](gff.md) | Area data and object states |
| `{modulename}.git` | [GFF](gff.md) | Game instance template data |

## File Descriptions

### savenfo.res (Save Game Info)

Contains metadata displayed in the save/load menu (stored as [GFF](gff.md) format):

| Field Name | Type | Description |
|------------|------|-------------|
| `AREANAME` | CExoString | Current area name |
| `LASTMODULE` | CExoString | Last module name |
| `SAVEGAMENAME` | CExoString | Save game name |
| `TIMEPLAYED` | DWord | Total time played (milliseconds) |
| `GAMEPLAYHINT` | DWord | Gameplay hint level |
| `STORYHINT` | DWord | Story hint level |
| `CHEATUSED` | DWord | Whether cheats were used (0/1) |
| `LIVE1` | CExoString | Live content 1 |
| `LIVE2` | CExoString | Live content 2 |
| `LIVE3` | CExoString | Live content 3 |
| `LIVE4` | CExoString | Live content 4 |
| `LIVE5` | CExoString | Live content 5 |
| `LIVE6` | CExoString | Live content 6 |
| `LIVECONTENT` | DWord | Live content flag |
| `PORTRAIT0` | CExoString | Primary portrait |
| `PORTRAIT1` | CExoString | Secondary portrait |
| `PORTRAIT2` | CExoString | Tertiary portrait |

### pifo (Party Information)

Contains party member data and relationships (stored as [GFF](gff.md) format):

| Field Name | Type | Description |
|------------|------|-------------|
| `PartyList` | List | Array of party member structures |
| `PartySize` | DWord | Number of party members |
| `CurrentLeader` | DWord | Current party leader index |

**Party Member Structure:**
| Field Name | Type | Description |
|------------|------|-------------|
| `FirstName` | CExoString | Character first name |
| `LastName` | CExoString | Character last name |
| `Tag` | CExoString | Character tag |
| `TemplateResRef` | ResRef | Character template reference |
| `IsPC` | DWord | Whether this is the player character (0/1) |
| `IsLeader` | DWord | Whether this is the party leader (0/1) |

### pc (Player Character)

Contains the main player character data (stored as [GFF](gff.md) format):

| Field Name | Type | Description |
|------------|------|-------------|
| `FirstName` | CExoString | Character first name |
| `LastName` | CExoString | Character last name |
| `Tag` | CExoString | Character tag |
| `TemplateResRef` | ResRef | Character template reference |
| `Class` | DWord | Character class |
| `Race` | DWord | Character race |
| `Gender` | DWord | Character gender |
| `Level` | DWord | Character level |
| `Experience` | DWord | Experience points |
| `HitPoints` | DWord | Current hit points |
| `MaxHitPoints` | DWord | Maximum hit points |
| `ForcePoints` | DWord | Current force points |
| `MaxForcePoints` | DWord | Maximum force points |
| `Attributes` | Struct | Character attributes (STR, DEX, CON, INT, WIS, CHA) |
| `Skills` | Struct | Character skills |
| `Feats` | List | Character feats |
| `ForcePowers` | List | Force powers known |
| `Equipment` | Struct | Equipped items |
| `Inventory` | List | Inventory items |

### globalVars (Global Variables)

Contains all global variables and game state (stored as [GFF](gff.md) format):

| Field Name | Type | Description |
|------------|------|-------------|
| `VarTable` | List | Array of global variables |
| `PlotFlags` | List | Array of plot flags |
| `JournalEntries` | List | Array of journal entries |
| `QuestStates` | List | Array of quest states |

**Global Variable Structure:**
| Field Name | Type | Description |
|------------|------|-------------|
| `Name` | CExoString | Variable name |
| `Type` | DWord | Variable type |
| `Value` | Variant | Variable value |

### inventory (Player Inventory)

Contains player inventory and equipment data (stored as [GFF](gff.md) format):

| Field Name | Type | Description |
|------------|------|-------------|
| `ItemList` | List | Array of inventory items |
| `EquippedItems` | Struct | Currently equipped items |
| `Credits` | DWord | Credit amount |

**Inventory Item Structure:**
| Field Name | Type | Description |
|------------|------|-------------|
| `TemplateResRef` | ResRef | Item template reference |
| `Tag` | CExoString | Item tag |
| `StackSize` | DWord | Stack size |
| `Charges` | DWord | Number of charges |
| `Position` | Vector | Item position |
| `Properties` | List | Item properties |

## Module-Specific Save Data

Each module has its own save file containing area-specific data:

### Module Save File Structure

| File Type | Description |
|-----------|-------------|
| `{module}.sav` | [ERF](erf.md) archive containing module-specific data |
| `{module}.ifo` | [GFF](gff.md) module information and state |
| `{module}.are` | [GFF](gff.md) area data and object states |
| `{module}.git` | [GFF](gff.md) game instance template data |

### Module Save Contents

| File Name | Type | Description |
|-----------|------|-------------|
| `{area}.are` | [GFF](gff.md) | Area data and object states |
| `{area}.git` | [GFF](gff.md) | Game instance template data |
| `{area}.ifo` | [GFF](gff.md) | Area information |
| `{area}.wok` | Binary | Walkmesh data |
| `{area}.lyt` | Binary | Layout data |
| `{area}.vis` | Binary | Visibility data |

## Save Game Loading Process

1. **[ERF](erf.md) Parsing**: Load the SAV file as an [ERF](erf.md) archive
2. **Metadata Loading**: Extract and parse `savenfo.res` ([GFF](gff.md)) for preview data
3. **Core Data Loading**: Load `pifo`, `pc`, `globalVars`, and `inventory` ([GFF](gff.md) files)
4. **Module Loading**: Load module-specific save data
5. **State Restoration**: Restore game state from loaded data
6. **Object Initialization**: Initialize all game objects from save data

## Save Game Creation Process

1. **Data Collection**: Gather all current game state data
2. **File Generation**: Create [GFF](gff.md) files for each data category
3. **[ERF](erf.md) Packaging**: Package all files into an [ERF](erf.md) archive
4. **Metadata Creation**: Generate `savenfo.res` ([GFF](gff.md)) with preview data
5. **Archive Writing**: Write the complete SAV file to disk

## File Naming Conventions

### Save Game Folders

- **Quick Save**: `000000 - QUICKSAVE`
- **Auto Save**: `000001 - AUTOSAVE`
- **Manual Save**: `{ID} - Game{ID}` (e.g., `000002 - Game2`)

### File Extensions

| Extension | Description |
|-----------|-------------|
| `.sav` | Save game [ERF](erf.md) archive |
| `.res` | Resource file (usually [GFF](gff.md)) |
| `.ifo` | Module information file ([GFF](gff.md)) |
| `.are` | Area file ([GFF](gff.md)) |
| `.git` | Game instance template ([GFF](gff.md)) |
| `.wok` | Walkmesh file |
| `.lyt` | Layout file |
| `.vis` | Visibility file |

## Technical Notes

- All multi-byte values are stored in little-endian format
- String data uses the [GFF](gff.md) localization system
- Save files are compressed using the [ERF](erf.md) compression system
- Module save files are nested [ERF](erf.md) archives within the main SAV file
- Save game data is version-specific and not compatible between K1 and K2

## Usage in Modding

SAV files are essential for:
- Creating custom save games
- Modifying existing save states
- Testing mod content with specific game states
- Creating save game editors
- Implementing save game conversion tools

## Security Considerations

- Save files contain sensitive game state data
- Modifying save files can cause game instability
- Always backup original save files before modification
- Validate save file integrity before loading
- Some save file modifications may be detected as cheating

## Differences Between K1 and K2

- **K2** includes additional fields for new game mechanics
- **K2** has enhanced party management features
- **K2** includes additional quest and journal systems
- **K2** supports more complex inventory management
- **K2** has improved global variable handling
