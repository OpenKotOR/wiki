# Resource Type Identifiers

This document contains the complete list of resource type identifiers used across various file formats in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). These identifiers are used in [KEY files](key.md), [BIF files](bif.md), [ERF files](erf.md), and other archive formats to specify the type of data contained in each resource.

## Resource Type Table

| Type ID | Extension | Description |
|---------|-----------|-------------|
| 0x0000 | .res | Generic resource file |
| 0x0001 | .bmp | Bitmap image |
| 0x0002 | .tga | TGA image |
| 0x0003 | .wav | Wave audio file |
| 0x0004 | .plt | Plot template |
| 0x0005 | .ini | INI configuration file |
| 0x0006 | .txt | Text file |
| 0x0007 | .mdl | Binary model |
| 0x0008 | .nss | Script source |
| 0x0009 | .ncs | Compiled script |
| 0x000A | .are | Module area |
| 0x000B | .set | SET file |
| 0x000C | .ifo | Module information |
| 0x000D | .bic | Character file |
| 0x000E | .wok | Walkmesh model |
| 0x000F | .2da | 2D array |
| 0x0010 | .txi | Texture information |
| 0x0011 | .git | Game instance template |
| 0x0012 | .uti | Item template |
| 0x0013 | .utc | Creature template |
| 0x0014 | .dlg | Dialogue file |
| 0x0015 | .itp | Palette template |
| 0x0016 | .utt | Trigger template |
| 0x0017 | .dds | DDS image |
| 0x0018 | .uts | Sound template |
| 0x0019 | .ltr | Letter file |
| 0x001A | .gff | [Generic file format](gff.md) |
| 0x001B | .fac | Faction template |
| 0x001C | .ute | Encounter template |
| 0x001D | .utd | Door template |
| 0x001E | .utp | Placeable template |
| 0x001F | .dtf | DTF file |
| 0x0020 | .gic | Game comment |
| 0x0021 | .gui | GUI file |
| 0x0022 | .utm | Merchant template |
| 0x0023 | .dwk | Door walkmesh |
| 0x0024 | .pwk | Placeable walkmesh |
| 0x0025 | .jrl | Journal |
| 0x0026 | .sav | [Save game](sav.md) |
| 0x0027 | .utw | Waypoint template |
| 0x0028 | .ssf | Sound set |
| 0x0029 | .hak | Hak pack |
| 0x002A | .nwm | NWN module archive |
| 0x002B | .bik | Bink video |
| 0x002C | .ptm | Plot manager |
| 0x002D | .ptt | Plot wizard template |
| 0x002E | .lyt | Layout |
| 0x002F | .vis | Visible rooms layout |
| 0x0030 | .rim | RIM archive |
| 0x0031 | .pth | AI path |
| 0x0032 | .lip | Lip sync |
| 0x0033 | .bwm | BWM file |
| 0x0034 | .txb | TXB file |
| 0x0035 | .tpc | TPC texture |
| 0x0036 | .mdx | Binary model-X |
| 0x0037 | .rsv | RSV file |
| 0x0038 | .sig | SIG file |
| 0x0039 | .xbx | XBX file |
| 0x003A | .erf | [ERF texture archive](erf.md) |
| 0x003B | .bif | BIF archive |

## Usage

These resource type identifiers are used in various contexts:

- **KEY Files**: The `resType` field in key entries specifies the type of resource
- **BIF Files**: The `resType` field in resource table entries identifies the resource type
- **ERF Files**: The `resType` field in key list entries indicates the resource type
- **Resource Loading**: The game engine uses these identifiers to determine how to process each resource

## Technical Notes

- All resource type identifiers are 16-bit unsigned integers
- The identifiers are consistent across all file formats
- Some resource types may not be used in all file formats
- The identifiers follow a logical grouping pattern (e.g., 0x0000-0x000F for basic types, 0x0010-0x001F for templates, etc.)
