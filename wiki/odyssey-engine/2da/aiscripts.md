# aiscripts.2da

The combat behaviours a party member can be set to. `aistate` is the number of the behaviour and the string references give its name and description.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 3 | 4 | [Full table](aiscripts-k1.md) |
| KotOR II | 5 | 3 | [Full table](aiscripts-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `label` | Both | Text, such as `DEFAULT` |
| `name_strref` | Both | String reference |
| `description_strref` | KotOR | String reference |
| `aistate` | Both | Whole number, 0 to 13 |
