# ambientsound.2da

Ambient sound effects

## Overview

The `ambientsound.2da` file is a 2D array (2DA) that defines ambient sound effects in KotOR. This file is essential for environmental sound effects and atmosphere.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Audio Systems |
| **Importance** | Medium |
| **File Format** | 2D Array (2DA) |
| **Usage** | Environmental sound effects and atmosphere |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 48
- **Columns**: 10

### KotOR II
- **Rows**: 73
- **Columns**: 10

## Data Tables

- [KotOR I Data](ambientsound-k1.md) - Complete ambientsound data for KotOR I (48 rows, 10 columns)
- [KotOR II Data](ambientsound-k2.md) - Complete ambientsound data for KotOR II (73 rows, 10 columns)

## Usage in Game

The `ambientsound.2da` file is used by the game engine to:

1. **Audio Systems**: Environmental sound effects and atmosphere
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

The `ambientsound.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: ambientsound-k1.md, ambientsound-k2.md
- **Game Files**: ambientsound.2da in game data
- **Documentation**: This file and related 2DA documentation
