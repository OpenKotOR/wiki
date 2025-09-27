# Skills (skills.2da)

The `skills.2da` file defines all available skills in KotOR, including their properties, class availability, and usage mechanics. This file is essential for the skill system and character progression.

## File Structure

The skills.2da file is a 2D array where:
- **Rows**: Represent individual skills
- **Columns**: Define skill properties and class availability
- **Values**: Skill-specific data for gameplay mechanics

## Column Definitions

### Basic Information
| Column | Type | Description |
|--------|------|-------------|
| `label` | String | Internal skill identifier |
| `name` | TLK ID | Display name (references TLK file) |
| `description` | TLK ID | Skill description text |
| `icon` | String | Icon resource reference |

### Skill Properties
| Column | Type | Description |
|--------|------|-------------|
| `untrained` | Boolean | Can be used without training |
| `keyability` | String | Primary ability score (STR, DEX, CON, WIS, INT, CHA) |
| `armorcheckpenalty` | Boolean | Affected by armor check penalty |
| `allclassescanuse` | Boolean | Available to all classes |
| `category` | String | Skill category grouping |
| `maxcr` | Integer | Maximum challenge rating |
| `constant` | String | Skill constant identifier |
| `hostileskill` | Boolean | Can be used in hostile situations |

### Class Availability (K1)
| Column | Type | Description |
|--------|------|-------------|
| `scd_class` | Boolean | Available to Scout class |
| `scd_reco` | Boolean | Recommended for Scout class |
| `sol_class` | Boolean | Available to Soldier class |
| `sol_reco` | Boolean | Recommended for Soldier class |
| `sct_class` | Boolean | Available to Scoundrel class |
| `sct_reco` | Boolean | Recommended for Scoundrel class |
| `jcn_class` | Boolean | Available to Jedi Consular class |
| `jcn_reco` | Boolean | Recommended for Jedi Consular class |
| `jgd_class` | Boolean | Available to Jedi Guardian class |
| `jgd_reco` | Boolean | Recommended for Jedi Guardian class |
| `jsn_class` | Boolean | Available to Jedi Sentinel class |
| `jsn_reco` | Boolean | Recommended for Jedi Sentinel class |
| `drx_class` | Boolean | Available to Expert Droid class |
| `drx_reco` | Boolean | Recommended for Expert Droid class |
| `drc_class` | Boolean | Available to Combat Droid class |
| `drc_reco` | Boolean | Recommended for Combat Droid class |

### Class Availability (K2 Additional)
| Column | Type | Description |
|--------|------|-------------|
| `sas_class` | Boolean | Available to Sith Assassin class |
| `sas_reco` | Boolean | Recommended for Sith Assassin class |
| `sld_class` | Boolean | Available to Sith Lord class |
| `sld_reco` | Boolean | Recommended for Sith Lord class |
| `sma_class` | Boolean | Available to Sith Marauder class |
| `sma_reco` | Boolean | Recommended for Sith Marauder class |
| `jwa_class` | Boolean | Available to Jedi Watchman class |
| `jwa_reco` | Boolean | Recommended for Jedi Watchman class |
| `jma_class` | Boolean | Available to Jedi Master class |
| `jma_reco` | Boolean | Recommended for Jedi Master class |
| `jwm_class` | Boolean | Available to Jedi Weapon Master class |
| `jwm_reco` | Boolean | Recommended for Jedi Weapon Master class |
| `tec_class` | Boolean | Available to Tech Specialist class |
| `tec_reco` | Boolean | Recommended for Tech Specialist class |

### General Availability
| Column | Type | Description |
|--------|------|-------------|
| `droidcanuse` | Boolean | Available to droid classes |
| `npccanuse` | Boolean | Available to NPCs |

## KotOR I Skills

### Core Skills
| ID | Skill | Key Ability | Untrained | Armor Penalty | Description |
|----|-------|-------------|-----------|---------------|-------------|
| 0 | Computer Use | INT | Yes | No | Hacking computers and terminals |
| 1 | Demolitions | INT | No | Yes | Setting and disarming explosives |
| 2 | Stealth | DEX | No | Yes | Moving unseen and hiding |
| 3 | Awareness | WIS | Yes | No | Detecting traps and hidden objects |
| 4 | Persuade | CHA | Yes | No | Convincing others through dialogue |
| 5 | Repair | INT | Yes | No | Fixing equipment and droids |
| 6 | Security | WIS | No | No | Picking locks and disabling traps |
| 7 | Treat Injury | WIS | Yes | No | Healing and medical treatment |

## KotOR II Skills

### Same as K1
- All 8 skills from K1 are present in K2
- Same basic properties and mechanics
- Enhanced class availability for new classes

## Skill Categories

### Technical Skills
- **Computer Use**: Hacking and computer interaction
- **Demolitions**: Explosives and traps
- **Repair**: Equipment maintenance and droid repair
- **Security**: Lockpicking and trap disarming

### Social Skills
- **Persuade**: Dialogue and negotiation
- **Awareness**: Perception and detection

### Physical Skills
- **Stealth**: Movement and concealment
- **Treat Injury**: Medical and healing

## Class Skill Availability

### High Skill Classes (K1)
- **Scoundrel**: Best skill access, most recommended skills
- **Scout**: Good skill access, balanced recommendations
- **Expert Droid**: Moderate skill access, technical focus

### Moderate Skill Classes (K1)
- **Jedi Sentinel**: Balanced skill access
- **Jedi Consular**: Limited skill access, Force focus
- **Combat Droid**: Limited skill access, combat focus

### Low Skill Classes (K1)
- **Soldier**: Minimal skill access, combat focus
- **Jedi Guardian**: Minimal skill access, combat focus

### New Classes (K2)
- **Sith Classes**: Similar skill access to Jedi equivalents
- **Prestige Classes**: Enhanced skill access
- **Tech Specialist**: Best technical skill access

## Usage in Game

The skills.2da file is used to:

1. **Character Creation**: Determines available skills for each class
2. **Skill Checks**: Defines skill mechanics and requirements
3. **Class Progression**: Controls which skills can be improved
4. **Gameplay Mechanics**: Determines skill-based interactions
5. **NPC Behavior**: Controls NPC skill usage
6. **Equipment Requirements**: Some items require specific skills

## Data Tables

- [KotOR I Skills Data](skills-k1.md) - Complete skill data for K1 with 8 skills and 9 classes
- [KotOR II Skills Data](skills-k2.md) - Complete skill data for K2 with 8 skills and 16 classes including new Sith and prestige classes

## Technical Notes

- Each row represents a unique skill
- TLK IDs reference the talk table for localized text
- Boolean values are stored as 0/1 in the 2DA format
- Empty cells are represented as "****" in the 2DA format
- Skill constants are used in scripting and game logic
- Class availability determines which classes can use each skill

## Integration with Other Systems

- **Character Creation**: Referenced during skill selection
- **Level Progression**: Controls skill point allocation
- **Combat System**: Some skills affect combat mechanics
- **Dialogue System**: Persuade skill affects conversation options
- **Equipment System**: Some items require specific skills
- **Trap System**: Demolitions and Security skills for trap handling
