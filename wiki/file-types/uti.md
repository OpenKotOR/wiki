# UTI (Item Template) File Format

The UTI (Item Template) file format is a [GFF-based](gff.md) template format used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to define item properties, stats, and behaviors. UTI files serve as blueprints for items that can be instantiated in the game world, equipped by characters, or stored in inventories.

## File Structure

UTI files follow the standard [GFF format](gff.md) structure with a specific set of fields for item templates. The file contains both template fields (present in the original UTI file) and runtime fields (added when the item is instantiated in the game).

## Template Fields (Original UTI File)

These fields are present in the original UTI template file and define the item's base properties.

### Basic Information
| Field Name | Type | Description |
|------------|------|-------------|
| `TemplateResRef` | RESREF | Resource reference for the template |
| `LocalizedName` | CExoLocString | Localized display name |
| `Description` | CExoLocString | Item description |
| `DescIdentified` | CExoLocString | Description when identified |
| `BaseItem` | INT | Reference to [baseitems.2da](2da.md) entry |
| `ItemClass` | CExoString | Item class identifier |

### Visual Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `ModelVariation` | BYTE | 3D model variation (1-255) |
| `TextureVar` | BYTE | Texture variation (1-255) |
| `PaletteID` | BYTE | Color palette identifier |
| `EquippedRes` | RESREF | 3D model when equipped |
| `InventoryRes` | RESREF | 2D icon when in inventory |

### Item Classification
| Field Name | Type | Description |
|------------|------|-------------|
| `ItemType` | BYTE | Type of item (weapon, armor, etc.) |
| `WeaponType` | BYTE | Weapon type classification |
| `WeaponWield` | BYTE | How the weapon is wielded |
| `RangedWeapon` | BYTE | Whether it's a ranged weapon |
| `WeaponSize` | BYTE | Size category of the weapon |

### Combat Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `DamageFlags` | DWORD | Damage type flags |
| `NumDice` | BYTE | Number of damage dice |
| `DieToRoll` | BYTE | Type of dice to roll |
| `CriticalThreat` | BYTE | Critical threat range |
| `CriticalHitMultiplier` | BYTE | Critical hit damage multiplier |
| `MaxAttackRange` | FLOAT | Maximum attack range |
| `PrefAttackDist` | FLOAT | Preferred attack distance |
| `MinRange` | FLOAT | Minimum attack range |
| `MaxRange` | FLOAT | Maximum attack range |

### Usage Restrictions
| Field Name | Type | Description |
|------------|------|-------------|
| `RequiredFeat0` | INT | Required feat 1 |
| `RequiredFeat1` | INT | Required feat 2 |
| `RequiredFeat2` | INT | Required feat 3 |
| `RequiredFeat3` | INT | Required feat 4 |
| `RequiredFeat4` | INT | Required feat 5 |
| `RequiredClass` | BYTE | Required character class |
| `RequiredAlign` | BYTE | Required alignment |
| `RequiredAlignGroup` | BYTE | Required alignment group |

### Script References
| Field Name | Type | Description |
|------------|------|-------------|
| `OnEquip` | RESREF | Script to run when equipped |
| `OnUnEquip` | RESREF | Script to run when unequipped |
| `OnActivate` | RESREF | Script to run when activated |
| `OnUserDefined` | RESREF | User-defined script |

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
| `Stolen` | BYTE | Whether the item was stolen |
| `Plot` | BYTE | Whether the item is plot-critical |
| `Dropable` | BYTE | Whether the item can be dropped |
| `Pickpocketable` | BYTE | Whether the item can be pickpocketed |

### Item Properties
| Field Name | Type | Description |
|------------|------|-------------|
| `StackSize` | WORD | Number of items in the stack |
| `Charges` | BYTE | Current number of charges |
| `MaxCharges` | BYTE | Maximum number of charges |
| `Cost` | DWORD | Base cost of the item |
| `AddCost` | DWORD | Additional cost modifiers |

### Visual State
| Field Name | Type | Description |
|------------|------|-------------|
| `ModelVariation` | BYTE | Current model variation |
| `TextureVariation` | BYTE | Current texture variation |

### Upgrade System
| Field Name | Type | Description |
|------------|------|-------------|
| `Upgrades` | DWORD | Number of upgrades applied |
| `UpgradeLevel` | BYTE | Current upgrade level |
| `UpgradeSlot0` | INT | Upgrade in slot 0 |
| `UpgradeSlot1` | INT | Upgrade in slot 1 |
| `UpgradeSlot2` | INT | Upgrade in slot 2 |
| `UpgradeSlot3` | INT | Upgrade in slot 3 |
| `UpgradeSlot4` | INT | Upgrade in slot 4 |
| `UpgradeSlot5` | INT | Upgrade in slot 5 |

### Localized Text
| Field Name | Type | Description |
|------------|------|-------------|
| `Description` | CExoLocString | Current description |
| `DescIdentified` | CExoLocString | Identified description |
| `LocalizedName` | CExoLocString | Current display name |

### Properties List
| Field Name | Type | Description |
|------------|------|-------------|
| `PropertiesList` | LIST | List of item properties (enchantments, etc.) |

### Position and Orientation
| Field Name | Type | Description |
|------------|------|-------------|
| `XPosition` | FLOAT | X coordinate in world |
| `YPosition` | FLOAT | Y coordinate in world |
| `ZPosition` | FLOAT | Z coordinate in world |
| `XOrientation` | FLOAT | X rotation in radians |
| `YOrientation` | FLOAT | Y rotation in radians |
| `ZOrientation` | FLOAT | Z rotation in radians |

## Item Properties System

Items can have various properties that modify their behavior:

### Property Types
- **Enchantment Bonuses**: Stat bonuses, damage bonuses, etc.
- **Special Abilities**: Cast spell, disguise, etc.
- **Restrictions**: Class restrictions, alignment restrictions
- **Visual Effects**: Glow effects, particle effects

### Property Structure
Each property in the `PropertiesList` contains:
- **Property Name**: Type of property
- **Sub Type**: Specific variant of the property
- **Value**: Numerical value for the property
- **Duration**: How long the property lasts

## File Loading Process

1. **Template Loading**: Load the UTI template file
2. **Base Item Resolution**: Resolve the `BaseItem` reference to [baseitems.2da](2da.md)
3. **Property Initialization**: Initialize item properties from template
4. **Runtime Field Addition**: Add runtime fields when instantiated
5. **Model Loading**: Load 3D models and textures
6. **Script Compilation**: Compile associated scripts

## Usage in Game

UTI files are used for:

- **Weapons**: Swords, blasters, lightsabers, etc.
- **Armor**: Clothing, armor pieces, robes
- **Accessories**: Belts, gloves, boots, etc.
- **Consumables**: Medpacs, stimulants, grenades
- **Miscellaneous**: Keys, quest items, components
- **Upgrade Components**: Weapon and armor upgrades

## Item Categories

### Weapons
- **Melee Weapons**: Swords, staffs, vibroblades
- **Ranged Weapons**: Blasters, rifles, pistols
- **Lightsabers**: Single, double, short lightsabers
- **Thrown Weapons**: Grenades, thermal detonators

### Armor
- **Light Armor**: Clothing, light protective gear
- **Medium Armor**: Combat suits, medium protection
- **Heavy Armor**: Heavy combat armor, power armor
- **Robes**: Jedi robes, Sith robes, special clothing

### Accessories
- **Belts**: Utility belts, weapon belts
- **Gloves**: Combat gloves, utility gloves
- **Boots**: Combat boots, utility boots
- **Implants**: Cybernetic enhancements

## Technical Notes

- **GFF Format**: UTI files use the standard GFF binary format
- **Endianness**: All multi-byte values are stored in little-endian format
- **String Encoding**: Text fields use UTF-8 encoding
- **Resource References**: RESREF fields are 16-byte null-padded strings
- **Localization**: CExoLocString fields support multiple languages
- **Template Inheritance**: Items inherit properties from their base item type

## Related File Formats

- **[GFF](gff.md)** - Base format for UTI files
- **[2DA](2da.md)** - [baseitems.2da](2da.md) defines base item properties
- **[TLK](tlk.md)** - Localized strings for item names and descriptions
- **[MDL](mdl.md)** - 3D models for equipped items
- **[TPC](tpc.md)** - Textures for item models and icons
- **[ERF](erf.md)** - Archive format that contains UTI files
- **[KEY](key.md)** - Resource index that references UTI files