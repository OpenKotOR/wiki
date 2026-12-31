# ERF (Encapsulated Resource File)

An ERF file is an archive that contains resources together with their names. *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) use the same layout for several kinds of file, including `.erf`, `.mod` and `.sav`. The related [RIM](rim.md) format does the same job with a simpler layout.

All values are little-endian. Resources are not compressed.

## File Structure

### Header (160 bytes)

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | File type, such as `ERF ` or `MOD ` |
| 0x04 | 4 | Version, `V1.0` |
| 0x08 | 4 | Number of localized strings |
| 0x0C | 4 | Total size of the localized strings in bytes |
| 0x10 | 4 | Number of resources |
| 0x14 | 4 | Offset to the localized strings |
| 0x18 | 4 | Offset to the key list |
| 0x1C | 4 | Offset to the resource list |
| 0x20 | 4 | Build year, counted from 1900 |
| 0x24 | 4 | Build day of the year |
| 0x28 | 4 | String reference for the description |
| 0x2C | 116 | Reserved, all zero |

The archives that ship with the games have no localized strings, and their description reference is often a meaningless number. Neither should be relied on.

The file type must match the file's extension, or the games don't load the archive:

| Extension | File type |
|-----------|-----------|
| `.erf` | `ERF ` |
| `.mod`, `.sav`, `.nwm` | `MOD ` |
| `.hak` | `HAK ` |

An archive with a different version, or with no resources, isn't loaded either. Neither game comes with `.nwm` or `.hak` files.

### Localized Strings

Each string is a 4-byte language ID, a 4-byte size and the text.

### Key List

Each entry is 24 bytes.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 16 | Resource name, padded with zeros |
| 0x10 | 4 | Resource ID: the entry's position in the list |
| 0x14 | 2 | [Resource type](resource-types.md) |
| 0x16 | 2 | Unused, always 0 |

### Resource List

One 8-byte entry for each resource, in the same order as the key list.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | Offset of the data from the start of the file |
| 0x04 | 4 | Size of the data in bytes |

## Where the Games Use It

| Files | File type | Contents |
|-------|-----------|----------|
| `TexturePacks/*.erf` | `ERF ` | [Textures](tpc.md#texture-packs) |
| `lips/*.mod` | `MOD ` | [Lip sync files](lip.md) for each module |
| `modules/*_dlg.erf` (TSL) | `ERF ` | [Dialogue](dlg.md) for each module |
| `modules/*.mod` | `MOD ` | Whole modules. Mods often use these |
| `patch.erf` (KotOR) | `ERF ` | Files added by the game's patches |
| Save games (`.sav`) | `MOD ` | See [SAV](sav.md) |

The games' own modules are mostly in [RIM files](rim.md). When a `.mod` with the same name exists, the game loads it instead of the module's RIM files and, in TSL, its `_dlg.erf`.

## Load Order

When the same resource is in several places, the games use the first one found:

1. Loose files, such as those in the `Override` folder
2. `patch.erf` in the game's main folder
3. [RIM files](rim.md)
4. The module's `.mod`, or its `_dlg.erf` in TSL, and the [texture packs](tpc.md#texture-packs)
5. The [BIF archives](bif.md)

If two places in the same step have the resource, the one that the game opened last is used.

## Example

```python
import struct


def list_erf(path):
    with open(path, "rb") as f:
        header = f.read(160)
        count, _, keys, resources = struct.unpack_from("<4I", header, 16)
        f.seek(keys)
        key_data = f.read(24 * count)
        f.seek(resources)
        res_data = f.read(8 * count)
    for i in range(count):
        name, _, kind, _ = struct.unpack_from("<16sI2H", key_data, 24 * i)
        offset, size = struct.unpack_from("<2I", res_data, 8 * i)
        yield name.split(b"\0")[0].decode("ascii"), kind, offset, size
```

## Technical Notes

- Names are up to 16 characters and are not case-sensitive. A 16-character name has no terminator.
- Two resources can have the same name if their types are different.
- Offsets are 32-bit, so an archive can't be larger than 4 GB.
