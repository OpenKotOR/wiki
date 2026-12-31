# globalcat.2da

Global variable declarations

## Overview

The `globalcat.2da` file is a 2D array (2DA) that declares the global variables scripts can use in KotOR. Each row gives a variable's `name` and `type` (`Boolean`, `Number`, `Location` or `String`). For limits, rules and what each variable does, see [Script Variables](../script-variables/index.md).

## File Information

| Property | Value |
|----------|-------|
| **Category** | Scripting |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Declares global script variables |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 1185
- **Columns**: 2

### KotOR II
- **Rows**: 999
- **Columns**: 2

## Data Tables

- [KotOR I Data](globalcat-k1.md) - Complete globalcat data for KotOR I (1185 rows, 2 columns)
- [KotOR II Data](globalcat-k2.md) - Complete globalcat data for KotOR II (999 rows, 2 columns)

## Usage in Game

The `globalcat.2da` file is used by the game engine to:

1. **Scripting**: Declares the global variables scripts can read and set
2. **Data Lookup**: Provides structured data for game systems
3. **Configuration**: Defines game behavior and mechanics
4. **Integration**: Works with other game systems and files

## Technical Notes

- **File Format**: 2D Array (2DA) format used by BioWare's Aurora Engine
- **Encoding**: [Binary 2DA](../../file-types/2da.md) (`2DA V2.b`)
- **Location**: Stored in the game's data files
- **Loading**: Loaded by the game engine during initialization
- **Modification**: Can be modified to change game behavior

## Integration with Other Systems

The `globalcat.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: globalcat-k1.md, globalcat-k2.md
- **Game Files**: globalcat.2da in game data
- **Documentation**: This file and related 2DA documentation
