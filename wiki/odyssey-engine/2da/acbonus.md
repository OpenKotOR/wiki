# AC Bonus (acbonus.2da)

`acbonus.2da` gives the defence bonus that each character class gets from its level.

## File Structure

- **Rows**: one for each character level, starting at 0. KotOR has levels 0 to 20 and KotOR II has levels 0 to 50.
- **Columns**: one for each class code.
- **Values**: the total defence bonus at that level.

A class chooses its column with the `armorclasscolumn` field in [`classes.2da`](classes.md). Several classes can share a column.

## KotOR I

| Column | Classes | Level 1 | Level 6 | Level 12 | Level 20 |
|--------|---------|---------|---------|---------|---------|
| `scd` | Scoundrel, Combat Droid, Expert Droid | 2 | 4 | 6 | 6 |
| `sol` | Soldier, Minion | 0 | 0 | 0 | 0 |
| `sct` | Scout | 0 | 0 | 0 | 0 |
| `jdc` | Jedi Consular | 2 | 4 | 6 | 6 |
| `jds` | Jedi Sentinel | 2 | 4 | 6 | 6 |
| `jdg` | Jedi Guardian | 2 | 4 | 6 | 6 |

Soldiers and Scouts get no bonus. The bonus for the other classes starts at 2 and goes up at levels 6 and 12.

## KotOR II

| Column | Classes | Level 1 | Level 5 | Level 10 | Level 20 | Level 30 | Level 40 | Level 49 |
|--------|---------|---------|---------|---------|---------|---------|---------|---------|
| `scd` | Scoundrel, Combat Droid, Expert Droid | 2 | 4 | 4 | 8 | 12 | 14 | 18 |
| `sol` | Soldier, Minion | 0 | 2 | 2 | 6 | 10 | 12 | 16 |
| `sct` | Scout | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `jdc` | Jedi Consular | 2 | 2 | 4 | 8 | 12 | 14 | 18 |
| `jds` | Jedi Sentinel | 2 | 2 | 4 | 8 | 12 | 14 | 18 |
| `jdg` | Jedi Guardian | 2 | 2 | 4 | 8 | 12 | 14 | 18 |
| `sas` | Sith Assassin | 2 | 4 | 6 | 10 | 14 | 18 | 20 |
| `sld` | Sith Lord | 2 | 2 | 4 | 6 | 8 | 12 | 14 |
| `sma` | Sith Marauder | 2 | 4 | 6 | 10 | 14 | 18 | 20 |
| `jwa` | Jedi Watchman | 2 | 4 | 6 | 10 | 14 | 18 | 20 |
| `jma` | Jedi Master | 2 | 2 | 4 | 6 | 8 | 12 | 14 |
| `jwm` | Jedi Weapon Master | 2 | 4 | 6 | 10 | 14 | 18 | 20 |
| `tec` | Tech Specialist | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

In the last row (level 50), two columns don't follow on from the levels before: `sld` jumps from 14 to 22, and `sma` drops from 20 to 14.

## Data Tables

- [KotOR I AC Bonus Data](acbonus-k1.md)
- [KotOR II AC Bonus Data](acbonus-k2.md)
