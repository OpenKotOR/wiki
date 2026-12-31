# TGA (Image)

TGA is a plain image format. *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) can use a TGA anywhere they use a [TPC](tpc.md) texture, and they also write their screenshots and save-game pictures as TGA files.

All values are little-endian.

## File Structure

| Order | Block | Size |
|-------|-------|------|
| 1 | Header | 18 bytes |
| 2 | ID text | From the header, usually 0 |
| 3 | Colour map | From the header, usually 0 |
| 4 | Pixel data | Varies |
| 5 | Footer (optional) | Usually 26 bytes. The games ignore everything after the pixels |

### Header (18 bytes)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 1 | UInt8 | Length of the ID text |
| 0x01 | 1 | UInt8 | 1 if there is a colour map |
| 0x02 | 1 | UInt8 | Image type (see [Image Types](#image-types)) |
| 0x03 | 2 | UInt16 | First colour map entry |
| 0x05 | 2 | UInt16 | Number of colour map entries |
| 0x07 | 1 | UInt8 | Bits per colour map entry |
| 0x08 | 2 | UInt16 | X origin (ignored) |
| 0x0A | 2 | UInt16 | Y origin (ignored) |
| 0x0C | 2 | UInt16 | Width in pixels |
| 0x0E | 2 | UInt16 | Height in pixels |
| 0x10 | 1 | UInt8 | Bits per pixel |
| 0x11 | 1 | UInt8 | Descriptor (ignored) |

### Image Types

| Type | Contents | Use it? |
|------|----------|---------|
| 2 | Colour, not compressed | Yes, with 24 or 32 bits per pixel |
| 3 | Greyscale, not compressed | Yes, with 8 bits per pixel |
| 10 | Colour, run-length encoded | Yes, with 24 or 32 bits per pixel |
| 1, 9 | Colour-mapped | No. The games open them but don't apply the colour map |
| 11 | Greyscale, run-length encoded | No. The games refuse the file |

Images with 16 bits per pixel are refused as well.

### Pixel Data

Colour pixels are stored as blue, green, red and, in a 32-bit image, alpha. Greyscale pixels are one byte each.

**Rows always run from the bottom of the image to the top.** The descriptor byte can say that an image starts at the top instead, but the games ignore it and draw such an image upside down. Save textures with the origin at the bottom left.

## The Games' Own Files

| | KotOR | TSL |
|---|-------|-----|
| In the archives | 5,601 | 10 |
| Loose in `override` | None | 48 |

In KotOR most of these are lightmaps, and nearly all are 32-bit. All of its images are square, with sides from 2 to 512 pixels that are powers of two. TSL stores its lightmaps as TPC files instead. Its loose files are 32-bit fonts and interface images, and many of them are not square or a power of two, such as 69 × 79.

None of the files are compressed.

## Using a TGA as a Texture

- A TGA in `Override` replaces a TPC of the same name from the texture packs. See [Which Texture Is Used](tpc.md#which-texture-is-used).
- Drawing instructions go in a [TXI](txi.md) file with the same name. If there isn't one, the games use the text at the end of a TPC with that name.
- A TGA has no mipmaps of its own. The games make them when they load it, unless the TXI text has `mipmap 0`.

## Files the Games Write

| File | Game | Contents |
|------|------|----------|
| `KotOR0000.tga` | KotOR | Screenshots. If the number is taken, a letter from `a` to `z` is added |
| `K2_00000.tga` | TSL | Screenshots, using the first free number |
| `Screen.tga` | Both | The picture for a [save game](sav.md) |

These are all type 2 with a descriptor of 0. Screenshots only work when `EnableScreenShot` is `1` in the [settings file](ini.md).

## Example

This Python code reads an image that isn't compressed into rows from top to bottom:

```python
import struct


def read_tga(data):
    id_length, has_map, kind = data[0], data[1], data[2]
    map_count, map_bits = struct.unpack_from("<HB", data, 5)
    width, height, bits = struct.unpack_from("<HHB", data, 12)
    if kind not in (2, 3):
        raise ValueError("not an uncompressed colour or greyscale image")
    start = 18 + id_length
    if has_map:
        start += map_count * ((map_bits + 7) // 8)
    row = width * bits // 8
    rows = [data[start + y * row:start + (y + 1) * row] for y in range(height)]
    return width, height, bits, rows[::-1]
```

## Related Formats

- [TPC](tpc.md): the main texture format
- [DDS and 4PC](dds.md): older texture formats that the games can still load
- [TXI](txi.md): how to draw a texture
