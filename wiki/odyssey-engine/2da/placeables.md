# placeables.2da

Every placeable object, with its model, sounds and behaviour. The `Appearance` field of a [placeable](../../file-types/utp.md) chooses a row.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 232 | 17 | [Full table](placeables-k1.md) |
| KotOR II | 361 | 18 | [Full table](placeables-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `label` | Both | Text, such as `Invisible` |
| `strref` | Both | String reference |
| `modelname` | Both | Text, such as `PLC_Invis` |
| `lightcolor` | Both | Always empty |
| `lightoffsetx` | Both | Always empty |
| `lightoffsety` | Both | Always empty |
| `lightoffsetz` | Both | Always empty |
| `soundapptype` | Both | Whole number, 36 to 68 |
| `shadowsize` | Both | Always `1` |
| `bodybag` | Both | Always `0` |
| `lowgore` | Both | Always empty |
| `preciseuse` | Both | Always `0` |
| `hitcheck` | Both | `0` or `1` |
| `canseeheight` | Both | Number, 0.5 to 1.5 |
| `hostile` | Both | `0` or `1` |
| `noncull` | Both | `0` or `1` |
| `ignorestatichitcheck` | Both | `0` or `1` |
| `usesearch` | KotOR II | `0` or `1`. With 1, the action to open the placeable is called "Search" |
