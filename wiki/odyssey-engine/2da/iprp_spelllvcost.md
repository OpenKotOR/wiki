# iprp_spelllvcost.2da

Game data definitions

## Overview

The `iprp_spelllvcost.2da` file is a 2D array (2DA) that defines game data definitions in KotOR. This file is essential for game data and configuration.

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
- **Rows**: 10
- **Columns**: 3

### KotOR II
- **Rows**: 10
- **Columns**: 3

## Data Tables

- [KotOR I Data](iprp_spelllvcost-k1.md) - Complete iprp_spelllvcost data for KotOR I (10 rows, 3 columns)
- [KotOR II Data](iprp_spelllvcost-k2.md) - Complete iprp_spelllvcost data for KotOR II (10 rows, 3 columns)

## Usage in Game

The `iprp_spelllvcost.2da` file is used by the game engine to:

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

The `iprp_spelllvcost.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: iprp_spelllvcost-k1.md, iprp_spelllvcost-k2.md
- **Game Files**: iprp_spelllvcost.2da in game data
- **Documentation**: This file and related 2DA documentation
