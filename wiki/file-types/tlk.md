# TLK (Talk Table)

`dialog.tlk` holds the text of *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL): dialogue, item names and descriptions, journal entries and interface text. Other files refer to a line by its position in the table, called a string reference or **StrRef**. An entry can also name a voice-over file.

`dialog.tlk` is in the game's main folder. The English version has 49,265 entries in KotOR and 136,329 in TSL. All values are little-endian.

## File Structure

### Header (20 bytes)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Char[4] | File type, `TLK ` |
| 0x04 | 4 | Char[4] | Version, `V3.0` |
| 0x08 | 4 | UInt32 | Language ID |
| 0x0C | 4 | UInt32 | Number of entries |
| 0x10 | 4 | UInt32 | Offset to the text block |

### Entries (40 bytes each)

The entries start at 0x14, right after the header. StrRef *n* is at `20 + n × 40`.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | UInt32 | Flags |
| 0x04 | 16 | Char[16] | Sound file name, padded with zeros |
| 0x14 | 4 | UInt32 | Volume variance. Always 0 in the games' files |
| 0x18 | 4 | UInt32 | Pitch variance. Always 0 in the games' files |
| 0x1C | 4 | UInt32 | Offset of the text from the start of the text block |
| 0x20 | 4 | UInt32 | Length of the text in bytes |
| 0x24 | 4 | Float32 | Sound length in seconds. Always 0 in the games' files |

A sound name that uses all 16 characters has no terminator.

### Text Block

The text of every entry, one after another. The strings are **not** null-terminated: use the offset and length.

## Flags

| Value | Meaning |
|-------|---------|
| 0x0001 | The entry has text |
| 0x0002 | The entry has a sound name |
| 0x0004 | The entry has a sound length |

Entries with text have all three flags set (value 7), even when the sound name is empty and the sound length is 0, so check the sound name itself. Unused entries have the value 0x8000 and no text. A few hundred entries in each game have the value 6: they have no text, and most of them have a sound name.

## Language Identifiers

| ID | Language |
|----|----------|
| 0 | English |
| 1 | French |
| 2 | German |
| 3 | Italian |
| 4 | Spanish |
| 5 | Polish |
| 128 | Korean |
| 129 | Chinese (Traditional) |
| 130 | Chinese (Simplified) |
| 131 | Japanese |

The English versions of both games use 0. When the ID is 5, both games switch to the Polish code page, 1250.

## Example

```python
import struct


def read_string(data, strref):
    count, text_start = struct.unpack_from("<2I", data, 12)
    if not 0 <= strref < count:
        return None
    entry = 20 + strref * 40
    sound = data[entry + 4:entry + 20].split(b"\0")[0].decode("cp1252")
    offset, length = struct.unpack_from("<2I", data, entry + 28)
    start = text_start + offset
    return data[start:start + length].decode("cp1252"), sound
```

The example uses code page 1252, which suits the English version. Other languages may need a different code page.

## How Other Files Use It

- [GFF files](gff.md) store localized text as a StrRef, with -1 meaning no reference.
- [2DA files](2da.md) store StrRefs as numbers in columns such as `name` and `description`.
- [SSF files](ssf.md) store StrRefs, and the game plays the sound named by the entry.

Text can contain tokens such as `<FullName>`, which the game replaces when it shows the line. See [Text Processing](dlg.md#text-processing).

## Modding Notes

- Add new entries at the end. Changing the position of an existing entry breaks every file that refers to it.
- The game loads one `dialog.tlk`, so two mods that each replace the file will conflict. Installers such as TSLPatcher add entries to the player's copy instead.
