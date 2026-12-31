# vfx_persistent.2da

Persistent visual effects

## Overview

The `vfx_persistent.2da` file is a 2D array (2DA) that defines persistent visual effects in KotOR. This file is essential for long-lasting visual effects.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Long-lasting visual effects |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 3
- **Columns**: 30

### KotOR II
- **Rows**: 3
- **Columns**: 30

## Data Tables

- [KotOR I Data](vfx_persistent-k1.md) - Complete vfx_persistent data for KotOR I (3 rows, 30 columns)
- [KotOR II Data](vfx_persistent-k2.md) - Complete vfx_persistent data for KotOR II (3 rows, 30 columns)

## Usage in Game

The `vfx_persistent.2da` file is used by the game engine to:

1. **Visual Systems**: Long-lasting visual effects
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

The `vfx_persistent.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: vfx_persistent-k1.md, vfx_persistent-k2.md
- **Game Files**: vfx_persistent.2da in game data
- **Documentation**: This file and related 2DA documentation
