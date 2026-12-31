# upgrade.2da

Upgrade definitions

## Overview

The `upgrade.2da` file is a 2D array (2DA) that defines upgrade definitions in KotOR. This file is essential for item upgrade system and mechanics.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Item Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Item upgrade system and mechanics |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 25
- **Columns**: 3

### KotOR II
- **Rows**: 369
- **Columns**: 3

## Data Tables

- [KotOR I Data](upgrade-k1.md) - Complete upgrade data for KotOR I (25 rows, 3 columns)
- [KotOR II Data](upgrade-k2.md) - Complete upgrade data for KotOR II (369 rows, 3 columns)

## Usage in Game

The `upgrade.2da` file is used by the game engine to:

1. **Item Systems**: Item upgrade system and mechanics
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

The `upgrade.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: upgrade-k1.md, upgrade-k2.md
- **Game Files**: upgrade.2da in game data
- **Documentation**: This file and related 2DA documentation
