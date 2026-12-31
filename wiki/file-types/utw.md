# UTW (Waypoint Template)

A UTW file describes a waypoint, an invisible marker in an area of *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL). Waypoints mark where the party arrives, where creatures walk and where scripts put things. They can also show a note on the area map. It is a [GFF](gff.md) file with the type `UTW `.

Both games read the same fields and use them in the same way.

The games don't open the template for a waypoint placed in an area. The area's [GIT](git.md) file holds a full copy of the fields instead (see [Waypoints in Areas](#waypoints-in-areas)). They open a UTW file only when a script creates a waypoint.

## File Structure

| Field | Type | Description |
|-------|------|-------------|
| `Tag` | CExoString | Tag that scripts, doors and triggers use to find the waypoint. Upper and lower case don't matter |
| `LocalizedName` | CExoLocString | Name. Scripts can read it with `GetName`. The area map shows `MapNote` instead |
| `HasMapNote` | BYTE | 1 if the waypoint has a note on the area map |
| `MapNoteEnabled` | BYTE | 1 if the note is turned on from the start |
| `MapNote` | CExoLocString | Text of the note |

The games read `MapNoteEnabled` and `MapNote` only if `HasMapNote` is 1. If `MapNote` is missing, the waypoint has no note.

### Fields the Games Don't Read

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Name of this template |
| `Appearance` | BYTE | Marker, for the editor. 1 to 4 in the games' templates |
| `Description` | CExoLocString | Description |
| `LinkedTo` | CExoString | Empty in all the games' templates |
| `LinkedToModule` | ResRef | In 32 of KotOR's templates, always empty |
| `PaletteID` | BYTE | Place in the editor's palette |
| `Comment` | CExoString | Designer's note |

## Map Notes

A note appears on the area map as a small marker. Selecting the marker shows its text. The marker appears when all of these are true:

- `HasMapNote` is 1.
- The note is turned on, by `MapNoteEnabled` or by a script.
- The party has explored that part of the map.

`SetMapPinEnabled` turns a note on or off during the game. It does nothing if `HasMapNote` is 0, so a waypoint that needs a note later should have `HasMapNote` set to 1 and `MapNoteEnabled` set to 0.

## Arriving in a Module

A [door](utd.md) or [trigger](utt.md) that leads to another module names a waypoint in `LinkedTo`. A script can do the same with the second parameter of `StartNewModule`. The main character arrives at the waypoint and faces the way it points. If something is in the way, the game looks for a free spot within 20 meters.

If no waypoint has that tag, the main character arrives at the module's own starting point.

## Walking Routes

The games' standard creature scripts find routes by waypoint tag. A creature with the tag `guard` uses these:

| Tag | Use |
|-----|-----|
| `WP_guard_01`, `WP_guard_02` and so on | Points of a route, in order |
| `POST_guard` | One spot to go to, if there is no route |

- Numbers have two digits and can't skip, because the script stops counting at the first missing one.
- A route needs at least two points. With only `WP_guard_01`, the script looks for `POST_guard` instead.
- A script can give the creature a route number from 1 to 99 with `GN_SetWalkWayPointsSeries`. The creature then uses `WP_05_01`, `WP_05_02` and so on in place of its own tag, so several creatures can share a route.

By default, a creature walks to the last point and then back to the first. Local variables change this, for example to walk in a circle or pick points at random. See the lists for [KotOR](../odyssey-engine/script-variables/local-variables-k1.md#booleans) and [TSL](../odyssey-engine/script-variables/local-variables-k2.md#booleans).

The two games differ in a few ways:

| | KotOR | TSL |
|---|-------|-----|
| Counts as reaching a point | Within 2.5 meters | Within the creature's own personal space plus 0.1 meters |
| Pausing at each point | The settings exist, but a mistake skips the pause in almost every script | Works. The creature turns to face the way the waypoint points, then waits |
| Starting at the nearest point | No | Yes, with local boolean 98 |

## Scripts

A waypoint has no scripts of its own, but other scripts can use it:

| Function | What it does |
|----------|--------------|
| `GetWaypointByTag` | Finds a waypoint by its tag |
| `GetTransitionTarget` | Finds the waypoint or door that a door or trigger leads to |
| `SetMapPinEnabled` | Turns the waypoint's map note on or off |
| `CreateObject` | Creates a waypoint from a template, with the object type `OBJECT_TYPE_WAYPOINT`. See [Technical Notes](#technical-notes) |

Scripts often pass a waypoint to `GetLocation` to choose where to create or move something.

## Waypoints in Areas

The `WaypointList` in an area's GIT file places the waypoints. Each entry has the struct type 5, and the games skip any other. An entry holds the fields above, apart from `PaletteID` and `Comment`, and adds these:

| Field | Type | Description |
|-------|------|-------------|
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position |
| `XOrientation`, `YOrientation` | FLOAT | Direction that the waypoint points |

Changing a UTW file has no effect on waypoints that are already placed. Change the GIT entry instead.

The games move each waypoint to the height of the walkable floor at its position, so `ZPosition` doesn't need to be exact. If there is no walkable floor there, the height becomes 0.

## Technical Notes

- If several waypoints share a tag, `GetWaypointByTag` finds the one that was loaded first. For placed waypoints, that is the first one in `WaypointList`.
- `CreateObject` makes the waypoint but returns `OBJECT_INVALID`. Use `GetWaypointByTag` to find it afterwards. If the template is missing, the game still makes a waypoint, but it has no tag.
- A saved game keeps each waypoint's position, tag, name and map note, including whether the note is on.
- Nothing in the games uses [`waypoint.2da`](../odyssey-engine/2da/waypoint.md), which lists marker models.
