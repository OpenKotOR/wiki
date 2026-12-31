# upcrystals.2da

Upgrade crystal definitions

## Overview

The `upcrystals.2da` file is a 2D array (2DA) that defines upgrade crystal definitions in KotOR. This file is essential for crystals used for item upgrades.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Item Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Crystals used for item upgrades |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 7
- **Columns**: 5

### KotOR II
- **Rows**: 14
- **Columns**: 5

## Data Tables

- [KotOR I Data](upcrystals-k1.md) - Complete upcrystals data for KotOR I (7 rows, 5 columns)
- [KotOR II Data](upcrystals-k2.md) - Complete upcrystals data for KotOR II (14 rows, 5 columns)

## Usage in Game

The `upcrystals.2da` file is used by the game engine to:

1. **Item Systems**: Crystals used for item upgrades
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

The `upcrystals.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: upcrystals-k1.md, upcrystals-k2.md
- **Game Files**: upcrystals.2da in game data
- **Documentation**: This file and related 2DA documentation
