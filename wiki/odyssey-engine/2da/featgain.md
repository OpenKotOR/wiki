# featgain.2da

Feat gain progression

## Overview

The `featgain.2da` file is a 2D array (2DA) that defines feat gain progression in KotOR. This file is essential for how characters gain feats over time.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Character Progression |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | How characters gain feats over time |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 20
- **Columns**: 17

### KotOR II
- **Rows**: 50
- **Columns**: 31

## Data Tables

- [KotOR I Data](featgain-k1.md) - Complete featgain data for KotOR I (20 rows, 17 columns)
- [KotOR II Data](featgain-k2.md) - Complete featgain data for KotOR II (50 rows, 31 columns)

## Usage in Game

The `featgain.2da` file is used by the game engine to:

1. **Character Progression**: How characters gain feats over time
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

The `featgain.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: featgain-k1.md, featgain-k2.md
- **Game Files**: featgain.2da in game data
- **Documentation**: This file and related 2DA documentation
