# encdifficulty.2da

Difficulty levels for [encounters](../../file-types/ute.md). `value` is the difficulty number. KotOR adds it to the level it uses to choose creatures, and TSL doesn't use it.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 5 | 3 | [Full table](encdifficulty-k1.md) |
| KotOR II | 5 | 3 | [Full table](encdifficulty-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `VeryEasy` |
| `strref` | String reference |
| `value` | Whole number, 0 to 9 |
