# Feats (feat.2da)

Each row of `feat.2da` is a feat. The row number is the feat ID used in creature templates, saved games and scripts.

## Columns

### Feat

| Column | Description |
|--------|-------------|
| `label` | Internal name |
| `name`, `description` | Row in the [talk table](../../file-types/tlk.md) for each text |
| `icon` | Icon image |
| `constant` | Name of the feat in scripts |
| `pips` | Rank of the feat, from 1 to 3. Not read by either game. |
| `toolscategories` | Group of the feat, from 1 to 6. Not read by either game. |

### Requirements

| Column | Description |
|--------|-------------|
| `mincharlevel` | Lowest character level |
| `prereqfeat1`, `prereqfeat2` | Feats that are both needed first |
| `minattackbonus`, `minstr`, `mindex`, `minint`, `minwis`, `minspelllvl`, `reqskill`, `orreqfeat0` to `orreqfeat4` | Empty in both games |
| `allclassescanuse` | `1` if every class can take the feat |

### Use

| Column | Description |
|--------|-------------|
| `usetype` | For active combat feats: `0` for melee weapons, `1` for ranged weapons. Not read by either game. |
| `hostilefeat` | `0` for every feat |
| `targetself` | `1` if the feat is used on the character |
| `spellid` | Empty in both games |
| `exclusion` | Targets the feat is not offered for. Same values as in [spells.2da](spells.md#targets-and-equipment). |
| `category` | Talent category, used by the script functions that pick a talent |
| `maxcr` | Strength of the feat. The script functions that pick the best talent choose the highest value. |
| `successor` | Next feat in the chain |
| `masterfeat` | Row in [masterfeats.2da](masterfeats.md) |
| `gainmultiple` | `0` for every feat |
| `effectsstack` | `0` for every feat. Not read by either game. |
| `usesperday` | Empty in both games |
| `crvalue` | Empty in both games, and not read by either |

### Classes

| Column | Description |
|--------|-------------|
| `xxx_list` | How the class gets the feat. See the values below. |
| `xxx_granted` | Level at which the class gets the feat for free. `-1` if it never does. |
| `xxx_recom` | Order in which the feat is recommended for the class. `1` comes first. |

### Characters (KotOR II)

| Column | Description |
|--------|-------------|
| `jgd_pc_granted`, `jcn_pc_granted`, `jsn_pc_granted` | Level at which the feat is given to the player character of that class. `-1` for never. |
| `handmaiden`, `baodur`, `hanharr`, `hk47`, `g0t0`, `atton`, `kreia` | Level at which that companion gets the feat. `0` for never. |

`xxx` is the class code, such as `sol` for the Soldier. See [Class Codes](classes.md#class-codes).

### List Values

| Value | Meaning |
|-------|---------|
| `0` | Can be picked with a normal feat |
| `1` | Can be picked with a normal or a bonus feat |
| `2` | Can be picked with a bonus feat only |
| `3` | Can't be picked. The class only gets it for free. |
| `4` | Not available to the class |

## Data Tables

- [KotOR table](feat-k1.md) (125 rows)
- [KotOR II table](feat-k2.md) (245 rows)
