# iprp\_spells.2da

Spells that an item can cast, with the caster level and which kinds of item can have them.

Neither game appears to use this table. Its name is not in the game program or in any table that the program loads.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 336 | 10 | [Full table](iprp_spells-k1.md) |
| KotOR II | 336 | 10 | [Full table](iprp_spells-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `Acid_Fog` |
| `name` | Always empty |
| `casterlvl` | Whole number, 1 to 20 |
| `innatelvl` | Number, 0.5 to 9 |
| `cost` | Whole number, 1 to 120000 |
| `spellindex` | Whole number, 0 to 413 |
| `potionuse` | `0` or `1`, or empty |
| `wanduse` | `0` or `1`, or empty |
| `generaluse` | `0` or `1`, or empty |
| `icon` | Text, such as `iss_AcidFog` |
