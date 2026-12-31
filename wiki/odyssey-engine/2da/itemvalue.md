# itemvalue.2da

Highest price of an item that a character can use at each level. The game uses it to find the lowest level at which an item can be equipped.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 60 | 4 | [Full table](itemvalue-k1.md) |
| KotOR II | 60 | 4 | [Full table](itemvalue-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Whole number, 1 to 60 |
| `desiredtreasure` | Always `0` |
| `maxsingleitemvalue` | Always `13500000` |
| `totalvaluefilter` | Always `13500000` |
