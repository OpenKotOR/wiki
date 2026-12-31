# Force Powers (spells.2da)

Each row of `spells.2da` is a Force power, a special ability or an effect of a usable item such as a medpac or a grenade. The row number is the ID used in templates, saved games and scripts.

## Columns

### Power

| Column | Description |
|--------|-------------|
| `label` | Internal name |
| `name`, `spelldesc` | Row in the [talk table](../../file-types/tlk.md) for each text |
| `iconresref` | Icon image |
| `pips` | Rank of the power, from 1 to 3. Not read by either game. |
| `usertype` | Kind of row. See [User Types](#user-types). |
| `goodevil` | `G` for the light side, `E` for the dark side, `-` for neither |
| `forcepoints` | Base cost in Force points |
| `impactscript` | Script that applies the effect |
| `category` | Talent category, used by the script functions that pick a talent |
| `maxcr` | Strength of the power. The script functions that pick the best talent choose the highest value. |

### Learning

| Column | Description |
|--------|-------------|
| `guardian`, `consular`, `sentinel` | Lowest character level at which the class can learn the power. `-1` means never. |
| `weapmstr`, `jedimaster`, `watchman`, `marauder`, `sithlord`, `assassin` | The same for the prestige classes. KotOR II only. |
| `inate` | The same for the other classes |
| `prerequisites` | Powers that are needed first. Rows are joined with `_`, as in `18_24`. |
| `masterspell` | Empty in both games |
| `light_recom`, `dark_recom` | Order in which the power is recommended to light side and dark side characters. `1` comes first. |

### Targets and Equipment

| Column | Description |
|--------|-------------|
| `range` | How far away the target can be. See [Ranges](#ranges). |
| `exclusion` | Targets the power is not offered for. Add the values: `1` for creatures that are not droids, `2` for droids, `4` for objects. The script functions that pick a talent skip every row where this isn't `0`. |
| `forbiditemmask` | Equipment that blocks the power. See [Item Masks](#item-masks). |
| `requireitemmask` | Equipment that the power needs. See [Item Masks](#item-masks). |
| `itemtargeting` | Whether an item can be used on a target |
| `hostilesetting` | `1` if the power counts as a hostile act |
| `immunitytype`, `itemimmunity` | Meant for immunities. Filled in for only a few rows. Not read by either game. |
| `formmask` | Groups powers and forms. KotOR II only. |

### Action Menu

| Column | Description |
|--------|-------------|
| `forcehostile`, `forcefriendly`, `forcepassive` | Group number of the power in that menu. Empty if the power isn't in the menu. Powers with the same number share one entry, and only the best one is shown. |
| `forcepriority` | Decides which power of the group is shown. The highest value wins. |

### Animation and Effects

| Column | Description |
|--------|-------------|
| `conjtime`, `casttime`, `catchtime` | Length of the three phases, in milliseconds |
| `castanim`, `catchanim` | Animation for the second and third phase |
| `conjanim` | Meant for the animation of the first phase. Not read by either game. |
| `casthandvisual` | Effect model on the hand in the second phase |
| `castsound` | Sound of the second phase |
| `conjheadvisual`, `conjhandvisual`, `conjgrndvisual`, `conjsoundvfx`, `conjsoundmale`, `conjsoundfemale`, `castheadvisual`, `castgrndvisual` | Empty in both games |

### Projectile

| Column | Description |
|--------|-------------|
| `proj` | `1` if the power fires or throws something |
| `projmodel` | Model of the projectile |
| `projsound` | Empty in both games |
| `projtype` | Flight path: `homing`, `grenade` or `linked` |
| `projspwnpoint` | Where it starts: `hand` or `throw` |
| `projorientation` | What it points at: `target` or `path` |

### User Types

| Value | Rows |
|-------|------|
| `1` | Force powers. Only these are offered when a character gains a level. |
| `2` | Special abilities |
| `4` | Items |
| `6` | Lightsaber and Force forms (KotOR II only) |
| `-2` | Unused |

### Ranges

The distances come from [ranges.2da](ranges.md).

| Value | Range | Distance |
|-------|-------|----------|
| `P` | Personal | Treated like `T` |
| `T` | Touch | 2.25 m |
| `S` | Short | 10 m |
| `M` | Medium | 15 m |
| `L` | Long | 28 m |
| `W` | Weapon | 10 m |

### Item Masks

`forbiditemmask` and `requireitemmask` use the same values, added together.

| Value | Equipment |
|-------|-----------|
| `0x01` to `0x20` | Armor classes 4 to 9 |
| `0x40` | Any lightsaber |

Force powers that can't be used in armor have `0x3f`, which is every armor class. Jedi robes and clothing don't count as armor. Throw Lightsaber requires `0x40`.

## Data Tables

- [KotOR table](spells-k1.md) (132 rows)
- [KotOR II table](spells-k2.md) (282 rows)
