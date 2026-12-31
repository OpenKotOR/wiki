# ITP (Toolset Palette)

An ITP file holds a palette: the tree of categories a level editor shows when picking a creature, door, item or other object to place.

**The games don't use palettes.** They come with *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL), but neither game reads them, so changing one has no effect in play. An object doesn't need to be in a palette to work.

## Files

All the palettes are in `data/templates.bif`. There are two kinds for each type of object:

- **Category palettes**, such as `itempal.itp`, list only the categories.
- **Standard palettes**, such as `itempalstd.itp`, have the same categories, filled with the templates that come with the game.

| Object | Category palette | Standard palette | Template |
|--------|------------------|------------------|----------|
| Creature | `creaturepal` | `creaturepalstd` | [UTC](utc.md) |
| Door | `doorpal` | `doorpalstd` | [UTD](utd.md) |
| Encounter | `encounterpal` | `encounterpalstd` | [UTE](ute.md) |
| Item | `itempal` | `itempalstd` | [UTI](uti.md) |
| Placeable | `placeablepal` | `placeablepalstd` | [UTP](utp.md) |
| Sound | `soundpal` | `soundpalstd` (TSL only) | [UTS](uts.md) |
| Store | `storepal` | `storepalstd` (TSL only) | [UTM](utm.md) |
| Trigger | `triggerpal` | `triggerpalstd` | [UTT](utt.md) |
| Waypoint | `waypointpal` | `waypointpalstd` | [UTW](utw.md) |

TSL's `soundpalstd` and `storepalstd` have categories but no templates.

## File Structure

An ITP file is a [GFF file](gff.md) with the type `ITP `.

### Top Level

| Field | Type | Description |
|-------|------|-------------|
| `MAIN` | List | The top of the tree |
| `RESTYPE` | WORD | [Resource type](resource-types.md) of the templates, such as 2025 for items. Category palettes only |
| `NEXT_USEABLE_ID` | BYTE | Next free category ID. Category palettes only |

### Categories

`MAIN` holds categories, and a category can hold more categories in its own `LIST`.

| Field | Type | Description |
|-------|------|-------------|
| `DELETE_ME` | CExoString | Category name. Despite the field's name, this is the only name a category has |
| `ID` | BYTE | Category ID. Missing from most categories that only group others |
| `LIST` | List | What is inside: categories, or templates in a standard palette. Missing if empty |
| `TYPE` or `Type` | BYTE | Only in category palettes, and not on every category. It is 2 on the `Special` group and 0 elsewhere |

For example, the start of TSL's `itempal`:

```text
Armor & Robes
    Armor (ID 1)
    Clothing (ID 23)
    Hides (ID 24)
    Robes (ID 25)
```

Every palette except TSL's item palettes also has a category called `ASSIGN TO NEW CATEGORY`. It has ID 0 in the creature palettes and KotOR's item palettes, and no ID in the rest.

### Templates

In a standard palette, each template is one struct in a category's `LIST`.

| Field | Type | Description |
|-------|------|-------------|
| `RESREF` | ResRef | Template file name |
| `NAME` | CExoString | Name shown in the palette, cut to 24 characters. Can be empty |
| `CR` | FLOAT | Challenge rating, the same as the template's `ChallengeRating`. Creatures only |

## Category IDs

Most templates have a `PaletteID` field, which is the ID of their category. Every template in the standard palettes has a `PaletteID` that matches, except for a few placeables under `ASSIGN TO NEW CATEGORY`, which has no ID there. Each game's placeable palette also lists one template that doesn't exist. Store templates use a field called `ID` instead.

IDs only have meaning within one type of object, and the two games number some categories differently.

## Related Pages

- **[GFF](gff.md)** - The container format
- **[Resource Types](resource-types.md)** - Type numbers used in `RESTYPE`
