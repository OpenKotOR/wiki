# GFF (Generic File Format)

The Generic File Format (GFF) is a binary file format developed by BioWare for storing structured game data in *Star Wars: Knights of the Old Republic* (KotOR) and other BioWare titles. GFF files serve as containers for various game resources including character templates, item definitions, dialogue trees, and other structured data.

## Overview

GFF files are organized hierarchically and provide an efficient way to store complex, structured data in a binary format. The format supports multiple data types ranging from simple integers to complex nested structures and lists, making it suitable for storing diverse game content.

## File Structure

A GFF file is organized into seven primary sections:

### 1. Header (32 bytes)
Contains metadata about the file and provides offsets to other sections.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00   | 4    | File Type (e.g., "DLG ", "UTC ", "GIT ") |
| 0x04   | 4    | Version (typically "V3.2") |
| 0x08   | 4    | Struct Array Offset |
| 0x0C   | 4    | Struct Array Count |
| 0x10   | 4    | Field Array Offset |
| 0x14   | 4    | Field Array Count |
| 0x18   | 4    | Label Array Offset |
| 0x1C   | 4    | Label Array Count |
| 0x20   | 4    | Field Data Block Offset |
| 0x24   | 4    | Field Data Block Size |
| 0x28   | 4    | Field Indices Array Offset |
| 0x2C   | 4    | Field Indices Array Count |
| 0x30   | 4    | List Indices Array Offset |
| 0x34   | 4    | List Indices Array Count |

### 2. Struct Array
Holds structures that define the hierarchical organization of data. Each structure is 12 bytes:

| Offset | Size | Description |
|--------|------|-------------|
| 0x00   | 4    | Type (0xFFFFFFFF for top-level struct) |
| 0x04   | 4    | Data or Data Offset |
| 0x08   | 4    | Field Count |

### 3. Field Array
Contains fields representing individual data elements. Each field is 12 bytes:

| Offset | Size | Description |
|--------|------|-------------|
| 0x00   | 4    | Field Type (see Field Types below) |
| 0x04   | 4    | Label Index |
| 0x08   | 4    | Data or Data Offset |

### 4. Label Array
Stores null-terminated strings used as labels for fields. Labels provide human-readable names for data fields.

### 5. Field Data Block
Houses the actual data values for fields. This section contains the raw data referenced by field entries.

### 6. Field Indices Array
Indexes fields within structures, facilitating efficient data retrieval and organization.

### 7. List Indices Array
Manages lists of structures, allowing for dynamic data organization and complex relationships.

## Field Types

GFF supports various data types:

| Type ID | Name | Description | Size |
|---------|------|-------------|------|
| 0x00    | Byte | 8-bit unsigned integer | 1 byte |
| 0x01    | Char | 8-bit signed integer | 1 byte |
| 0x02    | Word | 16-bit unsigned integer | 2 bytes |
| 0x03    | Short | 16-bit signed integer | 2 bytes |
| 0x04    | DWord | 32-bit unsigned integer | 4 bytes |
| 0x05    | Int | 32-bit signed integer | 4 bytes |
| 0x06    | DWord64 | 64-bit unsigned integer | 8 bytes |
| 0x07    | Int64 | 64-bit signed integer | 8 bytes |
| 0x08    | Float | 32-bit floating point | 4 bytes |
| 0x09    | Double | 64-bit floating point | 8 bytes |
| 0x0A    | CExoString | Null-terminated string | Variable |
| 0x0B    | ResRef | Resource reference (16 chars max) | 16 bytes |
| 0x0C    | CExoLocString | Localized string | Variable |
| 0x0D    | Void | Binary data | Variable |
| 0x0E    | Struct | Nested structure | Variable |
| 0x0F    | List | Array of structures | Variable |
| 0x10    | Orientation | 4 packed Float32 values (X, Y, Z, W) | 16 bytes |
| 0x11    | Vector | 3 packed Float32 values (X, Y, Z) | 12 bytes |

## Complex Data Types

### CExoLocString (0x0C)
A localized string that can contain multiple language variants. This type stores text that can be displayed in different languages based on the game's localization settings.

**Structure:**
- **String Count** (UInt32): Number of localized string entries
- **String Size** (UInt32): Total size of all string data
- **String Entries**: Array of localized string entries

**String Entry Structure:**
- **String ID** (UInt32): Unique identifier for the string
- **String Length** (UInt32): Length of the string in characters
- **String Data** (Variable): The actual string content

---

### Void (0x0D)
A binary data type that can store arbitrary binary information. The data is stored as-is without any specific interpretation by the GFF parser.

**Usage:**
- Custom binary data
- Compressed data blocks
- Raw file content
- Proprietary data formats

**Structure:**
- **Data Size** (UInt32): Size of the binary data
- **Data** (Variable): Raw binary data

---

### Struct (0x0E)
A nested structure that can contain other fields and structures, allowing for hierarchical data organization.

**Structure:**
- **Type** (UInt32): Structure type identifier (0xFFFFFFFF for top-level)
- **Data/Data Offset** (UInt32): Either direct data or offset to field indices
- **Field Count** (UInt32): Number of fields in this structure

**Usage:**
- Grouping related data fields
- Creating complex data hierarchies
- Organizing game object properties
- Defining custom data structures

---

### List (0x0F)
An array of structures that allows for dynamic collections of data elements.

**Structure:**
- **List Size** (UInt32): Number of structures in the list
- **Structure Indices** (Array): Array of indices pointing to structures in the Struct Array

**Usage:**
- Collections of similar objects
- Dynamic arrays of data
- Lists of inventory items
- Multiple dialogue responses
- Arrays of waypoints or triggers

---

### Orientation (0x10)
A quaternion representation of 3D orientation using four packed Float32 values.

**Structure:**
- **X** (Float32): X component of the quaternion
- **Y** (Float32): Y component of the quaternion  
- **Z** (Float32): Z component of the quaternion
- **W** (Float32): W component of the quaternion

**Usage:**
- Object rotation in 3D space
- Character facing direction
- Camera orientation
- Item placement rotation
- Animation bone rotations

**Notes:**
- Quaternions avoid gimbal lock issues common with Euler angles
- The W component represents the scalar part of the quaternion
- X, Y, Z components represent the vector part

---

### Vector (0x11)
A 3D vector using three packed Float32 values for spatial coordinates.

**Structure:**
- **X** (Float32): X coordinate
- **Y** (Float32): Y coordinate
- **Z** (Float32): Z coordinate

## Common GFF File Types in KotOR

- **DLG** - Dialogue files
- **UTC** - Creature templates
- **UTI** - Item templates
- **UTP** - Placeable templates
- **UTM** - Merchant templates
- **UTS** - Sound templates
- **UTW** - Waypoint templates
- **GIT** - Game instance templates
- **ARE** - Area files
- **IFO** - Module information files

## Usage in Modding

GFF files are essential for KotOR modding as they contain most of the game's data structures. Modders can:

- Edit character statistics and abilities
- Modify item properties and descriptions
- Create custom dialogue trees
- Adjust area properties and encounters
- Customize creature behaviors and stats

## Technical Notes

- All multi-byte values are stored in little-endian format
- String data is typically stored in the Field Data Block with offsets pointing to the actual string content
- The top-level structure (index 0) always has a Type of 0xFFFFFFFF
- Field indices and list indices use 0-based indexing
- GFF files support nested structures and complex data relationships through the struct and list field types
