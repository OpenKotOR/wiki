# UTI (Item Template)

A UTI file describes one item in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): its name, type, appearance, cost and special properties. It is a [GFF](gff.md) file with the type `UTI `.

A UTI doesn't contain everything about an item. Damage, range, weight, equipment slots, feat requirements and so on belong to the item's **base item**, which is a row in [`baseitems.2da`](../odyssey-engine/2da/baseitems.md). The UTI chooses the row and adds what is different about this item.

## File Structure

### Main Fields

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Name of this template, the same as the file name |
| `BaseItem` | INT | Row in `baseitems.2da` |
| `LocalizedName` | CExoLocString | Name of the item |
| `Description` | CExoLocString | Description before the item is identified |
| `DescIdentified` | CExoLocString | Description after the item is identified |
| `Tag` | CExoString | Tag that scripts use to find the item |
| `Charges` | BYTE | Number of charges |
| `Cost` | DWORD | Not read by either game. They use `AddCost` instead |
| `AddCost` | DWORD | Cost of the item in credits, before a [shop](utm.md#prices) changes it. 0 counts as 1 |
| `Stolen` | BYTE | 1 if the item is stolen |
| `StackSize` | WORD | Number of items in the stack |
| `Plot` | BYTE | 1 if the item is a plot item |
| `Identified` | BYTE | 1 if the item is identified. An item with no properties always counts as identified |
| `PropertiesList` | List | Special properties (see [Item Properties](#item-properties)) |
| `PaletteID` | BYTE | Group in the toolset's item list |
| `Comment` | CExoString | Toolset comment |

### Appearance Fields

| Field | Type | Description |
|-------|------|-------------|
| `ModelVariation` | BYTE | Number of the model and icon to use |
| `BodyVariation` | BYTE | Armour only. The games use the `bodyvar` column of `baseitems.2da` instead |
| `TextureVar` | BYTE | Armour only. Number of the texture to use |
| `ModelPart1` | BYTE | Used if `ModelVariation` is missing |
| `ModelPart2`, `ModelPart3` | BYTE | Not read by either game. Found in four KotOR templates |

### TSL Fields

| Field | Type | Description |
|-------|------|-------------|
| `UpgradeLevel` | BYTE | Upgrade level of the item, from 0 to 4 in the game's files |

## Item Properties

Each struct in `PropertiesList` is one special property, such as a damage bonus or a feat.

| Field | Type | Description |
|-------|------|-------------|
| `PropertyName` | WORD | Kind of property: a row in [`itempropdef.2da`](../odyssey-engine/2da/itempropdef.md) |
| `Subtype` | WORD | Row in the subtype table for this property, such as which ability or damage type |
| `CostTable` | BYTE | Which cost table to use: a row in [`iprp_costtable.2da`](../odyssey-engine/2da/iprp_costtable.md) |
| `CostValue` | WORD | Row in the cost table: the size of the bonus |
| `Param1` | BYTE | Which parameter table to use: a row in [`iprp_paramtable.2da`](../odyssey-engine/2da/iprp_paramtable.md), or 255 for none |
| `Param1Value` | BYTE | Row in the parameter table |
| `ChanceAppear` | BYTE | 100 in the games' files |
| `UpgradeType` | BYTE | Optional. The property only applies once this upgrade is installed |

The `subtyperesref` column of `itempropdef.2da` names the subtype table for each property.

## Items in Save Games

A [save game](sav.md) stores a full copy of each item, not a link to its template. The copy has the fields above, except for `TemplateResRef`, `PaletteID` and `Comment`. `Identified` is always saved as 1, and `Cost` holds the cost that the game uses, which is 0 for a plot item. These fields are added:

| Field | Type | Description |
|-------|------|-------------|
| `ObjectId` | DWORD | ID of the object. Not present for items in the party's inventory |
| `MaxCharges` | BYTE | Number of charges when full |
| `Upgrades` | DWORD | Which upgrades are installed, one bit for each |
| `Dropable` | BYTE | 1 if a creature drops the item when it dies |
| `Pickpocketable` | BYTE | 1 if the item can be stolen |
| `NonEquippable` | BYTE | 1 if the item can't be equipped |
| `NewItem` | BYTE | 1 if the item is marked as new in the inventory |
| `DELETING` | BYTE | 1 if the item is being removed |
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position in the area |
| `XOrientation`, `YOrientation`, `ZOrientation` | FLOAT | Direction it faces |

TSL also uses `UpgradeSlot0` to `UpgradeSlot5` (INT) for the upgrade in each slot, with -1 for an empty slot. A slot with the value 0 is left out of the save, and a slot that is left out loads as -1.

Each property in a saved item also has these fields:

| Field | Type | Description |
|-------|------|-------------|
| `UsesPerDay` | BYTE | Number of uses per day. 255 if the field is missing |
| `Useable` | BYTE | 1 if the property can be used |
| `PropUpgrade` | WORD | TSL only. 255 if the field is missing |

## Where Templates Are Used

Other files refer to a UTI by name:

- `EquippedRes` in a [creature's](utc.md) equipment list
- `InventoryRes` in the inventory lists of creatures, [placeables](utp.md) and [merchants](utm.md)

Scripts create items with `CreateItemOnObject`, using the name of the template.

## Technical Notes

- `LocalizedName` and both descriptions normally hold a reference into [`dialog.tlk`](tlk.md) and no text of their own.
- A UTI has no script fields. To react to an item, use the module's scripts or a property that activates a script.
- `Description` and `DescIdentified` can both be filled in even when the item is never unidentified. Set both to be safe.
