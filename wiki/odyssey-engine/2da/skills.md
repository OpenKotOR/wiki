# Skills (skills.2da)

Each row of `skills.2da` is a skill. Both games have the same eight skills.

## Columns

### Skill

| Column | Description |
|--------|-------------|
| `label` | Internal name |
| `name`, `description` | Row in the [talk table](../../file-types/tlk.md) for each text |
| `icon` | Icon image |
| `constant` | Name of the skill in scripts |
| `keyability` | Ability that adds its modifier to the skill |
| `untrained` | `1` if the skill can be used with no ranks |
| `armorcheckpenalty` | `1` if the armor check penalty applies |
| `allclassescanuse` | `1` for every skill |
| `droidcanuse` | `1` if droids can use the skill |
| `npccanuse` | `1` for every skill except Persuade |
| `hostileskill` | `0` for every skill |
| `category`, `maxcr` | Empty in both games |

### Classes

| Column | Description |
|--------|-------------|
| `xxx_class` | `1` if this is a class skill for the class, `0` if it is a cross-class skill |
| `xxx_reco` | Order in which the skill is recommended for the class. `1` comes first. |

`xxx` is the class code, such as `sol` for the Soldier. See [Class Codes](classes.md#class-codes). KotOR has columns for eight classes. KotOR II adds `tec`, `jwm`, `jma`, `jwa`, `sma`, `sld` and `sas`.

## KotOR I Skills

| ID | Skill | Key Ability | Untrained | Armor Penalty |
|----|-------|-------------|-----------|---------------|
| 0 | Computer Use | INT | Yes | No |
| 1 | Demolitions | INT | No | Yes |
| 2 | Stealth | DEX | No | Yes |
| 3 | Awareness | WIS | Yes | No |
| 4 | Persuade | CHA | Yes | No |
| 5 | Repair | INT | Yes | No |
| 6 | Security | WIS | No | No |
| 7 | Treat Injury | WIS | Yes | No |

## KotOR II Skills

KotOR II has the same eight skills. The only difference in these columns is the key ability of Security, which is INT instead of WIS.

## Class Skills

### KotOR I

| Class | Class Skills |
|-------|--------------|
| Soldier | Demolitions, Awareness, Treat Injury |
| Scout | Computer Use, Demolitions, Awareness, Repair, Treat Injury |
| Scoundrel | Demolitions, Stealth, Awareness, Persuade, Security |
| Jedi Guardian | Awareness, Persuade, Treat Injury |
| Jedi Consular | Computer Use, Demolitions, Awareness, Persuade, Repair, Treat Injury |
| Jedi Sentinel | Awareness, Persuade, Treat Injury |
| Combat Droid | Computer Use, Demolitions, Awareness, Repair, Security |
| Expert Droid | Computer Use, Repair, Security |

### KotOR II

| Class | Class Skills |
|-------|--------------|
| Soldier | Demolitions, Awareness, Treat Injury |
| Scout | Computer Use, Demolitions, Awareness, Repair, Treat Injury |
| Scoundrel | Demolitions, Stealth, Awareness, Persuade, Security |
| Jedi Guardian | Demolitions, Awareness, Persuade, Treat Injury |
| Jedi Consular | Awareness, Persuade, Repair, Treat Injury |
| Jedi Sentinel | Computer Use, Stealth, Awareness, Persuade, Security, Treat Injury |
| Combat Droid | Computer Use, Demolitions, Awareness, Repair, Security |
| Expert Droid | Computer Use, Awareness, Repair, Security |
| Tech Specialist | Computer Use, Demolitions, Awareness, Repair, Security |
| Jedi Weapon Master | Demolitions, Awareness, Persuade, Treat Injury |
| Jedi Master | Awareness, Persuade, Repair, Treat Injury |
| Jedi Watchman | Computer Use, Stealth, Awareness, Persuade, Security, Treat Injury |
| Sith Marauder | Demolitions, Awareness, Persuade, Treat Injury |
| Sith Lord | Awareness, Persuade, Repair, Treat Injury |
| Sith Assassin | Computer Use, Demolitions, Stealth, Awareness, Persuade, Security |

## Data Tables

- [KotOR table](skills-k1.md)
- [KotOR II table](skills-k2.md)
