# Feats (feats.2da)

The `feats.2da` file defines all available feats in KotOR, including their requirements, effects, and class availability. Feats are special abilities that characters can learn to enhance their capabilities.

## File Structure

The feats.2da file is a 2D array where:
- **Rows**: Represent individual feats
- **Columns**: Define feat properties and class availability
- **Values**: Feat-specific data for gameplay mechanics

## Column Definitions

### Basic Information
| Column | Type | Description |
|--------|------|-------------|
| `label` | String | Internal feat identifier |
| `name` | TLK ID | Display name (references TLK file) |
| `description` | TLK ID | Feat description text |
| `icon` | String | Icon resource reference |

### Requirements
| Column | Type | Description |
|--------|------|-------------|
| `mincharlevel` | Integer | Minimum character level required |
| `minattackbonus` | Integer | Minimum attack bonus required |
| `minstr` | Integer | Minimum Strength required |
| `mindex` | Integer | Minimum Dexterity required |
| `minint` | Integer | Minimum Intelligence required |
| `minwis` | Integer | Minimum Wisdom required |
| `minspelllvl` | Integer | Minimum spell level required |
| `prereqfeat1` | Integer | First prerequisite feat ID |
| `prereqfeat2` | Integer | Second prerequisite feat ID |
| `reqskill` | Integer | Required skill ID |

### Feat Properties
| Column | Type | Description |
|--------|------|-------------|
| `gainmultiple` | Boolean | Can be taken multiple times |
| `effectsstack` | Boolean | Effects stack with multiple instances |
| `allclassescanuse` | Boolean | Available to all classes |
| `category` | Integer | Feat category (hex) |
| `maxcr` | Integer | Maximum challenge rating |
| `spellid` | Integer | Associated spell ID |
| `successor` | Integer | Successor feat ID |
| `crvalue` | Integer | Challenge rating value |
| `usesperday` | Integer | Uses per day limit |
| `masterfeat` | Integer | Master feat ID |
| `targetself` | Boolean | Targets self |
| `constant` | String | Feat constant identifier |
| `toolscategories` | Integer | Required tool categories |
| `hostilefeat` | Boolean | Can be used in hostile situations |

### Alternative Requirements
| Column | Type | Description |
|--------|------|-------------|
| `orreqfeat0-4` | Integer | Alternative prerequisite feats |

### Class Availability (K1)
| Column | Type | Description |
|--------|------|-------------|
| `scd_list` | Integer | Scout class list value |
| `scd_granted` | Integer | Scout class granted value |
| `scd_recom` | Integer | Scout class recommended value |
| `sol_list` | Integer | Soldier class list value |
| `sol_granted` | Integer | Soldier class granted value |
| `sol_reco` | Integer | Soldier class recommended value |
| `sct_list` | Integer | Scoundrel class list value |
| `sct_granted` | Integer | Scoundrel class granted value |
| `sct_reco` | Integer | Scoundrel class recommended value |
| `jcn_list` | Integer | Jedi Consular class list value |
| `jcn_granted` | Integer | Jedi Consular class granted value |
| `jcn_reco` | Integer | Jedi Consular class recommended value |
| `jgd_list` | Integer | Jedi Guardian class list value |
| `jgd_granted` | Integer | Jedi Guardian class granted value |
| `jgd_reco` | Integer | Jedi Guardian class recommended value |
| `jsn_list` | Integer | Jedi Sentinel class list value |
| `jsn_granted` | Integer | Jedi Sentinel class granted value |
| `jsn_reco` | Integer | Jedi Sentinel class recommended value |
| `drx_list` | Integer | Expert Droid class list value |
| `drx_granted` | Integer | Expert Droid class granted value |
| `drx_reco` | Integer | Expert Droid class recommended value |
| `drc_list` | Integer | Combat Droid class list value |
| `drc_granted` | Integer | Combat Droid class granted value |
| `drc_reco` | Integer | Combat Droid class recommended value |

### Class Availability (K2 Additional)
| Column | Type | Description |
|--------|------|-------------|
| `sas_list` | Integer | Sith Assassin class list value |
| `sas_granted` | Integer | Sith Assassin class granted value |
| `sas_reco` | Integer | Sith Assassin class recommended value |
| `sld_list` | Integer | Sith Lord class list value |
| `sld_granted` | Integer | Sith Lord class granted value |
| `sld_reco` | Integer | Sith Lord class recommended value |
| `sma_list` | Integer | Sith Marauder class list value |
| `sma_granted` | Integer | Sith Marauder class granted value |
| `sma_reco` | Integer | Sith Marauder class recommended value |
| `jwa_list` | Integer | Jedi Watchman class list value |
| `jwa_granted` | Integer | Jedi Watchman class granted value |
| `jwa_reco` | Integer | Jedi Watchman class recommended value |
| `jma_list` | Integer | Jedi Master class list value |
| `jma_granted` | Integer | Jedi Master class granted value |
| `jma_reco` | Integer | Jedi Master class recommended value |
| `jwm_list` | Integer | Jedi Weapon Master class list value |
| `jwm_granted` | Integer | Jedi Weapon Master class granted value |
| `jwm_reco` | Integer | Jedi Weapon Master class recommended value |
| `tec_list` | Integer | Tech Specialist class list value |
| `tec_granted` | Integer | Tech Specialist class granted value |
| `tec_reco` | Integer | Tech Specialist class recommended value |

### Companion Availability (K2)
| Column | Type | Description |
|--------|------|-------------|
| `handmaiden` | Integer | Available to Handmaiden |
| `baodur` | Integer | Available to Bao-Dur |
| `hanharr` | Integer | Available to Hanharr |
| `hk47` | Integer | Available to HK-47 |
| `g0t0` | Integer | Available to G0-T0 |
| `atton` | Integer | Available to Atton |
| `kreia` | Integer | Available to Kreia |

### General Properties
| Column | Type | Description |
|--------|------|-------------|
| `exclusion` | Integer | Exclusion group |
| `usetype` | Integer | Use type |
| `pips` | Integer | UI display pips |

## Feat Categories

### Combat Feats
- **Weapon Proficiency**: Basic weapon training
- **Armor Proficiency**: Armor training
- **Two-Weapon Fighting**: Dual-wielding abilities
- **Critical Strike**: Enhanced critical hits
- **Power Attack**: Powerful attacks
- **Rapid Shot**: Quick ranged attacks

### Force Feats
- **Force Powers**: Various Force abilities
- **Jedi Defense**: Defensive Force techniques
- **Force Focus**: Enhanced Force power usage
- **Force Mastery**: Advanced Force techniques

### Skill Feats
- **Skill Focus**: Enhanced skill usage
- **Stealth**: Improved stealth abilities
- **Persuasion**: Enhanced dialogue options
- **Repair**: Better equipment maintenance

### Class-Specific Feats
- **Jedi Feats**: Force-related abilities
- **Sith Feats**: Dark side abilities
- **Droid Feats**: Droid-specific abilities
- **Tech Feats**: Technology-focused abilities

## Usage in Game

The feats.2da file is used to:

1. **Character Creation**: Determines available feats for each class
2. **Level Progression**: Controls feat selection during leveling
3. **Combat System**: Defines combat-related abilities
4. **Force System**: Controls Force power availability
5. **Skill System**: Enhances skill-based interactions
6. **Class Progression**: Determines class-specific abilities

## Data Tables

- [KotOR I Feats Data](feats-k1.md) - Key feats for K1 with 9 classes
- [KotOR II Feats Data](feats-k2.md) - Key feats for K2 with 16 classes including new Sith and prestige classes

## Technical Notes

- Each row represents a unique feat
- TLK IDs reference the talk table for localized text
- Boolean values are stored as 0/1 in the 2DA format
- Empty cells are represented as "****" in the 2DA format
- Feat constants are used in scripting and game logic
- Class availability determines which classes can use each feat
- Prerequisite feats create feat trees and dependencies

## Integration with Other Systems

- **Character Creation**: Referenced during feat selection
- **Level Progression**: Controls feat point allocation
- **Combat System**: Many feats affect combat mechanics
- **Force System**: Force feats control Force power usage
- **Skill System**: Some feats enhance skill usage
- **Equipment System**: Some feats affect equipment usage
