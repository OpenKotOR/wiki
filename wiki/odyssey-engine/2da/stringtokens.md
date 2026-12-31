# stringtokens.2da

Tokens in dialogue and other text that the game replaces, such as the player's name.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 127 | 8 | [Full table](stringtokens-k1.md) |
| KotOR II | 128 | 8 | [Full table](stringtokens-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `token` | Text, such as `Alignment` |
| `actioncode` | Whole number, 0 to 27 |
| `default` | Whole number, -1 to 284 |
| `strref1` | String reference |
| `strref2` | String reference |
| `strref3` | Always `-1` |
| `strref4` | Always `-1` |
| `category` | `0` or `1`, or empty |
