# weapondischarge.2da

Weapon discharge effects

## Overview

The `weapondischarge.2da` file is a 2D array (2DA) that defines weapon discharge effects in KotOR. This file is essential for visual effects for weapon discharges.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Visual effects for weapon discharges |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 64
- **Columns**: 16

### KotOR II
- **Rows**: 79
- **Columns**: 16

## Data Tables

- [KotOR I Data](weapondischarge-k1.md) - Complete weapondischarge data for KotOR I (64 rows, 16 columns)
- [KotOR II Data](weapondischarge-k2.md) - Complete weapondischarge data for KotOR II (79 rows, 16 columns)

## Usage in Game

The `weapondischarge.2da` file is used by the game engine to:

1. **Visual Systems**: Visual effects for weapon discharges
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

The `weapondischarge.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: weapondischarge-k1.md, weapondischarge-k2.md
- **Game Files**: weapondischarge.2da in game data
- **Documentation**: This file and related 2DA documentation
