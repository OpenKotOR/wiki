# feat.2da

Every feat, with its requirements, icon and which classes can take it. See [Feats](feats.md) for what the columns mean.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 125 | 60 | [Full table](feat-k1.md) |
| KotOR II | 245 | 91 | [Full table](feat-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `label` | Both | Text, such as `ADVANCED_JEDI_DEFENSE` |
| `name` | Both | String reference |
| `description` | Both | String reference |
| `icon` | Both | Text, such as `I_jedidef02` |
| `mincharlevel` | Both | Whole number, 0 to 20 |
| `minattackbonus` | Both | Always empty |
| `minstr` | Both | Always empty |
| `mindex` | Both | Always empty |
| `minint` | Both | Always empty |
| `minwis` | Both | Always empty |
| `minspelllvl` | Both | Always empty |
| `prereqfeat1` | Both | Whole number, 0 to 243 |
| `prereqfeat2` | Both | Whole number, 1 to 242 |
| `gainmultiple` | Both | Always `0` |
| `effectsstack` | Both | Always `0` |
| `allclassescanuse` | Both | `0` or `1` |
| `category` | Both | Hexadecimal number, such as `0x1808` |
| `maxcr` | Both | Whole number, 3 to 9 |
| `spellid` | Both | Always empty |
| `successor` | Both | Whole number, 1 to 244 |
| `crvalue` | Both | Always empty |
| `usesperday` | Both | Always empty |
| `masterfeat` | Both | Whole number, 0 to 2 |
| `targetself` | Both | `1` or empty |
| `orreqfeat0` | Both | Always empty |
| `orreqfeat1` | Both | Always empty |
| `orreqfeat2` | Both | Always empty |
| `orreqfeat3` | Both | Always empty |
| `orreqfeat4` | Both | Always empty |
| `reqskill` | Both | Always empty |
| `constant` | Both | Text, such as `FEAT_ADVANCED_JEDI_DEFENSE` |
| `toolscategories` | Both | Whole number, 1 to 6 |
| `hostilefeat` | Both | Always `0` |
| `scd_list` | Both | Whole number, 0 to 4 |
| `scd_granted` | Both | Whole number, -1 to 19 |
| `scd_recom` | Both | Whole number, 1 to 20 |
| `sol_list` | Both | Whole number, 0 to 4 |
| `sol_granted` | Both | Whole number, -1 to 1 |
| `sol_recom` | Both | Whole number, 1 to 37 |
| `sct_list` | Both | Whole number, 1 to 4 |
| `sct_granted` | Both | Whole number, -1 to 29 |
| `sct_recom` | Both | Whole number, 1 to 24 |
| `jcn_list` | Both | Whole number, 0 to 4 |
| `jcn_granted` | Both | Whole number, -1 to 30 |
| `jcn_pc_granted` | KotOR II | Whole number, -1 to 1 |
| `jcn_recom` | Both | Whole number, 1 to 22 |
| `jgd_list` | Both | Whole number, 0 to 4 |
| `jgd_granted` | Both | Whole number, -1 to 30 |
| `jgd_pc_granted` | KotOR II | Whole number, -1 to 1 |
| `jgd_recom` | Both | Whole number, 1 to 26 |
| `jsn_list` | Both | Whole number, 0 to 4 |
| `jsn_granted` | Both | Whole number, -1 to 30 |
| `jsn_pc_granted` | KotOR II | Whole number, -1 to 1 |
| `jsn_recom` | Both | Whole number, 1 to 21 |
| `sas_list` | KotOR II | Whole number, 0 to 4 |
| `sas_granted` | KotOR II | Whole number, -1 to 30 |
| `sas_recom` | KotOR II | Whole number, 1 to 24 |
| `sld_list` | KotOR II | Whole number, 0 to 4 |
| `sld_granted` | KotOR II | Whole number, -1 to 30 |
| `sld_recom` | KotOR II | Whole number, 1 to 19 |
| `sma_list` | KotOR II | Whole number, 0 to 4 |
| `sma_granted` | KotOR II | Whole number, -1 to 30 |
| `sma_recom` | KotOR II | Whole number, 1 to 26 |
| `jwa_list` | KotOR II | Whole number, 0 to 4 |
| `jwa_granted` | KotOR II | Whole number, -1 to 30 |
| `jwa_recom` | KotOR II | Whole number, 1 to 24 |
| `jma_list` | KotOR II | Whole number, 0 to 4 |
| `jma_granted` | KotOR II | Whole number, -1 to 30 |
| `jma_recom` | KotOR II | Whole number, 1 to 19 |
| `jwm_list` | KotOR II | Whole number, 0 to 4 |
| `jwm_granted` | KotOR II | Whole number, -1 to 30 |
| `jwm_recom` | KotOR II | Whole number, 1 to 26 |
| `tec_list` | KotOR II | Whole number, 0 to 4 |
| `tec_granted` | KotOR II | Whole number, -1 to 1 |
| `tec_recom` | KotOR II | Whole number, 1 to 25 |
| `drx_list` | Both | Whole number, 1 to 4 |
| `drx_granted` | Both | Whole number, -1 to 13 |
| `drx_recom` | Both | Whole number, 1 to 15 |
| `drc_list` | Both | Whole number, 1 to 4 |
| `drc_granted` | Both | Whole number, -1 to 13 |
| `drc_recom` | Both | Whole number, 1 to 23 |
| `handmaiden` | KotOR II | Whole number, 0 to 30 |
| `baodur` | KotOR II | Whole number, 0 to 255 |
| `hanharr` | KotOR II | Whole number, 0 to 17 |
| `hk47` | KotOR II | Whole number, 0 to 17 |
| `g0t0` | KotOR II | Whole number, 0 to 15 |
| `atton` | KotOR II | Whole number, 0 to 15 |
| `kreia` | KotOR II | Whole number, 0 to 255 |
| `exclusion` | Both | Hexadecimal number, such as `0x00` |
| `usetype` | Both | `0` or `1`, or empty |
| `pips` | Both | Whole number, 1 to 3 |
