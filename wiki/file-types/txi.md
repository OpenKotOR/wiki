# TXI (Texture Information)

TXI is a list of text commands that tells *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) how to draw a texture: how to blend it, whether it is animated, which bump map or environment map goes with it, and so on.

The text is usually at the end of a [TPC](tpc.md) texture. It can also be a separate `.txi` file with the same name as the texture, which is used instead of the text in the TPC. KotOR uses separate files for its lightmaps.

## File Structure

A TXI is plain text with one command per line. A command is a name followed by its values, separated by spaces.

```text
mipmap 0
blending additive
```

Leave out any command you don't need. An option that isn't given has its default value.

The tables below list the commands found in the games' own textures, along with the values used there. [Other Commands](#other-commands) lists the ones that the games support but their textures rarely or never use.

## Commands

### General

| Command | Values used | Description |
|---------|-------------|-------------|
| `mipmap` | 0 | Turns mipmaps off |
| `downsamplemin` | 0 | Minimum amount to shrink the texture on low quality settings |
| `downsamplemax` | 0 | Maximum amount to shrink the texture on low quality settings |
| `filter` | 0, 1 | 0 turns texture filtering off |
| `clamp` | 3 | Stops the texture from repeating. 3 covers both directions |
| `decal` | 0, 1 | The texture is a decal |
| `blending` | `additive`, `punchthrough`, `default` | How the texture is blended with what is behind it |
| `defaultwidth` | 16, 32 | Default texture width |
| `defaultheight` | 14, 16, 32 | Default texture height |

`blending additive` suits glows, lights and fire. `blending punchthrough` suits textures with hard-edged holes, such as grates and leaves. `default` does nothing.

### Lighting and Reflections

| Command | Values used | Description |
|---------|-------------|-------------|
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
| `dirty`, `dirty2`, `dirty3` | Noise set up by the area, in TSL only. See [Dirty Textures](are.md#dirty-textures) |
| `life`, `perlin`, `wave` | Supported, but not used by the games' textures |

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

### Other Commands

Both games also read these commands:

| Command | Value |
|---------|-------|
| `alphamean` | Number. Sets the [average alpha](tpc.md#average-alpha) of a TGA |
| `gamma`, `envmapalpha` | Number |
| `bumpintensity`, `diffusebumpintensity`, `specularbumpintensity` | Number |
| `isenvironmentmapped`, `useglobalalpha`, `maptexelstopixels`, `temporary` | 0 or 1 |
| `filerange`, `renderbmlmtype` | Whole number |
| `distortangle` | Whole number, for generated textures |
| `forcecyclespeed`, `anglecyclespeed` | Number, for `water` textures |
| `channelscale0` to `channelscale3`, `channeltranslate0` to `channeltranslate3` | Number. Sets one value of `channelscale` or `channeltranslate` |

### Commands With No Effect

These commands are in the games' own files, but neither game reads them:

| Command | Values used |
|---------|-------------|
| `compresstexture` | 0 |
| `islightmap` | 1 |
| `caretindent` | Number, in font textures |
| `xbox_downsample` | 32 to 512, TSL only |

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

- Command names can be in upper or lower case. The values of `blending` and `proceduretype` must be in lower case.
- Unknown or misspelled commands have no effect. A few of the games' textures contain typing mistakes such as `compresstexure` and `blending addititive`.
- A TXI has no comment syntax.
- In a TPC that isn't square, the first command can be lost. See [Textures That Aren't Square](tpc.md#textures-that-arent-square).

## Related Formats

- [TPC](tpc.md): the texture format that contains TXI text
- [ERF](erf.md): the archive format of the texture packs
