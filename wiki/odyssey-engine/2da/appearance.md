# appearance.2da

Character appearance options

## Overview

The `appearance.2da` file is a 2D array (2DA) that defines character appearance options in KotOR. This file is essential for defines available character appearances and customization options.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Character Creation |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Defines available character appearances and customization options |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 509
- **Columns**: 80

### KotOR II
- **Rows**: 671
- **Columns**: 94

## Data Tables

- [KotOR I Data](appearance-k1.md) - Complete appearance data for KotOR I (509 rows, 80 columns)
- [KotOR II Data](appearance-k2.md) - Complete appearance data for KotOR II (671 rows, 94 columns)

## Usage in Game

The `appearance.2da` file is used by the game engine to:

1. **Character Creation**: Defines available character appearances and customization options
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

The `appearance.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: appearance-k1.md, appearance-k2.md
- **Game Files**: appearance.2da in game data
- **Documentation**: This file and related 2DA documentation
