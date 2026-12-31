# UTM (Merchant Template)

A UTM file describes a shop in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): its stock, its prices, and whether the player can sell to it. It is a [GFF](gff.md) file with the type `UTM `.

A shop is an invisible object in an area. It is separate from the character who runs it. The player talks to the character, and a script in the conversation opens the shop.

## File Structure

| Field | Type | Description |
|-------|------|-------------|
| `Tag` | CExoString | Tag that scripts use to find the shop |
| `LocName` | CExoLocString | Name. Empty in all the games' templates |
| `MarkUp` | INT | Price the player pays, as a percentage of the item's cost (see [Prices](#prices)) |
| `MarkDown` | INT | Price the player gets, as a percentage of the item's cost |
| `BuySellFlag` | BYTE | What the player can do in the shop (see [Buying and Selling](#buying-and-selling)) |
| `OnOpenStore` | ResRef | Script that runs when the shop opens. Empty in all the games' templates |
| `ItemList` | List | Stock (see [Stock](#stock)) |

If `MarkUp` or `MarkDown` is missing, it counts as 0. If `BuySellFlag` is missing, it counts as 3.

Each entry in `ItemList` has these fields:

| Field | Type | Description |
|-------|------|-------------|
| `InventoryRes` | ResRef | [Item template](uti.md) |
| `Infinite` | BYTE | 1 if the item never runs out. The games' templates leave it out for other items |

### Fields the Games Don't Read

| Field | Type | Description |
|-------|------|-------------|
| `ResRef` | ResRef | Name of this template |
| `ID` | BYTE | 5 in all the games' templates |
| `Comment` | CExoString | Designer's note |
| `Repos_PosX`, `Repos_Posy` | WORD | In `ItemList` entries. Place in the editor's inventory grid |

## Prices

Both games work out prices in the same way:

- **Buying:** item cost × (`MarkUp` + bonus mark-up) ÷ 100
- **Selling:** item cost × (`MarkDown` + bonus mark-down) ÷ 100

The item cost is the `AddCost` of the [item](uti.md), or 1 if that is 0. A script can [change the cost](#changing-item-costs) of a whole type of item. Prices are rounded down. The bonuses are 0 unless the script that opens the shop sets them (see [Scripts](#scripts)).

For example, take an item that costs 500 credits in a shop with a `MarkUp` of 110 and a `MarkDown` of 25. The player buys it for 550 credits and sells it for 125.

These are the values in the games' templates:

| | KotOR | TSL |
|---|-------|-----|
| `MarkUp` | 75 to 150, usually 100 | 100 to 140, usually 100 |
| `MarkDown` | 20 to 65, usually 25 or 40 | 45 to 65, usually 55 |

## Stock

- To stock more than one of an item, list it several times. The games join matching items into one stack.
- The shop doesn't follow the order of `ItemList`. It groups items by the `storepanelsort` column of [`baseitems.2da`](../odyssey-engine/2da/baseitems.md), and starts each group with the most expensive item.
- The games skip an entry if its item template is missing. Three of TSL's templates have such entries, 19 in total.
- Don't stock plot items. Neither game shows them in a shop, and in KotOR they also cause the problem described in [Technical Notes](#technical-notes).

## Buying and Selling

| `BuySellFlag` | Meaning |
|---------------|---------|
| 1 | The player can only buy |
| 2 | Meant for shops where the player can only sell, but it doesn't work. The shop opens on the buying screen with no way to switch |
| 3 | The player can buy and sell. The shop opens on the buying screen |

None of the games' templates use 2.

The player buys and sells one item at a time. The game asks for confirmation when the price is high for the player's level:

- **Buying:** more than 50 credits per level
- **Selling:** more than 50 credits per level, or more than 250 credits from level 5 onwards

Plot items can't be sold. An item that the player sells joins the shop's stock, so the player can buy it back. If the shop already has an endless supply of that item, the sold one disappears.

The two games differ in a few ways:

| | KotOR | TSL |
|---|-------|-----|
| Selling equipped items | Not possible | The party leader's equipped items are in the list. The game asks for confirmation first |
| Filters | None | All, weapons, armor and other equipment, and items that can't be equipped |

## Scripts

`OpenStore` opens a shop:

```c
void OpenStore(object oStore, object oPC, int nBonusMarkUp = 0, int nBonusMarkDown = 0);
```

The two bonuses are added to `MarkUp` and `MarkDown`, and can be from -100 to 100. They last until the next `OpenStore` call for the same shop, which sets them again.

- A **negative** `nBonusMarkUp` makes the shop cheaper for the player.
- A **positive** `nBonusMarkDown` pays the player more.

Most scripts find the shop by its tag:

```c
void main()
{
    object oStore = GetObjectByTag("dan_droid");
    DelayCommand(0.5, OpenStore(oStore, GetPCSpeaker()));
}
```

The game pauses while the shop is open. `OnOpenStore` runs with the shop as `OBJECT_SELF`.

`CreateObject` can create a shop from a template, with the object type `OBJECT_TYPE_STORE`. None of the games' scripts do this.

### Changing Item Costs

`ChangeItemCost` multiplies the cost of a type of item, in every shop:

```c
void ChangeItemCost(string sItem, float fCostMultiplier);
```

`sItem` is the name of an item template. The change isn't limited to that item: it covers every item with the same `BaseItem`. The multiplier replaces the last one that was set, so 1.0 brings back the normal cost. It changes the prices for both buying and selling.

The multiplier isn't stored in saved games. It lasts until the player closes the game, even if they load a different save, and then goes back to 1.

KotOR uses this once. When the player destroys the kolto machine on Manaan, medical items cost three times as much. TSL's scripts never use it.

## Merchants in Areas

The `StoreList` in an area's [GIT](git.md) file places the shops. Each entry has the struct type 11, and the games skip any other.

| Field | Type | Description |
|-------|------|-------------|
| `ResRef` | ResRef | UTM template |
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position |
| `XOrientation`, `YOrientation` | FLOAT | Direction |

Everything else comes from the template. If the template is missing, the games leave the shop out.

A saved game holds a full copy of each shop, including its prices and remaining stock. Changing a UTM file has no effect on a shop in an area that the player has already visited in that save.

## Technical Notes

- In KotOR, a plot item in the stock makes some of the other items show up twice. If a shop holds nothing but plot items, the game freezes when the shop opens.
- Keep `MarkUp` plus its bonus, and `MarkDown` plus its bonus, at 0 or more. A total below 0 gives a huge price instead of a negative one. For example, a `MarkDown` of 25 with a bonus of -100 pays the player about 42.9 million credits for an item.
