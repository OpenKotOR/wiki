# ERF (Encapsulated Resource File) Format

The ERF (Encapsulated Resource File) format is a binary archive format developed by BioWare for storing multiple game resources in a single file. ERF files serve as containers for various game assets including models, textures, sounds, scripts, and other game data. This format is used extensively in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) for organizing and packaging game content.

## Overview

ERF files are structured binary archives that provide an efficient way to store and access multiple game resources. They support localization, compression, and organized resource management, making them ideal for packaging game content into manageable archives.

## File Structure

An ERF file consists of several distinct sections:

### 1. Header (160 bytes)

The ERF header contains metadata about the archive and provides offsets to other sections.

| Offset | Size | Field Name | Description |
|--------|------|------------|-------------|
| 0x00   | 4    | fileType | File type identifier (e.g., "ERF ", "MOD ", "SAV ") |
| 0x04   | 4    | fileVersion | Version string (typically "V1.0") |
| 0x08   | 4    | languageCount | Number of localized strings |
| 0x0C   | 4    | localizedStringSize | Total size of localized string data |
| 0x10   | 4    | entryCount | Number of resources in the archive |
| 0x14   | 4    | offsetToLocalizedString | Offset to localized string section |
| 0x18   | 4    | offsetToKeyList | Offset to key list section |
| 0x1C   | 4    | offsetToResourceList | Offset to resource list section |
| 0x20   | 4    | buildYear | Build year |
| 0x24   | 4    | buildDay | Build day of year |
| 0x28   | 4    | DescriptionStrRef | Description string reference |
| 0x2C   | 116  | reserved | Reserved space (must be zero) |

### 2. Localized String Section

Contains localized strings for different languages.

| Field Name | Type | Description |
|------------|------|-------------|
| languageId | UInt32 | Language identifier |
| stringSize | UInt32 | Size of the string in bytes |
| value | String | The localized string content |

### 3. Key List Section

Contains resource keys that map resource names to their data.

| Field Name | Type | Description |
|------------|------|-------------|
| resRef | String (16) | Resource reference (name) |
| resId | UInt32 | Resource ID |
| resType | UInt32 | Resource type identifier |
| unused | UInt32 | Unused field (must be zero) |

### 4. Resource List Section

Contains resource data offsets and sizes.

| Field Name | Type | Description |
|------------|------|-------------|
| offset | UInt32 | Offset to resource data |
| size | UInt32 | Size of resource data |

### 5. Resource Data Section

Contains the actual resource data referenced by the resource list.

## Resource Types

ERF files can contain various types of game resources as defined in the [Resource Types](resource-types.md) documentation.

## Common ERF File Types

### Module Files (.mod)
- Contain module-specific content
- Include area files, scripts, and resources
- Used for game modules and expansions

### Save Game Files (.sav)
- Contain complete save game states
- Include player data, world state, and module data
- Used for game save/load functionality

### Texture Archives (.erf)
- Contain texture and image resources
- Used for organizing graphical assets
- Support multiple texture formats

### Hak Packs (.hak)
- Contain additional game content
- Used for mods and custom content
- Can override or extend base game files

## File Loading Process

1. **Header Parsing**: Read and validate the ERF header
2. **String Loading**: Load localized strings if present
3. **Key Processing**: Parse resource keys and build lookup table
4. **Resource Indexing**: Create resource index from key and resource lists
5. **Data Access**: Provide access to individual resources by name or ID

## File Creation Process

1. **Resource Collection**: Gather all resources to be included
2. **Key Generation**: Create resource keys for each file
3. **Offset Calculation**: Calculate data offsets for each resource
4. **Header Creation**: Generate ERF header with metadata
5. **Data Writing**: Write header, keys, and resource data to file

## Technical Notes

- All multi-byte values are stored in little-endian format
- Resource names are limited to 16 characters
- Resource data is stored uncompressed
- String data is null-terminated
- Resource IDs must be unique within the archive
- File size is limited by 32-bit offsets (4GB maximum)

## Usage in Modding

ERF files are essential for:
- Creating custom modules and content
- Packaging mod resources
- Organizing game assets
- Creating texture archives
- Building custom save games
