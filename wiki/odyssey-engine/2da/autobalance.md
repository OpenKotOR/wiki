# autobalance.2da

Multipliers that scale creatures to the player's level. They change vitality, attack, defence, damage and saving throws. `levelmult` raises the creature's level and `crmod` changes the challenge rating used for experience.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR II | 6 | 8 | [Full table](autobalance-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `name` | Text, such as `No_Auto_Balance` |
| `vpmult` | Number, 0 to 0.8 |
| `tohitmult` | Number, 0 to 1.1 |
| `armormult` | Number, 0 to 1 |
| `damagemult` | Number, 0 to 0.175 |
| `savemult` | Number, 0 to 1.05 |
| `crmod` | Whole number, -3 to 4 |
| `levelmult` | Number, 0 to 0.75 |
