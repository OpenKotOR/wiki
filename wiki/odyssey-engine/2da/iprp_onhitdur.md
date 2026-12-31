# iprp\_onhitdur.2da

Chance and length of effects that happen when a weapon hits. `effectchance` is a percentage and `durationrounds` is in rounds.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 9 | 5 | [Full table](iprp_onhitdur-k1.md) |
| KotOR II | 9 | 5 | [Full table](iprp_onhitdur-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `name` | String reference |
| `label` | Text, such as `25%` |
| `cost` | Always empty |
| `effectchance` | Whole number, 25 to 100 |
| `durationrounds` | Whole number, 2 to 4 |
