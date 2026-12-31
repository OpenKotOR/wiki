# iprp\_damagecost.2da

Amounts of damage for item properties, as a fixed number or as dice.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 11 | 7 | [Full table](iprp_damagecost-k1.md) |
| KotOR II | 15 | 7 | [Full table](iprp_damagecost-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `name` | String reference |
| `label` | Text or number, such as `Random` |
| `cost` | Number, 0 to 1 |
| `numdice` | Whole number, 1 to 2 |
| `die` | Whole number, 3 to 12 |
| `rank` | Whole number, 1 to 14 |
| `gamestring` | Always empty |
