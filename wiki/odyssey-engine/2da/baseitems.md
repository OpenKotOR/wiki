# Base Items (baseitems.2da)

Each row of `baseitems.2da` is a kind of item, such as a long sword or a medium armor. The `BaseItem` field of an [item template](../../file-types/uti.md) holds the row number.

## Columns

### Item

| Column | Description |
|--------|-------------|
| `label` | Internal name |
| `name` | Row in the [talk table](../../file-types/tlk.md) for the name |
| `description` | Empty in both games |
| `itemclass` | Start of the model and icon names |
| `itemtype` | Group of the item. Armor classes 4 to 9 are 31 to 36, and lightsabers are 39 to 41. |
| `stacking` | Largest number of items in one stack |
| `basecost` | Meant as a multiplier for the price, but it has no effect on prices in either game |
| `itemmultiplier` | `2` for melee weapons, lightsaber crystals and grenades, `1` for other items. Not read by either game. |
| `storepanelsort` | Order in a [shop](../../file-types/utm.md#stock) |
| `invsoundtype` | Sound when the item is moved in the inventory |
| `container` | `0` for every item |
| `chargesstarting` | `0` for every item |
| `tenthlbs` | Weight in tenths of a pound |

### Models

| Column | Description |
|--------|-------------|
| `defaultmodel`, `defaulticon` | Model and icon used when the item has none of its own |
| `modeltype` | `1` for clothing and armor, which change the body of the wearer. `0` for other items. |
| `bodyvar` | Letter of the body model for clothing and armor. `B` is clothing, `C` to `H` are armor classes 4 to 9 and `I` is a Jedi robe. KotOR II adds `K` to `N`. |
| `partenvmap` | `1` for clothing and armor |
| `genderspecific` | `0` for every item |
| `rotateonground` | `1` if the dropped model is turned |
| `canrotateicon` | Empty in both games |

### Who Can Equip It

| Column | Description |
|--------|-------------|
| `equipableslots` | Bitmask of the equipment slots |
| `reqfeat0` to `reqfeat4` | Feats needed to use the item. `reqfeat3` and `reqfeat4` are empty. |
| `droidorhuman` | `1` for people only, `2` for droids only, `0` for both |
| `denysubrace` | Bitmask of rows in [subrace.2da](subrace.md) that can't wear the item. `2` is Wookiee, and is set for clothing and armor. |

### Weapons

| Column | Description |
|--------|-------------|
| `weaponwield` | How the weapon is held. See [Weapon Wield](#weapon-wield). |
| `weapontype` | `1` for melee, `4` for ranged, `3` for one creature weapon |
| `weaponsize` | Size from `1` (stun baton) to `4` (double-bladed weapons and rifles) |
| `rangedweapon` | `1` for ranged weapons |
| `maxattackrange`, `prefattackdist` | Longest and preferred attack distance, in meters |
| `damageflags` | Damage type. See [Damage Flags](#damage-flags). |
| `numdice`, `dietoroll` | Damage dice. `2` and `8` mean 2d8. |
| `critthreat` | Size of the critical range: `1` is a roll of 20, `2` is 19 to 20, `3` is 18 to 20 |
| `crithitmult` | Damage multiplier for a critical hit |
| `ammunitiontype` | Row in [ammunitiontypes.2da](ammunitiontypes.md) |
| `specfeat`, `focfeat` | Weapon Specialization and Weapon Focus feat that apply to the weapon |
| `weaponmattype` | Material group of melee weapons. `1` is lightsabers. |
| `bloodcolr` | `S` for weapons and `****` for most other items |
| `powereditem` | `1` for lightsabers and the quarterstaff |
| `powerupsnd`, `powerdownsnd`, `poweredsnd` | Sounds when a powered weapon is switched on, switched off and left on |

### Armor

| Column | Description |
|--------|-------------|
| `baseac` | Base defense bonus |
| `dexbonus` | Highest Dexterity bonus allowed |
| `armortype` | `leather`, `armor` or empty |
| `ac_enchant`, `armorcheckpen` | `0` for every item |
| `accheck` | `0` for every item. Not read by either game. |

### Item Properties

| Column | Description |
|--------|-------------|
| `propcolumn` | Number of the column in [itemprops.2da](itemprops.md) that lists the allowed properties, such as `0` for `0_melee` |
| `minprops`, `maxprops` | Limits on the number of properties. They are `0` and `8` for every item. |
| `minrange`, `maxrange` | Limits on the variation number of the model and icon |
| `baseitemstatref` | Empty in both games |

### Weapon Wield

| Value | Weapons |
|-------|---------|
| `1` | Stun baton |
| `2` | One-handed melee |
| `3` | Staff or double-bladed |
| `4` | Pistol |
| `5` | Rifle |
| `6` | Heavy |

### Damage Flags

| Value | Type |
|-------|------|
| `1` | Bludgeoning |
| `2` | Piercing |
| `4` | Slashing |
| `1024` | Sonic |
| `2048` | Ion |
| `4096` | Energy (blasters and lightsabers) |

In KotOR, disruptors have `7`, which is the first three types together. In KotOR II they have `16`, which [`iprp_damagetype.2da`](iprp_damagetype.md) calls Unstoppable. In KotOR the same value is acid damage.

## KotOR Rows

KotOR has 92 rows. Row 51 is empty.

| Rows | Items |
|------|-------|
| 0 to 7 | Melee weapons |
| 8 to 11 | Lightsabers and crystals |
| 12 to 24 | Pistols, rifles and heavy weapons |
| 25 to 34 | Grenades |
| 35 to 47 | Jedi robes, armor, masks, gloves, arm bands and belts |
| 48 to 50 | Implants |
| 52 to 65 | Data pads, stimulants, medical and repair items, credits, spikes and plot items |
| 66 to 76 | Droid parts |
| 77 to 80 | Blaster rifle, gaffi stick, Wookiee warblade and Gamorrean battleaxe |
| 81 to 84 | Creature weapons and hide |
| 85 to 91 | Clothing, Pazaak cards and other special items |

## KotOR II Differences

### New Rows

KotOR II has 104 rows, 12 more than the first game. Row 91 is also different: `Squad_Recovery_kit` moved from row 91 to row 94, and `Wrist_Launcher` took its place. An item template that uses row 91 is therefore a different kind of item in each game.

| ID | Label | Equipment Slots | Damage | Base AC | Max Dex Bonus | Max Stack | Required Feat |
|----|-------|-----------------|--------|---------|---------------|-----------|---------------|
| 91 | Wrist_Launcher | 0x00180 | — | — | — | 99 | 208 |
| 92 | Rocket | — | — | — | — | 99 | — |
| 93 | Force_Pike | 0x00010 | 2d6 | — | — | 99 | 44 |
| 94 | Squad_Recovery_kit | — | — | — | — | 99 | — |
| 95 | Chemicals | — | — | — | — | 15000 | — |
| 96 | Components | — | — | — | — | 15000 | — |
| 97 | Sonic_Grenade_Type2 | — | — | — | — | 99 | — |
| 98 | Armor_Armd_Flight_Suit | 0x00002 | — | 5 | 4 | 99 | 5 |
| 99 | Restrictive_Jedi_Robe | 0x00002 | — | 0 | 5 | 99 | 55 |
| 100 | Slave_Outfit | 0x00002 | — | 0 | — | 99 | — |
| 101 | Upgrade_Items | — | — | — | — | 99 | — |
| 102 | Armor_Zeison_Sha | 0x00002 | — | 3 | 4 | 99 | 5 |
| 103 | Miner_Uniform | 0x00002 | — | 1 | — | 99 | — |

### Changed Rows

These are the changes to damage, critical hits, equipment slots, range and models:

| ID | Label | Column | KotOR I | KotOR II |
|----|-------|--------|---------|----------|
| 8 | Lightsaber | Damage | 2d8 | 2d10 |
| 9 | Double_Bladed_Lightsaber | Damage | 2d10 | 2d12 |
| 10 | Short_Lightsaber | Damage | 2d6 | 2d8 |
| 12 | Blaster_Pistol | Damage | 1d6 | 1d8 |
| 13 | Heavy_Blaster | Damage | 1d8 | 1d10 |
| 15 | Ion_Blaster | Damage | 1d4 | 1d6 |
| 15 | Ion_Blaster | `crithitmult` | 2 | 3 |
| 16 | Disrupter_Pistol | Damage | 1d4 | 1d6 |
| 16 | Disrupter_Pistol | `critthreat` | 1 | 3 |
| 18 | Ion_Rifle | Damage | 1d6 | 1d10 |
| 18 | Ion_Rifle | `crithitmult` | 2 | 3 |
| 19 | Bowcaster | `crithitmult` | 2 | 3 |
| 20 | Blaster_Carbine | Damage | 1d8 | 1d12 |
| 20 | Blaster_Carbine | `critthreat` | 2 | 1 |
| 21 | Disrupter_Rifle | Damage | 1d6 | 1d10 |
| 21 | Disrupter_Rifle | `critthreat` | 1 | 3 |
| 22 | Sonic_Rifle | Damage | 1d6 | 1d10 |
| 23 | Repeating_Blaster | Damage | 1d8 | 2d6 |
| 24 | Heavy_Repeating_Blaster | Damage | 1d10 | 2d8 |
| 64 | Plot_Useable_Items | `maxrange` | 100 | 350 |
| 65 | Aesthetic_Item | `maxrange` | 100 | 350 |
| 77 | Blaster_Rifle | Damage | 1d8 | 1d12 |
| 79 | Wookie_Warblade | `defaultmodel` | w_Shortswrd_001 | w_Dblswrd_001 |
| 80 | Gammorean_Battleaxe | `equipableslots` | 0x00010 | 0x00030 |

Slot value 0x00010 is one hand and 0x00030 is either hand.

## Data Tables

- [KotOR table](baseitems-k1.md) (92 rows)
- [KotOR II table](baseitems-k2.md) (104 rows)
