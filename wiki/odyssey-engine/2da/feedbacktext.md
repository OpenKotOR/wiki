# feedbacktext.2da

Feedback text definitions

## Overview

The `feedbacktext.2da` file is a 2D array (2DA) that defines feedback text definitions in KotOR. This file is essential for user interface feedback messages.

## File Information

| Property | Value |
|----------|-------|
| **Category** | UI Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | User interface feedback messages |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 3
- **Columns**: 2

### KotOR II
- **Rows**: 3
- **Columns**: 2

## Data Tables

- [KotOR I Data](feedbacktext-k1.md) - Complete feedbacktext data for KotOR I (3 rows, 2 columns)
- [KotOR II Data](feedbacktext-k2.md) - Complete feedbacktext data for KotOR II (3 rows, 2 columns)

## Usage in Game

The `feedbacktext.2da` file is used by the game engine to:

1. **UI Systems**: User interface feedback messages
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

The `feedbacktext.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: feedbacktext-k1.md, feedbacktext-k2.md
- **Game Files**: feedbacktext.2da in game data
- **Documentation**: This file and related 2DA documentation
