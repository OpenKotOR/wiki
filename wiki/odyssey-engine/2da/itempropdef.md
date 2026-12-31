# itempropdef.2da

Item property definitions

## Overview

The `itempropdef.2da` file is a 2D array (2DA) that defines item property definitions in KotOR. This file is essential for core item property definitions.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Item Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Core item property definitions |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 60
- **Columns**: 8

### KotOR II
- **Rows**: 70
- **Columns**: 8

## Data Tables

- [KotOR I Data](itempropdef-k1.md) - Complete itempropdef data for KotOR I (60 rows, 8 columns)
- [KotOR II Data](itempropdef-k2.md) - Complete itempropdef data for KotOR II (70 rows, 8 columns)

## Usage in Game

The `itempropdef.2da` file is used by the game engine to:

1. **Item Systems**: Core item property definitions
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

The `itempropdef.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: itempropdef-k1.md, itempropdef-k2.md
- **Game Files**: itempropdef.2da in game data
- **Documentation**: This file and related 2DA documentation
