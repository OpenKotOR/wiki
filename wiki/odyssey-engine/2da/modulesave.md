# modulesave.2da

Settings for saving each module, such as whether it goes into saved games and whether the game saves when the player enters.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 123 | 6 | [Full table](modulesave-k1.md) |
| KotOR II | 90 | 6 | [Full table](modulesave-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `modulename` | Text, such as `danm13` |
| `includeinsave` | `0` or `1` |
| `autosaveonenter` | Text, such as `force` |
| `areaname` | Text or number, such as `XXXXX` |
| `savegroup` | Whole number, 1 to 99 |
| `deletesavegrouponenter` | Whole number, 1 to 99 |
