# xpbaseconst.2da

XP base constant

## Overview

The `xpbaseconst.2da` file is a 2D array (2DA) that defines xp base constant in KotOR. This file is essential for base experience point constants.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Character Progression |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Base experience point constants |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 17
- **Columns**: 3

### KotOR II
- **Rows**: 17
- **Columns**: 3

## Data Tables

- [KotOR I Data](xpbaseconst-k1.md) - Complete xpbaseconst data for KotOR I (17 rows, 3 columns)
- [KotOR II Data](xpbaseconst-k2.md) - Complete xpbaseconst data for KotOR II (17 rows, 3 columns)

## Usage in Game

The `xpbaseconst.2da` file is used by the game engine to:

1. **Character Progression**: Base experience point constants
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

The `xpbaseconst.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: xpbaseconst-k1.md, xpbaseconst-k2.md
- **Game Files**: xpbaseconst.2da in game data
- **Documentation**: This file and related 2DA documentation
