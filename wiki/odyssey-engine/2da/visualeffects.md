# visualeffects.2da

Visual effects that scripts and Force powers can play, with the models and sounds for each one.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 144 | 29 | [Full table](visualeffects-k1.md) |
| KotOR II | 167 | 29 | [Full table](visualeffects-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `VFX_IMP_HEALING_SMALL` |
| `type_fd` | Text, such as `F` |
| `orientwithground` | Always `0` |
| `orientationoff` | `1` or empty |
| `imp_headcon_node` | Text, such as `v_fpush2_imp` |
| `imp_impact_node` | Text, such as `v_heal_imp` |
| `imp_root_s_node` | Always empty |
| `imp_root_m_node` | Text, such as `v_fwhwind_imp` |
| `imp_root_l_node` | Always empty |
| `imp_root_h_node` | Always empty |
| `progfx_impact` | Whole number, 1201 to 1500 |
| `soundimpact` | Text, such as `v_imp_heal` |
| `progfx_duration` | Whole number, 608 to 2001 |
| `soundduration` | Text, such as `v_dur_frcwhirl` |
| `progfx_cessation` | Always empty |
| `soundcessastion` | Text, such as `gen_shieldredoff` |
| `ces_headcon_node` | Always empty |
| `ces_impact_node` | Always empty |
| `ces_root_s_node` | Always empty |
| `ces_root_m_node` | Always empty |
| `ces_root_l_node` | Always empty |
| `ces_root_h_node` | Always empty |
| `shaketype` | Whole number, 1 to 2 |
| `shakedelay` | Always empty |
| `shakeduration` | `1` or empty |
| `lowviolence` | Always empty |
| `lowquality` | Always empty |
| `rumblepattern` | Whole number, 11 to 20 |
| `rumblecutoff` | Whole number, 2 to 30 |
