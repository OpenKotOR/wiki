# DDS and 4PC (Older Textures)

DDS and 4PC are texture formats from earlier versions of the engine. *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) can still load both, but neither game comes with any. Use [TPC](tpc.md) or [TGA](tga.md) for new textures.

All values are little-endian.

## DDS

This is **not** the DDS format that image editors save. It has a shorter header and no `DDS ` signature, so a normal `.dds` file doesn't work.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | UInt32 | Width in pixels |
| 0x04 | 4 | UInt32 | Height in pixels |
| 0x08 | 1 | UInt8 | 3 for DXT1, 4 for DXT5 |
| 0x09 | 3 | Byte[] | Not used |
| 0x0C | 4 | UInt32 | Size of the full-size level in bytes |
| 0x10 | 4 | Float32 | [Average alpha](tpc.md#average-alpha) |
| 0x14 | Varies | Byte[] | Pixel data, starting with the full-size level |

The smaller mipmaps follow the full-size level, as in a [compressed TPC](tpc.md#mipmaps).

A DDS is only used for an ordinary texture. The games skip it for cube maps, animated textures and textures divided into a grid.

## 4PC

A 4PC file holds 16-bit pixels that aren't compressed.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | UInt32 | Width in pixels |
| 0x04 | 4 | UInt32 | Height in pixels |
| 0x08 | 4 | Float32 | Average alpha |
| 0x0C | 4 | UInt32 | Pixel format number |
| 0x10 | Varies | UInt16[] | Pixels, 2 bytes each |

Each pixel has 4 bits each of red, green, blue and alpha, with red in the highest bits. The games draw every 4PC this way. The right value for the pixel format number isn't known, because there are no files to compare.

## Which File Is Used

If the same texture exists in several formats in the same kind of place, the games pick them in this order: TPC, DDS, 4PC, TGA. The place matters more than the format, as described in [Which Texture Is Used](tpc.md#which-texture-is-used).

## Related Formats

- [TPC](tpc.md): the main texture format
- [TGA](tga.md): plain images
- [TXI](txi.md): how to draw a texture
