# areaeffects.2da

Shapes, sizes and scripts for areas created by spells such as Blade Barrier.

KotOR does not appear to use this table. Its name is not in the game program or in any table that the program loads.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 3 | 9 | [Full table](areaeffects-k1.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `Blade_Barrier` |
| `id` | Whole number, 0 to 2 |
| `shape` | Text, such as `C` |
| `radius` | `2` or empty |
| `width` | `1` or empty |
| `length` | `10` or empty |
| `onenter` | Text, such as `s_BladeBar00` |
| `heartbeat` | Text, such as `s_BladeBar01` |
| `onexit` | Text, such as `s_BladeBar02` |
