# diffsettings.2da

Rules that change with the difficulty, such as the smallest and largest damage percentages and whether the player can take critical hits.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 6 | 6 | [Full table](diffsettings-k1.md) |
| KotOR II | 6 | 6 | [Full table](diffsettings-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `name` | Text, such as `NoCriticalOnPC` |
| `dmeasy` | Whole number, 1 to 100 |
| `easy` | Whole number, 1 to 50 |
| `normal` | Whole number, 1 to 100 |
| `hardcore` | `100` or empty |
| `dmplayers` | `200` or empty |
