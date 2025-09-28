# loadscreenhints.2da

Loading screen hints

## Overview

The `loadscreenhints.2da` file is a 2D array (2DA) that defines loading screen hints in KotOR. This file is essential for hints displayed on loading screens.

## File Information

| Property | Value |
|----------|-------|
| **Category** | UI Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Hints displayed on loading screens |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 91
- **Columns**: 3

### KotOR II
- **Rows**: 70
- **Columns**: 3

## Data Tables

- [KotOR I Data](loadscreenhints-k1.md) - Complete loadscreenhints data for KotOR I (91 rows, 3 columns)
- [KotOR II Data](loadscreenhints-k2.md) - Complete loadscreenhints data for KotOR II (70 rows, 3 columns)

## Usage in Game

The `loadscreenhints.2da` file is used by the game engine to:

1. **UI Systems**: Hints displayed on loading screens
2. **Data Lookup**: Provides structured data for game systems
3. **Configuration**: Defines game behavior and mechanics
4. **Integration**: Works with other game systems and files

## Technical Notes

- **File Format**: 2D Array (2DA) format used by BioWare's Aurora Engine
- **Encoding**: Text-based format with tab-separated values
- **Location**: Stored in the game's data files
- **Loading**: Loaded by the game engine during initialization
- **Modification**: Can be modified to change game behavior

## Integration with Other Systems

The `loadscreenhints.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: loadscreenhints-k1.md, loadscreenhints-k2.md
- **Game Files**: loadscreenhints.2da in game data
- **Documentation**: This file and related 2DA documentation

