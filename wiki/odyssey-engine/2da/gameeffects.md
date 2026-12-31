# gameeffects.2da

Game effect definitions

## Overview

The `gameeffects.2da` file is a 2D array (2DA) that defines game effect definitions in KotOR. This file is essential for core game effects and mechanics.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Gameplay Systems |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Core game effects and mechanics |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 25
- **Columns**: 34

### KotOR II
- **Rows**: 27
- **Columns**: 34

## Data Tables

- [KotOR I Data](gameeffects-k1.md) - Complete gameeffects data for KotOR I (25 rows, 34 columns)
- [KotOR II Data](gameeffects-k2.md) - Complete gameeffects data for KotOR II (27 rows, 34 columns)

## Usage in Game

The `gameeffects.2da` file is used by the game engine to:

1. **Gameplay Systems**: Core game effects and mechanics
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

The `gameeffects.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: gameeffects-k1.md, gameeffects-k2.md
- **Game Files**: gameeffects.2da in game data
- **Documentation**: This file and related 2DA documentation
