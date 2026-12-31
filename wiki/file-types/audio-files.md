# Audio Files

*Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) store all of their music, sound effects and voice-over as files with a `.wav` extension. Many of them are not ordinary WAV files: some have extra data at the start, and others are MP3s with a fake WAV header. Most audio programs can't play these until the extra data is removed.

All values are little-endian.

## File Structure

There are three kinds of file. The first bytes show which one it is.

| Kind | How to recognize it | Real audio starts at | Real format |
|------|---------------------|----------------------|-------------|
| Plain WAV | Starts with `RIFF`, and the size at offset 4 is not 50 | 0 | WAV |
| WAV with extra data | Starts with the bytes `FF F3 60 C4` | 470 (0x1D6) | WAV |
| Wrapped MP3 | Starts with `RIFF`, and the size at offset 4 is 50 | 58 (0x3A) | MP3 |

### WAV With Extra Data

| Offset | Size | Description |
|--------|------|-------------|
| 0x000 | 470 | Data that looks like the start of an MP3 file |
| 0x1D6 | Varies | A complete WAV file, starting with `RIFF` |

### Wrapped MP3

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 58 | WAV header with a RIFF size of 50 and a data size of 0 |
| 0x3A | Varies | A complete MP3 file. It may start with an `ID3` tag |

The games find the MP3 by adding 8 to the RIFF size, so other sizes also work. A file whose RIFF size matches its length is not a wrapped MP3.

### BMU

Both games can also load a sound that starts with the 8 bytes `BMU V1.0` followed by an MP3 file. This only works for short sounds that are loaded whole, not for music or voice-over. None of the games' files use it.

## Where the Games Keep Audio

| Contents | KotOR | TSL |
|----------|-------|-----|
| Music and ambient tracks | `streammusic`: both kinds | `StreamMusic`: wrapped MP3 |
| Sound effects and ambient sounds | `streamsounds`: WAV with extra data | `StreamSounds`: WAV with extra data |
| Voice-over | `streamwaves`: wrapped MP3 | `StreamVoice`: wrapped MP3 |
| Short sounds | `data/sounds.bif`: plain WAV | `data/sounds.bif`: plain WAV, with a few exceptions |

### Voice-Over Folders

The games work out the folder of a voice-over file from its name. A file in the wrong folder isn't found.

| Game | File name | Folder | Example |
|------|-----------|--------|---------|
| KotOR | 16 characters, starting with `n` and with no underscore after it | `streamwaves/<characters 2–6>/<characters 7–12>/` | `nm02aaman006007_` is in `streamwaves/m02aa/man006/` |
| KotOR | Any other name | `streamwaves/` | `n_gduros_coml1` |
| TSL | Starts with `gbl`, `avo`, `000` or a number above 0 | `StreamVoice/<first 3 characters>/<the rest, without the last 3>/` | `0013cfd003` is in `StreamVoice/001/3cfd/` |
| TSL | Any other name | `StreamVoice/` | |

See [Voice-Over](dlg.md#voice-over) for how a conversation names its files.

### Sound Formats

- Sound effects are nearly all 16-bit PCM. Most are 22,050 Hz mono.
- The WAV files in KotOR's music folder are mostly 44,100 Hz stereo with IMA ADPCM compression.

## Example

This Python code returns the real audio data and its type:

```python
import struct


def unwrap_audio(data):
    if data[:4] == b"\xff\xf3\x60\xc4":
        return data[470:], "wav"
    if data[:4] == b"RIFF":
        (size,) = struct.unpack_from("<I", data, 4)
        if size == 50:
            return data[58:], "mp3"
        return data, "wav"
    return data, "mp3"
```

## Technical Notes

- Check the start of each file instead of relying on its folder. KotOR's music folder has both kinds of wrapped file.
- When TSL streams a WAV, as it does from `StreamSounds`, it skips the first 470 bytes even if the file starts with `RIFF`. A new sound for that folder needs 470 bytes in front of it. KotOR checks first, so a plain WAV works there.
- [Sound templates](uts.md) play audio files in an area. Looping ones use `streamsounds`, and the others use files like those in `data/sounds.bif`.
- [LIP files](lip.md) hold the mouth movements for voice-over. They have the same name as the audio file.
