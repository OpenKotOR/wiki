# disease.2da

Diseases, with their saving throws, incubation time, ability damage and scripts.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 17 | 17 | [Full table](disease-k1.md) |
| KotOR II | 17 | 17 | [Full table](disease-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `Blinding_Sickness` |
| `name` | Always empty |
| `first_save` | Whole number, 12 to 25 |
| `subs_save` | Whole number, 12 to 25 |
| `incu_hours` | Always `1` |
| `dice_1` | Whole number, 1 to 6 |
| `dam_1` | Whole number, 1 to 2 |
| `type_1` | Whole number, 0 to 4 |
| `dice_2` | Whole number, 1 to 6 |
| `dam_2` | Whole number, 1 to 2 |
| `type_2` | Whole number, 0 to 5 |
| `dice_3` | Whole number, 1 to 6 |
| `dam_3` | Whole number, 1 to 2 |
| `type_3` | Whole number, 2 to 5 |
| `type` | Text, such as `EXTRA` |
| `end_incu_script` | Text, such as `NW_S3_SlaadEgg` |
| `24_hour_script` | Text, such as `NW_S3_BlindSick` |
