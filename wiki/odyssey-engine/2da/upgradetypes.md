# upgradetypes.2da

Upgrade type definitions

## Overview

The `upgradetypes.2da` file is a 2D array (2DA) that defines upgrade type definitions in KotOR. This file is essential for types of item upgrades available.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Item Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Types of item upgrades available |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 10
- **Columns**: 1

### KotOR II
- **Rows**: 12
- **Columns**: 1

## Data Tables

- [KotOR I Data](upgradetypes-k1.md) - Complete upgradetypes data for KotOR I (10 rows, 1 column)
- [KotOR II Data](upgradetypes-k2.md) - Complete upgradetypes data for KotOR II (12 rows, 1 column)

## Usage in Game

The `upgradetypes.2da` file is used by the game engine to:

1. **Item Systems**: Types of item upgrades available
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

The `upgradetypes.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: upgradetypes-k1.md, upgradetypes-k2.md
- **Game Files**: upgradetypes.2da in game data
- **Documentation**: This file and related 2DA documentation
