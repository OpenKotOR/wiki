# TXI (Texture Information) File Format

The TXI (Texture Information) file format is a text-based configuration format used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to provide additional rendering parameters for texture files. TXI files accompany TPC texture files and contain metadata about how textures should be rendered, including blending modes, animation settings, and special effects.

## File Structure

TXI files are plain text files that use a simple key-value format. Each line contains a command followed by one or more parameters separated by spaces.

```
command parameter1 parameter2 ...
```

## Basic Properties

### Texture Type
| Command | Value | Description |
|---------|-------|-------------|
| `isbumpmap` | 0/1 | Whether this is a bump map texture |
| `islightmap` | - | Marks texture as a light map |
| `cube` | - | Marks texture as an environment map (cubemap) |

### Compression and Quality
| Command | Value | Description |
|---------|-------|-------------|
| `compresstexture` | 0/1 | Whether the texture should be compressed |
| `mipmap` | 0/1 | Enable/disable mipmap generation |
| `downsamplemin` | number | Minimum downsample level |
| `downsamplemax` | number | Maximum downsample level |
| `decal` | 0/1 | Whether this is a decal texture |

### Texture Dimensions
| Command | Value | Description |
|---------|-------|-------------|
| `defaultwidth` | number | Default texture width |
| `defaultheight` | number | Default texture height |
| `filter` | number | Texture filtering mode |

## Blending Modes

The `blending` command controls how the texture is blended with other surfaces:

| Value | Description | Use Case |
|-------|-------------|----------|
| `punchthrough` | Alpha test blending | Transparent textures with hard edges |
| `additive` | Additive blending | Glowing effects, lights, fire |

**Example:**
```
blending additive
```

## Texture Types

TXI supports several texture types for different rendering purposes:

| Type | Command | Description |
|------|---------|-------------|
| `DIFFUSE` | (default) | Standard surface texture |
| `BUMPMAP` | `isbumpmap 1` | Height map for surface detail |
| `NORMALMAP` | `isbumpmap 1` | Normal map for surface lighting |
| `ENVMAP` | `cube` | Environment reflection map |
| `LIGHTMAP` | `islightmap` | Pre-calculated lighting information |

## Bump Mapping

Bump mapping properties control surface detail rendering:

| Command | Value | Description |
|---------|-------|-------------|
| `bumpmapscaling` | float | Scaling factor for bump map intensity |
| `bumpmaptexture` | filename | Reference to bump map texture file |
| `bumpyshinytexture` | filename | Reference to environment map texture |

**Example:**
```
bumpmapscaling 0.5
bumpmaptexture texture_bump
```

## Water Effects

Water-specific properties for animated water surfaces:

| Command | Value | Description |
|---------|-------|-------------|
| `wateralpha` | float | Alpha transparency for water surfaces |

## Animation System

TXI supports texture animation through procedural types:

### Procedure Types

| Command | Value | Description |
|---------|-------|-------------|
| `proceduretype` | `cycle` | Cyclic animation (loops continuously) |
| `proceduretype` | `water` | Water animation effect |
| `proceduretype` | `random` | Random frame selection |
| `proceduretype` | `ringtexdistort` | Ring distortion effect |

### Animation Parameters

| Command | Value | Description |
|---------|-------|-------------|
| `numx` | number | Number of frames horizontally |
| `numy` | number | Number of frames vertically |
| `fps` | number | Frames per second for animation |

**Example:**
```
proceduretype cycle
numx 4
numy 4
fps 8
```

## Font Textures

For font textures, TXI provides character mapping information:

| Command | Value | Description |
|---------|-------|-------------|
| `numchars` | number | Total number of characters in the font |
| `fontheight` | float | Height of the font in pixels |
| `baselineheight` | float | Baseline height for text alignment |
| `texturewidth` | float | Width of the texture |
| `spacingr` | float | Right spacing between characters |
| `spacingb` | float | Bottom spacing between characters |
| `caretindent` | float | Caret indentation for text input |

### Character Coordinates

Font textures require coordinate mapping for each character:

| Command | Format | Description |
|---------|--------|-------------|
| `upperleftcoords` | `count` followed by `x y z` per line | Upper-left coordinates for each character |
| `lowerrightcoords` | `count` followed by `x y z` per line | Lower-right coordinates for each character |

**Example:**
```
numchars 3
fontheight 16.0
upperleftcoords 3
0.0 0.0 0.0
0.1 0.0 0.0
0.2 0.0 0.0
lowerrightcoords 3
0.1 1.0 0.0
0.2 1.0 0.0
0.3 1.0 0.0
```

## File Loading Process

1. **Text Parsing**: Read the TXI file as plain text
2. **Line Processing**: Split into lines and parse each command
3. **Parameter Extraction**: Extract values based on command type
4. **Coordinate Parsing**: Handle multi-line coordinate data
5. **Property Assignment**: Set corresponding object properties

## Usage in Game

TXI files are used for:

- **Surface Textures**: Standard diffuse textures with basic properties
- **Bump Maps**: Height and normal maps for surface detail
- **Environment Maps**: Cubemaps for reflections
- **Light Maps**: Pre-calculated lighting information
- **Animated Textures**: Fire, water, energy effects
- **Font Textures**: Character mapping for UI text
- **Special Effects**: Glowing, transparent, and decal textures

## Common TXI Examples

### Basic Diffuse Texture
```
compresstexture 1
mipmap 1
```

### Animated Fire Texture
```
proceduretype cycle
numx 4
numy 4
fps 12
blending additive
```

### Bump Mapped Surface
```
isbumpmap 1
bumpmapscaling 0.8
bumpmaptexture surface_bump
```

### Water Surface
```
proceduretype water
wateralpha 0.7
```

### Font Texture
```
numchars 26
fontheight 16.0
baselineheight 12.0
texturewidth 256.0
spacingr 1.0
spacingb 2.0
```

## Technical Notes

- **Case Sensitivity**: All commands are case-insensitive
- **Whitespace**: Multiple spaces are treated as single separators
- **Comments**: TXI files do not support comment syntax
- **Default Values**: Unspecified properties use sensible defaults
- **File Encoding**: TXI files use UTF-8 encoding
- **Line Endings**: Supports both Windows (CRLF) and Unix (LF) line endings

## Related File Formats

- **[TPC](tpc.md)** - Texture Pack Container files that TXI files accompany
- **[TGA](tga.md)** - Alternative texture format that can use TXI files
- **[DDS](dds.md)** - DirectDraw Surface format (similar to TPC)
- **[ERF](erf.md)** - Archive format that contains TXI files
- **[KEY](key.md)** - Resource index that references TXI files
