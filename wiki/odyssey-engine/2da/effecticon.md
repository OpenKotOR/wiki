# effecticon.2da

Icons shown for effects on a character, with whether each one is good or bad.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 62 | 5 | [Full table](effecticon-k1.md) |
| KotOR II | 114 | 6 | [Full table](effecticon-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `label` | Both | Text, such as `NULL_ICON` |
| `iconresref` | Both | Text, such as `ip_affliction` |
| `good` | Both | `0` or `1`, or empty |
| `description` | Both | Always empty |
| `priority` | Both | Whole number, 2 to 218 |
| `namestrref` | KotOR II | String reference |
