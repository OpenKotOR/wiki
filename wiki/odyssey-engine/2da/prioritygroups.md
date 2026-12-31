# prioritygroups.2da

Groups of sounds, with their volume, distances and how many can play at once. When too many sounds are playing, groups with a lower `priority` number are kept. For the rows that placed sounds use, see [UTS](../../file-types/uts.md#priority-groups).

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 27 | 9 | [Full table](prioritygroups-k1.md) |
| KotOR II | 27 | 12 | [Full table](prioritygroups-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `label` | Both | Text, such as `Unmaskable_Sound` |
| `priority` | Both | Whole number, 0 to 255 |
| `volume_pc` | KotOR II | Whole number, 55 to 120 |
| `volume_xbox` | KotOR II | Whole number, 55 to 120 |
| `volume` | KotOR | Whole number, 60 to 127 |
| `maxplaying` | Both | Whole number, 1 to 30 |
| `interrupt` | Both | `0` or `1`, or empty |
| `fadetime` | Both | Whole number, 0 to 1000 |
| `maxvolumedist_pc` | KotOR II | Whole number, 3 to 100 |
| `minvolumedist_pc` | KotOR II | Whole number, 10 to 300 |
| `maxvolumedist_xbox` | KotOR II | Whole number, 3 to 100 |
| `minvolumedist_xbox` | KotOR II | Whole number, 10 to 300 |
| `maxvolumedist` | KotOR | Whole number, 3 to 100 |
| `minvolumedist` | KotOR | Whole number, 8 to 300 |
| `playbackvariance` | Both | Number, 0 to 0.3 |
