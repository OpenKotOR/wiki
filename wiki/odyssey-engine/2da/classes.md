# Character Classes (classes.2da)

The `classes.2da` file defines all available character classes in KotOR, including their base statistics, progression tables, and gameplay mechanics. This file is fundamental to character creation and class-based progression.

## File Structure

The classes.2da file is a 2D array where:
- **Rows**: Represent individual character classes
- **Columns**: Define class properties and statistics
- **Values**: Class-specific data for gameplay mechanics

## Column Definitions

### Basic Information
| Column | Type | Description |
|--------|------|-------------|
| `label` | String | Internal class identifier |
| `name` | TLK ID | Display name (references TLK file) |
| `plural` | TLK ID | Plural form of class name |
| `lower` | TLK ID | Lowercase form of class name |
| `description` | TLK ID | Class description text |
| `icon` | String | Icon resource reference |

### Combat Statistics
| Column | Type | Description |
|--------|------|-------------|
| `hitdie` | Integer | Hit die size (d6, d8, d10, d12) |
| `attackbonustable` | String | Reference to attack bonus progression table |
| `forcedie` | Integer | Force point die size (Jedi classes only) |

### Progression Tables
| Column | Type | Description |
|--------|------|-------------|
| `featstable` | String | Reference to feat progression table |
| `savingthrowtable` | String | Reference to saving throw progression table |
| `skillstable` | String | Reference to skill progression table |
| `spellgaintable` | String | Reference to spell point progression table |
| `spellknowntable` | String | Reference to known spells table |

### Skill System
| Column | Type | Description |
|--------|------|-------------|
| `skillpointbase` | Integer | Base skill points per level |
| `featgain` | String | Reference to feat gain table |

### Ability Scores
| Column | Type | Description |
|--------|------|-------------|
| `str` | Integer | Base Strength score |
| `dex` | Integer | Base Dexterity score |
| `con` | Integer | Base Constitution score |
| `wis` | Integer | Base Wisdom score |
| `int` | Integer | Base Intelligence score |
| `cha` | Integer | Base Charisma score |
| `primaryabil` | String | Primary ability for the class |

### Class Properties
| Column | Type | Description |
|--------|------|-------------|
| `playerclass` | Boolean | Can be selected by players |
| `spellcaster` | Boolean | Can cast spells/use Force powers |
| `alignrestrict` | Integer | Alignment restrictions (hex) |
| `alignrstrcttype` | Integer | Type of alignment restriction |
| `constant` | String | Class constant identifier |

### Challenge Rating (K1 Only)
| Column | Type | Description |
|--------|------|-------------|
| `effcrlvl01` to `effcrlvl20` | Integer | Effective challenge rating per level |

### Armor Class
| Column | Type | Description |
|--------|------|-------------|
| `armorclasscolumn` | String | Reference to AC bonus table column |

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

## Usage in Game

The classes.2da file is used to:

1. **Character Creation**: Defines available classes for player selection
2. **Class Progression**: Determines hit points, attack bonuses, and skill points
3. **Ability Scores**: Sets base ability scores for each class
4. **Table References**: Links to other progression tables (feats, skills, spells)
5. **Combat Calculations**: Determines attack bonuses and hit points
6. **Skill System**: Controls skill point allocation per level

## Data Tables

- [KotOR I Classes Data](classes-k1.md) - Complete class data for K1 with 9 classes
- [KotOR II Classes Data](classes-k2.md) - Complete class data for K2 with 17 classes including new Sith and prestige classes

## Technical Notes

- Each row represents a unique character class
- TLK IDs reference the talk table for localized text
- Boolean values are stored as 0/1 in the 2DA format
- Empty cells are represented as "****" in the 2DA format
- Class constants are used in scripting and game logic
- Alignment restrictions control class availability based on character alignment

## Integration with Other Systems

- **Character Creation**: Referenced during class selection
- **Level Progression**: Used to determine class benefits per level
- **Combat System**: Provides attack bonus and hit point calculations
- **Skill System**: Controls skill point allocation and class skills
- **Spell System**: Determines Force power availability and progression
- **Equipment System**: Influences armor and weapon proficiency
