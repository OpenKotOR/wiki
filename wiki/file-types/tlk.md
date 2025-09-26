# TLK (Talk Table) Format

The TLK (Talk Table) format is a binary file format used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to store localized text strings and their associated sound resources. TLK files serve as the primary localization system, mapping string references to actual text content and sound files for different languages.

## Overview

TLK files contain:
- A header with file metadata and string count information
- An array of string entries with text content and sound references
- Support for multiple languages through different TLK files
- Integration with [SSF files](ssf.md) for sound set resolution

The primary TLK file used by KotOR is `dialog.tlk`, which contains all dialogue and text strings for the game.

## File Structure

A TLK file consists of a header followed by string entries and string data:

### Header (20 bytes)

| Offset | Size | Field Name | Description |
|--------|------|------------|-------------|
| 0x00   | 4    | fileType | File type identifier ("TLK ") |
| 0x04   | 4    | fileVersion | Version string ("V3.0") |
| 0x08   | 4    | languageID | Language identifier |
| 0x0C   | 4    | stringCount | Number of string entries |
| 0x10   | 4    | stringEntriesOffset | Offset to string entries table |

### String Entry Structure (40 bytes each)

Each string entry contains metadata about a text string:

| Offset | Size | Field Name | Description |
|--------|------|------------|-------------|
| 0x00   | 4    | flags | String flags (text/sound properties) |
| 0x04   | 16   | soundResRef | Sound resource reference (null-terminated) |
| 0x14   | 4    | volumeVariance | Volume variance for sound |
| 0x18   | 4    | pitchVariance | Pitch variance for sound |
| 0x1C   | 4    | stringOffset | Offset to string data (relative to stringEntriesOffset) |
| 0x20   | 4    | stringLength | Length of string data |
| 0x24   | 4    | soundLength | Length of sound data |

### String Data Section

Contains the actual text strings referenced by the string entries. Strings are stored as null-terminated character arrays.

## String Flags

The `flags` field contains bit flags that define string properties:

| Bit | Flag | Description |
|-----|------|-------------|
| 0 | TextPresent | String contains text content |
| 1 | SoundPresent | String has associated sound |
| 2 | SoundLengthPresent | String has sound length data |

## Language Identifiers

The `languageID` field identifies the language of the TLK file:

| ID | Language |
|----|----------|
| 0 | English |
| 1 | French |
| 2 | German |
| 3 | Italian |
| 4 | Spanish |
| 5 | Polish |
| 6 | Korean |
| 7 | Chinese (Traditional) |
| 8 | Chinese (Simplified) |
| 9 | Japanese |

## File Loading Process

1. **Header Parsing**: Read and validate the TLK file header
2. **String Entry Loading**: Load all string entries from the string entries table
3. **String Data Loading**: Read actual text content for each string entry
4. **Sound Resolution**: Resolve sound references for strings with associated audio

## Sound Integration

TLK files integrate with the sound system:

- **Sound References**: String entries can reference sound files through `soundResRef`
- **Audio Properties**: Volume and pitch variance control sound playback
- **SSF Integration**: Sound references are resolved through [SSF files](ssf.md)
- **Localization**: Different TLK files provide sound references for different languages

## String Access Methods

Strings are accessed through the following methods:

### By Index
- `GetStringById(index: number)`: Retrieve a string by its index
- Direct array access: `TLKStrings[index]`

### By Search
- `Search(query: string)`: Find strings containing specific text
- Returns array of matching strings with their indices

## File Naming Convention

TLK files typically follow these naming patterns:
- `dialog.tlk` - Main dialogue file (English)
- `dialog_fr.tlk` - French dialogue file
- `dialog_de.tlk` - German dialogue file
- `dialog_es.tlk` - Spanish dialogue file

## Technical Notes

- All multi-byte values are stored in little-endian format
- String data is stored as null-terminated character arrays
- Sound resource references are limited to 16 characters
- String offsets are relative to the `stringEntriesOffset`
- Empty strings have zero length but still occupy an entry
- String entries are always 40 bytes each

## Usage in Game

TLK files are used for:

- **Dialogue Text**: All character conversations and dialogue
- **Interface Text**: Menu items, button labels, and UI text
- **Item Descriptions**: Tooltips and item information
- **Quest Text**: Journal entries and quest descriptions
- **Sound References**: Audio file references for voice-over
- **Localization**: Multi-language support for different regions

## Relationship to Other Formats

TLK files work with several other file formats:

### SSF Files
- TLK provides sound resource references
- SSF files map sound types to TLK string indices
- Sound resolution: SSF → TLK → Actual sound file

### DLG Files
- Dialogue files reference TLK strings by index
- String references in DLG nodes point to TLK entries
- Text display: DLG → TLK → Display text

### GFF Files
- Many GFF files contain string references
- String references point to TLK entries
- Localized content: GFF → TLK → Localized text

## Usage in Modding

TLK files are essential for:

- **Text Modifications**: Changing dialogue and interface text
- **Localization**: Creating translations for different languages
- **Sound Modifications**: Updating sound references
- **Content Creation**: Adding new text content to the game
- **Debugging**: Understanding string references in other files

## String Entry Properties

Each string entry contains:

- **Text Content**: The actual localized text string
- **Sound Reference**: Associated sound file name
- **Audio Properties**: Volume and pitch variance for sound playback
- **Flags**: Properties indicating text/sound presence
- **Metadata**: Length information for text and sound data

## File Size Calculation

TLK file size can be calculated as:
- Header: 20 bytes
- String entries: `stringCount × 40` bytes
- String data: Sum of all `stringLength` values
- Total: `20 + (stringCount × 40) + totalStringDataLength`

## Common String References

Some common string reference ranges in KotOR:
- **0-999**: System messages and interface text
- **1000-1999**: Character dialogue
- **2000-2999**: Item descriptions
- **3000-3999**: Quest text and journal entries
- **4000+**: Module-specific content
