# aiscripts.2da

AI script definitions

## Overview

The `aiscripts.2da` file is a 2D array (2DA) that defines ai script definitions in KotOR. This file is essential for controls ai behavior and decision making.

## File Information

| Property | Value |
|----------|-------|
| **Category** | AI Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Controls AI behavior and decision making |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 3
- **Columns**: 4

### KotOR II
- **Rows**: 5
- **Columns**: 3

## Data Tables

- [KotOR I Data](aiscripts-k1.md) - Complete aiscripts data for KotOR I (3 rows, 4 columns)
- [KotOR II Data](aiscripts-k2.md) - Complete aiscripts data for KotOR II (5 rows, 3 columns)

## Usage in Game

The `aiscripts.2da` file is used by the game engine to:

1. **AI Systems**: Controls AI behavior and decision making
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

The `aiscripts.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: aiscripts-k1.md, aiscripts-k2.md
- **Game Files**: aiscripts.2da in game data
- **Documentation**: This file and related 2DA documentation
