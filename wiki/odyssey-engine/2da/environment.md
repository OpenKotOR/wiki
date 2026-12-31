# environment.2da

Environment definitions

## Overview

The `environment.2da` file is a 2D array (2DA) that defines environment definitions in KotOR. This file is essential for environmental conditions and effects.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Environment Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Environmental conditions and effects |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 24
- **Columns**: 42

### KotOR II
- **Rows**: 24
- **Columns**: 42

## Data Tables

- [KotOR I Data](environment-k1.md) - Complete environment data for KotOR I (24 rows, 42 columns)
- [KotOR II Data](environment-k2.md) - Complete environment data for KotOR II (24 rows, 42 columns)

## Usage in Game

The `environment.2da` file is used by the game engine to:

1. **Environment Systems**: Environmental conditions and effects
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

The `environment.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: environment-k1.md, environment-k2.md
- **Game Files**: environment.2da in game data
- **Documentation**: This file and related 2DA documentation
