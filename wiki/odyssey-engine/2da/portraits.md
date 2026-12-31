# portraits.2da

Portrait definitions

## Overview

The `portraits.2da` file is a 2D array (2DA) that defines portrait definitions in KotOR. This file is essential for character portrait options.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Character Creation |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Character portrait options |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 41
- **Columns**: 14

### KotOR II
- **Rows**: 63
- **Columns**: 14

## Data Tables

- [KotOR I Data](portraits-k1.md) - Complete portraits data for KotOR I (41 rows, 14 columns)
- [KotOR II Data](portraits-k2.md) - Complete portraits data for KotOR II (63 rows, 14 columns)

## Usage in Game

The `portraits.2da` file is used by the game engine to:

1. **Character Creation**: Character portrait options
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

The `portraits.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: portraits-k1.md, portraits-k2.md
- **Game Files**: portraits.2da in game data
- **Documentation**: This file and related 2DA documentation
