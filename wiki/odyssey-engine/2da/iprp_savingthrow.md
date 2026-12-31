# iprp_savingthrow.2da

Game data definitions

## Overview

The `iprp_savingthrow.2da` file is a 2D array (2DA) that defines game data definitions in KotOR. This file is essential for game data and configuration.

## File Information

| Property | Value |
|----------|-------|
| **Category** | General |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Game data and configuration |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 4
- **Columns**: 2

### KotOR II
- **Rows**: 4
- **Columns**: 2

## Data Tables

- [KotOR I Data](iprp_savingthrow-k1.md) - Complete iprp_savingthrow data for KotOR I (4 rows, 2 columns)
- [KotOR II Data](iprp_savingthrow-k2.md) - Complete iprp_savingthrow data for KotOR II (4 rows, 2 columns)

## Usage in Game

The `iprp_savingthrow.2da` file is used by the game engine to:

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

The `iprp_savingthrow.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: iprp_savingthrow-k1.md, iprp_savingthrow-k2.md
- **Game Files**: iprp_savingthrow.2da in game data
- **Documentation**: This file and related 2DA documentation
