# LIP (Lip Sync)

A LIP file moves a character's mouth in time with a line of dialogue. It holds a list of keyframes, each with a time and a mouth shape.

A LIP file has the same name as the voice-over file it belongs to. *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) keep them in the [archives](erf.md) in the `lips` folder. All values are little-endian.

## File Structure

### Header (16 bytes)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Char[4] | File type, `LIP ` |
| 0x04 | 4 | Char[4] | Version, `V1.0` |
| 0x08 | 4 | Float32 | Length in seconds |
| 0x0C | 4 | UInt32 | Number of keyframes |

### Keyframes (5 bytes each)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Float32 | Time in seconds |
| 0x04 | 1 | UInt8 | Mouth shape |

The keyframes follow the header with no padding between them. In the games' files they are in time order, the first is always shape 0 at time 0, and the last is at the length given in the header.

The first and last times matter. If the first keyframe is not at exactly 0, or the last is not at the header's length (within about 0.001%), the games ignore the whole file and the mouth doesn't move.

## Mouth Shapes

The shapes are the same as in `visemes.2da` ([KotOR](../odyssey-engine/2da/visemes-k1.md), [TSL](../odyssey-engine/2da/visemes-k2.md)), which gives an example word for each.

| Shape | Example word | Sounds |
|-------|--------------|--------|
| 0 | (silence) | None: mouth at rest |
| 1 | **Ea**t | "ee" |
| 2 | **I**f | Short vowels: "i", "e", "uh" |
| 3 | **O**x | "ah" |
| 4 | **Oa**t | "oh" |
| 5 | **W**et | "w", "oo" |
| 6 | **S**i**z**e | "s", "z" |
| 7 | **Ch**ur**ch** | "ch", "sh", "j" |
| 8 | **F**a**v**e | "f", "v" |
| 9 | **Th**ough | "th" |
| 10 | **T**ol**d** | "t", "d", "l" |
| 11 | **B**u**mp** | "b", "m", "p" |
| 12 | **N**ew | "n", "ng" |
| 13 | **R**oar | "r" |
| 14 | **C**a**g**e | "k", "g" |
| 15 | **Ear**th | "er" |

## Lip Delay

In TSL, `Lip Delay` in the `[Sound Options]` section of `swkotor2.ini` shifts all lip sync. It is a number of seconds added to every keyframe's time except the last. The game reads it once, the first time a character speaks. KotOR has no such setting.

## Example

```python
import struct


def read_lip(data):
    if data[:8] != b"LIP V1.0":
        raise ValueError("not a LIP file")
    length, count = struct.unpack_from("<fI", data, 8)
    frames = [struct.unpack_from("<fB", data, 16 + 5 * i) for i in range(count)]
    return length, frames


def write_lip(length, frames):
    data = b"LIP V1.0" + struct.pack("<fI", length, len(frames))
    return data + b"".join(struct.pack("<fB", t, shape) for t, shape in frames)
```

In C, don't read the keyframes into an array of structs unless the struct is packed. Compilers normally pad a float and a byte to 8 bytes, but a keyframe is 5.
