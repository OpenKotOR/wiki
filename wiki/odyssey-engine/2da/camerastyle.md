# camerastyle.2da

Camera settings for areas, such as distance, pitch, height and viewing angle. Each area chooses a row with `CameraStyle` in its [ARE](../../file-types/are.md) file.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 9 | 16 | [Full table](camerastyle-k1.md) |
| KotOR II | 9 | 18 | [Full table](camerastyle-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `name` | Both | Text, such as `DEFAULT` |
| `distance` | Both | Number, 1.3 to 100 |
| `pitch` | Both | Whole number, 60 to 83 |
| `height` | Both | Number, 0.15 to 100 |
| `speed` | Both | Always `20` |
| `tiltup` | Both | Whole number, 0 to 10 |
| `tiltdown` | Both | Whole number, -10 to 10 |
| `tiltspeed` | Both | Always `30` |
| `rotation` | Both | Whole number, 90 to 280 |
| `viewangle` | Both | Whole number, 55 to 60 |
| `maxturnrate` | Both | Whole number, 480 to 1500 |
| `minturnrate` | Both | Whole number, 150 to 500 |
| `fl_xbox_tiltspeed` | KotOR II | Always `100` |
| `fl_xbox_rotatespeed` | KotOR II | Whole number, 100 to 180 |
| `fl_pc_tiltspeed` | KotOR II | Always `100` |
| `fl_pc_rotatespeed` | KotOR II | Whole number, 100 to 180 |
| `fl_tiltspeed` | KotOR | Always `12` |
| `fl_rotatespeed` | KotOR | Always `25` |
| `fl_lookup` | Both | Whole number, 15 to 30 |
| `fl_lookdown` | Both | Whole number, 20 to 30 |
