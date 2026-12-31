# poison.2da

Poison definitions

## Overview

The `poison.2da` file is a 2D array (2DA) that defines poison definitions in KotOR. This file is essential for poison effects and mechanics.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Status Effects |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Poison effects and mechanics |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 6
- **Columns**: 14

### KotOR II
- **Rows**: 13
- **Columns**: 14

## Data Tables

- [KotOR I Data](poison-k1.md) - Complete poison data for KotOR I (6 rows, 14 columns)
- [KotOR II Data](poison-k2.md) - Complete poison data for KotOR II (13 rows, 14 columns)

## Usage in Game

The `poison.2da` file is used by the game engine to:

1. **Status Effects**: Poison effects and mechanics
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

The `poison.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: poison-k1.md, poison-k2.md
- **Game Files**: poison.2da in game data
- **Documentation**: This file and related 2DA documentation
