# visualeffects.2da

Visual effect definitions

## Overview

The `visualeffects.2da` file is a 2D array (2DA) that defines visual effect definitions in KotOR. This file is essential for core visual effects and particles.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Core visual effects and particles |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 144
- **Columns**: 29

### KotOR II
- **Rows**: 167
- **Columns**: 29

## Data Tables

- [KotOR I Data](visualeffects-k1.md) - Complete visualeffects data for KotOR I (144 rows, 29 columns)
- [KotOR II Data](visualeffects-k2.md) - Complete visualeffects data for KotOR II (167 rows, 29 columns)

## Usage in Game

The `visualeffects.2da` file is used by the game engine to:

1. **Visual Systems**: Core visual effects and particles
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

The `visualeffects.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: visualeffects-k1.md, visualeffects-k2.md
- **Game Files**: visualeffects.2da in game data
- **Documentation**: This file and related 2DA documentation
