# sounddefaultstim.2da

Default timing settings for placed sounds.

Neither game appears to use this table. Its name is not in the game program or in any table that the program loads.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 5 | 8 | [Full table](sounddefaultstim-k1.md) |
| KotOR II | 5 | 8 | [Full table](sounddefaultstim-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `Looping` |
| `looping` | `0` or `1` |
| `continuous` | `0` or `1` |
| `random` | `0` or `1` |
| `interval` | Whole number, 0 to 25000 |
| `intervalvar` | Whole number, 0 to 5000 |
| `pitchvar` | Number, 0 to 0.1 |
| `volumevar` | Always `0` |
