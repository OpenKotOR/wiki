# SSF (Sound Set File) Format

The SSF (Sound Set File) format is a binary file format used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to define sound sets for characters and creatures. SSF files map specific sound types to string references that are resolved through the [TLK (Talk Table)](tlk.md) system to actual sound resource files.

## Overview

SSF files contain:
- A header with file type and version information
- An array of string references that map to sound resources
- 28 predefined sound types covering various character actions and states

SSF files work in conjunction with TLK files to provide localized sound references for different languages.

## File Structure

An SSF file consists of a header followed by an array of string references:

### Header (12 bytes)

| Offset | Size | Field Name | Description |
|--------|------|------------|-------------|
| 0x00   | 4    | fileType | File type identifier ("SSF ") |
| 0x04   | 4    | fileVersion | Version string ("V1  ") |
| 0x08   | 4    | unknown | Unknown value (always 12) |

### Sound References Array

Contains 28 string references (4 bytes each) that map to sound resources through the TLK system:

| Index | Sound Type | Description |
|-------|------------|-------------|
| 0 | BATTLE_CRY_1 | First battle cry sound |
| 1 | BATTLE_CRY_2 | Second battle cry sound |
| 2 | BATTLE_CRY_3 | Third battle cry sound |
| 3 | BATTLE_CRY_4 | Fourth battle cry sound |
| 4 | BATTLE_CRY_5 | Fifth battle cry sound |
| 5 | BATTLE_CRY_6 | Sixth battle cry sound |
| 6 | SELECT_1 | First selection sound |
| 7 | SELECT_2 | Second selection sound |
| 8 | SELECT_3 | Third selection sound |
| 9 | ATTACK_1 | First attack sound |
| 10 | ATTACK_2 | Second attack sound |
| 11 | ATTACK_3 | Third attack sound |
| 12 | PAIN_1 | First pain sound |
| 13 | PAIN_2 | Second pain sound |
| 14 | LOW_HEALTH | Low health warning sound |
| 15 | DEAD | Death sound |
| 16 | CRITICAL_HIT | Critical hit sound |
| 17 | TARGET_IMMUNE | Target immune sound |
| 18 | LAY_MINE | Mine laying sound |
| 19 | DISARM_MINE | Mine disarming sound |
| 20 | STEALTH | Stealth mode sound |
| 21 | SEARCH | Search action sound |
| 22 | UNLOCK | Unlock attempt sound |
| 23 | UNLOCK_FAIL | Unlock failure sound |
| 24 | UNLOCK_SUCCESS | Unlock success sound |
| 25 | SOLO_MODE | Solo mode sound |
| 26 | PARTY_MODE | Party mode sound |
| 27 | POISONED | Poisoned status sound |

## File Loading Process

1. **Header Parsing**: Read and validate the SSF file header
2. **Sound Count Calculation**: Calculate number of sound references: `(fileSize - 12) / 4`
3. **Reference Loading**: Load all sound references as 32-bit values
4. **TLK Resolution**: Resolve sound references through the TLK system to get actual sound resource names

## Sound Reference Resolution

Sound references are resolved through the following process:

1. **SSF Lookup**: Get the string reference index from the SSF file
2. **TLK Lookup**: Use the string reference to look up the sound resource name in the TLK file
3. **Resource Loading**: Load the actual sound file using the resolved resource name

## Usage in Game

SSF files are used to:

- **Character Sounds**: Define sound sets for player characters and NPCs
- **Creature Sounds**: Provide audio feedback for creature actions
- **Combat Audio**: Handle battle cries, attack sounds, and pain responses
- **Interface Audio**: Manage selection and mode change sounds
- **Action Audio**: Provide sounds for various character actions like unlocking, searching, etc.

## File Naming Convention

SSF files typically follow these naming patterns:
- `default.ssf` - Default sound set
- `{race}_{gender}.ssf` - Race and gender specific sound sets
- `{creature_type}.ssf` - Creature specific sound sets

## Technical Notes

- All multi-byte values are stored in little-endian format
- Sound references are 32-bit unsigned integers
- The file always contains exactly 28 sound references
- Sound references must be valid TLK string indices
- The unknown field in the header is always 12
- Sound resource names are resolved through the TLK system

## Relationship to TLK Files

SSF files depend on TLK files for sound resolution:

1. **SSF File**: Contains string reference indices
2. **TLK File**: Maps string references to actual sound resource names
3. **Sound Loading**: The game engine loads the actual sound files using the resolved names

## Usage in Modding

SSF files are essential for:
- Creating custom character sound sets
- Modifying creature audio behavior
- Adding new sound types (requires engine modifications)
- Localizing sound sets for different languages
- Debugging audio issues

## Sound Type Categories

The 28 sound types can be grouped into categories:

### Combat Sounds
- Battle cries (0-5)
- Attack sounds (9-11)
- Pain sounds (12-13)
- Critical hit (16)
- Target immune (17)

### Status Sounds
- Low health (14)
- Dead (15)
- Poisoned (27)

### Action Sounds
- Mine laying/disarming (18-19)
- Stealth (20)
- Search (21)
- Unlock attempts (22-24)

### Interface Sounds
- Selection sounds (6-8)
- Mode changes (25-26)

## File Size

SSF files are always exactly 124 bytes:
- Header: 12 bytes
- Sound references: 28 × 4 = 112 bytes
- Total: 124 bytes
