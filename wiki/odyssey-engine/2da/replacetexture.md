# replacetexture.2da

Replace texture definitions

## Overview

The `replacetexture.2da` file is a 2D array (2DA) that defines replace texture definitions in KotOR. This file is essential for texture replacement configurations.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Visual Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Texture replacement configurations |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 2
- **Columns**: 1

### KotOR II
- **Rows**: 2
- **Columns**: 1

## Data Tables

- [KotOR I Data](replacetexture-k1.md) - Complete replacetexture data for KotOR I (2 rows, 1 column)
- [KotOR II Data](replacetexture-k2.md) - Complete replacetexture data for KotOR II (2 rows, 1 column)

## Usage in Game

The `replacetexture.2da` file is used by the game engine to:

1. **Visual Systems**: Texture replacement configurations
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

The `replacetexture.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: replacetexture-k1.md, replacetexture-k2.md
- **Game Files**: replacetexture.2da in game data
- **Documentation**: This file and related 2DA documentation
