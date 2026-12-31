# stringtokens.2da

String token definitions

## Overview

The `stringtokens.2da` file is a 2D array (2DA) that defines string token definitions in KotOR. This file is essential for string localization tokens.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Localization Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | String localization tokens |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 127
- **Columns**: 8

### KotOR II
- **Rows**: 128
- **Columns**: 8

## Data Tables

- [KotOR I Data](stringtokens-k1.md) - Complete stringtokens data for KotOR I (127 rows, 8 columns)
- [KotOR II Data](stringtokens-k2.md) - Complete stringtokens data for KotOR II (128 rows, 8 columns)

## Usage in Game

The `stringtokens.2da` file is used by the game engine to:

1. **Localization Systems**: String localization tokens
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

The `stringtokens.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: stringtokens-k1.md, stringtokens-k2.md
- **Game Files**: stringtokens.2da in game data
- **Documentation**: This file and related 2DA documentation
