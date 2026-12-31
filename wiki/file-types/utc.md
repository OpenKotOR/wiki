# UTC (Creature Template)

A UTC file describes one creature in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): its name, appearance, abilities, classes, equipment and scripts. Characters, droids and animals are all creatures. It is a [GFF](gff.md) file with the type `UTC `.

Many fields are row numbers in [2DA tables](../odyssey-engine/2da/index.md).

## File Structure

### Identity

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Name of this template, normally the same as the file name |
| `Tag` | CExoString | Tag that scripts use to find the creature |
| `FirstName`, `LastName` | CExoLocString | Name |
| `Description` | CExoLocString | Description |
| `Conversation` | ResRef | [Dialog](dlg.md) that starts when someone talks to the creature |
| `Race` | BYTE | Row in [`racialtypes.2da`](../odyssey-engine/2da/racialtypes.md): 5 for a droid, 6 for a human or other living creature. The creature doesn't load if the row is past the end of the table |
| `SubraceIndex` | BYTE | Row in [`subrace.2da`](../odyssey-engine/2da/subrace.md) |
| `Gender` | BYTE | Row in [`gender.2da`](../odyssey-engine/2da/gender.md). Values above 4 count as 4 |
| `FactionID` | WORD | Faction. The standard ones are the rows of [`repute.2da`](../odyssey-engine/2da/repute.md). If the faction doesn't exist, the creature joins faction 1, which is hostile |
| `IsPC` | BYTE | 1 for a player character. Always 0 in the games' templates |
| `Subrace`, `Deity` | CExoString | Always empty in the games' templates |

### Appearance and Sound

| Field | Type | Description |
|-------|------|-------------|
| `Appearance_Type` | WORD | Row in [`appearance.2da`](../odyssey-engine/2da/appearance.md) |
| `Appearance_Head` | BYTE | Head number. Only one template has it, and 0 counts as 1 |
| `Phenotype` | INT | Row in [`phenotype.2da`](../odyssey-engine/2da/phenotype.md). Always 0 in the games' templates |
| `PortraitId` | WORD | Row in [`portraits.2da`](../odyssey-engine/2da/portraits.md) |
| `Portrait` | ResRef | Portrait image. Only read if `PortraitId` is missing, 65534 or 65535 |
| `SoundSetFile` | WORD | Row in [`soundset.2da`](../odyssey-engine/2da/soundset.md), or 65535 for none |
| `BodyBag` | BYTE | Row in [`bodybag.2da`](../odyssey-engine/2da/bodybag.md): what is left when the creature dies. 0 uses the `body_bag` column of `appearance.2da` |

### Abilities and Statistics

| Field | Type | Description |
|-------|------|-------------|
| `Str`, `Dex`, `Con`, `Int`, `Wis`, `Cha` | BYTE | Ability scores |
| `HitPoints` | SHORT | Vitality, without the bonus from Constitution |
| `CurrentHitPoints` | SHORT | Current vitality, also without the bonus |
| `ForcePoints` | SHORT | Force points, without the bonus from abilities |
| `CurrentForce` | SHORT | Current Force points, also without the bonus |
| `NaturalAC` | BYTE | Natural defence bonus |
| `fortbonus`, `refbonus`, `willbonus` | SHORT | Bonuses to the Fortitude, Reflex and Will saving throws |
| `GoodEvil` | BYTE | Alignment, from 0 (dark side) to 100 (light side). Higher values count as 100 |
| `ChallengeRating` | FLOAT | Challenge rating |
| `WalkRate` | INT | Row in [`creaturespeed.2da`](../odyssey-engine/2da/creaturespeed.md). 7 uses the `moverate` column of `appearance.2da` |
| `PerceptionRange` | BYTE | Row in [`ranges.2da`](../odyssey-engine/2da/ranges.md): how far the creature can see and hear. 11 uses the `perceptiondist` column of `appearance.2da`. The creature doesn't load if this is 12 |

The games add the Constitution modifier to vitality once for each level. The result is never lower than the creature's level.

### Behaviour

| Field | Type | Description |
|-------|------|-------------|
| `Plot` | BYTE | 1 if the creature can't be damaged |
| `Min1HP` | BYTE | 1 if the creature's vitality can't go below 1 |
| `Disarmable` | BYTE | 1 if the creature can be disarmed |
| `Interruptable` | BYTE | Meant to say whether a conversation with the creature can be interrupted. Both games load it but never use it |
| `PartyInteract` | BYTE | 1 if companions can talk to the creature themselves. If 0, the main character takes over when a companion starts the conversation |
| `NotReorienting` | BYTE | 1 if the creature doesn't turn to face the person talking to it |

### TSL Fields

KotOR doesn't read these fields.

| Field | Type | Description |
|-------|------|-------------|
| `MultiplierSet` | BYTE | Row in [`autobalance.2da`](../odyssey-engine/2da/autobalance.md) (see [Level Scaling](#level-scaling)) |
| `BlindSpot` | FLOAT | Width in degrees of the area behind the creature where it is worse at spotting hidden characters. It takes a penalty of 10 there. 120 if missing |
| `Hologram` | BYTE | 1 to draw the creature as a hologram |
| `WillNotRender` | BYTE | 1 to make the creature invisible |
| `IgnoreCrePath` | BYTE | 1 if the creature and others can walk through each other. It ignores creatures in its way, and they ignore it |

### Lists

| Field | Description |
|-------|-------------|
| `ClassList` | Classes, levels and Force powers (see [Classes](#classes)) |
| `SkillList` | One struct for each of the 8 skills, in the order of [`skills.2da`](../odyssey-engine/2da/skills.md). `Rank` (BYTE) is the skill's rank |
| `FeatList` | Feats. `Feat` (WORD) is a row in [`feat.2da`](../odyssey-engine/2da/feat.md) |
| `SpecAbilityList` | Special abilities (see [Special Abilities](#special-abilities)) |
| `Equip_ItemList` | Items the creature is wearing or holding (see [Equipment](#equipment)) |
| `ItemList` | Items the creature is carrying (see [Inventory](#inventory)) |

### Fields the Games Don't Read

These fields are in the games' templates but neither game reads them from there:

- `MaxHitPoints`
- `NoPermDeath`
- `LawfulChaotic`
- `BodyVariation` and `TextureVar`
- `TemplateList`, which is always empty
- `PaletteID`, the group in the toolset's creature list
- `Comment`, a toolset comment

A few KotOR templates also have leftover fields: `Morale`, `MoraleRecovery`, `MoraleBreakpoint`, `SaveFortitude`, `SaveReflex`, `SaveWill`, `Wings`, `Tail`, `CRAdjust`, `SubRace`, `SoundSet`, `MemorizedList0`, `FortBonus`, `RefBonus` and `WillBonus`. The last three are not the same as `fortbonus`, `refbonus` and `willbonus`, because field names are case-sensitive.

## Classes

Each struct in `ClassList` is one class.

| Field | Type | Description |
|-------|------|-------------|
| `Class` | INT | Row in [`classes.2da`](../odyssey-engine/2da/classes.md) |
| `ClassLevel` | SHORT | Level in this class |
| `KnownList0` | List | Force powers the creature knows. `Spell` (WORD) is a row in [`spells.2da`](../odyssey-engine/2da/spells.md) |

The structs in `KnownList0` also have `SpellFlags` and `SpellMetaMagic`, which the games don't read.

The games only use the first two classes. The creature doesn't load if:

- The list is empty
- A class is past the end of `classes.2da`
- Both classes are the same

## Special Abilities

| Field | Type | Description |
|-------|------|-------------|
| `Spell` | WORD | Row in [`spells.2da`](../odyssey-engine/2da/spells.md) |
| `SpellFlags` | BYTE | Always 1 in the games' templates |
| `SpellCasterLevel` | BYTE | Caster level |

## Equipment

Each struct in `Equip_ItemList` is one item.

| Field | Type | Description |
|-------|------|-------------|
| `EquippedRes` | ResRef | [Item template](uti.md) |
| `Dropable` | BYTE | Optional. 1 if the item can be taken when the creature dies. The default is 0 |

The slot is the **struct ID**, not a field:

| Struct ID | Slot |
|-----------|------|
| 1 | Head |
| 2 | Body |
| 8 | Hands |
| 16 | Right hand |
| 32 | Left hand |
| 128 | Left arm |
| 256 | Right arm |
| 512 | Implant |
| 1024 | Belt |
| 16384 | Creature weapon, left |
| 32768 | Creature weapon, right |
| 65536 | Creature weapon, bite |
| 131072 | Creature hide |
| 262144 | Right hand, second weapon set (TSL only) |
| 524288 | Left hand, second weapon set (TSL only) |

These are the same values as the `equipableslots` column of [`baseitems.2da`](../odyssey-engine/2da/baseitems.md). An item that can't go in its slot is put in the creature's inventory.

## Inventory

Each struct in `ItemList` is one item.

| Field | Type | Description |
|-------|------|-------------|
| `InventoryRes` | ResRef | [Item template](uti.md) |
| `Dropable` | BYTE | Optional. 1 if the item can be taken when the creature dies. The default is 0 |
| `Repos_PosX`, `Repos_Posy` | WORD | Position in the inventory grid. The games don't read these when they load a template |

`Dropable` here replaces any value in the item's own template.

## Scripts

These fields are all ResRefs. An empty field means no script.

| Field | Runs when |
|-------|-----------|
| `ScriptHeartbeat` | Every few seconds |
| `ScriptOnNotice` | The creature sees or hears another creature, or loses track of one |
| `ScriptSpellAt` | A Force power or similar ability is used on the creature |
| `ScriptAttacked` | The creature is attacked |
| `ScriptDamaged` | The creature is damaged |
| `ScriptDisturbed` | The creature's inventory changes |
| `ScriptEndRound` | A combat round ends |
| `ScriptDialogue` | Someone talks to the creature, or it hears a shout |
| `ScriptEndDialogu` | A conversation ends |
| `ScriptSpawn` | The creature is created |
| `ScriptRested` | The creature rests. Empty in nearly every template |
| `ScriptDeath` | The creature dies |
| `ScriptUserDefine` | A script sends the creature a user-defined event |
| `ScriptOnBlocked` | A door blocks the creature's path |

`ScriptEndDialogu` has no final "e" because GFF field names can't be longer than 16 characters.

## Level Scaling

TSL makes creatures stronger as the player's level goes up. `MultiplierSet` chooses the row of [`autobalance.2da`](../odyssey-engine/2da/autobalance.md) with the multipliers. 0 turns scaling off, and the default is 3 if the field is missing. The player character and companions aren't scaled.

## Creatures in Save Games

A [save game](sav.md) stores full copies of creatures, with many more fields. Items are stored in full too, instead of as links to templates (see [Items in Save Games](uti.md#items-in-save-games)).

## Technical Notes

- Names normally hold a reference into [`dialog.tlk`](tlk.md) and no text of their own.
- If a template has `Invulnerable`, the games use it instead of `Plot`. In the same way, `MovementRate` replaces `WalkRate`. The games' own templates only use `Plot` and `WalkRate`.
- Scripts create creatures with `CreateObject`, using the name of the template.
