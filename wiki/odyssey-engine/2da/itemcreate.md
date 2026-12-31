# itemcreate.2da

Items that can be made at a workbench. `skill` is the skill level needed and `base_skill` is the skill used, as a row of [`skills.2da`](skills.md).

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR II | 209 | 8 | [Full table](itemcreate-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `u_r_targ_01` |
| `skill` | Whole number, 1 to 32 |
| `group` | Whole number, 0 to 4 |
| `level` | Always `0` |
| `align` | Always `0` |
| `base_skill` | Whole number, 0 to 7 |
| `dunno` | Always `0` |
| `overridetag` | Text, such as `K_COMPUTER_SPIKE` |
