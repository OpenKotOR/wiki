# poison.2da

Poisons, with their saving throw, length, time between doses and damage to each ability.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 6 | 14 | [Full table](poison-k1.md) |
| KotOR II | 13 | 14 | [Full table](poison-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `POISON_ABILITY_SCORE_MILD` |
| `dc_save` | Whole number, 15 to 100 |
| `duration` | Whole number, 12 to 72 |
| `period` | Whole number, 2 to 12 |
| `dam_hp` | Whole number, 0 to 25 |
| `dam_fp` | Always `0` |
| `dam_str` | `0` or `1` |
| `dam_dex` | `0` or `1` |
| `dam_con` | `0` or `1` |
| `dam_int` | `0` or `1` |
| `dam_wis` | `0` or `1` |
| `dam_chr` | `0` or `1` |
| `name` | String reference |
| `abil_dur` | Whole number, 60 to 100 |
