# rumble.2da

Vibration patterns for a controller. Each row has up to several steps of strength and time for the left and right motors.

Neither game appears to use this table. Its name is not in the game program or in any table that the program loads.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 22 | 32 | [Full table](rumble-k1.md) |
| KotOR II | 22 | 32 | [Full table](rumble-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `LightSaberOn` |
| `looping` | `0` or `1` |
| `lsamples` | Whole number, 0 to 7 |
| `rsamples` | Whole number, 0 to 7 |
| `lmagnitude1` | Number, 0 to 1 |
| `ltime1` | Number, 0 to 5.5 |
| `rmagnitude1` | Number, 0 to 1 |
| `rtime1` | Number, 0 to 2.5 |
| `lmagnitude2` | Number, 0 to 1 |
| `ltime2` | Number, 0.25 to 7 |
| `rmagnitude2` | Number, 0 to 1 |
| `rtime2` | Number, 0.5 to 5 |
| `lmagnitude3` | Number, 0 to 1 |
| `ltime3` | Number, 1 to 7.5 |
| `rmagnitude3` | Number, 0 to 1 |
| `rtime3` | Number, 1 to 4 |
| `lmagnitude4` | Number, 0 to 1 |
| `ltime4` | Number, 1.5 to 10 |
| `rmagnitude4` | Number, 0 to 1 |
| `rtime4` | Number, 1.5 to 10 |
| `lmagnitude5` | Number, 0.3 to 1 |
| `ltime5` | Number, 1.8 to 11.5 |
| `rmagnitude5` | Number, 0.2 to 0.7 |
| `rtime5` | Number, 2.4 to 11.5 |
| `lmagnitude6` | `0` or `1`, or empty |
| `ltime6` | Number, 3.5 to 12 |
| `rmagnitude6` | `0` or `1`, or empty |
| `rtime6` | Number, 3.8 to 12 |
| `lmagnitude7` | Number, 0 to 0.3 |
| `ltime7` | Number, 4 to 4.5 |
| `rmagnitude7` | Number, 0 to 0.3 |
| `rtime7` | Number, 4 to 5.25 |
