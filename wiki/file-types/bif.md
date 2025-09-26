# BIF (Binary Index File) Format

The BIF (Binary Index File) format is a binary archive format used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to store game resources in a compressed and organized manner. BIF files serve as data archives that contain multiple game resources, with an index table that allows efficient access to individual resources.

## Overview

BIF files are structured binary archives that contain:
- A header with metadata about the archive
- A variable resource table that maps resource IDs to their data locations
- The actual resource data stored sequentially

BIF files work in conjunction with [KEY files](key.md) to provide the game engine with access to all game resources.

## File Structure

A BIF file consists of a header followed by a resource table and data section:

### Header (20 bytes)

| Offset | Size | Field Name | Description |
|--------|------|------------|-------------|
| 0x00   | 4    | fileType | File type identifier ("BIF ") |
| 0x04   | 4    | fileVersion | Version string ("V1  ") |
| 0x08   | 4    | variableResourceCount | Number of variable-sized resources |
| 0x0C   | 4    | fixedResourceCount | Number of fixed-sized resources |
| 0x10   | 4    | variableTableOffset | Offset to variable resource table |

### Variable Resource Table

Contains entries for each variable-sized resource in the BIF file. Each entry is 16 bytes:

| Field Name | Type | Description |
|------------|------|-------------|
| Id | UInt32 | Resource ID |
| offset | UInt32 | Offset to resource data |
| size | UInt32 | Size of resource data |
| resType | UInt32 | Resource type identifier |

### Resource Data Section

Contains the actual resource data referenced by the resource table entries.

## Resource Type Identifiers

The `resType` field uses the resource type identifiers defined in the [Resource Types](resource-types.md) documentation.

## File Loading Process

1. **Header Parsing**: Read and validate the BIF file header
2. **Resource Table Loading**: Load the variable resource table
3. **Index Building**: Create lookup tables for resource access
4. **Resource Access**: Provide methods to extract individual resources

## Resource Access

Resources are accessed through the following methods:

### By Resource ID
- `getResourceById(id: number)`: Retrieve a resource by its ID
- `getResourceBuffer(resource: IBIFResource)`: Extract resource data as a byte array

### By Resource Reference
- `getResource(resRef: string, resType: number)`: Find a resource by name and type
- `getResourceBufferByResRef(resRef: string, resType: number)`: Extract resource data by name and type

## Relationship to KEY Files

BIF files work in conjunction with [KEY files](key.md):

1. **KEY File**: Contains the master index mapping resource names to BIF files and resource IDs
2. **BIF File**: Contains the actual resource data and internal resource table
3. **Resource Resolution**: KEY file provides the BIF file reference and resource ID, BIF file provides the actual data

## Resource ID Format

Resource IDs in BIF files use a specific bit format:
- **Bits 0-19**: Resource index within the BIF file
- **Bits 20-31**: BIF file index (used by KEY files to determine which BIF file contains the resource)

The BIF index can be extracted using: `(resourceId >> 20)`

## File Naming Convention

BIF files typically follow the naming pattern:
- `data.bif` - Main game data
- `textures.bif` - Texture resources
- `sounds.bif` - Audio resources
- `music.bif` - Music resources
- `voices.bif` - Voice-over resources

## Technical Notes

- All multi-byte values are stored in little-endian format
- Resource data is stored uncompressed
- Resource IDs must be unique within the BIF file
- The variable resource table row size is fixed at 16 bytes
- Resource offsets are relative to the beginning of the file
- BIF files are loaded automatically when referenced by KEY files

## Usage in Game Initialization

BIF files are loaded during game initialization:

1. **KEY Loading**: Load `chitin.key` to get BIF file references
2. **BIF Loading**: Load all referenced BIF files into memory
3. **Resource Caching**: Initialize the global resource cache
4. **Resource Access**: Provide access to individual resources through the resource loader

## Usage in Modding

BIF files are essential for:
- Understanding the game's resource organization
- Extracting individual game resources
- Creating resource modification tools
- Analyzing game content structure
- Debugging resource loading issues

## Differences from ERF Format

While both BIF and [ERF](erf.md) files are archive formats, they differ in:

- **Indexing**: BIF uses numeric resource IDs, ERF uses string-based resource references
- **Structure**: BIF has a simpler structure with only variable resources, ERF supports both variable and fixed resources
- **Usage**: BIF files are used for core game data, ERF files are used for modules and custom content
- **Access**: BIF resources are accessed through KEY files, ERF resources are accessed directly
