# GFF (Generic File Format)

GFF is the binary container that *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) use for structured data: templates, dialogue, areas, interface layouts and save data. A GFF file is a tree of structs. Each struct has labelled fields, and a field can hold a value, another struct or a list of structs.

All values are little-endian.

## File Structure

A GFF file has a header followed by six blocks. The games' own files store the blocks in the order below with no gaps, but a reader should use the offsets in the header.

### Header (56 bytes)

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | File type, such as `DLG `, `UTC ` or `GIT ` (padded with a space) |
| 0x04 | 4 | Version, `V3.2` |
| 0x08 | 4 | Struct array offset |
| 0x0C | 4 | Struct count |
| 0x10 | 4 | Field array offset |
| 0x14 | 4 | Field count |
| 0x18 | 4 | Label array offset |
| 0x1C | 4 | Label count |
| 0x20 | 4 | Field data offset |
| 0x24 | 4 | Field data size in bytes |
| 0x28 | 4 | Field indices offset |
| 0x2C | 4 | Field indices size in bytes |
| 0x30 | 4 | List indices offset |
| 0x34 | 4 | List indices size in bytes |

The last three sizes are in bytes, not entries.

### Struct Array

Each struct is 12 bytes. Struct 0 is the root of the tree.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | Struct type. The root is always 0xFFFFFFFF; other values depend on the file type |
| 0x04 | 4 | Where to find the struct's fields (see below) |
| 0x08 | 4 | Field count |

The value at 0x04 depends on the field count:

- **One field**: the index of that field in the field array.
- **More than one field**: a byte offset into the field indices block, where one 32-bit field index is stored for each field.
- **No fields**: not used.

### Field Array

Each field is 12 bytes.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | Field type (see [Field Types](#field-types)) |
| 0x04 | 4 | Label index |
| 0x08 | 4 | The value itself, or where to find it |

### Label Array

Each label is 16 bytes, padded with zeros. A label that uses all 16 characters has no terminator.

### Field Data

Holds the values that don't fit in the 4 bytes of a field entry.

### Field Indices

Lists of 32-bit field indexes for the structs that have more than one field.

### List Indices

Each list is a 32-bit count followed by that many 32-bit struct indexes.

## Field Types

The **Stored in** column shows what the last 4 bytes of the field entry mean.

| ID | Name | Description | Stored in |
|----|------|-------------|-----------|
| 0 | BYTE | 8-bit unsigned integer | Field entry |
| 1 | CHAR | 8-bit signed integer | Field entry |
| 2 | WORD | 16-bit unsigned integer | Field entry |
| 3 | SHORT | 16-bit signed integer | Field entry |
| 4 | DWORD | 32-bit unsigned integer | Field entry |
| 5 | INT | 32-bit signed integer | Field entry |
| 6 | DWORD64 | 64-bit unsigned integer | Byte offset into field data |
| 7 | INT64 | 64-bit signed integer | Byte offset into field data |
| 8 | FLOAT | 32-bit float | Field entry |
| 9 | DOUBLE | 64-bit float | Byte offset into field data |
| 10 | CExoString | Text | Byte offset into field data |
| 11 | ResRef | Resource name, up to 16 characters | Byte offset into field data |
| 12 | CExoLocString | Localized text | Byte offset into field data |
| 13 | VOID | Raw bytes | Byte offset into field data |
| 14 | Struct | Nested struct | Index into the struct array |
| 15 | List | List of structs | Byte offset into list indices |
| 16 | Orientation | Quaternion, four floats | Byte offset into field data |
| 17 | Vector | Three floats | Byte offset into field data |

## Complex Types

### CExoString

| Size | Description |
|------|-------------|
| 4 | Length in bytes |
| Length | The text, with no terminator |

### ResRef

| Size | Description |
|------|-------------|
| 1 | Length, up to 16 |
| Length | The name, with no terminator or padding |

### CExoLocString

| Size | Description |
|------|-------------|
| 4 | Total size in bytes, not counting this value |
| 4 | String reference into [`dialog.tlk`](tlk.md), or -1 (0xFFFFFFFF) for none |
| 4 | Number of embedded strings |
| Varies | Embedded strings |

Each embedded string is a 4-byte ID, a 4-byte length and the text. The ID is `language × 2 + gender`, where gender is 0 for male or neutral text and 1 for female. The language numbers are the same as in a [TLK file](tlk.md#language-identifiers).

The games' own creature and item templates use only the string reference and have no embedded strings.

### VOID

A 4-byte size followed by that many bytes.

### Orientation

Four floats in the order **W, X, Y, Z**. A rotation around the vertical axis only has values in the first and last float. The games use this type for the cameras in an area's `CameraList`.

### Vector

Three floats: X, Y, Z.

## File Types That Use GFF

| Type | Contents |
|------|----------|
| [ARE](are.md) | Area properties |
| [BIC](bic.md) | Player character |
| [DLG](dlg.md) | Dialogue |
| [FAC](fac.md) | Factions |
| [GIT](git.md) | Objects placed in an area |
| [GUI](gui.md) | Interface layout |
| [IFO](ifo.md) | Module information |
| [ITP](itp.md) | Toolset palette |
| [JRL](jrl.md) | Journal |
| [PTH](pth.md) | Path points |
| [UTC](utc.md) | Creature template |
| [UTD](utd.md) | Door template |
| [UTE](ute.md) | Encounter template |
| [UTI](uti.md) | Item template |
| [UTM](utm.md) | Merchant template |
| [UTP](utp.md) | Placeable template |
| [UTS](uts.md) | Sound template |
| [UTT](utt.md) | Trigger template |
| [UTW](utw.md) | Waypoint template |

Several files in a [save game](sav.md) are also GFF.

## Example

This Python code prints the root fields of a GFF file:

```python
import struct
import sys

data = open(sys.argv[1], "rb").read()
(struct_off, _, field_off, _, label_off, _,
 _, _, index_off, _, _, _) = struct.unpack_from("<12I", data, 8)

_, where, count = struct.unpack_from("<3I", data, struct_off)
if count == 1:
    indexes = [where]
else:
    indexes = struct.unpack_from(f"<{count}I", data, index_off + where)

for i in indexes:
    kind, label, value = struct.unpack_from("<3I", data, field_off + 12 * i)
    start = label_off + 16 * label
    name = data[start:start + 16].rstrip(b"\0").decode("ascii")
    print(f"{name:16} type {kind:2} value {value}")
```

## Technical Notes

- Fields are found by label, so their order in a struct doesn't matter to the games.
- When a field is missing, the game uses a default value for it. A field of the wrong type can be treated as missing, so keep the original type when editing.
