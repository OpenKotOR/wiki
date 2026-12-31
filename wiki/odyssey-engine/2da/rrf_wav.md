# rrf_wav.2da

RRF WAV definitions

## Overview

The `rrf_wav.2da` file is a 2D array (2DA) that defines rrf wav definitions in KotOR. This file is essential for wav audio resource file definitions.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Audio Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | WAV audio resource file definitions |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 19
- **Columns**: 3

### KotOR II
- **Rows**: 21
- **Columns**: 3

## Data Tables

- [KotOR I Data](rrf_wav-k1.md) - Complete rrf_wav data for KotOR I (19 rows, 3 columns)
- [KotOR II Data](rrf_wav-k2.md) - Complete rrf_wav data for KotOR II (21 rows, 3 columns)

## Usage in Game

The `rrf_wav.2da` file is used by the game engine to:

1. **Audio Systems**: WAV audio resource file definitions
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

The `rrf_wav.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: rrf_wav-k1.md, rrf_wav-k2.md
- **Game Files**: rrf_wav.2da in game data
- **Documentation**: This file and related 2DA documentation
