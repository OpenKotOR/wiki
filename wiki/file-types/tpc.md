# TPC (Texture Pack Container) File Format

The TPC (Texture Pack Container) file format is a compressed texture format used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). TPC files store texture data in a compressed format optimized for real-time rendering, supporting both uncompressed and compressed (DXT) pixel formats.

## File Structure

TPC files consist of three main sections:

1. **Header** (128 bytes) - Contains metadata about the texture
2. **Texture Data** - The actual pixel data (compressed or uncompressed)
3. **TXI Data** (optional) - Extra texture information for advanced rendering

## Header Structure

The TPC header is exactly 128 bytes and contains the following fields:

| Offset | Size | Type | Field Name | Description |
|--------|------|------|------------|-------------|
| 0x00 | 4 | UInt32 | `dataSize` | Size of compressed texture data (0 for uncompressed) |
| 0x04 | 4 | Float | `alphaTest` | Alpha test threshold value |
| 0x08 | 2 | UInt16 | `width` | Texture width in pixels |
| 0x0A | 2 | UInt16 | `height` | Texture height in pixels |
| 0x0C | 1 | Byte | `encoding` | Pixel encoding format |
| 0x0D | 1 | Byte | `mipMapCount` | Number of mipmap levels |
| 0x0E | 118 | Byte[] | `reserved` | Reserved padding (unused) |

## Pixel Encoding Formats

The `encoding` field specifies how pixel data is stored:

| Value | Constant | Description | Compression |
|-------|----------|-------------|-------------|
| 1 | `GRAY` | 8-bit grayscale | Uncompressed |
| 2 | `RGB` | 24-bit RGB | Uncompressed or DXT1 |
| 4 | `RGBA` | 32-bit RGBA | Uncompressed or DXT5 |
| 12 | `BGRA` | 32-bit BGRA | Uncompressed |

## Pixel Formats

Based on the encoding and compression settings, the following pixel formats are used:

| Format | Description | Bytes per Pixel | Alpha Channel |
|--------|-------------|-----------------|---------------|
| `R8G8B8` | 24-bit RGB | 3 | No |
| `B8G8R8` | 24-bit BGR | 3 | No |
| `R8G8B8A8` | 32-bit RGBA | 4 | Yes |
| `B8G8R8A8` | 32-bit BGRA | 4 | Yes |
| `DXT1` | S3TC DXT1 compressed | 0.5 | No |
| `DXT5` | S3TC DXT5 compressed | 1 | Yes |

## Texture Data Section

The texture data section contains the actual pixel information:

### Uncompressed Textures
- **GRAY**: 1 byte per pixel (grayscale)
- **RGB**: 3 bytes per pixel (red, green, blue)
- **RGBA**: 4 bytes per pixel (red, green, blue, alpha)
- **BGRA**: 4 bytes per pixel (blue, green, red, alpha)

### Compressed Textures
- **DXT1**: S3TC compression for RGB data (0.5 bytes per pixel)
- **DXT5**: S3TC compression for RGBA data (1 byte per pixel)

### Mipmap Data
- Each mipmap level is stored sequentially
- Mipmap dimensions are calculated as: `max(width >> level, 1) × max(height >> level, 1)`
- For compressed formats, mipmap size is calculated as: `max(dataSize >> (level * 2), minDataSize)`

## TXI Data Section

The TXI (Texture Information) section contains additional rendering parameters:

| Property | Type | Description |
|----------|------|-------------|
| `blending` | Enum | Blending mode for the texture |
| `textureType` | Enum | Type of texture (diffuse, bumpmap, etc.) |
| `procedureType` | Enum | Procedural texture type |
| `isCompressed` | Boolean | Whether the texture is compressed |
| `bumpMapScaling` | Float | Scaling factor for bump maps |
| `isbumpmap` | Boolean | Whether this is a bump map |
| `waterAlpha` | Float | Alpha value for water textures |
| `mipMap` | Int | Mipmap generation settings |
| `decal` | Int | Decal rendering settings |
| `isAnimated` | Boolean | Whether the texture is animated |
| `numx` | Int | Number of frames horizontally (for animated textures) |
| `numy` | Int | Number of frames vertically (for animated textures) |
| `fps` | Float | Frames per second for animated textures |

## Special Features

### Cubemap Support
- TPC files can store cubemap textures
- Detected when `height / width = 6`
- Contains 6 faces of a cube for environment mapping

### Animated Textures
- Support for texture animation using frame grids
- Frames are arranged in a `numx × numy` grid
- Animation speed controlled by `fps` parameter

### Texture Quality Packs
- KotOR uses multiple texture quality packs:
  - `swpc_tex_tpa` - High quality
  - `swpc_tex_tpb` - Medium quality  
  - `swpc_tex_tpc` - Low quality
  - `swpc_tex_gui` - GUI textures

## File Loading Process

1. **Header Parsing**: Read the 128-byte header to determine texture properties
2. **Data Extraction**: Extract pixel data based on encoding and compression
3. **Mipmap Generation**: Process multiple resolution levels if present
4. **TXI Parsing**: Parse additional texture information if available
5. **Texture Creation**: Convert to engine-specific texture format

## Usage in Game

TPC files are used for:

- **Character Textures**: Skin, clothing, armor textures
- **Environment Textures**: Terrain, buildings, objects
- **UI Elements**: Interface graphics and icons
- **Effect Textures**: Particle effects and overlays
- **Skyboxes**: Environment mapping for sky rendering

## Technical Notes

- **Endianness**: All multi-byte values are stored in little-endian format
- **Alignment**: Texture data is not required to be aligned to specific boundaries
- **Compression**: DXT compression provides significant space savings (50-75% reduction)
- **Quality**: Higher quality texture packs provide better visual fidelity at the cost of memory usage
- **Animation**: Animated textures are commonly used for effects like fire, water, and energy fields

## Related File Formats

- **[TXI](txi.md)** - Texture information files that accompany TPC files
- **[TGA](tga.md)** - Alternative uncompressed texture format
- **[DDS](dds.md)** - DirectDraw Surface format (similar to TPC)
- **[ERF](erf.md)** - Archive format that contains TPC files
- **[KEY](key.md)** - Resource index that references TPC files
