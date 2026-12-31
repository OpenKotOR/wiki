# combatanimations.2da

Combat animation definitions

## Overview

The `combatanimations.2da` file is a 2D array (2DA) that defines combat animation definitions in KotOR. This file is essential for animations used during combat.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Animations used during combat |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 58
- **Columns**: 31

### KotOR II
- **Rows**: 107
- **Columns**: 34

## Data Tables

- [KotOR I Data](combatanimations-k1.md) - Complete combatanimations data for KotOR I (58 rows, 31 columns)
- [KotOR II Data](combatanimations-k2.md) - Complete combatanimations data for KotOR II (107 rows, 34 columns)

## Usage in Game

The `combatanimations.2da` file is used by the game engine to:

1. **Visual Systems**: Animations used during combat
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

The `combatanimations.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: combatanimations-k1.md, combatanimations-k2.md
- **Game Files**: combatanimations.2da in game data
- **Documentation**: This file and related 2DA documentation
