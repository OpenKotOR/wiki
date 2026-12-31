# ambientmusic.2da

Music tracks that an area can play. `resource` is the sound file and the stingers are short pieces played when a fight ends.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 49 | 5 | [Full table](ambientmusic-k1.md) |
| KotOR II | 59 | 5 | [Full table](ambientmusic-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `description` | String reference |
| `resource` | Text, such as `mus_gui_start` |
| `stinger1` | Text, such as `mus_sbat_tarisup` |
| `stinger2` | Always empty |
| `stinger3` | Always empty |
