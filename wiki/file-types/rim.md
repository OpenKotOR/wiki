# RIM (Resource Archive)

RIM files are archives that contain resources together with their names, like [ERF](erf.md) files but with a simpler layout. *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) use them for the game's modules.

All values are little-endian. Resources are not compressed.

## File Structure

### Header (120 bytes)

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | File type, `RIM ` |
| 0x04 | 4 | Version, `V1.0` |
| 0x08 | 4 | Always 0 |
| 0x0C | 4 | Number of resources |
| 0x10 | 4 | Offset to the resource table, always 120 |
| 0x14 | 4 | 1 in the `*dx.rim` files in KotOR's `rims` folder, 0 in all others |
| 0x18 | 96 | Reserved, all zero |

### Resource Table

Each entry is 32 bytes.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 16 | Resource name, padded with zeros |
| 0x10 | 4 | [Resource type](resource-types.md) |
| 0x14 | 4 | Resource ID: the entry's position in the table |
| 0x18 | 4 | Offset of the data from the start of the file |
| 0x1C | 4 | Size of the data in bytes |

A name that uses all 16 characters has no terminator.

The games don't check the file type or version, but they ignore a RIM that has no resources.

## Where the Games Use It

A module is split over several files in the `modules` folder:

| File | Contents |
|------|----------|
| `<module>.rim` | The area: [ARE](are.md), [GIT](git.md) and [IFO](ifo.md) files |
| `<module>_s.rim` | The other resources, such as templates, scripts and the area's [PTH](pth.md) file |
| `<module>_dlg.erf` | Dialogue, in TSL only. This is an [ERF](erf.md) file |

KotOR also has a `rims` folder with archives for the main menu, character creation and shared resources.

## Example

```python
import struct


def list_rim(path):
    with open(path, "rb") as f:
        header = f.read(120)
        count, table = struct.unpack_from("<2I", header, 12)
        f.seek(table)
        data = f.read(32 * count)
    for i in range(count):
        name, kind, _, offset, size = struct.unpack_from("<16s4I", data, 32 * i)
        yield name.split(b"\0")[0].decode("ascii"), kind, offset, size
```

## Modding Notes

To change a module without editing its RIM files, put all of its resources in one `<module>.mod` file, which is in the [ERF](erf.md) layout. The game loads the `.mod` instead of the RIM files. In TSL it also skips `<module>_dlg.erf`, so include the dialogue.

See [Load Order](erf.md#load-order) for which copy is used when a resource is in more than one place.
