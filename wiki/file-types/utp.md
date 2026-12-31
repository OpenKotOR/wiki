# UTP (Placeable Template)

A UTP file describes one kind of placeable in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): its name, model, contents, lock and scripts. Placeables are objects such as containers, computers, corpses and scenery. It is a [GFF](gff.md) file with the type `UTP `.

A template doesn't say where a placeable stands. That comes from the area's [GIT](git.md) file (see [Placeables in Areas](#placeables-in-areas)).

## File Structure

### Identity and Appearance

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Name of this template. The same as the file name in all but a few templates |
| `Tag` | CExoString | Tag that scripts use to find the placeable |
| `LocName` | CExoLocString | Name |
| `Description` | CExoLocString | Description |
| `Conversation` | ResRef | [Dialog](dlg.md) of the placeable. Using the placeable doesn't start it: a script has to (see [Using a Placeable](#using-a-placeable)) |
| `Faction` | DWORD | Faction. The standard ones are the rows of [`repute.2da`](../odyssey-engine/2da/repute.md) |
| `Appearance` | DWORD | Row in [`placeables.2da`](../odyssey-engine/2da/placeables.md), which gives the model and sounds. KotOR only keeps the lowest byte, so it can't use rows above 255 |
| `AnimationState` | BYTE | Animation the placeable starts with (see [Starting Animation](#starting-animation)) |
| `PortraitId` | WORD | Row in [`portraits.2da`](../odyssey-engine/2da/portraits.md). Always 0 in the games' templates |
| `Portrait` | ResRef | Portrait image. Only read if `PortraitId` is missing, 65534 or 65535 |

### Use and Contents

| Field | Type | Description |
|-------|------|-------------|
| `Useable` | BYTE | 1 if the placeable can be used |
| `Static` | BYTE | 1 for a placeable that is only scenery. It also turns `Plot` on. If the field is missing, a placeable is static unless `Useable` is 1 |
| `HasInventory` | BYTE | 1 if the placeable is a container |
| `ItemList` | List | Items in the container |
| `PartyInteract` | BYTE | If 0, the other party members can't open or attack the container while the main character is unconscious |
| `BodyBag` | BYTE | Row in [`bodybag.2da`](../odyssey-engine/2da/bodybag.md), for what is left behind if the placeable is destroyed with items inside. Always 0 in the games' templates |

Each entry in `ItemList` is one item:

| Field | Type | Description |
|-------|------|-------------|
| `InventoryRes` | ResRef | [Item template](uti.md) |
| `Repos_PosX`, `Repos_Posy` | WORD | Position in the editor's inventory grid |

### State and Durability

| Field | Type | Description |
|-------|------|-------------|
| `HP`, `CurrentHP` | SHORT | Maximum and current hit points |
| `Hardness` | BYTE | Taken off the damage of each hit |
| `Fort`, `Ref`, `Will` | BYTE | Fortitude, Reflex and Will saving throws |
| `Plot` | BYTE | 1 if the placeable can't be damaged |
| `Min1HP` | BYTE | 1 if the placeable can't be destroyed by damage |

### Lock

A lock only matters on a container. See [Opening a Locked Container](#opening-a-locked-container) for how these work together.

| Field | Type | Description |
|-------|------|-------------|
| `Locked` | BYTE | 1 if the placeable is locked |
| `Lockable` | BYTE | Scripts can read this with `GetLockLockable` |
| `KeyRequired` | BYTE | 1 if the Security skill can't open the lock |
| `KeyName` | CExoString | Tag of the item that opens the lock. Empty in all but one of the games' templates |
| `AutoRemoveKey` | BYTE | 1 to destroy the key when it is used |
| `OpenLockDC` | BYTE | Difficulty of opening the lock with Security. 0 counts as 1 in KotOR |
| `CloseLockDC` | BYTE | Difficulty of locking the placeable with Security. Always 0 in the games' templates |

### Trap

Every template in both games has `TrapFlag` set to 0, so none of their placeables start with a trap.

| Field | Type | Description |
|-------|------|-------------|
| `TrapFlag` | BYTE | 1 if the placeable has a trap |
| `TrapType` | BYTE | Row in [`traps.2da`](../odyssey-engine/2da/traps.md) |
| `TrapOneShot` | BYTE | 1 if the trap only goes off once |
| `TrapDetectable` | BYTE | 1 if the trap can be found |
| `TrapDetectDC` | BYTE | Difficulty of finding the trap |
| `TrapDisarmable` | BYTE | 1 if the trap can be disarmed |
| `DisarmDC` | BYTE | Difficulty of disarming the trap |

A trap goes off when a hostile creature uses the placeable, or hits it with a melee attack from within 4 metres. Using a trapped placeable only sets off the trap: it doesn't open, and `OnUsed` doesn't run.

### TSL Fields

KotOR doesn't read these fields.

| Field | Type | Description |
|-------|------|-------------|
| `OpenLockDiff` | BYTE | How the difficulty of the lock is worked out, from 0 to 4. It works [the same way as for doors](utd.md#lock-difficulty-in-tsl) |
| `OpenLockDiffMod` | CHAR | Added to the difficulty, unless `OpenLockDiff` is 4. Always 0 in the game's templates |
| `NotBlastable` | BYTE | 1 if the player can't place a mine on the container to blast it open |

### Fields the Games Don't Read

| Field | Type | Description |
|-------|------|-------------|
| `Type` | BYTE | Always 0 |
| `Interruptable` | BYTE | Always 1 |
| `IsComputer` | BYTE | Only in a few templates, and always 0 |
| `PaletteID` | BYTE | Editor category |
| `Comment` | CExoString | Note for developers |

## Starting Animation

| `AnimationState` | Animation |
|------------------|-----------|
| 0 | Default |
| 1 | Open |
| 2 | Closed |
| 3 | Destroyed |
| 4 | Activated |
| 5 | Deactivated |

Most templates use 0 or 2. Any other value counts as 0.

## Using a Placeable

Nothing happens unless `Useable` is 1. What happens next depends on `HasInventory`:

- **A container** plays its open animation and sound, then shows its contents. If it is locked and the user doesn't have the key, it stays shut and the player is told that it is locked.
- **Anything else** doesn't open, and its lock isn't checked.

`OnUsed` then runs in both cases, even if the container is locked.

To make a placeable talk, set `Conversation` and give it an `OnUsed` script that calls `ActionStartConversation`. That is how the games' computers and workbenches do it.

## Opening a Locked Container

The key and the Security skill work as they do for [doors](utd.md#opening-a-locked-door). Once the player or the party leader unlocks a container with Security, they open it too.

A locked container can also be attacked, unless `Plot` is 1. When it runs out of hit points it isn't destroyed. It unlocks and opens for the player's character, and `Plot` turns on so that it can't be damaged again. In TSL, it only opens if that character is within 3 metres. Otherwise, it is left unlocked.

A placeable that isn't a container is destroyed when it runs out of hit points.

In TSL, a mine can also blow a locked container open, unless `NotBlastable` is 1. The roll is 20, plus a twentieth of the Demolitions skill rounded down, plus a value that comes from the mine. It has to reach the container's lock difficulty.

## Scripts

Each field is a ResRef that holds the name of a script. Leave it empty for no script. The games' own templates mostly use `OnUsed` and `OnHeartbeat`, which many containers use to add random treasure.

| Field | Runs when |
|-------|-----------|
| `OnUsed` | Someone uses the placeable |
| `OnOpen` | The container opens |
| `OnClosed` | The container closes |
| `OnInvDisturbed` | An item is added to the container or taken from it |
| `OnFailToOpen` | Someone fails to unlock the container with Security. TSL only |
| `OnLock` | Someone locks the placeable |
| `OnUnlock` | Someone unlocks the container with Security or a mine. TSL only: KotOR reads this field but never runs the script |
| `OnMeleeAttacked` | The placeable is attacked |
| `OnDamaged` | The placeable takes damage |
| `OnDeath` | The placeable is destroyed. A container that is attacked until it opens doesn't run it |
| `OnSpellCastAt` | A Force power is used on the placeable |
| `OnDisarm` | The placeable's trap is disarmed |
| `OnTrapTriggered` | The placeable's trap goes off |
| `OnEndDialogue` | A dialog with the placeable ends |
| `OnHeartbeat` | Every 6 seconds |
| `OnUserDefined` | A script sends the placeable a user-defined event |

## Placeables in Areas

The `Placeable List` in an area's GIT file places the placeables:

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Template to use |
| `X`, `Y`, `Z` | FLOAT | Position |
| `Bearing` | FLOAT | Rotation, in radians |
| `UseTweakColor`, `TweakColor` | BYTE, DWORD | Whether to tint the placeable, and the colour. TSL only |

Unlike doors, the entries have no `Tag`. Every placeable made from a template has the template's tag, so give a placeable its own template if a script has to find it by tag.

## Technical Notes

- A placeable's [walkmesh](wok.md) is a PWK file with the same name as its model.
- If `OnTrapTriggered` is empty, the games look for a script in a `MineScript` column of `traps.2da`. The table has no such column (its scripts are under `trapscript`), so a trapped placeable needs its own script.
- In TSL, trap difficulties [drift on Easy and Difficult](utd.md#technical-notes) each time the game saves and loads them, as they do for doors. None of the games' placeable templates have a trap.
- If a template has `Invulnerable`, the games use it instead of `Plot`. The games' own templates only use `Plot`.
- The games also read `DieWhenEmpty`, which none of their templates have. If it is 1, a container is destroyed when someone closes it with nothing left inside.
