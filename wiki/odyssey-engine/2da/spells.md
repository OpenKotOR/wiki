# Spells/Force Powers (spells.2da)

The `spells.2da` file defines all available Force powers and spells in KotOR, including their properties, requirements, and class availability. This file is essential for the Force system and spellcasting mechanics.

## File Structure

The spells.2da file is a 2D array where:
- **Rows**: Represent individual Force powers/spells
- **Columns**: Define spell properties and class availability
- **Values**: Spell-specific data for gameplay mechanics

## Column Definitions

### Basic Information
| Column | Type | Description |
|--------|------|-------------|
| `label` | String | Internal spell identifier |
| `name` | TLK ID | Display name (references TLK file) |
| `spelldesc` | TLK ID | Spell description text |
| `iconresref` | String | Icon resource reference |

### Spell Properties
| Column | Type | Description |
|--------|------|-------------|
| `forcepoints` | Integer | Force points required to cast |
| `goodevil` | String | Alignment requirement (G=Good, E=Evil, -=Neutral) |
| `usertype` | Integer | User type restriction |
| `prerequisites` | Integer | Prerequisite spell ID |
| `masterspell` | Integer | Master spell ID |
| `inate` | Boolean | Innate ability |
| `maxcr` | Integer | Maximum challenge rating |
| `category` | Integer | Spell category (hex) |
| `range` | String | Spell range (S=Self, M=Medium, L=Long, W=Weapon) |

### Visual Effects
| Column | Type | Description |
|--------|------|-------------|
| `conjtime` | Integer | Conjuration time (ms) |
| `conjanim` | String | Conjuration animation |
| `conjheadvisual` | String | Conjuration head visual effect |
| `conjhandvisual` | String | Conjuration hand visual effect |
| `conjgrndvisual` | String | Conjuration ground visual effect |
| `conjsoundvfx` | String | Conjuration sound effect |
| `conjsoundmale` | String | Male conjuration sound |
| `conjsoundfemale` | String | Female conjuration sound |
| `castanim` | String | Casting animation |
| `casttime` | Integer | Casting time (ms) |
| `castheadvisual` | String | Casting head visual effect |
| `casthandvisual` | String | Casting hand visual effect |
| `castgrndvisual` | String | Casting ground visual effect |
| `castsound` | String | Casting sound effect |

### Projectile Effects
| Column | Type | Description |
|--------|------|-------------|
| `catchtime` | Integer | Catch time (ms) |
| `catchanim` | String | Catch animation |
| `proj` | Boolean | Has projectile |
| `projmodel` | String | Projectile model |
| `projtype` | String | Projectile type |
| `projspwnpoint` | String | Projectile spawn point |
| `projsound` | String | Projectile sound |
| `projorientation` | String | Projectile orientation |

### Spell Mechanics
| Column | Type | Description |
|--------|------|-------------|
| `immunitytype` | Integer | Immunity type |
| `itemimmunity` | Integer | Item immunity |
| `forcehostile` | Boolean | Hostile Force power |
| `forcefriendly` | Boolean | Friendly Force power |
| `forcepassive` | Boolean | Passive Force power |
| `forcepriority` | Integer | Force priority |
| `dark_recom` | Integer | Dark side recommendation |
| `light_recom` | Integer | Light side recommendation |
| `exclusion` | Integer | Exclusion group |
| `requireitemmask` | Integer | Required item mask |
| `forbiditemmask` | Integer | Forbidden item mask |
| `pips` | Integer | UI display pips |
| `itemtargeting` | Boolean | Item targeting |
| `hostilesetting` | Boolean | Hostile setting |

### Class Availability (K1)
| Column | Type | Description |
|--------|------|-------------|
| `guardian` | Integer | Jedi Guardian availability |
| `consular` | Integer | Jedi Consular availability |
| `sentinel` | Integer | Jedi Sentinel availability |

### Class Availability (K2 Additional)
| Column | Type | Description |
|--------|------|-------------|
| `weapmstr` | Integer | Jedi Weapon Master availability |
| `jedimaster` | Integer | Jedi Master availability |
| `watchman` | Integer | Jedi Watchman availability |
| `marauder` | Integer | Sith Marauder availability |
| `sithlord` | Integer | Sith Lord availability |
| `assassin` | Integer | Sith Assassin availability |

### Form Restrictions (K2)
| Column | Type | Description |
|--------|------|-------------|
| `formmask` | Integer | Form restriction mask |

## Force Power Categories

### Alter Powers (0x1101)
- **Force Jump**: Enhanced jumping ability
- **Force Speed**: Enhanced movement speed
- **Force Valor**: Ability score enhancement
- **Force Armor**: Protective Force barrier
- **Force Shield**: Defensive Force barrier

### Control Powers (0x1808)
- **Force Push**: Force push ability
- **Force Pull**: Force pull ability
- **Force Wave**: Area Force push
- **Force Whirlwind**: Area Force pull
- **Force Stun**: Stunning Force power

### Sense Powers (0x1011)
- **Force Sight**: Enhanced perception
- **Force Sense**: Force detection ability
- **Force Precognition**: Future sight ability
- **Force Telepathy**: Mind reading ability
- **Force Camouflage**: Stealth Force power

### Dark Side Powers
- **Force Lightning**: Dark side lightning attack
- **Force Choke**: Dark side choke attack
- **Force Storm**: Area Force lightning
- **Force Drain**: Life-draining Force power
- **Force Plague**: Disease-causing Force power

### Light Side Powers
- **Force Heal**: Healing Force power
- **Force Cure**: Disease curing Force power
- **Force Valor**: Ability score enhancement
- **Force Aura**: Aura of Force power
- **Force Resistance**: Force power resistance

## Usage in Game

The spells.2da file is used to:

1. **Force System**: Defines all Force powers available to characters
2. **Class Progression**: Determines which powers each class can learn
3. **Combat System**: Controls Force power usage in combat
4. **Visual Effects**: Defines spell animations and effects
5. **Alignment System**: Restricts powers based on character alignment
6. **Spell Progression**: Controls when powers become available

## Data Tables

- [KotOR I Spells Data](spells-k1.md) - Key Force powers for K1 with 3 Jedi classes
- [KotOR II Spells Data](spells-k2.md) - Key Force powers for K2 with 9 Force-using classes including new Sith and prestige classes

## Technical Notes

- Each row represents a unique Force power/spell
- TLK IDs reference the talk table for localized text
- Boolean values are stored as 0/1 in the 2DA format
- Empty cells are represented as "****" in the 2DA format
- Spell constants are used in scripting and game logic
- Class availability determines which classes can use each power
- Alignment requirements restrict power usage based on character alignment

## Integration with Other Systems

- **Force System**: Core component of the Force power system
- **Combat System**: Many powers affect combat mechanics
- **Character Progression**: Controls Force power learning
- **Visual System**: Defines spell effects and animations
- **Audio System**: Controls spell sounds and effects
- **Alignment System**: Restricts powers based on character alignment
