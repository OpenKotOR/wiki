# nwconfig2.2da

NWN configuration 2

## Overview

The `nwconfig2.2da` file is a 2D array (2DA) that defines nwn configuration 2 in KotOR. This file is essential for additional neverwinter nights engine configuration.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Engine Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Additional Neverwinter Nights engine configuration |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 7
- **Columns**: 4

### KotOR II
- **Rows**: 7
- **Columns**: 4

## Data Tables

- [KotOR I Data](nwconfig2-k1.md) - Complete nwconfig2 data for KotOR I (7 rows, 4 columns)
- [KotOR II Data](nwconfig2-k2.md) - Complete nwconfig2 data for KotOR II (7 rows, 4 columns)

## Usage in Game

The `nwconfig2.2da` file is used by the game engine to:

1. **Engine Systems**: Additional Neverwinter Nights engine configuration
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

The `nwconfig2.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: nwconfig2-k1.md, nwconfig2-k2.md
- **Game Files**: nwconfig2.2da in game data
- **Documentation**: This file and related 2DA documentation
