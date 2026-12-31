# TPC (Texture)

TPC is the main texture format of *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). A TPC file holds pixel data, usually compressed with DXT, and can end with [TXI](txi.md) text that tells the game how to draw the texture.

All values are little-endian.

## File Structure

| Order | Block | Size |
|-------|-------|------|
| 1 | Header | 128 bytes |
| 2 | Pixel data | Varies |
| 3 | TXI text (optional) | From the end of the pixel data to the end of the file |

### Header (128 bytes)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | UInt32 | Size of the compressed data, or 0 if the texture is not compressed (see [Data Size](#data-size)) |
| 0x04 | 4 | Float32 | Alpha test threshold |
| 0x08 | 2 | UInt16 | Width in pixels |
| 0x0A | 2 | UInt16 | Height in pixels |
| 0x0C | 1 | UInt8 | Encoding |
| 0x0D | 1 | UInt8 | Number of mipmap levels |
| 0x0E | 114 | Byte[] | Reserved, all zero |

The width and height are powers of two in all of the games' textures.

### Encoding

| Value | Not compressed (data size is 0) | Compressed |
|-------|---------------------------------|------------|
| 1 | Greyscale, 1 byte per pixel | Not used |
| 2 | RGB, 3 bytes per pixel | DXT1, 8 bytes per 4×4 block |
| 4 | RGBA, 4 bytes per pixel | DXT5, 16 bytes per 4×4 block |

## Pixel Data

### Mipmaps

The full-size image comes first, followed by each smaller level. Each level is half the width and height of the one before, with a minimum of 1.

For a compressed texture, the size of a level is:

```text
max(1, (width + 3) / 4) × max(1, (height + 3) / 4) × block size
```

The divisions round down. The block size is 8 for DXT1 and 16 for DXT5, so even a 1×1 level takes a whole block.

### Data Size

For most compressed textures, the size in the header covers **only the full-size level** of one image. It doesn't include the smaller mipmaps or the other faces of a cube map, so work those out from the width, height and mipmap count.

### Cube Maps

A cube map is stored as a texture whose height is six times its width. Each face is a square image with its own full set of mipmaps, and the six faces follow one after another. The TXI text has `cube 1`.

### Animated Textures

Textures whose TXI text has `proceduretype cycle` hold a grid of frames, `numx` across and `numy` down. When these textures are compressed, their layout is different:

- The width and height in the header are for the whole grid.
- The mipmap count in the header is 1.
- The frames are stored one after another. Each has its own full set of mipmaps, down to 1×1.
- The data size in the header covers all of the frames and their mipmaps.

For example, a 512×512 DXT1 texture with a 2×2 grid has four 256×256 frames of 43,704 bytes each, so its data size is 174,816.

To read a TPC without knowing this in advance, check the end of the file for `proceduretype cycle` before working out the size of the pixel data.

## Texture Packs

The `TexturePacks` folder has the same textures at three quality levels, plus the interface textures. They are [ERF](erf.md) archives.

| File | Contents |
|------|----------|
| `swpc_tex_tpa.erf` | High quality |
| `swpc_tex_tpb.erf` | Medium quality: half size for most textures |
| `swpc_tex_tpc.erf` | Low quality: quarter size for most textures |
| `swpc_tex_gui.erf` | Interface textures and fonts |

Some textures are the same size in all three packs.

Lightmaps are separate. TSL stores them as TPC files in `lightmaps.bif`, while KotOR stores them as TGA images with [TXI](txi.md) files.

## Example

This Python code finds where the pixel data ends and the TXI text begins:

```python
import re
import struct


def level_size(width, height, encoding, compressed):
    if not compressed:
        return width * height * encoding_bytes[encoding]
    blocks = max(1, (width + 3) // 4) * max(1, (height + 3) // 4)
    return blocks * (8 if encoding == 2 else 16)


encoding_bytes = {1: 1, 2: 3, 4: 4}


def split_tpc(data):
    size, _, width, height, encoding, mips = struct.unpack_from("<IfHHBB", data)
    compressed = size != 0
    if compressed and re.search(rb"proceduretype\s+cycle", data[128 + size:], re.I):
        end = 128 + size
    else:
        faces = 6 if height == 6 * width else 1
        w, h, total = width, height // faces, 0
        for _ in range(max(1, mips)):
            total += level_size(w, h, encoding, compressed)
            w, h = max(1, w // 2), max(1, h // 2)
        end = 128 + total * faces
    return data[128:end], data[end:].decode("cp1252")
```

## Related Formats

- [TXI](txi.md): the text at the end of a TPC, also used as separate files
- [ERF](erf.md): the archive format of the texture packs
- [MDL / MDX](mdl.md): models, which name the textures they use
