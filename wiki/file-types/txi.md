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

| Command | Values used | Default | Description |
|---------|-------------|---------|-------------|
| `mipmap` | 0 | 1 | 0 turns mipmaps off |
| `downsamplemin` | 0 | 0 | The fewest times to count the texture as halved in size. See below |
| `downsamplemax` | 0 | 15 | The most times to count the texture as halved in size. See below |
| `filter` | 0, 1 | 1 | 0 turns texture filtering off, which gives sharp-edged pixels |
| `clamp` | 0, 3 | 0 | Stops the texture from repeating: 1 horizontally, 2 vertically, 3 in both directions |
| `decal` | 0, 1 | 0 | 1 makes surfaces with this texture start fully lit instead of using the model's own light colour |
| `blending` | `additive`, `punchthrough`, `default` | None | How the texture is blended with what is behind it |
| `defaultwidth` | 16, 32 | 2 | Width of a [generated texture](#animation) that has no image of its own |
| `defaultheight` | 14, 16, 32 | 2 | Height of a generated texture that has no image of its own |

`downsamplemin` and `downsamplemax` only change the games' count of texture memory. The games were meant to shrink textures when memory ran low, but they never shrink the image itself, so these commands don't change how a texture looks.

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

`bumpyshinytexture` must name a [cube map](tpc.md#cube-maps).

These commands go on the bump map:

| Command | Values used | Default | Description |
|---------|-------------|---------|-------------|
| `isbumpmap` | 1 | 0 | The texture is a bump map |
| `isdiffusebumpmap` | 1 | 1 | The bump map affects diffuse light |
| `isspecularbumpmap` | 0, 1 | 1 | The bump map affects specular light |
| `bumpmapscaling` | 0.1 to 10 | 1 | Strength of the bump map |
| `specularcolor` | Three numbers | `1 1 1` | Colour of the specular light |

`isbumpmap 1` is required. If a texture named by `bumpmaptexture` doesn't have it, the game shows an "Invalid bumpmap" message and doesn't use the bump map.

TSL only draws bump maps on skinned models, such as characters. On other models, it draws the surface as if it had no bump map.

### Water Transparency

`wateralpha` goes on a main texture that has both `bumpmaptexture` and `bumpyshinytexture`. In KotOR it sets how opaque the surface is, from 0 to 1. The default is 1.

With a value below 1, KotOR draws the see-through reflection in place of the usual lit texture. On models that aren't skinned, TSL turns the reflection off and draws the plain texture. On skinned models, `wateralpha` has no effect in TSL.

### Animation

`proceduretype` sets the kind of animation:

| Value | Description |
|-------|-------------|
| `cycle` | Plays a grid of frames in a loop |
| `water` | Animated water surface |
| `arturo` | Generated moving pattern, used for water and energy effects |
| `random` | Random noise that changes every frame |
| `ringtexdistort` | Rings that move out from or in to the centre |
| `dirty`, `dirty2`, `dirty3` | Noise set up by the area, in TSL only. See [Dirty Textures](are.md#dirty-textures) |
| `life`, `perlin`, `wave` | Supported, but not used by the games' textures |

Put `proceduretype` before the other animation commands. Apart from `numx` and `numy`, any that come before it are ignored.

#### Frame Animation

These commands are for `cycle`:

| Command | Default | Description |
|---------|---------|-------------|
| `numx` | 1 | Number of frames across |
| `numy` | 1 | Number of frames down |
| `fps` | 1 | Frames per second |

Compressed `cycle` textures store their frames in a special way. See [Animated Textures](tpc.md#animated-textures).

#### Generated Textures

The other kinds of animation make a moving pattern while the game runs. Their textures must be uncompressed.

| Command | Used with | Default | Description |
|---------|-----------|---------|-------------|
| `distort` | All except `ringtexdistort` | 0 | 0 draws the pattern itself. 1 bends the texture's own image with the pattern |
| `distortionamplitude` | All except `ringtexdistort` | 5 | With `distort 1`, how far the image is bent, in pixels |
| `speed` | `water`, `arturo` | 1 | Speed of the effect |
| `waterwidth`, `waterheight` | `water` | 31 | Size of the grid used to work out the waves. Use the same number for both |
| `arturowidth`, `arturoheight` | `arturo` | 15 | Size of the grid used to work out the pattern |
| `channelscale` | All except `ringtexdistort` | 1 for each channel | With `distort 0`, how much of the pattern goes into each colour channel |
| `channeltranslate` | All except `ringtexdistort` | 0 for each channel | With `distort 0`, an amount from 0 to 1 to add to each colour channel |

`distort` is an on/off setting. The games' textures also use 2 and 4, which do the same as 1. It is read as a whole number, so `distort 0.1` counts as 0.

`distort` does nothing on a `water` texture that has only one channel, such as a bump map.

The size of the grid isn't the size of the texture. The texture keeps the size of its image, or uses `defaultwidth` and `defaultheight` if it has none.

`channelscale` and `channeltranslate` give a count, followed by one value per line in the order red, green, blue, alpha:

```text
channelscale 4
0.5
0.5
1
1
```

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
| `gamma`, `envmapalpha` | Number. The default is 1 |
| `bumpintensity`, `diffusebumpintensity`, `specularbumpintensity` | Number, for bump maps. Strength of the light on the bump map. The default is 1 |
| `isenvironmentmapped`, `useglobalalpha`, `maptexelstopixels`, `temporary` | 0 or 1. The default is 0 |
| `filerange` | Whole number. Loads this many images, named after the texture with a number from 0 added (`name0`, `name1` or `name00`, `name01`), and uses them as the frames of the texture |
| `renderbmlmtype` | In KotOR, a whole number for a texture with a bump map on a surface with a lightmap. 0 draws the diffuse light of the bump map, and any other value draws the specular light. The default is 1 |
| `distortangle` | Whole number, for generated textures with `distort 1`. 0 bends the image along one diagonal, and any other value bends it in all directions. The default is 1 |
| `forcecyclespeed`, `anglecyclespeed` | Number, for `water` textures. How fast the strength and direction of the waves change, in degrees per second. The defaults are about 57.3 and 2.86 |
| `channelscale0` to `channelscale3`, `channeltranslate0` to `channeltranslate3` | Number, 0 or more. Sets one value of `channelscale` or `channeltranslate`. If the list hasn't been given, the other three values become 1 |

`envmapalpha` and `maptexelstopixels` have no effect in either game. `temporary` only leaves the texture out of the games' count of texture memory.

### Commands With No Effect

These commands are in the games' own files, but neither game reads them:

| Command | Values used |
|---------|-------------|
| `compresstexture` | 0 |
| `bumpmapscale` | 1 to 1.3. A wrong name for `bumpmapscaling` |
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
- Unknown or misspelled commands have no effect. A few of the games' textures contain typing mistakes such as `compresstexure`, `fp 16` and `blending addititive`.
- Settings that are 0 or 1 can also be written as `false` or `true`.
- A TXI has no comment syntax, but a line that starts with an unknown word is ignored.
- In a TPC that isn't square, the first command can be lost. See [Textures That Aren't Square](tpc.md#textures-that-arent-square).

## Related Formats

- [TPC](tpc.md): the texture format that contains TXI text
- [TGA](tga.md): plain images, which need a separate TXI file
- [ERF](erf.md): the archive format of the texture packs
