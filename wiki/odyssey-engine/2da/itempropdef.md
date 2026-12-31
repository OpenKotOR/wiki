# itempropdef.2da

Every item property, with its name and the tables that hold its subtypes and values. The properties of an [item](../../file-types/uti.md) refer to it by row number.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 60 | 8 | [Full table](itempropdef-k1.md) |
| KotOR II | 70 | 8 | [Full table](itempropdef-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `name` | String reference |
| `label` | Text, such as `Ability` |
| `subtyperesref` | Text, such as `IPRP_ABILITIES` |
| `cost` | Number, 0 to 6.1 |
| `costtableresref` | Whole number, 0 to 26 |
| `param1resref` | Whole number, 0 to 9 |
| `gamestrref` | Always empty |
| `description` | Always empty |
