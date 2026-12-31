# animations.2da

Animation definitions

## Overview

The `animations.2da` file is a 2D array (2DA) that defines animation definitions in KotOR. This file is essential for character and object animations.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Character and object animations |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 394
- **Columns**: 15

### KotOR II
- **Rows**: 571
- **Columns**: 16

## Data Tables

- [KotOR I Data](animations-k1.md) - Complete animations data for KotOR I (394 rows, 15 columns)
- [KotOR II Data](animations-k2.md) - Complete animations data for KotOR II (571 rows, 16 columns)

## Usage in Game

The `animations.2da` file is used by the game engine to:

1. **Visual Systems**: Character and object animations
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

The `animations.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: animations-k1.md, animations-k2.md
- **Game Files**: animations.2da in game data
- **Documentation**: This file and related 2DA documentation
