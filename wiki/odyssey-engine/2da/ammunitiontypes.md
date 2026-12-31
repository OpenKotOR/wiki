# ammunitiontypes.2da

Ammunition type definitions

## Overview

The `ammunitiontypes.2da` file is a 2D array (2DA) that defines ammunition type definitions in KotOR. This file is essential for defines different types of ammunition for ranged weapons.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Combat Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Defines different types of ammunition for ranged weapons |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 6
- **Columns**: 10

### KotOR II
- **Rows**: 6
- **Columns**: 10

## Data Tables

- [KotOR I Data](ammunitiontypes-k1.md) - Complete ammunitiontypes data for KotOR I (6 rows, 10 columns)
- [KotOR II Data](ammunitiontypes-k2.md) - Complete ammunitiontypes data for KotOR II (6 rows, 10 columns)

## Usage in Game

The `ammunitiontypes.2da` file is used by the game engine to:

1. **Combat Systems**: Defines different types of ammunition for ranged weapons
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

The `ammunitiontypes.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: ammunitiontypes-k1.md, ammunitiontypes-k2.md
- **Game Files**: ammunitiontypes.2da in game data
- **Documentation**: This file and related 2DA documentation
