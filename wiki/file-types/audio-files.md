# Audio Files

KotOR uses several audio file formats for music, sound effects, and voice acting. The games employ a unique obfuscation technique where audio files are wrapped with fake headers to prevent external audio tools from playing them directly.

## Supported Audio Formats

### WAV (Waveform Audio File Format)
- **File Extension**: `.wav`
- **Usage**: Sound effects, music, voice acting
- **Encoding**: PCM, ADPCM, or compressed formats
- **Quality**: Various sample rates and bit depths

### MP3 (MPEG Audio Layer III)
- **File Extension**: `.mp3`
- **Usage**: Music tracks, compressed audio
- **Encoding**: MPEG-1 Audio Layer III
- **Quality**: Variable bitrate compression

## File Obfuscation

KotOR audio files use fake headers to prevent external playback while maintaining compatibility with the game engine.

### Fake Header Detection

The game engine checks for specific header patterns to identify and skip fake data:

```c
// Header pattern constants
#define FAKE_WAV_HEADER    0xC460F3FF  // 0xFF, 0xF3, 0x60, 0xC4 (little-endian)
#define RIFF_HEADER        0x46464952  // 0x52, 0x49, 0x46, 0x46 ("RIFF")
```

### Obfuscation Methods

#### Method 1: Fake WAV Header
- **Pattern**: `0xFF, 0xF3, 0x60, 0xC4`
- **Fake Data Size**: 470 bytes
- **Real Data**: Starts after fake header
- **File Type**: WAV files with fake MP3-like header

#### Method 2: Fake RIFF Header
- **Pattern**: `0x52, 0x49, 0x46, 0x46` ("RIFF")
- **RIFF Size**: 50 bytes (indicates fake header)
- **Fake Data Size**: 58 bytes
- **Real Data**: MP3 data starts after fake RIFF header

## File Structure

### Obfuscated WAV File
```
Offset 0x0000: Fake Header (470 bytes)
Offset 0x01D6: Real WAV Header
Offset 0x????: WAV Audio Data
```

### Obfuscated MP3 File
```
Offset 0x0000: Fake RIFF Header (58 bytes)
Offset 0x003A: Real MP3 Data
```

## Processing Algorithm

### Header Detection and Removal

```c
typedef enum {
    AUDIO_TYPE_WAV,
    AUDIO_TYPE_MP3,
    AUDIO_TYPE_UNKNOWN
} AudioType;

typedef struct {
    uint8_t* data;
    size_t size;
    AudioType type;
    size_t real_data_offset;
} AudioFile;

AudioType detectAudioType(uint8_t* data, size_t size) {
    if (size < 8) return AUDIO_TYPE_UNKNOWN;
    
    // Read first 4 bytes
    uint32_t header = *(uint32_t*)data;
    uint32_t riff_size = *(uint32_t*)(data + 4);
    
    // Check for fake WAV header (0xFF, 0xF3, 0x60, 0xC4)
    if (header == 0xC460F3FF) {
        return AUDIO_TYPE_WAV;  // Skip 470 bytes
    }
    
    // Check for RIFF header (0x52, 0x49, 0x46, 0x46)
    if (header == 0x46464952) {
        if (riff_size == 50) {
            return AUDIO_TYPE_MP3;  // Skip 58 bytes
        } else {
            return AUDIO_TYPE_WAV;  // Real WAV file
        }
    }
    
    // Check for MP3 headers
    if ((data[0] == 0x49 && data[1] == 0x44 && data[2] == 0x33) ||  // ID3
        (data[0] == 0xFF && data[1] == 0xFB) ||                      // MP3 sync
        (header == 0x454D414C)) {                                    // LAME
        return AUDIO_TYPE_MP3;
    }
    
    return AUDIO_TYPE_UNKNOWN;
}

void processAudioFile(AudioFile* file) {
    file->type = detectAudioType(file->data, file->size);
    
    switch (file->type) {
        case AUDIO_TYPE_WAV:
            file->real_data_offset = 470;  // Skip fake header
            break;
        case AUDIO_TYPE_MP3:
            file->real_data_offset = 58;   // Skip fake RIFF header
            break;
        default:
            file->real_data_offset = 0;    // No fake header
            break;
    }
}
```

## Audio File Types

### Music Files
- **Location**: `StreamMusic/` directory
- **Format**: Usually MP3 with fake headers
- **Naming**: Descriptive names (e.g., `mus_maintheme.mp3`)
- **Usage**: Background music, ambient sounds

### Sound Effects
- **Location**: `StreamSounds/` directory
- **Format**: Usually WAV with fake headers
- **Naming**: Effect names (e.g., `snd_lightsaber.wav`)
- **Usage**: UI sounds, weapon effects, environmental audio

### Voice Acting
- **Location**: `StreamWaves/` directory
- **Format**: WAV with fake headers
- **Naming**: Dialogue identifiers
- **Usage**: Character speech, cutscene audio

## Implementation Guidelines

### Reading Obfuscated Audio Files

1. **Read First 4 Bytes**: Check for known header patterns
2. **Read RIFF Size**: If RIFF header, check size field
3. **Determine File Type**: Based on header analysis
4. **Skip Fake Data**: Remove appropriate number of bytes
5. **Process Real Data**: Handle as normal audio file

## Technical Notes

- **Endianness**: All multi-byte values are little-endian
- **Byte Alignment**: Maintain proper alignment for audio data
- **Memory Management**: Handle large audio files efficiently
- **Streaming**: Support for streaming large audio files

---

*This documentation is part of the OpenKotOR project, dedicated to preserving and documenting the technical aspects of the Knights of the Old Republic games.*

