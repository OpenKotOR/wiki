# forceadjust.2da

Force adjustment settings

## Overview

The `forceadjust.2da` file is a 2D array (2DA) that defines force adjustment settings in KotOR. This file is essential for force power adjustments and modifications.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Force Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Force power adjustments and modifications |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 11
- **Columns**: 2

### KotOR II
- **Rows**: 11
- **Columns**: 2

## Data Tables

- [KotOR I Data](forceadjust-k1.md) - Complete forceadjust data for KotOR I (11 rows, 2 columns)
- [KotOR II Data](forceadjust-k2.md) - Complete forceadjust data for KotOR II (11 rows, 2 columns)

## Usage in Game

The `forceadjust.2da` file is used by the game engine to:

1. **Force Systems**: Force power adjustments and modifications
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

The `forceadjust.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: forceadjust-k1.md, forceadjust-k2.md
- **Game Files**: forceadjust.2da in game data
- **Documentation**: This file and related 2DA documentation
