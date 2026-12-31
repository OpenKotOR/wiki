# UTS (Sound Template)

A UTS file describes a sound that plays in an area of *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL), such as a humming machine or distant birds. It lists the audio files to play and says how loud they are, how far they carry and how often they play. It is a [GFF](gff.md) file with the type `UTS `.

Both games read the same fields and use them in the same way.

A template doesn't say where the sound is. That comes from the area's [GIT](git.md) file (see [Sounds in Areas](#sounds-in-areas)).

## File Structure

### Identity and Activation

| Field | Type | Description |
|-------|------|-------------|
| `Tag` | CExoString | Tag that scripts use to find the sound |
| `Active` | BYTE | 1 if the sound starts by itself. A script can start a sound that is set to 0 |

### Playing

See [How Sounds Play](#how-sounds-play).

| Field | Type | Description |
|-------|------|-------------|
| `Sounds` | List | Audio files to play. Each entry has one field, `Sound` (ResRef) |
| `Looping` | BYTE | 1 to repeat the first file in the list without a break |
| `Continuous` | BYTE | 1 to start the list again after the last file |
| `Random` | BYTE | 1 to shuffle the list each time it starts again. Needs `Continuous` |
| `Interval` | DWORD | Time to wait between files, in milliseconds |
| `IntervalVrtn` | DWORD | Most that the wait can vary, up or down, in milliseconds |
| `Times` | BYTE | Time of day when the sound can play: 0 uses `Hours`, 1 is day, 2 is night and 3 is always. All the games' templates use 3 |
| `Hours` | DWORD | Hours when the sound can play, if `Times` is 0. The lowest bit is hour 0 |

### Volume and Distance

| Field | Type | Description |
|-------|------|-------------|
| `Volume` | BYTE | Volume, from 0 to 127 |
| `VolumeVrtn` | BYTE | Most that the volume can vary, up or down, each time a file plays. Doesn't affect looping sounds |
| `Positional` | BYTE | 1 if the sound comes from a point in the area. 0 if it is equally loud everywhere |
| `MinDistance` | FLOAT | Distance in meters within which a positional sound is at full volume |
| `MaxDistance` | FLOAT | Distance in meters beyond which a positional sound can't be heard |

### Pitch

See [How Pitch Works](#how-pitch-works).

| Field | Type | Description |
|-------|------|-------------|
| `PitchVariation` | FLOAT | Most that the pitch can vary, from 0 to 1. Normally has no effect |
| `FixedVariance` | FLOAT | Playback speed, from 0.5 to 2. None of the games' templates have this field, and it is 1 if missing |

### Fields That Do Nothing

The games read these three but don't move the sound:

| Field | Type | Description |
|-------|------|-------------|
| `RandomPosition` | BYTE | 1 if the sound was meant to move around at random |
| `RandomRangeX`, `RandomRangeY` | FLOAT | How far it was meant to move |

The games don't read these at all:

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Name of this template. Usually the same as the file name |
| `LocName` | CExoLocString | Name. Empty in all the games' templates |
| `Elevation` | FLOAT | Height above the ground, for the editor |
| `Priority` | BYTE | Row in [`prioritygroups.2da`](../odyssey-engine/2da/prioritygroups.md). The games choose the row themselves (see [Priority Groups](#priority-groups)) |
| `PaletteID` | BYTE | Place in the editor's palette |
| `Comment` | CExoString | Designer's note |

## How Sounds Play

| `Looping` | `Continuous` | `Random` | What happens |
|-----------|--------------|----------|--------------|
| 1 | Ignored | Ignored | Repeats the first file without a break. The other files are never used |
| 0 | 0 | Ignored | Plays each file once, in order, then stops |
| 0 | 1 | 0 | Plays the files in order, over and over |
| 0 | 1 | 1 | Plays the files in order once, then shuffles them each time it starts again |

A shuffled sound plays every file once before it shuffles again. It always begins with the first file in the list, because the first pass isn't shuffled.

When `Looping` is 0, the wait set by `Interval` starts after each file ends. There is also a wait before the first file, unless a script started the sound. `Interval` does nothing when `Looping` is 1.

### Where the Audio Files Come From

| `Looping` | The game looks in |
|-----------|-------------------|
| 1 | The `streamsounds` folder |
| 0 | The game's resources, such as `data/sounds.bif` and the `override` folder. It doesn't look in `streamsounds` |

A file in the wrong place doesn't play. If a file is missing from a list of several, the game skips it and carries on with the others. See [Audio Files](audio-files.md) for the formats.

A positional sound with `Looping` set to 0 needs mono files. A stereo file plays silently.

## How Pitch Works

`PitchVariation` has no effect in the games' templates, although 373 of KotOR's 592 and 400 of TSL's 1,104 set it. The game applies it just before each file plays, then applies `FixedVariance`, which cancels it. Only a `FixedVariance` below 0.5 or above 2 is ignored, which lets `PitchVariation` work.

With `FixedVariance` set to 0, for example, a `PitchVariation` of 0.2 would play each file up to 20% faster or up to 10% slower.

Neither field affects looping sounds.

## Priority Groups

The game picks a row of [`prioritygroups.2da`](../odyssey-engine/2da/prioritygroups.md) for each sound:

| `Looping` | `Positional` | Row |
|-----------|--------------|-----|
| 1 | 0 | 4, `Looping_AreaWide_Ambients` |
| 1 | 1 | 5, `Looping_Positional_Ambients` |
| 0 | 0 | 21, `Single_Shot_Global` |
| 0 | 1 | 22, `Single_Shot_Positional` |

The row limits how many sounds of that kind can play at once. Its volume is also applied on top of the template's `Volume`: 127 leaves the sound as it is, and a lower value makes it quieter. The template's distances replace the ones in the row.

## Scripts

A sound has no scripts of its own, but other scripts can control it:

| Function | What it does |
|----------|--------------|
| `SoundObjectPlay` | Starts the sound, from the first file in the list |
| `SoundObjectStop` | Stops the sound |
| `SoundObjectFadeAndStop` | Fades out a looping sound over a number of seconds. Other sounds stop at once |
| `SoundObjectGetVolume`, `SoundObjectSetVolume` | Volume, from 0 to 127 |
| `SoundObjectSetPosition` | Moves the sound. See [Technical Notes](#technical-notes) |
| `SoundObjectGetPitchVariance`, `SoundObjectSetPitchVariance` | `PitchVariation` |
| `SoundObjectGetFixedVariance`, `SoundObjectSetFixedVariance` | `FixedVariance` |

## Sounds in Areas

The `SoundList` in an area's GIT file places the sounds:

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Template to use |
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position. `ZPosition` is the real height of the sound, so the template's `Elevation` isn't added to it |
| `GeneratedType` | DWORD | Always 0. The games read it but don't use it |

If the template is missing, the game leaves the sound out.

## Technical Notes

- `SoundObjectSetPosition` puts the sound too high. The game adds the sound's original height to the new one, so moving a sound that was placed at a height of 2 to a height of 5 puts it at 7. Subtract the original height first. The game saves the position without this mistake, so the sound's height changes after loading a save.
- A sound that plays its list once and stops is still saved as active, so it plays again when the save is loaded. To prevent this, turn it off with `SoundObjectStop`.
- If `Looping` is 0 but `Continuous` is 1, and there is one file, no `Interval` and no `RandomPosition`, the game loops the file without a break. It still looks for the file in the game's resources, not in `streamsounds`.
- A few of the games' templates use files from the wrong place. KotOR's `largefan`, for example, has `Looping` set to 0, but its file is only in `streamsounds`.
