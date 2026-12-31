# combatmodes.2da

Combat mode definitions

## Overview

The `combatmodes.2da` file is a 2D array (2DA) that defines combat mode definitions in KotOR. This file is essential for different combat stances and modes.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Combat Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Different combat stances and modes |

## Game Availability

This 2DA file is available in KotOR I only.

## Data Statistics

### KotOR I
- **Rows**: 4
- **Columns**: 1

## Data Tables

- [KotOR I Data](combatmodes-k1.md) - Complete combatmodes data for KotOR I (4 rows, 1 column)

## Usage in Game

The `combatmodes.2da` file is used by the game engine to:

1. **Combat Systems**: Different combat stances and modes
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

The `combatmodes.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: combatmodes-k1.md, combatmodes-k2.md
- **Game Files**: combatmodes.2da in game data
- **Documentation**: This file and related 2DA documentation
