# soundprovider.2da

Sound systems and whether each one supports environmental effects and hardware mixing.

KotOR II does not appear to use this table. Its name is not in the game program or in any table that the program loads.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 5 | 4 | [Full table](soundprovider-k1.md) |
| KotOR II | 5 | 4 | [Full table](soundprovider-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `provider` | Text, such as `DirectSound3D Hardware Support` |
| `eax` | Whole number, 0 to 3 |
| `hardware` | `0` or `1` |
| `2d3dbias` | Number, 1 to 1.5 |
