# genericdoors.2da

The door models that areas can use. The `GenericType` field of a [door](../../file-types/utd.md) chooses a row.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 65 | 10 | [Full table](genericdoors-k1.md) |
| KotOR II | 124 | 10 | [Full table](genericdoors-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `Wood_strong` |
| `strref` | String reference |
| `modelname` | Text, such as `T_DOOR01` |
| `blocksight` | `0` or `1` |
| `visiblemodel` | `0` or `1` |
| `soundapptype` | Whole number, 0 to 87 |
| `name` | Always empty |
| `preciseuse` | `0` or `1` |
| `nobin` | `0` or `1` |
| `staticanim` | Always empty |
