# forceshields.2da

Energy shields, with their visual effects, the damage types they block and how much they absorb.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 19 | 20 | [Full table](forceshields-k1.md) |
| KotOR II | 21 | 20 | [Full table](forceshields-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `SHIELD_DROID_ENERGY_1` |
| `visualeffectdef` | Whole number, 2040 to 2060 |
| `defaultradius` | Always `-1` |
| `damageflags` | Whole number, 7 to 16383 |
| `vulnerflags` | Always `2048` |
| `resistance` | Always `300` |
| `amount` | Whole number, 20 to 400 |
| `permanent` | Always `0` |
| `appearance_01` | `60` or empty |
| `visualeffect_01` | Whole number, 2032 to 2062 |
| `radius_01` | Number, 1.5 to 2.5 |
| `appearance_02` | `61` or empty |
| `visualeffect_02` | Whole number, 2034 to 2058 |
| `radius_02` | `1` or empty |
| `appearance_03` | `59` or empty |
| `visualeffect_03` | Whole number, 2035 to 2059 |
| `radius_03` | `2.5` or empty |
| `appearance_04` | `65` or empty |
| `visualeffect_04` | Whole number, 2034 to 2064 |
| `radius_04` | `1.5` or empty |
