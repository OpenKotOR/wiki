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
| `hitcheck` | Both | `0` or `1`. With 1, the camera can't pass through the model. This also needs a [value in the model header](../../file-types/mdl.md#line-of-sight-and-camera), which every model with a 1 here has |
| `canseeheight` | Both | Number, 0.5 to 1.5. The height above the placeable, in metres, that a character has to be able to see before the player can target it. 1.5 if missing |
| `hostile` | Both | `0` or `1`. With 1, the placeable can be [targeted as an enemy](#hostile-placeables) |
| `noncull` | Both | `0` or `1`. The games read it but don't use it |
| `ignorestatichitcheck` | Both | `0` or `1`. With 1, the mouse pointer reaches objects behind the placeable, if the placeable is static or can't be used. Used for cages and a floor panel |
| `usesearch` | KotOR II | `0` or `1`. With 1, the action to open the placeable is called "Search" |

## Hostile Placeables

A placeable with `hostile` set to 1 is treated as an enemy if its faction's reputation with the character is 10 or lower. This changes how the player targets it:

- It gets the red target marker.
- The action menu offers hostile Force powers. KotOR II offers hostile items too, such as grenades.
- In KotOR II it can be targeted from 30 metres away. Other placeables have to be within 10 metres. In KotOR the distance is 30 metres for both.

Only two placeables use this: `Dead_Malak` in both games, and `PowerConductor` in KotOR II.
