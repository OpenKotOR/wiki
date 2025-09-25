# LIP (Lip Sync)

LIP files are used in *Star Wars: Knights of the Old Republic* (KotOR) to synchronize character lip movements with spoken dialogue. These files contain keyframe data that defines mouth shapes (visemes) at specific timestamps, creating realistic lip-sync animation during conversations.

## Overview

LIP files work in conjunction with WAV audio files to create synchronized speech animations. The format stores timing information and viseme codes that correspond to phonetic sounds, allowing the game engine to animate character mouths realistically during dialogue.

## File Structure

### Header (16 bytes)
| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00   | 4    | Char[4] | File signature ("LIP ") |
| 0x04   | 4    | Char[4] | Version string ("V1.0") |
| 0x08   | 4    | Float32 | Duration in seconds |
| 0x0C   | 4    | UInt32 | Number of keyframes |

### Keyframe Data
Each keyframe is 5 bytes and defines a mouth shape at a specific time:

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00   | 4    | Float32 | Time in seconds |
| 0x04   | 1    | UInt8 | Viseme shape code |

**Total size per keyframe**: 5 bytes

## Viseme Codes

The viseme codes correspond to specific phonetic sounds and mouth shapes:

| Code | Viseme | Description | Phonetic Sounds |
|------|--------|-------------|-----------------|
| 0x00 | EE     | Closed mouth, lips slightly parted | "ee", "i" |
| 0x01 | EH     | Mouth slightly open, tongue down | "eh", "e" |
| 0x02 | SCHWA  | Neutral mouth position | "uh", "a" (unstressed) |
| 0x03 | AH     | Mouth open, tongue low | "ah", "a" (stressed) |
| 0x04 | OH     | Mouth rounded, lips forward | "oh", "o" |
| 0x05 | OOH    | Mouth very rounded, lips pursed | "oo", "u" |
| 0x06 | Y      | Mouth slightly open, tongue up | "y", "j" |
| 0x07 | S/TS   | Teeth together, tongue behind teeth | "s", "ts", "z" |
| 0x08 | F/V    | Lower lip against upper teeth | "f", "v" |
| 0x09 | N/NG   | Tongue against roof of mouth | "n", "ng" |
| 0x0A | TH     | Tongue between teeth | "th" |
| 0x0B | M/P/B  | Lips closed | "m", "p", "b" |
| 0x0C | T/D    | Tongue against alveolar ridge | "t", "d" |
| 0x0D | J/SH   | Tongue raised, lips rounded | "j", "sh", "ch" |
| 0x0E | L/R    | Tongue tip up, mouth open | "l", "r" |
| 0x0F | K/G    | Tongue back, mouth open | "k", "g" |

## File Layout

```
Offset 0x0000: Header (16 bytes)
  - File signature: "LIP "
  - Version: "V1.0"
  - Duration: Float32
  - Entry count: UInt32

Offset 0x0010: Keyframe 0 (5 bytes)
  - Time: Float32
  - Viseme: UInt8

Offset 0x0015: Keyframe 1 (5 bytes)
  - Time: Float32
  - Viseme: UInt8

... (continues for all keyframes)

Offset 0x????: End of file
```

## Usage in KotOR

### Dialogue System
- LIP files are referenced by dialogue entries in GFF files
- Each spoken line has an associated LIP file
- Files are loaded when dialogue begins
- Keyframes are processed in real-time during playback

### Character Animation
- Viseme codes control mouth shape blending
- Smooth transitions between keyframes
- Synchronized with audio playback
- Applied to character models during conversations

### File Naming Convention
- LIP files typically match their corresponding WAV files
- Example: `dialog_001.wav` → `dialog_001.lip`
- Stored in the same directory as audio files

## Implementation Guidelines

### Reading LIP Files

```c
typedef struct {
    char signature[4];      // "LIP "
    char version[4];        // "V1.0"
    float duration;         // Duration in seconds
    uint32_t entry_count;   // Number of keyframes
} LIPHeader;

typedef struct {
    float time;             // Time in seconds
    uint8_t viseme;         // Viseme code
} LIPKeyframe;

bool readLIPFile(const char* filename, LIPHeader* header, LIPKeyframe** keyframes) {
    FILE* file = fopen(filename, "rb");
    if (!file) return false;
    
    // Read header
    fread(header, sizeof(LIPHeader), 1, file);
    
    // Validate signature
    if (memcmp(header->signature, "LIP ", 4) != 0) {
        fclose(file);
        return false;
    }
    
    // Allocate keyframes
    *keyframes = malloc(header->entry_count * sizeof(LIPKeyframe));
    
    // Read keyframes
    fread(*keyframes, sizeof(LIPKeyframe), header->entry_count, file);
    
    fclose(file);
    return true;
}
```

### Writing LIP Files

```c
bool writeLIPFile(const char* filename, const LIPHeader* header, const LIPKeyframe* keyframes) {
    FILE* file = fopen(filename, "wb");
    if (!file) return false;
    
    // Write header
    fwrite(header, sizeof(LIPHeader), 1, file);
    
    // Write keyframes
    fwrite(keyframes, sizeof(LIPKeyframe), header->entry_count, file);
    
    fclose(file);
    return true;
}
```

---

*This documentation is part of the OpenKotOR project, dedicated to preserving and documenting the technical aspects of the Knights of the Old Republic games.*
