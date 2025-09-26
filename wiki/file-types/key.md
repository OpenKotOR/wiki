# KEY (Key File) Format

The KEY (Key File) format is a binary index file used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to map resource names to their locations in BIF (Binary Index File) archives. KEY files serve as the master index that allows the game engine to locate and load resources from the game's data archives.

## Overview

KEY files contain two main data structures:
- A list of BIF file entries that reference the game's data archives
- A list of key entries that map resource names to their locations within those BIF files

The primary KEY file used by KotOR is `chitin.key`, which serves as the master index for all game resources.

## File Structure

A KEY file consists of a header followed by two data tables:

### Header (32 bytes)

| Offset | Size | Field Name | Description |
|--------|------|------------|-------------|
| 0x00   | 4    | fileType | File type identifier ("KEY ") |
| 0x04   | 4    | fileVersion | Version string ("V1  ") |
| 0x08   | 4    | bifCount | Number of BIF file entries |
| 0x0C   | 4    | keyCount | Number of key entries |
| 0x10   | 4    | offsetToFileTable | Offset to BIF file table |
| 0x14   | 4    | offsetToKeyTable | Offset to key table |
| 0x18   | 4    | buildYear | Build year |
| 0x1C   | 4    | buildDay | Build day of year |
| 0x20   | 32   | reserved | Reserved space (must be zero) |

### BIF File Table

Contains entries for each BIF file referenced by the KEY file.

| Field Name | Type | Description |
|------------|------|-------------|
| fileSize | UInt32 | Size of the BIF file in bytes |
| filenameOffset | UInt32 | Offset to filename string |
| filenameSize | UInt16 | Size of filename string |
| drives | UInt16 | Drive information |
| filename | String | BIF filename (read from offset) |

### Key Table

Contains entries that map resource names to their locations in BIF files.

| Field Name | Type | Description |
|------------|------|-------------|
| resRef | String (16) | Resource reference (name) |
| resType | UInt16 | Resource type identifier |
| resId | UInt32 | Resource ID (index into BIF file) |

## Resource Type Identifiers

The `resType` field uses the resource type identifiers defined in the [Resource Types](resource-types.md) documentation.

## File Loading Process

1. **Header Parsing**: Read and validate the KEY file header
2. **BIF Table Loading**: Load BIF file entries and resolve filenames
3. **Key Table Loading**: Load key entries that map resources to BIF files
4. **BIF Loading**: Load the referenced BIF files into memory
5. **Index Building**: Create lookup tables for resource access

## Usage in Game Initialization

The KEY file is loaded during game initialization as the first step:

1. **KEY Loading**: Load `chitin.key` to get the master resource index
2. **BIF Loading**: Load all referenced BIF files
3. **Resource Caching**: Initialize the global resource cache
4. **Game Resources**: Load additional game-specific resources

## Technical Notes

- All multi-byte values are stored in little-endian format
- Resource names are limited to 16 characters
- Filenames are null-terminated strings
- Resource IDs are indices into the corresponding BIF file
- The KEY file must be loaded before any resources can be accessed
- BIF files are loaded automatically when the KEY file is processed

## Relationship to BIF Files

KEY files work in conjunction with BIF files:
- KEY files provide the index and mapping
- BIF files contain the actual resource data
- Each key entry points to a specific resource within a BIF file
- The `resId` field in key entries corresponds to the resource index in the BIF file

## Usage in Modding

KEY files are essential for:
- Understanding the game's resource organization
- Locating specific resources within BIF archives
- Creating resource extraction tools
- Modifying the game's resource loading system
- Debugging resource loading issues

## File Naming

The primary KEY file is typically named `chitin.key` and is located in the game's root directory. This file serves as the master index for all game resources.
