# Resource Type Identifiers

This document contains the complete list of resource type identifiers used across various file formats in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). These identifiers are used in [KEY files](key.md), [BIF files](bif.md), [ERF files](erf.md), and other archive formats to specify the type of data contained in each resource.

## Resource Type Table

| Type ID | Extension | Description |
|---------|-----------|-------------|
| 0xFFFF | N/A | Not available/undefined |
| 0x0000 | .res | Generic resource file |
| 0x0001 | .bmp | Bitmap image |
| 0x0003 | .tga | TGA image |
| 0x0004 | .wav | Wave audio file |
| 0x0006 | .plt | Plot template |
| 0x0007 | .ini | INI configuration file |
| 0x000A | .txt | Text file |
| 0x07D6 | .mdl | [Binary model](./mdl.md) |
| 0x07D9 | .nss | Script source |
| 0x07DA | .ncs | Compiled script |
| 0x07DB | .mod | Module file |
| 0x07DC | .are | Module area |
| 0x07DD | .set | SET file |
| 0x07DE | .ifo | Module information |
| 0x07DF | .bic | Character file |
| 0x07E0 | .wok | [Walkmesh model](./wok.md) |
| 0x07E1 | .2da | [2D array](./2da.md) |
| 0x07E6 | .txi | [Texture information](./txi.md) |
| 0x07E7 | .git | Game instance template |
| 0x07E9 | .uti | [Item template](./uti.md) |
| 0x07EB | .utc | Creature template |
| 0x07ED | .dlg | [Dialogue file](./dlg.md) |
| 0x07EE | .itp | Palette template |
| 0x07F0 | .utt | Trigger template |
| 0x07F1 | .dds | DDS image |
| 0x07F3 | .uts | Sound template |
| 0x07F4 | .ltr | Letter file |
| 0x07F5 | .gff | [Generic file format](./gff.md) |
| 0x07F6 | .fac | Faction template |
| 0x07F8 | .ute | Encounter template |
| 0x07FA | .utd | Door template |
| 0x07FC | .utp | Placeable template |
| 0x07FD | .dtf | DTF file |
| 0x07FE | .gic | Game comment |
| 0x07FF | .gui | GUI file |
| 0x0803 | .utm | Merchant template |
| 0x0804 | .dwk | Door walkmesh |
| 0x0805 | .pwk | Placeable walkmesh |
| 0x0808 | .jrl | Journal |
| 0x0809 | .sav | [Save game](./sav.md) |
| 0x080A | .utw | Waypoint template |
| 0x080C | .ssf | [Sound set](./ssf.md) |
| 0x080D | .hak | Hak pack |
| 0x080E | .nwm | NWN module archive |
| 0x080F | .bik | Bink video |
| 0x0811 | .ptm | Plot manager |
| 0x0812 | .ptt | Plot wizard template |
| 0x0BB8 | .lyt | Layout |
| 0x0BB9 | .vis | Visible rooms layout |
| 0x0BBA | .rim | RIM archive |
| 0x0BBB | .pth | AI path |
| 0x0BBC | .lip | [Lip sync](./lip.md) |
| 0x0BBD | .bwm | BWM file |
| 0x0BBE | .txb | TXB file |
| 0x0BBF | .tpc | [TPC texture](./tpc.md) |
| 0x0BC0 | .mdx | [Binary model-X](./mdl.md#mdx-contents) |
| 0x0BC1 | .rsv | RSV file |
| 0x0BC2 | .sig | SIG file |
| 0x0BC3 | .xbx | XBX file |
| 0x61A6 | .mp3 | MP3 audio file |
| 0x270D | .erf | [ERF texture archive](./erf.md) |
| 0x270E | .bif | [BIF archive](./bif.md) |
| 0x270F | .key | [KEY file](./key.md) |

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
- The identifiers follow a logical grouping pattern:
  - **0x0000-0x000F**: Basic resource types (images, audio, text)
  - **0x07D0-0x081F**: Core game files (models, scripts, templates)
  - **0x0BB8-0x0BC3**: Layout and pathfinding files
  - **0x270D-0x270F**: Archive formats (ERF, BIF, KEY)
  - **0x61A6**: MP3 audio format
  - **0xFFFF**: Not available/undefined
