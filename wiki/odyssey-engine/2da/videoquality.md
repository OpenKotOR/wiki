# videoquality.2da

Video quality settings

## Overview

The `videoquality.2da` file is a 2D array (2DA) that defines video quality settings in KotOR. This file is essential for video quality configurations.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Video quality configurations |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 9
- **Columns**: 5

### KotOR II
- **Rows**: 9
- **Columns**: 5

## Data Tables

- [KotOR I Data](videoquality-k1.md) - Complete videoquality data for KotOR I (9 rows, 5 columns)
- [KotOR II Data](videoquality-k2.md) - Complete videoquality data for KotOR II (9 rows, 5 columns)

## Usage in Game

The `videoquality.2da` file is used by the game engine to:

1. **Visual Systems**: Video quality configurations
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

The `videoquality.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: videoquality-k1.md, videoquality-k2.md
- **Game Files**: videoquality.2da in game data
- **Documentation**: This file and related 2DA documentation
