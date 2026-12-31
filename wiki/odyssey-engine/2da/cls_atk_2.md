# cls_atk_2.2da

Attack bonus table 2

## Overview

The `cls_atk_2.2da` file is a 2D array (2DA) that defines attack bonus table 2 in KotOR. This file is essential for secondary attack bonus progression for skill classes.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Combat Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Secondary attack bonus progression for skill classes |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 20
- **Columns**: 1

### KotOR II
- **Rows**: 50
- **Columns**: 1

## Data Tables

- [KotOR I Data](cls_atk_2-k1.md) - Complete cls_atk_2 data for KotOR I (20 rows, 1 column)
- [KotOR II Data](cls_atk_2-k2.md) - Complete cls_atk_2 data for KotOR II (50 rows, 1 column)

## Usage in Game

The `cls_atk_2.2da` file is used by the game engine to:

1. **Combat Systems**: Secondary attack bonus progression for skill classes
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

The `cls_atk_2.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: cls_atk_2-k1.md, cls_atk_2-k2.md
- **Game Files**: cls_atk_2.2da in game data
- **Documentation**: This file and related 2DA documentation
