# keymap.2da

Key mapping definitions

## Overview

The `keymap.2da` file is a 2D array (2DA) that defines key mapping definitions in KotOR. This file is essential for keyboard and control mappings.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Control Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Keyboard and control mappings |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 79
- **Columns**: 22

### KotOR II
- **Rows**: 81
- **Columns**: 23

## Data Tables

- [KotOR I Data](keymap-k1.md) - Complete keymap data for KotOR I (79 rows, 22 columns)
- [KotOR II Data](keymap-k2.md) - Complete keymap data for KotOR II (81 rows, 23 columns)

## Usage in Game

The `keymap.2da` file is used by the game engine to:

1. **Control Systems**: Keyboard and control mappings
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

The `keymap.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: keymap-k1.md, keymap-k2.md
- **Game Files**: keymap.2da in game data
- **Documentation**: This file and related 2DA documentation
