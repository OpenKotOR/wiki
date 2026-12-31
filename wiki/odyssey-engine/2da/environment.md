# environment.2da

Lighting, wind, weather and fog presets for areas.

Neither game appears to use this table. Its name is not in the game program or in any table that the program loads.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 24 | 42 | [Full table](environment-k1.md) |
| KotOR II | 24 | 42 | [Full table](environment-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `ExteriorClear` |
| `strref` | Always empty |
| `daynight` | Text, such as `cycle` |
| `light_amb_red` | Whole number, 0 to 128 |
| `light_amb_green` | Whole number, 0 to 128 |
| `light_amb_blue` | Whole number, 0 to 128 |
| `light_diff_red` | Whole number, 0 to 255 |
| `light_diff_green` | Whole number, 0 to 255 |
| `light_diff_blue` | Whole number, 0 to 255 |
| `light_shadows` | `0` or `1` |
| `dark_amb_red` | Whole number, 0 to 70 |
| `dark_amb_green` | Whole number, 0 to 67 |
| `dark_amb_blue` | Whole number, 0 to 219 |
| `dark_diff_red` | Whole number, 0 to 255 |
| `dark_diff_green` | Whole number, 0 to 170 |
| `dark_diff_blue` | Whole number, 0 to 200 |
| `dark_shadows` | `0` or `1` |
| `light_fog_red` | Whole number, 0 to 187 |
| `light_fog_green` | Whole number, 0 to 187 |
| `light_fog_blue` | Whole number, 0 to 187 |
| `dark_fog_red` | Whole number, 0 to 180 |
| `dark_fog_green` | Whole number, 0 to 175 |
| `dark_fog_blue` | Whole number, 0 to 185 |
| `light_fog` | Whole number, 0 to 15 |
| `dark_fog` | Whole number, 0 to 30 |
| `main1_color1` | Whole number, 0 to 31 |
| `main1_color2` | Whole number, 0 to 16 |
| `main1_color3` | Always `0` |
| `main1_color4` | Always `0` |
| `main2_color1` | Whole number, 0 to 31 |
| `main2_color2` | Whole number, 0 to 13 |
| `main2_color3` | Whole number, 0 to 2 |
| `main2_color4` | Always `0` |
| `secondary_color1` | Whole number, 0 to 12 |
| `secondary_color2` | Whole number, 0 to 12 |
| `secondary_color3` | Whole number, 0 to 8 |
| `secondary_color4` | Whole number, 0 to 8 |
| `wind` | Whole number, 0 to 2 |
| `snow` | Whole number, 0 to 100 |
| `rain` | Whole number, 0 to 100 |
| `lightning` | Whole number, 0 to 50 |
| `shadow_alpha` | Number, 0 to 0.6 |
