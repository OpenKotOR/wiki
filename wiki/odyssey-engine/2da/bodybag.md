# bodybag.2da

What is left behind when a creature dies, or a [placeable](../../file-types/utp.md) is destroyed, and leaves items. `appearance` is a row of [`placeables.2da`](placeables.md).

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 10 | 4 | [Full table](bodybag-k1.md) |
| KotOR II | 10 | 4 | [Full table](bodybag-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `default` |
| `name` | String reference |
| `appearance` | Whole number, 3 to 218 |
| `corpse` | `0` or `1` |
