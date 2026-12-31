# TXI (Texture Information)

TXI is a list of text commands that tells *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) how to draw a texture: how to blend it, whether it is animated, which bump map or environment map goes with it, and so on.

The text is usually at the end of a [TPC](tpc.md) texture. It can also be a separate `.txi` file with the same name as a TGA texture. KotOR uses separate files for its lightmaps.

## File Structure

A TXI is plain text with one command per line. A command is a name followed by its values, separated by spaces.

```text
mipmap 0
blending additive
```

Leave out any command you don't need. An option that isn't given has its default value.

The tables below list the commands found in the games' own textures, along with the values used there. The games may support others.

## Commands

### General

| Command | Values used | Description |
|---------|-------------|-------------|
| `mipmap` | 0 | Turns mipmaps off |
| `downsamplemin` | 0 | Minimum amount to shrink the texture on low quality settings |
| `downsamplemax` | 0 | Maximum amount to shrink the texture on low quality settings |
| `compresstexture` | 0 | Turns texture compression off |
| `filter` | 0 | Turns texture filtering off |
| `clamp` | 3 | Stops the texture from repeating. 3 covers both directions |
| `decal` | 0, 1 | The texture is a decal |
| `blending` | `additive`, `punchthrough`, `default` | How the texture is blended with what is behind it |
| `defaultwidth` | 16, 32 | Default texture width |
| `defaultheight` | 14, 16, 32 | Default texture height |
| `xbox_downsample` | 32 to 512 | Left over from the Xbox version of TSL |

`blending additive` suits glows, lights and fire. `blending punchthrough` suits textures with hard-edged holes, such as grates and leaves.

### Lighting and Reflections

| Command | Values used | Description |
|---------|-------------|-------------|
| `islightmap` | 1 | The texture is a lightmap |
| `cube` | 1 | The texture is a [cube map](tpc.md#cube-maps) |
| `envmaptexture` | Texture name | The environment map to reflect on this texture |

`envmaptexture` is one of the most common commands. For example, `envmaptexture CM_Baremetal` gives a surface a metal shine. The texture's alpha channel controls how strong the reflection is.

### Bump Maps

These commands go on the main texture:

| Command | Values used | Description |
|---------|-------------|-------------|
| `bumpmaptexture` | Texture name | The bump map for this texture |
| `bumpyshinytexture` | Texture name | The environment map to use together with the bump map |

These commands go on the bump map:

| Command | Values used | Description |
|---------|-------------|-------------|
| `isbumpmap` | 1 | The texture is a bump map |
| `isdiffusebumpmap` | 1 | The bump map affects diffuse light |
| `isspecularbumpmap` | 0, 1 | The bump map affects specular light |
| `bumpmapscaling` | 0.125 to 10 | Strength of the bump map |
| `specularcolor` | Three numbers | Colour of the specular light |

### Animation

`proceduretype` sets the kind of animation:

| Value | Description |
|-------|-------------|
| `cycle` | Plays a grid of frames in a loop |
| `water` | Animated water surface |
| `arturo` | Generated moving pattern, used for energy effects |
| `random` | Random noise |
| `ringtexdistort` | Ring-shaped distortion |
| `dirty`, `dirty2`, `dirty3` | TSL only |

| Command | Used with | Description |
|---------|-----------|-------------|
| `numx` | `cycle` | Number of frames across |
| `numy` | `cycle` | Number of frames down |
| `fps` | `cycle` | Frames per second |
| `wateralpha` | Water textures | How opaque the water is, from 0 to 1 |
| `waterwidth`, `waterheight` | `water` | Size of the generated water texture |
| `arturowidth`, `arturoheight` | `arturo` | Size of the generated texture |
| `speed` | Generated textures | Speed of the effect |
| `distort`, `distortionamplitude` | Generated textures | Amount of distortion |
| `channelscale`, `channeltranslate` | Generated textures | A count, followed by one value per line |

Compressed `cycle` textures store their frames in a special way. See [Animated Textures](tpc.md#animated-textures).

### Fonts

Font textures use these commands to say where each character is. Sizes are **pixels divided by 100**: a 256-pixel wide texture has `texturewidth 2.56`, and a font 16 pixels high has `fontheight 0.16`.

| Command | Description |
|---------|-------------|
| `numchars` | Number of characters |
| `fontheight` | Height of the font |
| `baselineheight` | Height of the baseline |
| `texturewidth` | Width of the texture |
| `spacingr` | Extra space to the right of each character |
| `spacingb` | Extra space below each line |
| `caretindent` | Position of the text cursor |
| `upperleftcoords` | Number of characters, followed by the upper-left corner of each |
| `lowerrightcoords` | Number of characters, followed by the lower-right corner of each |

Each corner is on its own line as three numbers: the horizontal and vertical position on the texture, from 0 to 1, and a third value of 0.

```text
numchars 256
fontheight 0.160000
baselineheight 0.150000
texturewidth 2.560000
upperleftcoords 256
0.000000 1.000000 0
```

## Examples

### Shiny Surface

```text
envmaptexture CM_Baremetal
```

### Animated Texture

```text
proceduretype cycle
numx 4
numy 4
fps 16
blending additive
```

### Bump Map

On the main texture:

```text
bumpmaptexture my_bump
bumpyshinytexture CM_Baremetal
```

On `my_bump`:

```text
isbumpmap 1
bumpmapscaling 1
```

## Technical Notes

- The games' own files mix upper and lower case in command names.
- Unknown or misspelled commands have no effect. A few of the games' textures contain typing mistakes such as `compresstexure` and `blending addititive`.
- A TXI has no comment syntax.

## Related Formats

- [TPC](tpc.md): the texture format that contains TXI text
- [ERF](erf.md): the archive format of the texture packs
