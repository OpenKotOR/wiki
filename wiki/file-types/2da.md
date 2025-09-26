# 2DA (2D Array) Format

The 2DA (2D Array) format is a binary file format used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to store tabular data in a structured format. 2DA files serve as data tables containing game information such as item properties, creature statistics, spell effects, and other structured data that can be organized in rows and columns.

## Overview

2DA files contain:
- A header with file type and version information
- Column headers defining the data structure
- Row data with string values organized in a grid format
- Support for empty cells and null values

2DA files are used extensively throughout KotOR for storing game data that needs to be easily accessible and modifiable.

## File Structure

A 2DA file consists of several sections:

### Header (8 bytes)

| Offset | Size | Field Name | Description |
|--------|------|------------|-------------|
| 0x00   | 4    | fileType | File type identifier ("2DA ") |
| 0x04   | 4    | fileVersion | Version string ("V2.0") |

### Column Headers Section

Contains the column names separated by tab characters and terminated by a null character:

- **Format**: `column1\tcolumn2\tcolumn3\0`
- **Separator**: Tab character (0x09)
- **Terminator**: Null character (0x00)

### Row Count (4 bytes)

| Offset | Size | Field Name | Description |
|--------|------|------------|-------------|
| 0x00   | 4    | rowCount | Number of data rows |

### Row Index Section

Contains row labels separated by tab characters:

- **Format**: `row1\trow2\trow3\0`
- **Separator**: Tab character (0x09)
- **Terminator**: Null character (0x00)

### Data Offset Table

Contains 16-bit offsets for each cell's data:

| Field Name | Type | Description |
|------------|------|-------------|
| offsets | UInt16[] | Array of offsets to cell data (rowCount × columnCount entries) |

### Data Size (2 bytes)

| Field Name | Type | Description |
|------------|------|-------------|
| dataSize | UInt16 | Total size of string data section |

### String Data Section

Contains the actual cell values as null-terminated strings:

- **Format**: `value1\0value2\0value3\0`
- **Terminator**: Null character (0x00) for each value
- **Empty Cells**: Represented as "****" when cell is empty

## File Loading Process

1. **Header Parsing**: Read and validate the 2DA file header
2. **Column Loading**: Parse column headers separated by tabs
3. **Row Count Reading**: Read the number of data rows
4. **Row Index Loading**: Parse row labels separated by tabs
5. **Offset Table Loading**: Read data offsets for each cell
6. **Data Size Reading**: Read the total size of string data
7. **Cell Data Loading**: Read actual cell values using offsets

## Data Access

2DA data is accessed through the following structure:

### Row Object Structure
```typescript
{
  __index: number,        // Row index
  __rowlabel: string,     // Row label
  column1: string,        // First column value
  column2: string,        // Second column value
  // ... additional columns
}
```

### Access Methods
- **By Row Index**: `rows[rowIndex]`
- **By Row Label**: Search through rows for matching label
- **By Column**: Access specific column values across all rows

## Common 2DA Files

Some commonly used 2DA files in KotOR:

### Item Data
- `baseitems.2da` - Base item properties
- `itempropdef.2da` - Item property definitions
- `itemprops.2da` - Item property data

### Creature Data
- `appearance.2da` - Creature appearance data
- `creatures.2da` - Creature statistics
- `classes.2da` - Character class data

### Spell Data
- `spells.2da` - Spell definitions
- `spellcosts.2da` - Spell cost data
- `spellicons.2da` - Spell icon references

### Game Systems
- `feats.2da` - Feat definitions
- `skills.2da` - Skill data
- `factions.2da` - Faction information

## Technical Notes

- All multi-byte values are stored in little-endian format
- String data is stored as null-terminated character arrays
- Empty cells are represented as "****" in the data
- Row and column counts are calculated during parsing
- Data offsets are relative to the start of the string data section
- Tab characters (0x09) are used as separators
- Null characters (0x00) are used as terminators

## Usage in Game

2DA files are used for:

- **Item Properties**: Defining weapon damage, armor values, and item effects
- **Character Data**: Storing class abilities, skill bonuses, and progression
- **Creature Statistics**: Defining NPC stats, abilities, and behavior
- **Spell Systems**: Storing spell effects, costs, and requirements
- **Game Balance**: Configuring damage values, experience rewards, and difficulty
- **UI Data**: Providing information for tooltips and interface displays

## Relationship to Other Formats

2DA files work with several other file formats:

### GFF Files
- Many GFF files reference 2DA data for properties
- 2DA provides lookup tables for GFF field values
- Data integration: GFF → 2DA → Display values

### TLK Files
- 2DA files can contain string references
- String references point to TLK entries for localization
- Localized content: 2DA → TLK → Localized text

### Resource System
- 2DA files are loaded through the [KEY](key.md) and [BIF](bif.md) system
- Resource type: 0x000F (.2da)
- Access: ResourceLoader → 2DA Object

## Usage in Modding

2DA files are essential for:

- **Game Balance**: Modifying damage values, costs, and statistics
- **Content Creation**: Adding new items, spells, and creatures
- **Data Analysis**: Understanding game mechanics and values
- **Localization**: Updating text references and descriptions
- **Debugging**: Investigating game behavior and values

## File Naming Convention

2DA files typically follow these naming patterns:
- `{system}.2da` - System-specific data (e.g., `spells.2da`)
- `{type}def.2da` - Definition files (e.g., `itempropdef.2da`)
- `{type}s.2da` - Plural data files (e.g., `feats.2da`)

## Data Types

2DA files store various types of data:

### Numeric Values
- Integers for statistics and counts
- Floating-point numbers for percentages and rates
- Boolean values (0/1) for flags and toggles

### String References
- Resource references to other game files
- TLK string references for localized text
- File paths and resource names

### Enumerated Values
- Predefined constants and options
- Status flags and state indicators
- Category classifications

## Export Formats

2DA files can be exported to:

### CSV Format
- Comma-separated values for spreadsheet editing
- Preserves row and column structure
- Easy to edit in external tools

### Binary Format
- Native 2DA format for game use
- Optimized for loading and parsing
- Maintains exact data structure

## File Size Calculation

2DA file size can be calculated as:
- Header: 8 bytes
- Column headers: Variable length
- Row count: 4 bytes
- Row indexes: Variable length
- Data offsets: `rowCount × columnCount × 2` bytes
- Data size: 2 bytes
- String data: Sum of all string lengths + null terminators
- Total: Sum of all sections
