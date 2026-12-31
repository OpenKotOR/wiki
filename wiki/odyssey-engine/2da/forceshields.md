# forceshields.2da

Force shield definitions

## Overview

The `forceshields.2da` file is a 2D array (2DA) that defines force shield definitions in KotOR. This file is essential for force-based protective abilities.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Force Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Force-based protective abilities |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 19
- **Columns**: 20

### KotOR II
- **Rows**: 21
- **Columns**: 20

## Data Tables

- [KotOR I Data](forceshields-k1.md) - Complete forceshields data for KotOR I (19 rows, 20 columns)
- [KotOR II Data](forceshields-k2.md) - Complete forceshields data for KotOR II (21 rows, 20 columns)

## Usage in Game

The `forceshields.2da` file is used by the game engine to:

1. **Force Systems**: Force-based protective abilities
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

The `forceshields.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: forceshields-k1.md, forceshields-k2.md
- **Game Files**: forceshields.2da in game data
- **Documentation**: This file and related 2DA documentation
