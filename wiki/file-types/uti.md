# UTI (Item Template) Format

The UTI (Item Template) format is a [GFF (Generic File Format)](gff.md) file used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to define item templates. UTI files serve as blueprints for creating items in the game, containing all the properties, statistics, and behaviors that define how an item functions.

## Overview

UTI files contain:
- Item identification and naming information
- Visual properties (models, icons, appearance)
- Gameplay statistics (damage, armor values, effects)
- Item properties and enchantments
- Usage restrictions and requirements
- Script references for special behaviors

UTI files are loaded by the `ModuleItem` class and used to instantiate items throughout the game world.

## File Structure

UTI files follow the standard [GFF format](gff.md) structure with a specific root node type:

### Root Node Type
- **File Type**: `"UTI "` (Item Template)
- **Format**: [GFF](gff.md) with item-specific field structure

## UTI Field Categories

UTI files contain two distinct categories of fields:

### Template Fields (Original UTI File)
These fields are present in the original UTI template file and define the item's base properties.

### Runtime Fields (Added During Gameplay)
These fields are added when the item is instantiated in the game world or saved in a save game.

## Template Fields (Original UTI File)

Based on the KotOR.js implementation, UTI template files typically contain the following fields:

### Basic Information
| Field Name | Type | Description |
|------------|------|-------------|
| `TemplateResRef` | RESREF | Resource reference for the template |
| `Tag` | CEXOSTRING | Internal tag for the item |
| `LocName` | CEXOLOCSTRING | Localized display name |
| `Description` | CEXOLOCSTRING | Localized description text |
| `Comment` | CEXOSTRING | Developer comments |

### Visual Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `ModelVariation` | BYTE | Model variation index |
| `TextureVariation` | BYTE | Texture variation index |
| `Icon` | RESREF | Icon resource reference |
| `DefaultModel` | RESREF | Default 3D model reference |

### Item Classification
| Field Name | Type | Description |
|------------|------|-------------|
| `BaseItem` | DWORD | Reference to base item from [2DA](2da.md) |
| `ItemClass` | CEXOSTRING | Item class identifier |
| `WeaponType` | BYTE | Weapon type classification |
| `WeaponWield` | BYTE | How the weapon is wielded |
| `WeaponSize` | BYTE | Size category of the weapon |

### Combat Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `DamageFlags` | DWORD | Damage type flags |
| `WeaponDamage` | BYTE | Base weapon damage |
| `WeaponDamageType` | BYTE | Type of damage dealt |
| `CriticalThreat` | BYTE | Critical hit threat range |
| `CriticalHitMultiplier` | BYTE | Critical hit damage multiplier |
| `AttackBonus` | SHORT | Attack bonus modifier |
| `DamageBonus` | SHORT | Damage bonus modifier |

### Armor Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `ACEnchant` | BYTE | Armor class enchantment bonus |
| `BaseAC` | BYTE | Base armor class value |
| `DexBonus` | BYTE | Dexterity bonus limit |
| `ACCheck` | BYTE | Armor check penalty |
| `ArmorCheckPenalty` | BYTE | Armor check penalty value |

### Item Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `Properties` | LIST | List of item properties/enchantments |
| `PropertyList` | LIST | Alternative property list |
| `Cost` | DWORD | Base cost of the item |
| `StackSize` | DWORD | Maximum stack size |
| `Charges` | BYTE | Number of charges (for consumables) |
| `MaxCharges` | BYTE | Maximum number of charges |

### Usage Restrictions
| Field Name | Type | Description |
|------------|------|-------------|
| `RequiredFeat0` | DWORD | First required feat |
| `RequiredFeat1` | DWORD | Second required feat |
| `RequiredFeat2` | DWORD | Third required feat |
| `RequiredFeat3` | DWORD | Fourth required feat |
| `RequiredFeat4` | DWORD | Fifth required feat |
| `MinLevel` | BYTE | Minimum character level |
| `MinStrength` | BYTE | Minimum strength requirement |
| `MinDexterity` | BYTE | Minimum dexterity requirement |
| `MinIntelligence` | BYTE | Minimum intelligence requirement |
| `MinWisdom` | BYTE | Minimum wisdom requirement |
| `MinConstitution` | BYTE | Minimum constitution requirement |
| `MinCharisma` | BYTE | Minimum charisma requirement |

### Script References
| Field Name | Type | Description |
|------------|------|-------------|
| `OnEquip` | RESREF | Script executed when equipped |
| `OnUnequip` | RESREF | Script executed when unequipped |
| `OnActivate` | RESREF | Script executed when activated |
| `OnUserDefined` | RESREF | Script for user-defined events |

### Additional Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `EquipableSlots` | DWORD | Which equipment slots the item can use |
| `CanRotateIcon` | BYTE | Whether the icon can be rotated |
| `GenderSpecific` | BYTE | Gender-specific item flag |
| `PartEnvMap` | BYTE | Environmental mapping flag |
| `Container` | BYTE | Whether the item is a container |
| `RangedWeapon` | BYTE | Whether the item is a ranged weapon |
| `MaxAttackRange` | FLOAT | Maximum attack range |
| `PrefAttackDist` | FLOAT | Preferred attack distance |
| `MinRange` | FLOAT | Minimum attack range |
| `MaxRange` | FLOAT | Maximum attack range |

## Item Properties Structure

The `Properties` field contains a list of item enchantments and effects:

### Property Entry Structure
| Field Name | Type | Description |
|------------|------|-------------|
| `PropertyName` | DWORD | Property type identifier |
| `Subtype` | DWORD | Property subtype |
| `Param1` | DWORD | First parameter |
| `Param1Value` | DWORD | First parameter value |
| `Param2` | DWORD | Second parameter |
| `Param2Value` | DWORD | Second parameter value |
| `CostTable` | DWORD | Cost table reference |
| `CostValue` | DWORD | Cost value |
| `Param1` | DWORD | Additional parameter |
| `ChanceAppear` | BYTE | Chance of property appearing |

## Runtime Fields (Added During Gameplay)

When a UTI item is instantiated in the game world or saved in a save game, additional fields are added:

### Instance Identification
| Field Name | Type | Description |
|------------|------|-------------|
| `ObjectId` | DWORD | Unique object identifier in the game world |

### Item State
| Field Name | Type | Description |
|------------|------|-------------|
| `Identified` | BYTE | Whether the item has been identified |
| `Stolen` | BYTE | Whether the item is marked as stolen |
| `Plot` | BYTE | Whether the item is plot-critical |
| `Dropable` | BYTE | Whether the item can be dropped |
| `Pickpocketable` | BYTE | Whether the item can be pickpocketed |

### Item Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `StackSize` | WORD | Current stack size |
| `Charges` | BYTE | Current number of charges |
| `MaxCharges` | BYTE | Maximum number of charges |
| `Cost` | DWORD | Current cost of the item |
| `AddCost` | DWORD | Additional cost modifiers |

### Visual State
| Field Name | Type | Description |
|------------|------|-------------|
| `ModelVariation` | BYTE | Current model variation |
| `TextureVariation` | BYTE | Current texture variation |

### Upgrade System
| Field Name | Type | Description |
|------------|------|-------------|
| `Upgrades` | DWORD | Upgrade flags |
| `UpgradeSlot0` | DWORD | First upgrade slot |
| `UpgradeSlot1` | DWORD | Second upgrade slot |
| `UpgradeSlot2` | DWORD | Third upgrade slot |
| `UpgradeSlot3` | DWORD | Fourth upgrade slot |
| `UpgradeSlot4` | DWORD | Fifth upgrade slot |
| `UpgradeSlot5` | DWORD | Sixth upgrade slot |

### Localized Text (Runtime)
| Field Name | Type | Description |
|------------|------|-------------|
| `Description` | CEXOLOCSTRING | Current description (may differ from template) |
| `DescIdentified` | CEXOLOCSTRING | Identified description |
| `LocalizedName` | CEXOLOCSTRING | Current localized name |

### Properties List (Runtime)
| Field Name | Type | Description |
|------------|------|-------------|
| `Properties` | LIST | Current item properties/enchantments |
| `PropertyList` | LIST | Alternative property list |

## File Loading Process

1. **GFF Parsing**: Load the UTI file as a standard [GFF](gff.md) file
2. **Template Merging**: Merge with base item data from [2DA](2da.md) files
3. **Runtime Field Addition**: Add runtime fields when item is instantiated
4. **Property Initialization**: Process item properties and enchantments
5. **Model Loading**: Load 3D models and icons
6. **Script Loading**: Load associated scripts if present

## Usage in Game

UTI files are used for:

- **Item Creation**: Instantiating items in the game world
- **Inventory Management**: Defining item properties for inventory systems
- **Combat Calculations**: Providing damage and armor values
- **Visual Representation**: Determining models, icons, and appearance
- **Script Integration**: Executing item-specific behaviors
- **Property System**: Managing enchantments and item effects

## Relationship to Other Formats

UTI files work with several other file formats:

### 2DA Files
- UTI files reference base item data from [2DA](2da.md) files
- Base item properties are merged with template-specific properties
- Data integration: UTI → 2DA → Base item properties

### TLK Files
- UTI files contain string references for names and descriptions
- String references point to [TLK](tlk.md) entries for localization
- Localized content: UTI → TLK → Localized text

### GFF Files
- UTI files are GFF files with item-specific structure
- Follow standard [GFF](gff.md) format and parsing rules
- Template system: GFF → UTI → Item instance

## Usage in Modding

UTI files are essential for:

- **Item Creation**: Creating new items and equipment
- **Item Modification**: Changing existing item properties
- **Balance Changes**: Adjusting damage, costs, and requirements
- **Visual Updates**: Modifying models, icons, and appearance
- **Script Integration**: Adding custom item behaviors
- **Property System**: Creating new enchantments and effects

## File Naming Convention

UTI files typically follow these naming patterns:
- `{itemname}.uti` - Specific item templates
- `{category}_{type}.uti` - Categorized items (e.g., `weap_sword.uti`)
- `{prefix}_{name}.uti` - Prefixed items (e.g., `g_w_lightsaber.uti`)

## Technical Notes

### Template Files (Original UTI)
- All UTI files are [GFF](gff.md) files with `"UTI "` as the file type
- Template fields define the item's base properties and appearance
- String references use the [TLK](tlk.md) localization system
- Model and icon references point to actual game resources
- Script references point to compiled [NCS](ncs.md) files
- Base item data is merged from [2DA](2da.md) files during loading

### Runtime Instances (Save Game Items)
- Runtime fields are added when items are instantiated in the game world
- Save game items contain both template and runtime fields
- Runtime fields track the item's current state and modifications
- Upgrade system fields are only present in runtime instances
- Item properties may be modified from their template values
- Object IDs are assigned when items are placed in the game world

## Common Item Types

Some common UTI file categories in KotOR:

### Weapons
- Lightsabers, blasters, melee weapons
- Different damage types and properties
- Weapon-specific requirements and restrictions

### Armor
- Body armor, helmets, shields
- Armor class and protection values
- Equipment slot restrictions

### Consumables
- Medpacs, stimulants, grenades
- Limited use items with charges
- Temporary effect properties

### Equipment
- Belts, gloves, implants
- Utility and enhancement items
- Special ability grants

### Containers
- Backpacks, pouches, crates
- Inventory management items
- Storage capacity properties
