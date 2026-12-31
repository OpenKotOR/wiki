# racialtypes.2da

Racial type definitions

## Overview

The `racialtypes.2da` file is a 2D array (2DA) that defines racial type definitions in KotOR. This file is essential for character races and their properties.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Character Creation |
| **Importance** | High |
| **File Format** | 2D Array (2DA) |
| **Usage** | Character races and their properties |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 7
- **Columns**: 22

### KotOR II
- **Rows**: 7
- **Columns**: 22

## Data Tables

- [KotOR I Data](racialtypes-k1.md) - Complete racialtypes data for KotOR I (7 rows, 22 columns)
- [KotOR II Data](racialtypes-k2.md) - Complete racialtypes data for KotOR II (7 rows, 22 columns)

## Usage in Game

The `racialtypes.2da` file is used by the game engine to:

1. **Character Creation**: Character races and their properties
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

The `racialtypes.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: racialtypes-k1.md, racialtypes-k2.md
- **Game Files**: racialtypes.2da in game data
- **Documentation**: This file and related 2DA documentation
