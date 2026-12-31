# caarmorclass.2da

Creature armor class definitions

## Overview

The `caarmorclass.2da` file is a 2D array (2DA) that defines creature armor class definitions in KotOR. This file is essential for armor class values for different creature types.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Combat Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Armor class values for different creature types |

## Game Availability

This 2DA file is available in KotOR I only.

## Data Statistics

### KotOR I
- **Rows**: 8
- **Columns**: 2

## Data Tables

- [KotOR I Data](caarmorclass-k1.md) - Complete caarmorclass data for KotOR I (8 rows, 2 columns)

## Usage in Game

The `caarmorclass.2da` file is used by the game engine to:

1. **Combat Systems**: Armor class values for different creature types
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

The `caarmorclass.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: caarmorclass-k1.md, caarmorclass-k2.md
- **Game Files**: caarmorclass.2da in game data
- **Documentation**: This file and related 2DA documentation
