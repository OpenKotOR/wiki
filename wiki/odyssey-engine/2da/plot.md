# plot.2da

Plot definitions

## Overview

The `plot.2da` file is a 2D array (2DA) that defines plot definitions in KotOR. This file is essential for main plot and story elements.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Story Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Main plot and story elements |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 75
- **Columns**: 2

### KotOR II
- **Rows**: 84
- **Columns**: 2

## Data Tables

- [KotOR I Data](plot-k1.md) - Complete plot data for KotOR I (75 rows, 2 columns)
- [KotOR II Data](plot-k2.md) - Complete plot data for KotOR II (84 rows, 2 columns)

## Usage in Game

The `plot.2da` file is used by the game engine to:

1. **Story Systems**: Main plot and story elements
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

The `plot.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: plot-k1.md, plot-k2.md
- **Game Files**: plot.2da in game data
- **Documentation**: This file and related 2DA documentation
