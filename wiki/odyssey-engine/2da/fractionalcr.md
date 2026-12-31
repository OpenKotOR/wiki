# fractionalcr.2da

Fractional challenge rating

## Overview

The `fractionalcr.2da` file is a 2D array (2DA) that defines fractional challenge rating in KotOR. This file is essential for precise challenge rating calculations.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Combat Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Precise challenge rating calculations |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 5
- **Columns**: 4

### KotOR II
- **Rows**: 5
- **Columns**: 4

## Data Tables

- [KotOR I Data](fractionalcr-k1.md) - Complete fractionalcr data for KotOR I (5 rows, 4 columns)
- [KotOR II Data](fractionalcr-k2.md) - Complete fractionalcr data for KotOR II (5 rows, 4 columns)

## Usage in Game

The `fractionalcr.2da` file is used by the game engine to:

1. **Combat Systems**: Precise challenge rating calculations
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

The `fractionalcr.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: fractionalcr-k1.md, fractionalcr-k2.md
- **Game Files**: fractionalcr.2da in game data
- **Documentation**: This file and related 2DA documentation
