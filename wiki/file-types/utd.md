# UTD (Door Template)

A UTD file describes one kind of door in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): its name, model, lock, trap and scripts. It is a [GFF](gff.md) file with the type `UTD `.

A template doesn't say where a door stands or where it leads. That comes from the area's [GIT](git.md) file (see [Doors in Areas](#doors-in-areas)).

## File Structure

### Identity and Appearance

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Name of this template, the same as the file name |
| `Tag` | CExoString | Tag that scripts use to find the door |
| `LocName` | CExoLocString | Name |
| `Description` | CExoLocString | Description |
| `Conversation` | ResRef | [Dialog](dlg.md) that starts when someone talks to the door |
| `Faction` | DWORD | Faction. The standard ones are the rows of [`repute.2da`](../odyssey-engine/2da/repute.md) |
| `GenericType` | BYTE | Row in [`genericdoors.2da`](../odyssey-engine/2da/genericdoors.md), which gives the model |
| `Appearance` | DWORD | Row in [`doortypes.2da`](../odyssey-engine/2da/doortypes.md). If it isn't 0, the model comes from there and `GenericType` is ignored. Always 0 in the games' templates |
| `PortraitId` | WORD | Row in [`portraits.2da`](../odyssey-engine/2da/portraits.md). 0 counts as 558 |
| `Portrait` | ResRef | Portrait image. Only read if `PortraitId` is missing, 65534 or 65535 |
| `LoadScreenID` | WORD | Row in [`loadscreens.2da`](../odyssey-engine/2da/loadscreens.md). Always 0 in the games' templates |

### State and Durability

| Field | Type | Description |
|-------|------|-------------|
| `Static` | BYTE | 1 for a door that is only scenery. It also turns `Plot` on |
| `OpenState` | BYTE | 0 for closed, 1 or 2 for open (one for each direction), 3 for destroyed. Only TSL's templates have it, but both games read it |
| `HP`, `CurrentHP` | SHORT | Maximum and current hit points. In a template, `CurrentHP` can't be more than `HP` |
| `Hardness` | BYTE | Taken off the damage of each hit |
| `Fort`, `Ref`, `Will` | BYTE | Fortitude, Reflex and Will saving throws |
| `Plot` | BYTE | 1 if the door can't be damaged |
| `Min1HP` | BYTE | 1 if the door's hit points can't go below 1 |

### Lock

See [Opening a Locked Door](#opening-a-locked-door) for how these work together.

| Field | Type | Description |
|-------|------|-------------|
| `Locked` | BYTE | 1 if the door is locked |
| `Lockable` | BYTE | Scripts can read this with `GetLockLockable`. It doesn't stop a script from locking the door |
| `KeyRequired` | BYTE | 1 if the Security skill can't open the lock |
| `KeyName` | CExoString | Tag of the item that opens the lock |
| `AutoRemoveKey` | BYTE | 1 to destroy the key when it is used |
| `OpenLockDC` | BYTE | Difficulty of opening the lock with Security. 0 counts as 1 in KotOR |
| `CloseLockDC` | BYTE | Difficulty of locking the door with Security. 0 counts as 1 |

### Trap

Every template in both games has `TrapFlag` set to 0, so none of their doors start with a trap.

| Field | Type | Description |
|-------|------|-------------|
| `TrapFlag` | BYTE | 1 if the door has a trap |
| `TrapType` | BYTE | Row in [`traps.2da`](../odyssey-engine/2da/traps.md) |
| `TrapOneShot` | BYTE | 1 if the trap only goes off once |
| `TrapDetectable` | BYTE | 1 if the trap can be found |
| `TrapDetectDC` | BYTE | Difficulty of finding the trap |
| `TrapDisarmable` | BYTE | 1 if the trap can be disarmed |
| `DisarmDC` | BYTE | Difficulty of disarming the trap |

A trap goes off when a hostile creature opens or unlocks the door, or hits it with a melee attack from within 4 metres. Creatures of the door's own faction and creatures that are immune to traps don't set it off.

### TSL Fields

KotOR doesn't read these fields.

| Field | Type | Description |
|-------|------|-------------|
| `OpenLockDiff` | BYTE | How the difficulty of the lock is worked out, from 0 to 4 (see [Lock Difficulty in TSL](#lock-difficulty-in-tsl)). 1 if the field is missing |
| `OpenLockDiffMod` | CHAR | Added to the difficulty, unless `OpenLockDiff` is 4 |
| `NotBlastable` | BYTE | 1 if the player can't place a mine on the door to blast it open |

### Fields the Games Don't Read

| Field | Type | Description |
|-------|------|-------------|
| `AnimationState` | BYTE | Use `OpenState` to make a door start open |
| `Interruptable` | BYTE | Always 1 |
| `PaletteID` | BYTE | Editor category |
| `Comment` | CExoString | Note for developers |

## Opening a Locked Door

When a creature tries to open a locked door, the game first looks for the key. It searches the inventory and equipped items for one whose tag matches `KeyName`. If it finds one, the door opens.

Without the key, the Security skill can open the lock, unless `KeyRequired` is 1. The attempt succeeds if this total is at least the difficulty of the lock:

- A roll from 1 to 20 in combat. Outside combat it always counts as 20
- The Security rank
- The bonus from a security item, if one is used. The item is used up even if the attempt fails

If `preciseuse` is 1 in the door's row of [`genericdoors.2da`](../odyssey-engine/2da/genericdoors.md), the character lines up with the door first. They walk to within 0.1 metres of the spot in front of it, turn to face it and wait half a second. If that spot is blocked, they stop at the usual distance, which is at least 0.75 metres, then turn and wait. An unlocked door skips all of this. Nearly every row in both games has it set to 1.

A locked door can also be attacked until it breaks, unless `Plot` is 1.

TSL adds two more ways. A character holding a lightsaber can cut the door open, again unless `Plot` is 1. A mine can blow it open, unless `NotBlastable` is 1. TSL also gives experience for opening a lock with Security.

### Lock Difficulty in TSL

TSL only uses `OpenLockDC` if `OpenLockDiff` is 4. Otherwise, it works the difficulty out:

| `OpenLockDiff` | Difficulty |
|----------------|------------|
| 0, 1 or 2 | 21 + `OpenLockDiffMod` |
| 3 | 28 + the player's level when the area was first visited + `OpenLockDiffMod` |
| 4 | `OpenLockDC` |

0, 1 and 2 were probably meant to add 0%, 30% and 70% of what 3 adds, but the game rounds 30% and 70% down to nothing.

The game's difficulty setting then takes off 5 on Easy, or adds 5 on Difficult. The difficulty of finding and disarming traps changes in the same way.

Most of TSL's templates have `OpenLockDiff` set to 1, so their `OpenLockDC` has no effect.

## Scripts

Each field is a ResRef that holds the name of a script. Leave it empty for no script. The games' own templates mostly use `OnOpen`, `OnFailToOpen` and `OnUserDefined`.

| Field | Runs when |
|-------|-----------|
| `OnOpen` | The door opens |
| `OnClosed` | The door closes |
| `OnFailToOpen` | Someone tries to open the door and it is locked |
| `OnLock` | Someone locks the door |
| `OnUnlock` | Someone unlocks the door with Security. TSL only: KotOR reads this field but never runs the script |
| `OnClick` | The party leader walks into the doorway, if the door isn't linked to anywhere. Despite its name, clicking the door doesn't run it |
| `OnMeleeAttacked` | The door is attacked |
| `OnDamaged` | The door takes damage |
| `OnDeath` | The door is destroyed |
| `OnSpellCastAt` | A Force power is used on the door |
| `OnDisarm` | The door's trap is disarmed |
| `OnTrapTriggered` | The door's trap goes off |
| `OnHeartbeat` | Every 6 seconds |
| `OnUserDefined` | A script sends the door a user-defined event |

## Doors in Areas

The `Door List` in an area's GIT file places the doors. Each entry names a template and adds what is different about this door:

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Template to use |
| `Tag` | CExoString | Tag of this door |
| `X`, `Y`, `Z` | FLOAT | Position |
| `Bearing` | FLOAT | Rotation, in radians |
| `LinkedToFlags` | BYTE | 0 if the door isn't linked, 1 if it is linked to a door, 2 if it is linked to a [waypoint](utw.md) |
| `LinkedTo` | CExoString | Tag of the door or waypoint |
| `LinkedToModule` | ResRef | Module that the door leads to. The player arrives at `LinkedTo` |
| `TransitionDestin` | CExoLocString | Name of the place the door leads to |
| `UseTweakColor`, `TweakColor` | BYTE, DWORD | Whether to tint the door, and the colour. TSL only |

Some older templates have `LinkedTo` and `LinkedToFlags` too. The area's values replace them.

If a door is linked to another door, opening or closing one does the same to the other.

## Technical Notes

- Each door model has three [walkmeshes](wok.md), one for closed and one for each open direction. Which way it opens depends on the side that the person opening it stands on.
- When a door with a link is destroyed, it stays in the area so that its link still works. Other doors are removed.
- If `OnTrapTriggered` is empty, the games look for a script in a `MineScript` column of `traps.2da`. The table has no such column (its scripts are under `trapscript`), so a trapped door needs its own script.
- In TSL, the difficulties of a trap on a door drift on Easy and Difficult. The game saves them with the 5 already taken off or added, then takes off or adds 5 again after loading. This doesn't happen on Normal. None of the games' door templates have a trap.
- If `OnDamaged` is missing from the file, the door uses its `OnClosed` script instead.
- If a template has `Invulnerable`, the games use it instead of `Plot`. The games' own templates only use `Plot`.
- The games also read `SecretDoorDC` and `OnDialog`, which none of their templates have.
