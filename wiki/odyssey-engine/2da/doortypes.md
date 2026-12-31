# doortypes.2da

Door models that belong to a particular tileset. For the doors used by most areas, see [`genericdoors.2da`](genericdoors.md).

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 69 | 8 | [Full table](doortypes-k1.md) |
| KotOR II | 69 | 8 | [Full table](doortypes-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `Generic` |
| `model` | Text, such as `TTR_UDoor_01` |
| `tileset` | Text, such as `TTR01` |
| `templateresref` | Text, such as `nw_door_ttr_01` |
| `stringrefgame` | String reference |
| `blocksight` | `0` or `1`, or empty |
| `visiblemodel` | `0` or `1`, or empty |
| `soundapptype` | Whole number, 0 to 11 |
