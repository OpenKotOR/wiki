# hen_companion.2da

Companion definitions

## Overview

The `hen_companion.2da` file is a 2D array (2DA) that defines companion definitions in KotOR. This file is essential for player companion characters.

## File Information

| Property | Value |
|----------|-------|
| **Category** | NPC Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Player companion characters |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 8
- **Columns**: 4

### KotOR II
- **Rows**: 8
- **Columns**: 4

## Data Tables

- [KotOR I Data](hen_companion-k1.md) - Complete hen_companion data for KotOR I (8 rows, 4 columns)
- [KotOR II Data](hen_companion-k2.md) - Complete hen_companion data for KotOR II (8 rows, 4 columns)

## Usage in Game

The `hen_companion.2da` file is used by the game engine to:

1. **NPC Systems**: Player companion characters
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

The `hen_companion.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: hen_companion-k1.md, hen_companion-k2.md
- **Game Files**: hen_companion.2da in game data
- **Documentation**: This file and related 2DA documentation
