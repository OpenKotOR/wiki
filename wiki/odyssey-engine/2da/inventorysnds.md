# inventorysnds.2da

Inventory sound definitions

## Overview

The `inventorysnds.2da` file is a 2D array (2DA) that defines inventory sound definitions in KotOR. This file is essential for sound effects for inventory operations.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Audio Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Sound effects for inventory operations |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 33
- **Columns**: 2

### KotOR II
- **Rows**: 33
- **Columns**: 2

## Data Tables

- [KotOR I Data](inventorysnds-k1.md) - Complete inventorysnds data for KotOR I (33 rows, 2 columns)
- [KotOR II Data](inventorysnds-k2.md) - Complete inventorysnds data for KotOR II (33 rows, 2 columns)

## Usage in Game

The `inventorysnds.2da` file is used by the game engine to:

1. **Audio Systems**: Sound effects for inventory operations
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

The `inventorysnds.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: inventorysnds-k1.md, inventorysnds-k2.md
- **Game Files**: inventorysnds.2da in game data
- **Documentation**: This file and related 2DA documentation
