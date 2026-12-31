# repute.2da

The standing between the standard factions. 0 is hostile and 100 is friendly. Each cell is how the faction in the column feels about the faction in the row. See [FAC](../../file-types/fac.md) for how the games use these values.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 21 | 21 | [Full table](repute-k1.md) |
| KotOR II | 24 | 24 | [Full table](repute-k2.md) |

## Columns

| Column | Game | Values |
|--------|------|--------|
| `label` | Both | Text, such as `Player` |
| `hostile_1` | Both | Whole number, 0 to 100 |
| `friendly_1` | Both | Whole number, 0 to 100 |
| `hostile_2` | Both | Whole number, 0 to 100 |
| `friendly_2` | Both | Whole number, 0 to 100 |
| `neutral` | Both | Whole number, 0 to 100 |
| `insane` | Both | Whole number, 0 to 100 |
| `ptat_tuskan` | Both | Whole number, 0 to 100 |
| `gbl_xor` | Both | Whole number, 0 to 100 |
| `surrender_1` | Both | Always `50` |
| `surrender_2` | Both | Always `50` |
| `predator` | Both | Whole number, 0 to 100 |
| `prey` | Both | Whole number, 0 to 50 |
| `trap` | Both | Whole number, 0 to 50 |
| `endar_spire` | Both | Whole number, 0 to 100 |
| `rancor` | Both | Whole number, 0 to 50 |
| `gizka_1` | Both | Whole number, 0 to 100 |
| `gizka_2` | Both | Whole number, 0 to 100 |
| `czerka` | Both | Whole number, 0 to 100 |
| `zone_controller` | Both | Whole number, 0 to 100 |
| `sacrifice` | Both | Whole number, 0 to 100 |
| `self_loathing` | KotOR II | Whole number, 0 to 100 |
| `one_on_one` | KotOR II | Whole number, 0 to 50 |
| `partypuppet` | KotOR II | Whole number, 0 to 100 |
