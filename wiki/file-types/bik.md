# BIK (Video)

BIK files are the movies in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). They use Bink, a video format made by RAD Game Tools. The games play them with the `binkw32.dll` library, so this page covers how the games use the files rather than how the video is encoded.

## Files

The movies are loose files in the `movies` folder.

| | KotOR | TSL |
|---|-------|-----|
| Movies | 61 | 67 |
| Most common size | 640 × 272 | 1600 × 680 |
| Other sizes | 640 × 360, 640 × 480 | 640 × 272, 640 × 480, 800 × 600, 1280 × 720, 1600 × 1200 |
| Frames per second | 29.97 | About 30 for most |
| Sound | 44,100 Hz for most | 48,000 Hz for most |

Every movie has one sound track, except `legal.bik`, which has none in either game.

## File Structure

All values are little-endian. Every file starts with the signature `BIKi`.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Char[4] | `BIKi` |
| 0x04 | 4 | UInt32 | File size, less 8 bytes |
| 0x08 | 4 | UInt32 | Number of frames |
| 0x0C | 4 | UInt32 | Size of the largest frame in bytes |
| 0x10 | 4 | UInt32 | Number of frames again |
| 0x14 | 4 | UInt32 | Width in pixels |
| 0x18 | 4 | UInt32 | Height in pixels |
| 0x1C | 4 | UInt32 | Frame rate, top number |
| 0x20 | 4 | UInt32 | Frame rate, bottom number |
| 0x24 | 4 | UInt32 | Video flags |
| 0x28 | 4 | UInt32 | Number of sound tracks |

Divide the top number by the bottom number to get frames per second. For example, 2997 and 100 give 29.97.

If there are sound tracks, 4 bytes for each one come next, followed by the sample rate (UInt16) and flags (UInt16) of each one.

## How Movies Are Played

### Finding the File

A movie is named without its extension. The games look in these places, in order:

1. TSL only: a `movies` folder inside each folder of installed mods
2. The `movies` folder
3. The `movies` folder of each downloaded content folder, `LIVE1` to `LIVE6`

A name that contains a full stop is used as a path as it is.

### On Screen

The picture is scaled to the width of the window, keeps its shape and is centred. Its volume comes from `Movie Volume` in the [settings file](ini.md), and it is silent if sound is turned off.

`Esc` or a left click skips the movie. If `Reverse Mouse Buttons` is on, it's a right click instead. If the player switches to another window, TSL pauses the movie, while KotOR stops it and starts the queue again.

Setting `Disable Movies` to `1` under `[Game Options]` turns off all movies.

### From Scripts

| Function | What it does |
|----------|--------------|
| `PlayMovie` | Plays one movie |
| `QueueMovie` | Adds a movie to the queue, and says whether the player can skip it |
| `PlayMovieQueue` | Plays the queue, and says whether each movie is skipped on its own |
| `IsMoviePlaying` | Says whether a movie is playing |

## Movies Menu

KotOR's main menu has a list of movies to watch again. It's made from the files in the `movies` folder and [movies.2da](../odyssey-engine/2da/movies.md):

- A movie is matched to the row whose label is its file name.
- It's listed if `alwaysshow` is `1` or if the player has seen it. `credits` is always first.
- Its name comes from `strrefname`. If that is 0, the file name is shown.
- The list is sorted by `order`.

The movies that have been seen are stored under `[Movies Shown]` in the settings file. There is one bit for each row of the table, and only the first 88 rows fit.

## Related Formats

- [INI](ini.md): the settings that affect movies
- [Audio Files](audio-files.md): the other sounds
- [2DA](2da.md): the format of `movies.2da`
