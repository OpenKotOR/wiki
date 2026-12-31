# keymap.2da

Actions the player can assign keys to, with their default keys and the parts of the game in which they work.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 79 | 22 | [Full table](keymap-k1.md) |
| KotOR II | 81 | 23 | [Full table](keymap-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `disabled` | Both | `0` or `1` |
| `actionstrref` | Both | Text or number, such as `*****` |
| `descstrref` | Both | Text or number, such as `*****` |
| `language0` | Both | Whole number, 7 to 90 |
| `character` | Both | Text, such as `Down` |
| `page` | Both | Whole number, 0 to 2 |
| `sortpos` | Both | Whole number, 10 to 290 |
| `name` | Both | Text, such as `MoveForward` |
| `remappable` | Both | `0` or `1` |
| `forcedisplay` | Both | `0` or `1` |
| `icpc` | Both | `0` or `1` |
| `icminigame` | Both | `0` or `1` |
| `icpcgui` | Both | `0` or `1` |
| `icdialog` | Both | `0` or `1` |
| `icfreelook` | Both | `0` or `1` |
| `icmovie` | Both | Always `0` |
| `repeatable` | Both | `0` or `1` |
| `repeatwait` | Both | `500` or empty |
| `repeatrate` | Both | `60` or empty |
| `scale` | Both | `0` or `1`, or empty |
| `scalemag` | Both | `1` or empty |
| `scaleexp` | Both | `1` or empty |
| `eventtype` | KotOR II | `0` or `1`, or empty |
