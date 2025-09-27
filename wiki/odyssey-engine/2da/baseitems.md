# Base Items 2DA File

The `baseitems.2da` file is a critical data table in KotOR that defines the fundamental properties and characteristics of all item types in the game. This file serves as the foundation for the item system, providing base statistics, visual properties, and behavioral rules for every item category.

## File Format

- **File Type**: [2DA (2D Array)](../file-types/2da.md) binary format
- **Location**: `data/2da/baseitems.2da`
- **Purpose**: Defines base item properties and characteristics

## Structure

The file contains multiple columns defining various aspects of each item type, with each row representing a different base item type.

## Column Definitions

### Basic Information
| Column Name | Type | Description |
|-------------|------|-------------|
| `name` | Number | String reference ID for the item's name in [TLK](../file-types/tlk.md) files |
| `label` | String | Internal label/identifier for the item type |
| `description` | Number | String reference ID for the item's description in [TLK](../file-types/tlk.md) files |

### Visual Properties
| Column Name | Type | Description |
|-------------|------|-------------|
| `defaultmodel` | String | Default 3D model resource reference |
| `defaulticon` | String | Default icon resource reference |
| `modeltype` | Number | Model type identifier (affects rendering) |
| `genderspecific` | Number | Gender-specific model variant (0=both, 1=male, 2=female) |
| `partenvmap` | Boolean | Whether the model uses environment mapping |
| `walkdist` | Boolean | Whether the icon can be rotated in inventory |
| `rotateonground` | Boolean | Whether the item rotates when dropped on ground |

### Equipment Properties
| Column Name | Type | Description |
|-------------|------|-------------|
| `equipableslots` | Number | Bitmask defining which equipment slots this item can occupy |
| `itemclass` | String | Item class identifier |
| `container` | Boolean | Whether this item can contain other items |
| `stacking` | Number | Maximum stack size for this item type |
| `itemmultiplier` | Number | Cost multiplier for this item type |

### Weapon Properties
| Column Name | Type | Description |
|-------------|------|-------------|
| `weaponwield` | Number | How the weapon is wielded (one-handed, two-handed, etc.) |
| `weapontype` | Number | Weapon type classification |
| `weaponsize` | Number | Weapon size category |
| `rangedweapon` | Boolean | Whether this is a ranged weapon |
| `maxattackrange` | Number | Maximum attack range for ranged weapons |
| `prefattackdist` | Number | Preferred attack distance |
| `minrange` | Number | Minimum effective range |
| `maxrange` | Number | Maximum effective range |
| `damageflags` | Number | Damage type flags (slashing, piercing, etc.) |
| `numdice` | Number | Number of dice rolled for damage |
| `dietoroll` | Number | Type of die rolled (4, 6, 8, 10, 12, 20, 100) |
| `critthreat` | Number | Critical threat range (e.g., 20 = 20, 19-20 = 2) |
| `crithitmult` | Number | Critical hit damage multiplier |
| `bloodcolr` | String | Blood color when weapon hits ('S' for standard) |
| `weaponmattype` | Number | Weapon material type |
| `ammunitiontype` | Number | Required ammunition type for ranged weapons |

### Armor Properties
| Column Name | Type | Description |
|-------------|------|-------------|
| `ac_enchant` | Boolean | Whether this armor can be enchanted |
| `baseac` | Number | Base armor class provided |
| `accheck` | Boolean | Whether this armor affects AC checks |
| `armorcheckpen` | Boolean | Whether this armor imposes check penalties |
| `armortype` | String | Armor type classification |

### Cost and Economy
| Column Name | Type | Description |
|-------------|------|-------------|
| `basecost` | Number | Base cost of the item |
| `storepanelsort` | Number | Sort order in store panels |

### Item Properties System
| Column Name | Type | Description |
|-------------|------|-------------|
| `maxprops` | Number | Maximum number of properties this item can have |
| `minprops` | Number | Minimum number of properties this item can have |
| `propcolumn` | Number | Property column reference for random generation |

### Feat Requirements
| Column Name | Type | Description |
|-------------|------|-------------|
| `reqfeat0` | Number | First required feat ID (-1 = none) |
| `reqfeat1` | Number | Second required feat ID (-1 = none) |
| `reqfeat2` | Number | Third required feat ID (-1 = none) |
| `reqfeat3` | Number | Fourth required feat ID (-1 = none) |
| `reqfeat4` | Number | Fifth required feat ID (-1 = none) |

### Audio Properties
| Column Name | Type | Description |
|-------------|------|-------------|
| `invsoundtype` | Number | Inventory sound type |
| `powerupsnd` | String | Sound played when item is powered up |
| `powerdownsnd` | String | Sound played when item is powered down |
| `poweredsnd` | String | Sound played while item is powered |

### Advanced Properties
| Column Name | Type | Description |
|-------------|------|-------------|
| `itemtype` | Number | Item type classification |
| `bodyvar` | String | Body variation ('B', 'F', 'S', 'L' for different body types) |
| `specfeat` | Number | Special feat reference |
| `focfeat` | Number | Focus feat reference |
| `droidorhuman` | Number | Whether usable by droids, humans, or both |
| `denysubrace` | Number | Subrace restrictions |
| `baseitemstatref` | Number | Reference to base item statistics |
| `chargesstarting` | Number | Starting number of charges for charged items |
| `powereditem` | Number | Whether this is a powered item |
| `tenthlbs` | Number | Weight in tenths of pounds |

## KotOR I Base Items Overview

The baseitems.2da file contains 92 different base item types in KotOR I, covering:

- **Melee Weapons** (0-7): Staffs, swords, and vibro weapons
- **Lightsabers** (8-11): Various lightsaber types and crystals
- **Ranged Weapons** (12-24): Blasters, rifles, and heavy weapons
- **Grenades** (25-34): Various explosive and area-effect weapons
- **Armor & Clothing** (35-47): Robes, armor classes, and accessories
- **Implants** (48-50): Cybernetic enhancements
- **Utility Items** (52-65): Medical equipment, tools, and devices
- **Droid Equipment** (66-76): Specialized droid components
- **Additional Weapons** (77-84): Special and creature weapons
- **Special Items** (85-91): Plot items, clothing, and unique equipment

### Key Column Explanations

- **ID**: Row index (base item ID)
- **Name**: String reference ID for item name in TLK files
- **Equip Slots**: Bitmask defining equipment slots (hexadecimal)
- **Label**: Internal identifier for the item type
- **Model**: 3D model resource reference
- **Icon**: Icon resource reference
- **Weapon Wield**: How weapon is held (1=one-handed, 2=two-handed, 3=double-bladed, 4=pistol, 5=rifle, 6=heavy)
- **Weapon Type**: Weapon classification (1=melee, 4=ranged)
- **Damage**: Damage dice notation (e.g., 1d6, 2d8)
- **Dice**: Number of dice rolled
- **Crit**: Critical hit multiplier
- **Base Cost**: Base cost multiplier
- **AC**: Armor class provided
- **Item Type**: Item category (0=weapon, 1=armor, 2=droid equipment)

## KotOR I Base Items Data Table

The following table shows the actual contents of the `baseitems.2da` file from KotOR I, with key columns highlighted:

[baseitems-k1.md](./baseitems-k1.md) | [baseitems-k2.md](./baseitems-k2.md)

## KotOR II Differences

KotOR II introduces several changes and additions to the base items system:

### Completely New Items in KotOR II

These items are entirely new in KotOR II and have no equivalent in KotOR I:

| ID | Name | Description | Type | Equipment Slots | Damage | Range | Special Properties |
|----|------|-------------|------|-----------------|--------|-------|-------------------|
| 91 | Wrist_Launcher | Wrist-mounted weapon launcher | Weapon | 0x00180 (Forearm) | N/A | N/A | Requires feat 208 |
| 92 | Rocket | Projectile ammunition | Ammunition | N/A | N/A | 25 | Thrown weapon |
| 93 | Force_Pike | Melee weapon with extended reach | Melee Weapon | 0x00010 (Two-handed) | 2d6 | 10 | Two-handed, requires feat 44 |
| 94 | Squad_Recovery_kit | Enhanced medical equipment | Utility | N/A | N/A | N/A | Medical device |
| 95 | Chemicals | Crafting material | Component | N/A | N/A | N/A | Stackable (15000) |
| 96 | Components | Crafting material | Component | N/A | N/A | N/A | Stackable (15000) |
| 97 | Sonic_Grenade_Type2 | Alternative sonic grenade | Grenade | N/A | N/A | 25 | Thrown weapon |
| 98 | Armor_Armd_Flight_Suit | Flight suit armor | Armor | 0x00002 (Body) | N/A | N/A | AC +5, Dex +4 |
| 99 | Restrictive_Jedi_Robe | Special Jedi robe variant | Armor | 0x00002 (Body) | N/A | N/A | AC +0, Dex +5 |
| 100 | Slave_Outfit | Slave clothing | Clothing | 0x00002 (Body) | N/A | N/A | Basic clothing |
| 101 | Upgrade_Items | Generic upgrade components | Component | N/A | N/A | N/A | Stackable (300) |
| 102 | Armor_Zeison_Sha | Zeison Sha armor | Armor | 0x00002 (Body) | N/A | N/A | AC +3, Dex +4 |
| 103 | Miner_Uniform | Mining work clothing | Clothing | 0x00002 (Body) | N/A | N/A | AC +1, Dex -1 |

### New Items in KotOR II

| ID | Name | Description | Type |
|----|------|-------------|------|
| 91 | Wrist_Launcher | Wrist-mounted weapon launcher | Weapon |
| 92 | Rocket | Projectile ammunition | Ammunition |
| 93 | Force_Pike | Melee weapon with extended reach | Melee Weapon |
| 94 | Squad_Recovery_kit | Enhanced medical equipment | Utility |
| 95 | Chemicals | Crafting material | Component |
| 96 | Components | Crafting material | Component |
| 97 | Sonic_Grenade_Type2 | Alternative sonic grenade | Grenade |
| 98 | Armor_Armd_Flight_Suit | Flight suit armor | Armor |
| 99 | Restrictive_Jedi_Robe | Special Jedi robe variant | Armor |
| 100 | Slave_Outfit | Slave clothing | Clothing |
| 101 | Upgrade_Items | Generic upgrade components | Component |
| 102 | Armor_Zeison_Sha | Zeison Sha armor | Armor |
| 103 | Miner_Uniform | Mining work clothing | Clothing |

### Modified Items in KotOR II

| ID | Item | K1 Value | K2 Value | Change |
|----|------|----------|----------|--------|
| 8 | Lightsaber | 2d8 damage | 2d10 damage | +2 damage |
| 9 | Double_Bladed_Lightsaber | 2d10 damage | 2d12 damage | +2 damage |
| 10 | Short_Lightsaber | 2d6 damage | 2d8 damage | +2 damage |
| 12 | Blaster_Pistol | 1d6 damage | 1d8 damage | +2 damage |
| 13 | Heavy_Blaster | 1d8 damage | 1d10 damage | +2 damage |
| 14 | Hold_Out_Blaster | 1d4 damage | 1d4 damage | No change |
| 15 | Ion_Blaster | 1d4 damage | 1d6 damage | +2 damage |
| 16 | Disrupter_Pistol | 1d4 damage | 1d6 damage | +2 damage |
| 17 | Sonic_Pistol | 1d4 damage | 1d4 damage | No change |
| 18 | Ion_Rifle | 1d6 damage | 1d10 damage | +4 damage |
| 19 | Bowcaster | 1d10 damage | 1d10 damage | No change |
| 20 | Blaster_Carbine | 1d8 damage | 1d12 damage | +4 damage |
| 21 | Disrupter_Rifle | 1d6 damage | 1d10 damage | +4 damage |
| 22 | Sonic_Rifle | 1d6 damage | 1d10 damage | +4 damage |
| 23 | Repeating_Blaster | 1d8 damage | 2d6 damage | +4 damage |
| 24 | Heavy_Repeating_Blaster | 1d10 damage | 2d8 damage | +6 damage |
| 36 | Jedi_Knight_Robe | a_KghtRobe model | a_MstrRobe model | Model change |
| 37 | Jedi_Master_Robe | a_MstrRobe model | a_MstrRobe model | No change |
| 64 | Plot_Useable_Items | 100 range | 350 range | +250 range |
| 65 | Aesthetic_Item | 100 range | 350 range | +250 range |
| 77 | Blaster_Rifle | 1d8 damage | 1d12 damage | +4 damage |
| 80 | Gammorean_Battleaxe | 0x00010 slots | 0x00030 slots | Equipment slot change |

### Enhanced Weapon Balance

KotOR II significantly improves weapon balance by:

1. **Increased Damage**: Most weapons deal more damage in K2
2. **Better Scaling**: Ranged weapons have more consistent damage progression
3. **Improved Critical Hits**: Many weapons have better critical hit multipliers
4. **Enhanced Ranged Weapons**: All blaster weapons received damage buffs

### New Crafting System

KotOR II introduces several new item types for the enhanced crafting system:

- **Chemicals**: Used in item creation and upgrades
- **Components**: Generic crafting materials
- **Upgrade_Items**: Specialized upgrade components
- **Enhanced Medical Equipment**: Squad recovery kits with better functionality

### Armor Improvements

New armor types in KotOR II include:

- **Flight Suits**: Specialized armor for specific environments
- **Restrictive Jedi Robes**: Variant Jedi clothing with different properties
- **Zeison Sha Armor**: Faction-specific armor
- **Miner Uniforms**: Work clothing with specific bonuses

### Equipment Slot Changes

Some items have different equipment slot requirements in K2:

- **Gammorean Battleaxe**: Changed from two-handed (0x00010) to one-handed (0x00030)
- **Wrist Launcher**: New equipment slot (0x00180) for forearm-mounted weapons

## Usage in Game

The baseitems.2da file is used to:

1. **Item Creation**: When creating new items, the game references this table for base properties
2. **Property Validation**: Ensures items have appropriate properties for their type
3. **Visual Rendering**: Determines which models and icons to use
4. **Combat Calculations**: Provides base damage, range, and other combat statistics
5. **Equipment Rules**: Defines what can be equipped where and by whom
6. **Store Pricing**: Determines base costs for items in stores
7. **Property Generation**: Controls random property assignment for loot

## Technical Notes

- Each row in the table represents a unique base item type
- Many columns use reference IDs that point to other game data (TLK strings, feat IDs, etc.)
- Boolean values are stored as 0/1 in the 2DA format
- Empty cells are represented as "****" in the 2DA format
