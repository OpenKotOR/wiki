# surfacemat.2da

Surface material definitions

## Overview

The `surfacemat.2da` file is a 2D array (2DA) that defines surface material definitions in KotOR. This file is essential for surface material properties and effects.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Environment Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Surface material properties and effects |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 31
- **Columns**: 7

### KotOR II
- **Rows**: 31
- **Columns**: 7

## Data Tables

- [KotOR I Data](surfacemat-k1.md) - Complete surfacemat data for KotOR I (31 rows, 7 columns)
- [KotOR II Data](surfacemat-k2.md) - Complete surfacemat data for KotOR II (31 rows, 7 columns)

## Usage in Game

The `surfacemat.2da` file is used by the game engine to:

1. **Environment Systems**: Surface material properties and effects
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

The `surfacemat.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: surfacemat-k1.md, surfacemat-k2.md
- **Game Files**: surfacemat.2da in game data
- **Documentation**: This file and related 2DA documentation
