# lightcolor.2da

Light color definitions

## Overview

The `lightcolor.2da` file is a 2D array (2DA) that defines light color definitions in KotOR. This file is essential for lighting color configurations.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Lighting color configurations |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 32
- **Columns**: 7

### KotOR II
- **Rows**: 32
- **Columns**: 7

## Data Tables

- [KotOR I Data](lightcolor-k1.md) - Complete lightcolor data for KotOR I (32 rows, 7 columns)
- [KotOR II Data](lightcolor-k2.md) - Complete lightcolor data for KotOR II (32 rows, 7 columns)

## Usage in Game

The `lightcolor.2da` file is used by the game engine to:

1. **Visual Systems**: Lighting color configurations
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

The `lightcolor.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: lightcolor-k1.md, lightcolor-k2.md
- **Game Files**: lightcolor.2da in game data
- **Documentation**: This file and related 2DA documentation
