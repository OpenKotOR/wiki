# tutorial.2da

Tutorial definitions

## Overview

The `tutorial.2da` file is a 2D array (2DA) that defines tutorial definitions in KotOR. This file is essential for tutorial system configurations.

## File Information

| Property | Value |
|----------|-------|
| **Category** | UI Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Tutorial system configurations |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 43
- **Columns**: 5

### KotOR II
- **Rows**: 74
- **Columns**: 8

## Data Tables

- [KotOR I Data](tutorial-k1.md) - Complete tutorial data for KotOR I (43 rows, 5 columns)
- [KotOR II Data](tutorial-k2.md) - Complete tutorial data for KotOR II (74 rows, 8 columns)

## Usage in Game

The `tutorial.2da` file is used by the game engine to:

1. **UI Systems**: Tutorial system configurations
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

The `tutorial.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: tutorial-k1.md, tutorial-k2.md
- **Game Files**: tutorial.2da in game data
- **Documentation**: This file and related 2DA documentation
