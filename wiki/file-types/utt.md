# UTT (Trigger Template)

A UTT file describes one kind of trigger in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): its name, type, trap and scripts. A trigger is an area on the ground that does something when a creature walks into it. It is a [GFF](gff.md) file with the type `UTT `.

There are three types: generic triggers that run scripts, transitions that lead to another module, and mines.

A template doesn't say where a trigger is or what shape it has. That comes from the area's [GIT](git.md) file (see [Triggers in Areas](#triggers-in-areas)).

## File Structure

### Identity and Type

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Name of this template. The same as the file name |
| `Tag` | CExoString | Tag that scripts use to find the trigger |
| `LocalizedName` | CExoLocString | Name |
| `Type` | INT | 0 for a generic trigger, 1 for a transition, 2 for a mine |
| `Faction` | DWORD | Faction. The standard ones are the rows of [`repute.2da`](../odyssey-engine/2da/repute.md). It decides who sets off a mine |
| `Cursor` | BYTE | Row in [`cursors.2da`](../odyssey-engine/2da/cursors.md). The games always use 1 for a transition and 0 for a mine, whatever the file says |
| `HighlightHeight` | FLOAT | Height of the trigger's highlight. 0 counts as 0.1 |
| `LoadScreenID` | WORD | Loading screen, only used when a creature is sent to the trigger itself. Always 0 in the games' templates |
| `PortraitId`, `Portrait` | WORD, ResRef | Portrait. Unused by the games' templates |

### Trap

These fields only matter for a mine. See [Mines](#mines).

| Field | Type | Description |
|-------|------|-------------|
| `TrapType` | BYTE | Row in [`traps.2da`](../odyssey-engine/2da/traps.md), which gives the mine's script, difficulty and model |
| `TrapOneShot` | BYTE | 1 if the mine is removed after it goes off |
| `TrapDetectable` | BYTE | 1 if the mine can be found |
| `TrapDisarmable` | BYTE | 1 if the mine can be disarmed |
| `KeyName` | CExoString | Tag of an item that disarms the mine when someone carrying it steps on it |
| `AutoRemoveKey` | BYTE | 1 to destroy that item when it is used. Always 0 in the games' templates |

### Fields the Games Don't Read

| Field | Type | Description |
|-------|------|-------------|
| `TrapFlag` | BYTE | 1 on mines. The games go by `Type` instead |
| `TrapDetectDC`, `DisarmDC` | BYTE | Difficulty of finding and disarming the mine. The games use `traps.2da` instead |
| `PartyRequired` | BYTE | Only in a few templates, always 0 |
| `PaletteID` | BYTE | Place in the editor's palette |
| `Comment` | CExoString | Designer's note |

## Entering and Leaving

The party, enemies and other creatures all set off triggers, so a script should check who entered with `GetEnteringObject`.

The games compare positions on the ground only. Height is ignored, so a trigger also catches creatures on a floor above or below it. A creature that crosses a whole trigger in one step still counts as entering and then leaving it.

What happens on entering depends on the type:

| Type | On entering |
|------|-------------|
| Generic | Runs `ScriptOnEnter` |
| Transition | Moves the party to another module. `ScriptOnEnter` doesn't run |
| Mine | Goes off if the creature can set it off |

## Transitions

A transition only works if the area's GIT file gives it a `LinkedToModule`. Without one, walking into it does nothing.

It reacts to the main character and the party leader, not to other creatures. The screen fades for half a second, then the game loads the module and places the party at the [waypoint](utw.md) named in `LinkedTo`.

First the game checks the party. If the check fails, it runs the script `k_trg_transfail` instead of leaving:

- In KotOR, everyone in the party has to be within 30 metres of the character being controlled.
- In TSL, distance doesn't matter, but the main character and everyone in the party must have at least 1 hit point.

## Mines

A mine goes off within the radius in the `TrapRadius` row of [`ranges.2da`](../odyssey-engine/2da/ranges.md), which is 1.5 metres in both games. Unlike the shape of other triggers, this radius counts height. A creature that crosses an edge of the mine's shape in one step also sets it off, so keep the shape no larger than the radius.

A creature sets off a mine if the mine is hostile to it and it isn't in the mine's faction. Creatures that are immune to traps don't set it off. In TSL, neither do creatures with the feat `MINE_IMMUNITY`, or party members while the leader has `POINT_GUARD` (see [`feat.2da`](../odyssey-engine/2da/feat.md)).

When a mine goes off:

1. If the creature has the item named in `KeyName`, the mine doesn't go off. `OnDisarm` runs and the mine is removed.
2. Otherwise `OnTrapTriggered` runs, followed by `ScriptOnEnter`.
3. The mine is then removed if `TrapOneShot` is 1.

If `OnTrapTriggered` is empty, the game uses the script in the mine's `traps.2da` row. Almost every mine in the games works this way.

### Finding and Disarming

The difficulties come from the mine's row in `traps.2da`: `detectdcmod` for finding it and `disarmdcmod` for disarming it. In TSL, the difficulty setting takes off 5 on Easy, or adds 5 on Difficult.

| Action | Roll | Needed |
|--------|------|--------|
| Find | Awareness + 1 to 10, with another 10 while searching | `detectdcmod` |
| Disarm | Demolitions + 1 to 20 | `disarmdcmod` |
| Recover | Demolitions + 1 to 20 | `disarmdcmod` + 10 |

- Outside combat, disarming and recovering always roll 20.
- Mines are looked for within 3 metres every 3 seconds, or within 20 metres ten times a second while searching. In KotOR, standing still counts as searching.
- In TSL, running takes 5 off the roll to find a mine.
- When one party member finds a mine, the whole party can see it.
- Failing to disarm by more than 10, or to recover by more than 5, sets off the mine.
- A mine with a difficulty above 35 in KotOR, or above 65 in TSL, can't be disarmed at all.
- The party can always disarm or recover its own mines.
- The party can't set another mine in an area that already has 15 of its own.
- TSL also gives experience for disarming or recovering other mines.

## Scripts

Each field is a ResRef that holds the name of a script. Leave it empty for no script.

| Field | Runs when |
|-------|-----------|
| `ScriptOnEnter` | A creature enters a generic trigger, or sets off a mine |
| `ScriptOnExit` | A creature leaves the trigger |
| `ScriptHeartbeat` | Every 6 seconds |
| `ScriptUserDefine` | A script sends the trigger a user-defined event |
| `OnTrapTriggered` | The mine goes off |
| `OnDisarm` | The mine is disarmed. Recovering it doesn't run this |
| `OnClick` | A creature that was sent to the trigger itself reaches it. Not used for mines |

## Triggers in Areas

The `TriggerList` in an area's GIT file places the triggers:

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Template to use |
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position |
| `XOrientation`, `YOrientation`, `ZOrientation` | FLOAT | Always 0. Not used |
| `Geometry` | List | Corners of the trigger |
| `LinkedToModule` | ResRef | Module that a transition leads to |
| `LinkedTo` | CExoString | Tag of the waypoint where the party arrives |
| `LinkedToFlags` | BYTE | Usually 2, for a waypoint. Entering a transition doesn't check it |
| `TransitionDestin` | CExoLocString | Name of the place the transition leads to |
| `Tag` | CExoString | Not used. The trigger keeps the template's tag |

The last five are only on transitions, apart from a few entries in TSL.

Each entry in `Geometry` is one corner, in order around the trigger. The points are relative to the trigger's position:

| Field | Type | Description |
|-------|------|-------------|
| `PointX`, `PointY`, `PointZ` | FLOAT | Position of the corner |

Some older templates have `LinkedTo`, `LinkedToFlags` and `LinkedToModule` too. The area's values replace them.

## Technical Notes

- Many area entries have a `Tag` that differs from the template's. A script that looks for the entry's tag won't find the trigger, so give a trigger its own template if a script has to find it by tag.
- `traps.2da` calls its script column `trapscript`. Trapped [doors](utd.md) and [placeables](utp.md) look for a column that doesn't exist, so only mines get their script from the table.
- If `OnClick` is empty on a transition, the games look for a script called `NW_G0_Transition`. Neither game has it.
