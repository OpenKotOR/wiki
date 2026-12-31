# placeables.2da

Placeable object definitions

## Overview

The `placeables.2da` file is a 2D array (2DA) that defines placeable object definitions in KotOR. This file is essential for objects that can be placed in the world.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Environment Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Objects that can be placed in the world |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 232
- **Columns**: 17

### KotOR II
- **Rows**: 361
- **Columns**: 18

## Data Tables

- [KotOR I Data](placeables-k1.md) - Complete placeables data for KotOR I (232 rows, 17 columns)
- [KotOR II Data](placeables-k2.md) - Complete placeables data for KotOR II (361 rows, 18 columns)

## Usage in Game

The `placeables.2da` file is used by the game engine to:

1. **Environment Systems**: Objects that can be placed in the world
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

The `placeables.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: placeables-k1.md, placeables-k2.md
- **Game Files**: placeables.2da in game data
- **Documentation**: This file and related 2DA documentation
