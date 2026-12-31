# KEY (Resource Index)

`chitin.key`, in the game's main folder, is the index to the [BIF archives](bif.md) of *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). It lists the BIF files, and gives the name, type and location of every resource in them.

All values are little-endian.

## File Structure

### Header (64 bytes)

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | File type, `KEY ` |
| 0x04 | 4 | Version, `V1  ` (two trailing spaces) |
| 0x08 | 4 | Number of BIF files |
| 0x0C | 4 | Number of resources |
| 0x10 | 4 | Offset to the BIF table |
| 0x14 | 4 | Offset to the resource table |
| 0x18 | 4 | Build year, counted from 1900 (103 is 2003) |
| 0x1C | 4 | Build day of the year |
| 0x20 | 32 | Reserved, all zero |

### BIF Table

Each entry is 12 bytes.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | Size of the BIF in bytes |
| 0x04 | 4 | Offset of its path from the start of the KEY file |
| 0x08 | 2 | Length of the path |
| 0x0A | 2 | Drive flags: 1 for every BIF in KotOR, 0 in TSL |

The paths are relative to the game folder and use backslashes, such as `data\models.bif`. The games ignore the extension and always look for a `.bif`.

The paths must be between the BIF table and the resource table, because the games read that part of the file as one block.

### Resource Table

Each entry is 22 bytes, with no padding between entries.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 16 | Resource name, padded with zeros |
| 0x10 | 2 | [Resource type](resource-types.md) |
| 0x12 | 4 | Resource ID |

A name that uses all 16 characters has no terminator. The top 12 bits of the resource ID are the BIF's position in the BIF table, and the low 20 bits are the resource's position in that BIF. See [Resource IDs](bif.md#resource-ids).

## Example

This Python code reads one resource from the games' archives:

```python
import struct
from pathlib import Path


def read_resource(game, name, restype):
    key = (Path(game) / "chitin.key").read_bytes()
    _, keys, bif_table, key_table = struct.unpack_from("<4I", key, 8)
    for i in range(keys):
        resref, kind, resid = struct.unpack_from("<16sHI", key, key_table + 22 * i)
        resref = resref.split(b"\0")[0].decode("ascii")
        if resref.lower() == name.lower() and kind == restype:
            break
    else:
        return None

    entry = bif_table + 12 * (resid >> 20)
    _, path_offset, path_size, _ = struct.unpack_from("<2I2H", key, entry)
    path = key[path_offset:path_offset + path_size].split(b"\0")[0].decode("ascii")

    with open(Path(game) / path.replace("\\", "/"), "rb") as bif:
        bif.seek(16)
        (table,) = struct.unpack("<I", bif.read(4))
        bif.seek(table + 16 * (resid & 0xFFFFF))
        _, offset, size, _ = struct.unpack("<4I", bif.read(16))
        bif.seek(offset)
        return bif.read(size)
```

For example, `read_resource(folder, "baseitems", 2017)` returns `baseitems.2da`.

## Modding Notes

Resource names are not case-sensitive. Mods don't normally change `chitin.key`: a file in the `Override` folder is used in place of the one in the archives.
