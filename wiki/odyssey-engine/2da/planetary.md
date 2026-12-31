# planetary.2da

Planetary definitions

## Overview

The `planetary.2da` file is a 2D array (2DA) that defines planetary definitions in KotOR. This file is essential for planetary environments and settings.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Environment Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Planetary environments and settings |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 17
- **Columns**: 6

### KotOR II
- **Rows**: 16
- **Columns**: 7

## Data Tables

- [KotOR I Data](planetary-k1.md) - Complete planetary data for KotOR I (17 rows, 6 columns)
- [KotOR II Data](planetary-k2.md) - Complete planetary data for KotOR II (16 rows, 7 columns)

## Usage in Game

The `planetary.2da` file is used by the game engine to:

1. **Environment Systems**: Planetary environments and settings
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

The `planetary.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: planetary-k1.md, planetary-k2.md
- **Game Files**: planetary.2da in game data
- **Documentation**: This file and related 2DA documentation
