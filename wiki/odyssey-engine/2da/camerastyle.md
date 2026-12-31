# camerastyle.2da

Camera style definitions

## Overview

The `camerastyle.2da` file is a 2D array (2DA) that defines camera style definitions in KotOR. This file is essential for camera behavior and positioning.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Camera behavior and positioning |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 9
- **Columns**: 16

### KotOR II
- **Rows**: 9
- **Columns**: 18

## Data Tables

- [KotOR I Data](camerastyle-k1.md) - Complete camerastyle data for KotOR I (9 rows, 16 columns)
- [KotOR II Data](camerastyle-k2.md) - Complete camerastyle data for KotOR II (9 rows, 18 columns)

## Usage in Game

The `camerastyle.2da` file is used by the game engine to:

1. **Visual Systems**: Camera behavior and positioning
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

The `camerastyle.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: camerastyle-k1.md, camerastyle-k2.md
- **Game Files**: camerastyle.2da in game data
- **Documentation**: This file and related 2DA documentation
