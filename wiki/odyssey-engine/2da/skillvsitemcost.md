# skillvsitemcost.2da

Skill vs item cost

## Overview

The `skillvsitemcost.2da` file is a 2D array (2DA) that defines skill vs item cost in KotOR. This file is essential for cost calculations for skill-based items.

## File Information

| Property | Value |
|----------|-------|
| **Category** | Economy Systems |
| **Importance** | Low |
| **File Format** | 2D Array (2DA) |
| **Usage** | Cost calculations for skill-based items |

## Game Availability

This 2DA file is available in both KotOR I and KotOR II with different data sets.

## Data Statistics

### KotOR I
- **Rows**: 50
- **Columns**: 4

### KotOR II
- **Rows**: 50
- **Columns**: 4

## Data Tables

- [KotOR I Data](skillvsitemcost-k1.md) - Complete skillvsitemcost data for KotOR I (50 rows, 4 columns)
- [KotOR II Data](skillvsitemcost-k2.md) - Complete skillvsitemcost data for KotOR II (50 rows, 4 columns)

## Usage in Game

The `skillvsitemcost.2da` file is used by the game engine to:

1. **Economy Systems**: Cost calculations for skill-based items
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

The `skillvsitemcost.2da` file integrates with:

- **Game Engine**: Core engine systems that use this data
- **Other 2DA Files**: Related 2DA files that reference this data
- **Scripts**: Game scripts that access this data
- **UI Systems**: User interface elements that display this data
- **Save System**: Save game data that references this file

## Related Files

- **Data Files**: skillvsitemcost-k1.md, skillvsitemcost-k2.md
- **Game Files**: skillvsitemcost.2da in game data
- **Documentation**: This file and related 2DA documentation
