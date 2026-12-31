# weapondischarge.2da

When shots leave the weapon in each attack animation, in milliseconds. The row label is the animation number. Labels with a number in front, such as `56_288`, are for a particular row of [`appearance.2da`](appearance.md).

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 64 | 16 | [Full table](weapondischarge-k1.md) |
| KotOR II | 79 | 16 | [Full table](weapondischarge-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `droid` | `0` or `1`, or empty |
| `shots` | Whole number, 1 to 12 |
| `hits` | Whole number, 1 to 8 |
| `switchmask` | Whole number, 0 to 10101010 |
| `shot1` to `shot12` | Whole number, 0 to 1367 |
