# namefilter.2da

Name filter definitions

## Overview

The `namefilter.2da` file is a 2D array (2DA) that defines name filter definitions in KotOR. This file is essential for character name filtering and validation.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Character Creation |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Character name filtering and validation |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 3
- **Columns**: 1

### KotOR II
- **Rows**: 44
- **Columns**: 1

## Data Tables

- [KotOR I Data](namefilter-k1.md) - Complete namefilter data for KotOR I (3 rows, 1 column)
- [KotOR II Data](namefilter-k2.md) - Complete namefilter data for KotOR II (44 rows, 1 column)

## Usage in Game

The `namefilter.2da` file is used by the game engine to:

1. **Character Creation**: Character name filtering and validation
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

The `namefilter.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: namefilter-k1.md, namefilter-k2.md
- **Game Files**: namefilter.2da in game data
- **Documentation**: This file and related 2DA documentation
