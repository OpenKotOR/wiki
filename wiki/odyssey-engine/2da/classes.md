# Character Classes (classes.2da)

Each row of `classes.2da` is a character class. The row number is the class ID used in creature templates, saved games and scripts.

## Columns

Several columns hold a short code instead of a number. The code is a table name (`CLS_ATK_1`), or the prefix of the columns to read in another table (`SOL` means `sol_list` in `feat.2da`).

### Name and Icon

| Column | Description |
|--------|-------------|
| `label` | Internal name. Not shown in the game. |
| `name`, `description` | Row in the [talk table](../../file-types/tlk.md) for each text |
| `plural`, `lower` | Empty in both games |
| `icon` | Icon image |
| `constant` | `CCLASS_SOLDIER` for every class |

### Hit Points, Force Points and Skills

| Column | Description |
|--------|-------------|
| `hitdie` | Hit points gained per level, before the Constitution modifier |
| `forcedie` | Force points gained per level. `0` for classes without the Force. |
| `skillpointbase` | Base number of skill points per level |

### Linked Tables

| Column | Description |
|--------|-------------|
| `attackbonustable` | Table with the base attack bonus per level: [cls_atk_1](cls_atk_1.md) or [cls_atk_2](cls_atk_2.md) |
| `savingthrowtable` | Table with the saving throws per level, such as `CLS_ST_SOLDIER` |
| `featstable` | Column prefix in [feat.2da](feats.md) |
| `skillstable` | Column prefix in [skills.2da](skills.md) |
| `featgain` | Column prefix in [featgain.2da](featgain.md), which holds the number of feats gained per level |
| `spellgaintable` | Column in [classpowergain.2da](classpowergain.md), which holds the number of Force powers gained per level |
| `spellknowntable` | Empty in both games |
| `armorclasscolumn` | Column in [acbonus.2da](acbonus.md), which holds the defense bonus per level |

### Other

| Column | Description |
|--------|-------------|
| `str`, `dex`, `con`, `wis`, `int`, `cha` | Recommended ability scores, used when the game picks the scores for the player |
| `primaryabil` | Main ability of the class |
| `playerclass` | `1` for player classes. Only the two droid classes in KotOR have `0`. |
| `spellcaster` | `1` if the class uses the Force |
| `alignrestrict`, `alignrstrcttype` | Alignment limits. `0` for every class in both games. |
| `effcrlvl01` to `effcrlvl20` | Effective challenge rating per level. `1` for every class and level. KotOR only. |

## KotOR I Classes

| ID | Class | Hit Die | Force Die | Skill Points | Primary Ability | Attack Table | Force User |
|----|-------|---------|-----------|--------------|-----------------|--------------|------------|
| 0 | Soldier | d10 | — | 2 | STR | CLS_ATK_1 | No |
| 1 | Scout | d8 | — | 6 | DEX | CLS_ATK_2 | No |
| 2 | Scoundrel | d6 | — | 8 | DEX | CLS_ATK_2 | No |
| 3 | Jedi Guardian | d10 | 4 | 2 | STR | CLS_ATK_1 | Yes |
| 4 | Jedi Consular | d6 | 8 | 2 | WIS | CLS_ATK_2 | Yes |
| 5 | Jedi Sentinel | d8 | 6 | 4 | WIS | CLS_ATK_2 | Yes |
| 6 | Combat Droid | d12 | — | 2 | CON | CLS_ATK_1 | No |
| 7 | Expert Droid | d8 | — | 4 | DEX | CLS_ATK_2 | No |
| 8 | Minion | d10 | — | 2 | STR | CLS_ATK_1 | No |

## KotOR II Classes

| ID | Class | Hit Die | Force Die | Skill Points | Primary Ability | Attack Table | Force User |
|----|-------|---------|-----------|--------------|-----------------|--------------|------------|
| 0 | Soldier | d10 | — | 1 | CON | CLS_ATK_1 | No |
| 1 | Scout | d8 | — | 3 | DEX | CLS_ATK_1 | No |
| 2 | Scoundrel | d6 | — | 4 | DEX | CLS_ATK_1 | No |
| 3 | Jedi Guardian | d10 | 4 | 1 | STR | CLS_ATK_1 | Yes |
| 4 | Jedi Consular | d6 | 8 | 2 | WIS | CLS_ATK_1 | Yes |
| 5 | Jedi Sentinel | d8 | 6 | 3 | DEX | CLS_ATK_1 | Yes |
| 6 | Combat Droid | d12 | — | 1 | CON | CLS_ATK_1 | No |
| 7 | Expert Droid | d8 | — | 1 | DEX | CLS_ATK_1 | No |
| 8 | Minion | d10 | — | 1 | STR | CLS_ATK_1 | No |
| 9 | Tech Specialist | d6 | — | 4 | DEX | CLS_ATK_1 | No |
| 10 | Bounty Hunter (cut from the game) | d10 | — | 1 | STR | CLS_ATK_1 | No |
| 11 | Jedi Weapon Master | d10 | 6 | 1 | STR | CLS_ATK_1 | Yes |
| 12 | Jedi Master | d6 | 10 | 2 | WIS | CLS_ATK_1 | Yes |
| 13 | Jedi Watchman | d8 | 8 | 3 | DEX | CLS_ATK_1 | Yes |
| 14 | Sith Marauder | d10 | 6 | 1 | STR | CLS_ATK_1 | Yes |
| 15 | Sith Lord | d6 | 10 | 2 | WIS | CLS_ATK_1 | Yes |
| 16 | Sith Assassin | d8 | 8 | 3 | DEX | CLS_ATK_1 | Yes |

Every class in KotOR II uses the `CLS_ATK_1` attack table. The skill points are lower than in the first game: a Scoundrel has 4 instead of 8, for example.

## Class Codes

Other tables use short codes for the classes, in columns such as `scd_list` in [`feat.2da`](feats.md) and `scd_class` in [`skills.2da`](skills.md). The `featstable` and `skillstable` columns link a class to its code.

| Code | Class |
|------|-------|
| `sol` | Soldier |
| `sct` | Scout |
| `scd` | Scoundrel |
| `jgd` | Jedi Guardian |
| `jcn` | Jedi Consular |
| `jsn` | Jedi Sentinel |
| `drc` | Combat Droid |
| `drx` | Expert Droid |
| `tec` | Tech Specialist |
| `jwm` | Jedi Weapon Master |
| `jma` | Jedi Master |
| `jwa` | Jedi Watchman |
| `sma` | Sith Marauder |
| `sld` | Sith Lord |
| `sas` | Sith Assassin |

`sct` is the **Scout** and `scd` is the **Scoundrel**.

In KotOR, only the Soldier, Jedi Guardian, Combat Droid and Minion use `CLS_ATK_1`, which gives +1 attack bonus per level. The other classes use the slower `CLS_ATK_2`.

## Data Tables

- [KotOR table](classes-k1.md) (9 classes)
- [KotOR II table](classes-k2.md) (17 classes)
