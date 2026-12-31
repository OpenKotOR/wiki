# cls_st_techspec.2da

Game data definitions

## Overview

The `cls_st_techspec.2da` file is a 2D array (2DA) that defines game data definitions in KotOR. This file is essential for game data and configuration.

## File Information

| Property | Value |
|----------|-------|
| **Category** | General |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Game data and configuration |

## Game Availability

This 2DA file is available in KotOR II only.

## Data Statistics

### KotOR II
- **Rows**: 50
- **Columns**: 4

## Data Tables

- [KotOR II Data](cls_st_techspec-k2.md) - Complete cls_st_techspec data for KotOR II (50 rows, 4 columns)

## Usage in Game

The `cls_st_techspec.2da` file is used by the game engine to:

1. **General**: Game data and configuration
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

The `cls_st_techspec.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: cls_st_techspec-k1.md, cls_st_techspec-k2.md
- **Game Files**: cls_st_techspec.2da in game data
- **Documentation**: This file and related 2DA documentation
