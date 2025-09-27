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
| `effcrlvl01-20` | Integer | Effective challenge rating per level |

### Armor Class
| Column | Type | Description |
|--------|------|-------------|
| `armorclasscolumn` | String | Reference to AC bonus table column |

## KotOR I Classes

### Core Classes
| ID | Class | Hit Die | Attack Table | Primary Ability | Spellcaster | Description |
|----|-------|---------|--------------|-----------------|-------------|-------------|
| 0 | Soldier | d10 | CLS_ATK_1 | STR | No | Heavy armor specialist, best combat progression |
| 1 | Scout | d8 | CLS_ATK_2 | DEX | No | Light armor specialist, good skills |
| 2 | Scoundrel | d6 | CLS_ATK_2 | DEX | No | Light armor specialist, best skills |
| 3 | Jedi Guardian | d10 | CLS_ATK_1 | STR | Yes | Heavy armor Jedi, combat focused |
| 4 | Jedi Consular | d6 | CLS_ATK_2 | WIS | Yes | Light armor Jedi, Force focused |
| 5 | Jedi Sentinel | d8 | CLS_ATK_2 | WIS | Yes | Medium armor Jedi, balanced |

### Droid Classes
| ID | Class | Hit Die | Attack Table | Primary Ability | Spellcaster | Description |
|----|-------|---------|--------------|-----------------|-------------|-------------|
| 6 | Combat Droid | d12 | CLS_ATK_1 | CON | No | Heavy armor droid, combat focused |
| 7 | Expert Droid | d8 | CLS_ATK_2 | DEX | No | Light armor droid, skill focused |

### Special Classes
| ID | Class | Hit Die | Attack Table | Primary Ability | Spellcaster | Description |
|----|-------|---------|--------------|-----------------|-------------|-------------|
| 8 | Minion | d10 | CLS_ATK_1 | STR | No | Generic NPC class |

## KotOR II Classes

### Core Classes (Same as K1)
- Soldier, Scout, Scoundrel
- Jedi Guardian, Jedi Consular, Jedi Sentinel
- Combat Droid, Expert Droid, Minion

### New Sith Classes
| ID | Class | Hit Die | Attack Table | Primary Ability | Spellcaster | Description |
|----|-------|---------|--------------|-----------------|-------------|-------------|
| 9 | Sith Assassin | d8 | CLS_ATK_1 | DEX | No | Light armor Sith, stealth focused |
| 10 | Sith Lord | d6 | CLS_ATK_1 | WIS | Yes | Medium armor Sith, Force focused |
| 11 | Sith Marauder | d10 | CLS_ATK_1 | STR | No | Heavy armor Sith, combat focused |

### New Jedi Prestige Classes
| ID | Class | Hit Die | Attack Table | Primary Ability | Spellcaster | Description |
|----|-------|---------|--------------|-----------------|-------------|-------------|
| 12 | Jedi Watchman | d8 | CLS_ATK_1 | DEX | Yes | Light armor Jedi, stealth focused |
| 13 | Jedi Master | d6 | CLS_ATK_1 | WIS | Yes | Medium armor Jedi, Force focused |
| 14 | Jedi Weapon Master | d10 | CLS_ATK_1 | STR | Yes | Heavy armor Jedi, combat focused |

### New Specialized Classes
| ID | Class | Hit Die | Attack Table | Primary Ability | Spellcaster | Description |
|----|-------|---------|--------------|-----------------|-------------|-------------|
| 15 | Tech Specialist | d6 | CLS_ATK_1 | INT | No | Light armor class, technology focused |

## Class Progression Patterns

### Hit Die Progression
- **d12**: Combat Droid (highest HP)
- **d10**: Soldier, Jedi Guardian, Sith Marauder, Jedi Weapon Master
- **d8**: Scout, Jedi Sentinel, Expert Droid, Sith Assassin, Jedi Watchman
- **d6**: Scoundrel, Jedi Consular, Sith Lord, Jedi Master, Tech Specialist

### Attack Bonus Tables
- **CLS_ATK_1**: Best attack progression (Soldier, Jedi Guardian, etc.)
- **CLS_ATK_2**: Moderate attack progression (Scout, Scoundrel, etc.)
- **CLS_ATK_3**: Poor attack progression (rarely used)

### Skill Point Progression
- **8 points**: Scoundrel (best skills)
- **6 points**: Scout
- **4 points**: Scoundrel (K2), Jedi Sentinel (K2)
- **3 points**: Scout (K2), Jedi Sentinel (K2)
- **2 points**: Jedi Consular, Jedi Sentinel
- **1 point**: Soldier, Jedi Guardian, Droids, Sith classes, Tech Specialist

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
