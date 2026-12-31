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
| 0x04 | 4 | Float32 | Average alpha of the full-size image, from 0 to 1 (see [Average Alpha](#average-alpha)) |
| 0x08 | 2 | UInt16 | Width in pixels |
| 0x0A | 2 | UInt16 | Height in pixels |
| 0x0C | 1 | UInt8 | Encoding |
| 0x0D | 1 | UInt8 | Number of mipmap levels |
| 0x0E | 114 | Byte[] | Reserved, all zero |

The width and height are powers of two in all of the games' textures.

### Average Alpha

This is the average of the alpha channel, where 1 is fully opaque. Textures without an alpha channel have 1, and so do many bump maps. It isn't a cut-off for transparency: the games use it to sort their list of loaded textures.

The [TXI](txi.md) command `alphamean` sets the same value for a TGA. A TPC uses the value in its header instead.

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

Mipmaps are on unless the TXI text has `mipmap 0`. For a compressed texture with mipmaps on, the games load every level down to 1×1 and ignore the count in the header. A compressed texture with only one level therefore needs `mipmap 0`, or the games read past the end of its pixel data. [Animated textures](#animated-textures) are the exception, because each frame has its own mipmaps.

### Data Size

For most compressed textures, the size in the header covers **only the full-size level** of one image. It doesn't include the smaller mipmaps or the other faces of a cube map, so work those out from the width, height and mipmap count.

DXT1 textures of 4×4 pixels or smaller have a data size of 16, although their full-size level takes only 8 bytes. The smaller levels still start 8 bytes in, so use the calculated size for these.

### Cube Maps

A cube map is stored as a texture whose height is six times its width. Each face is a square image with its own full set of mipmaps, and the six faces follow one after another. The TXI text has `cube 1`.

### Animated Textures

Textures whose TXI text has `proceduretype cycle` hold a grid of frames, `numx` across and `numy` down. When these textures are compressed, their layout is different:

- The width and height in the header are for the whole grid.
- The mipmap count in the header is 1.
- The frames are stored one after another. Each has its own full set of mipmaps, down to 1×1.
- The frames are square. The games work out where each frame starts from its width alone.
- The data size in the header covers all of the frames and their mipmaps.

For example, a 512×512 DXT1 texture with a 2×2 grid has four 256×256 frames of 43,704 bytes each, so its data size is 174,816.

To read a TPC without knowing this in advance, check the end of the file for `proceduretype cycle` before working out the size of the pixel data.

## TXI Text

The text starts right after the pixel data and runs to the end of the file. If there is also a separate `.txi` file with the same name, the games use that file and ignore the text in the TPC. This is true wherever the `.txi` file is, even if the TPC is in `Override`.

### Textures That Aren't Square

The games work out the start of the text slightly wrong for a texture that isn't square and has a full set of mipmaps. Once the shorter side has reached 1, they count nothing for the levels after it. In a compressed texture they start reading 8 or 16 bytes too early for each of those levels. Cube maps aren't affected.

Those extra bytes join onto the first line of the text, so the game doesn't recognise the first command. To avoid this, start the text with a blank line, or put the commands in a separate `.txi` file.

Some of the games' own textures have this problem. For example, the grenade texture `w_FragGren_001` is 64×128, and its only command is `envmaptexture CM_Baremetal`.

## Which Texture Is Used

A texture can exist as both a TPC and a [TGA](tga.md). The games look in these places and stop at the first one that has either:

1. Loose files, such as those in the `Override` folder
2. [RIM files](rim.md)
3. [ERF archives](erf.md), including `.mod` files and the texture packs
4. The [BIF archives](bif.md)

If both are in the same kind of place, the TPC is used. A TGA in `Override` therefore replaces a TPC from the texture packs, but not a TPC that is also in `Override`.

A TGA that has no `.txi` file uses the text from a TPC of the same name, if there is one.

## Texture Packs

The `TexturePacks` folder has the same textures at three quality levels, plus the interface textures. They are [ERF](erf.md) archives.

| File | Contents |
|------|----------|
| `swpc_tex_tpa.erf` | High quality |
| `swpc_tex_tpb.erf` | Medium quality: half size for most textures |
| `swpc_tex_tpc.erf` | Low quality: quarter size for most textures |
| `swpc_tex_gui.erf` | Interface textures and fonts |

Some textures are the same size in all three packs.

The Texture Quality setting picks a row of `texpacks.2da`, which names the pack to load: 0 is low, 1 is medium and 2 is high. The interface pack is the same for all three.

The pack is opened when the game starts, before any module. A texture in a module's `.mod` file therefore normally replaces the one in the pack. If the player changes the Texture Quality setting, the new pack is opened after the `.mod` and wins until another module is loaded.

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
- [TGA](tga.md): plain images, which can be used in place of a TPC
- [DDS and 4PC](dds.md): older texture formats that the games can still load
- [ERF](erf.md): the archive format of the texture packs
- [MDL / MDX](mdl.md): models, which name the textures they use
