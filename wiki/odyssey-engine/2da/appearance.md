# appearance.2da

The appearance of every creature, including its model, textures, size, speed and sounds. Creatures refer to it by row number.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 509 | 80 | [Full table](appearance-k1.md) |
| KotOR II | 671 | 94 | [Full table](appearance-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `label` | Both | Text, such as `Test` |
| `string_ref` | Both | String reference |
| `race` | Both | Text, such as `PMBTest` |
| `walkdist` | Both | Number, 0 to 15 |
| `rundist` | Both | Number, 0 to 20 |
| `driveanimwalk` | Both | Number, 0 to 5 |
| `driveanimrun_pc` | KotOR II | Number, 0 to 10 |
| `driveanimrun_xbox` | KotOR II | Number, 0 to 10 |
| `driveanimrun` | KotOR | Number, 0 to 10 |
| `racetex` | Both | Text, such as `N_Mandalorian01` |
| `modeltype` | Both | Text, such as `F` |
| `normalhead` | Both | Whole number, 0 to 190 |
| `backuphead` | Both | Whole number, 26 to 190 |
| `modela` | Both | Text, such as `P_BastillaBB` |
| `texa` | Both | Text, such as `pmbal01` |
| `texaevil` | Both | Text, such as `PFBASD` |
| `modelb` | Both | Text, such as `P_BastilaBB` |
| `texb` | Both | Text, such as `P_BastilaBB` |
| `texbevil` | KotOR II | Text, such as `P_Bao_DurAD` |
| `modelc` | Both | Text, such as `PFBCM` |
| `texc` | Both | Text, such as `PFBC` |
| `modeld` | Both | Text, such as `PFBDM` |
| `texd` | Both | Text, such as `PFBD` |
| `modele` | Both | Text, such as `PFBEM` |
| `texe` | Both | Text, such as `PFBE` |
| `modelf` | Both | Text, such as `PFBFM` |
| `texf` | Both | Text, such as `PFBF` |
| `modelg` | Both | Text, such as `PFBGM` |
| `texg` | Both | Text, such as `PFBG` |
| `modelh` | Both | Text, such as `PFBHM` |
| `texh` | Both | Text, such as `PFBH` |
| `modeli` | Both | Text, such as `PFBIM` |
| `texi` | Both | Text, such as `PFBI` |
| `texievil` | KotOR II | Always empty |
| `modelj` | Both | Text, such as `PFBJM` |
| `texj` | Both | Text, such as `PMBJ` |
| `modelk` | KotOR II | Text, such as `PFBKM` |
| `texk` | KotOR II | Text, such as `PFBK` |
| `modell` | KotOR II | Text, such as `PFBL` |
| `texl` | KotOR II | Text, such as `PFBLA` |
| `texlevil` | KotOR II | Text, such as `PFBLAD` |
| `modelm` | KotOR II | Text, such as `PFBMM` |
| `texm` | KotOR II | Text, such as `PFBM` |
| `modeln` | KotOR II | Text, such as `PFBIM` |
| `texn` | KotOR II | Text, such as `PFBI` |
| `texnevil` | KotOR II | Text, such as `P_HandmaidenAD` |
| `skin` | Both | Always empty |
| `headtexve` | Both | Always empty |
| `headtexe` | Both | Always empty |
| `headtexg` | Both | Always empty |
| `headtexvg` | Both | Always empty |
| `envmap` | Both | Text, such as `DEFAULT` |
| `bloodcolr` | Both | Text, such as `R` |
| `weaponscale` | Both | Always empty |
| `wing_tail_scale` | Both | Always `1` |
| `moverate` | Both | Text, such as `NORM` |
| `driveaccl` | Both | Whole number, 0 to 50 |
| `drivemaxspeed` | Both | Number, 0 to 5.4 |
| `hitradius` | Both | Number, 0.15 to 6 |
| `perspace` | Both | Number, 0.01 to 8 |
| `creperspace` | Both | Number, 0.011 to 9.5 |
| `cameraspace` | Both | Number, 0.46 to 0.49 |
| `height` | Both | Number, 1 to 1.6 |
| `targetheight` | Both | Text, such as `l` |
| `abortonparry` | Both | Always `0` |
| `racialtype` | Both | Always `20` |
| `haslegs` | Both | `0` or `1` |
| `hasarms` | Both | `0` or `1` |
| `portrait` | Both | Text, such as `po_default` |
| `footstepsound` | Both | Always empty |
| `footstepvolume` | Both | Always `1` |
| `sizecategory` | Both | Whole number, 3 to 5 |
| `armor_sound` | Both | Always empty |
| `combat_sound` | Both | Always empty |
| `helmet_scale_m` | Both | Always empty |
| `helmet_scale_f` | Both | Always empty |
| `perceptiondist` | Both | Always `9` |
| `footsteptype` | Both | Whole number, 0 to 10 |
| `soundapptype` | Both | Whole number, 0 to 15 |
| `headtrack` | Both | `0` or `1` |
| `head_arc_h` | Both | Whole number, 30 to 40 |
| `head_arc_v` | Both | Whole number, 10 to 15 |
| `headbone` | Both | Always empty |
| `hitdist` | Both | Number, 1 to 7 |
| `prefatckdist` | Both | Number, 0.1 to 50 |
| `groundtilt` | Both | `0` or `1` |
| `body_bag` | Both | Whole number, 1 to 9 |
| `freelookeffect` | Both | Whole number, 1 to 15 |
| `cameraheightoffset` | Both | Number, -0.26 to 0.5 |
| `deathvfx` | Both | Whole number, 3017 to 4035 |
| `deathvfxnode` | Both | Text, such as `impact` |
| `fadedelayondeath` | Both | `0` or empty |
| `destroyobjectdelay` | Both | `1` or empty |
| `disableinjuredanim` | Both | `1` or empty |
| `equipslotslocked` | KotOR II | Whole number, 2 to 1979 |
