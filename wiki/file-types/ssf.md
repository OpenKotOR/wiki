# SSF (Sound Set File)

An SSF file lists the sounds a creature makes in set situations, such as attacking, taking damage or being selected. Each slot holds a string reference into [`dialog.tlk`](tlk.md), and the talk table entry names the sound file.

`soundset.2da` ([KotOR](../odyssey-engine/2da/soundset-k1.md), [TSL](../odyssey-engine/2da/soundset-k2.md)) lists the sound sets that creatures can use. All values are little-endian.

## File Structure

### Header (12 bytes)

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | File type, `SSF ` |
| 0x04 | 4 | Version, `V1.1` |
| 0x08 | 4 | Offset to the entries, always 12 |

### Entries

One 32-bit string reference for each slot, or -1 (0xFFFFFFFF) for no sound.

There is no entry count in the file. Most files have 40 entries (172 bytes), and some in KotOR have 49 (208 bytes). Work out the count from the file size: `(size - 12) / 4`.

Slots 0–27 are used. The slots after that are empty in every TSL file and in nearly every KotOR file.

| Slot | Name | Played when |
|------|------|-------------|
| 0 | BATTLE_CRY_1 | Battle cry |
| 1 | BATTLE_CRY_2 | Battle cry |
| 2 | BATTLE_CRY_3 | Battle cry |
| 3 | BATTLE_CRY_4 | Battle cry |
| 4 | BATTLE_CRY_5 | Battle cry |
| 5 | BATTLE_CRY_6 | Battle cry |
| 6 | SELECT_1 | The character is selected |
| 7 | SELECT_2 | The character is selected |
| 8 | SELECT_3 | The character is selected |
| 9 | ATTACK_1 | Attack grunt |
| 10 | ATTACK_2 | Attack grunt |
| 11 | ATTACK_3 | Attack grunt |
| 12 | PAIN_1 | The creature is hurt |
| 13 | PAIN_2 | The creature is hurt |
| 14 | LOW_HEALTH | Health is low |
| 15 | DEAD | The creature dies |
| 16 | CRITICAL_HIT | Critical hit |
| 17 | TARGET_IMMUNE | The target is immune |
| 18 | LAY_MINE | Laying a mine |
| 19 | DISARM_MINE | Disarming a mine |
| 20 | STEALTH | Entering stealth |
| 21 | SEARCH | Searching |
| 22 | UNLOCK | Starting to open a lock |
| 23 | UNLOCK_FAIL | Failing to open a lock |
| 24 | UNLOCK_SUCCESS | Opening a lock |
| 25 | SOLO_MODE | Leaving the party (solo mode) |
| 26 | PARTY_MODE | Rejoining the party |
| 27 | POISONED | Poisoned |

Most creatures use only the battle cry, attack, pain and death slots. The rest are mainly for party members.

## Example

```python
import struct


def read_ssf(data):
    if data[:8] != b"SSF V1.1":
        raise ValueError("not an SSF file")
    (start,) = struct.unpack_from("<I", data, 8)
    count = (len(data) - start) // 4
    return struct.unpack_from(f"<{count}i", data, start)
```

## Modding Notes

- To give a creature new sounds, add entries to `dialog.tlk` that name the sound files, put those StrRefs in an SSF, and add a row for it to `soundset.2da`.
- Keep the number of entries at 40, with -1 in the slots you don't use.
