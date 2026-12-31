# creaturespeed.2da

Creature speed definitions

## Overview

The `creaturespeed.2da` file is a 2D array (2DA) that defines creature speed definitions in KotOR. This file is essential for movement speed for different creature types.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Combat Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Movement speed for different creature types |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 12
- **Columns**: 5

### KotOR II
- **Rows**: 12
- **Columns**: 5

## Data Tables

- [KotOR I Data](creaturespeed-k1.md) - Complete creaturespeed data for KotOR I (12 rows, 5 columns)
- [KotOR II Data](creaturespeed-k2.md) - Complete creaturespeed data for KotOR II (12 rows, 5 columns)

## Usage in Game

The `creaturespeed.2da` file is used by the game engine to:

1. **Combat Systems**: Movement speed for different creature types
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

The `creaturespeed.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: creaturespeed-k1.md, creaturespeed-k2.md
- **Game Files**: creaturespeed.2da in game data
- **Documentation**: This file and related 2DA documentation
