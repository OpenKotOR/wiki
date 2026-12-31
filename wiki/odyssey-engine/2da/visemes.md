# visemes.2da

Viseme definitions

## Overview

The `visemes.2da` file is a 2D array (2DA) that defines viseme definitions in KotOR. This file is essential for facial animation visemes for lip sync.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Facial animation visemes for lip sync |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 16
- **Columns**: 3

### KotOR II
- **Rows**: 16
- **Columns**: 3

## Data Tables

- [KotOR I Data](visemes-k1.md) - Complete visemes data for KotOR I (16 rows, 3 columns)
- [KotOR II Data](visemes-k2.md) - Complete visemes data for KotOR II (16 rows, 3 columns)

## Usage in Game

The `visemes.2da` file is used by the game engine to:

1. **Visual Systems**: Facial animation visemes for lip sync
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

The `visemes.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: visemes-k1.md, visemes-k2.md
- **Game Files**: visemes.2da in game data
- **Documentation**: This file and related 2DA documentation
