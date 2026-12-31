# UTE (Encounter Template)

A UTE file describes one kind of encounter in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): which creatures can appear, how many, and whether it can happen again. An encounter is an area on the ground that creates creatures when an enemy of theirs, usually the party, walks into it. It is a [GFF](gff.md) file with the type `UTE `.

The two games read almost the same fields but choose the creatures in different ways. See [Choosing Creatures](#choosing-creatures).

A template doesn't say where an encounter is, what shape it has or where its creatures appear. That comes from the area's [GIT](git.md) file (see [Encounters in Areas](#encounters-in-areas)).

## File Structure

### Identity and Activation

| Field | Type | Description |
|-------|------|-------------|
| `Tag` | CExoString | Tag that scripts use to find the encounter |
| `LocalizedName` | CExoLocString | Name. Empty in all the games' templates |
| `Faction` | DWORD | Faction. The standard ones are the rows of [`repute.2da`](../odyssey-engine/2da/repute.md). Only creatures that this faction is hostile to set off the encounter |
| `Active` | BYTE | 1 if the encounter can go off. A script can turn on an encounter that starts at 0 |
| `PlayerOnly` | BYTE | 1 if only the main character and party members set it off |

### Creatures

| Field | Type | Description |
|-------|------|-------------|
| `CreatureList` | List | Creatures that can appear |
| `RecCreatures` | INT | Fewest creatures to create |
| `MaxCreatures` | INT | Most creatures to create |
| `DifficultyIndex` | INT | Row in [`encdifficulty.2da`](../odyssey-engine/2da/encdifficulty.md). Only affects KotOR |

Each entry in `CreatureList` has these fields:

| Field | Type | Description |
|-------|------|-------------|
| `ResRef` | ResRef | Creature template ([UTC](utc.md)) |
| `CR` | FLOAT | Challenge rating. The games use this value, not the one in the creature's template |
| `SingleSpawn` | BYTE | 1 for a creature that should appear once, not several times |
| `GuaranteedCount` | INT | TSL only. How many of this creature to add before filling the remaining places at random. Ignored if `SingleSpawn` is 1 |

### Repeating

See [Ending and Repeating](#ending-and-repeating).

| Field | Type | Description |
|-------|------|-------------|
| `Reset` | BYTE | 1 if the encounter can go off again |
| `ResetTime` | INT | Seconds to wait before it can go off again |
| `Respawns` | INT | How many times it can reset, or -1 for no limit |
| `SpawnOption` | INT | Must be 1 for the encounter to reset |

### Fields the Games Don't Read

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Name of this template. The same as the file name |
| `Difficulty` | INT | The `value` from the `encdifficulty.2da` row. The games look it up in the table instead |
| `Appearance` | INT | In `CreatureList`. The creature's appearance, for the editor |
| `PaletteID` | BYTE | Place in the editor's palette |
| `Comment` | CExoString | Designer's note |

## Setting Off an Encounter

An active encounter goes off when a living creature that its faction is hostile to walks into it. With `PlayerOnly` set to 1, that creature also has to be the main character or a party member. It can't go off again until all its creatures are gone.

If a script turns on an encounter while such a creature is already standing inside, it goes off at once.

Like a [trigger](utt.md), an encounter ignores height, so it also catches creatures on a floor above or below it.

## Choosing Creatures

Both games sort `CreatureList` by `CR`, highest first.

### KotOR

KotOR gives the encounter a budget based on the strength of its enemies, then spends it on creatures.

A creature with a `CR` of *n* costs 1.5ⁿ points. A `CR` with a fraction is rounded down, and a `CR` below 1 costs 1 point or less, depending on its row in [`fractionalcr.2da`](../odyssey-engine/2da/fractionalcr.md).

The budget is worked out like this:

1. Take every living enemy of the encounter within 30 metres of the creature that walked in. Each adds 1.5 to the power of its level. Everyone except the main character counts at half their level, rounded down.
2. Divide the total by 4 and find which power of 1.5 it is, rounded to a whole number. This is the party's effective level.
3. Add the `value` from the encounter's `encdifficulty.2da` row, then take away 1.
4. The budget is 1.5 to the power of the result.

For example, a level 8 main character with two level 8 companions gives 25.6 + 5.1 + 5.1 = 35.8 points. A quarter of that is about 1.5 to the power of 5.4, so the effective level is 5. On Normal, which has a `value` of 2, the result is 6 and the budget is 11.4 points. That buys three creatures with a `CR` of 3, at 3.4 points each.

The game then chooses creatures, never more than `MaxCreatures`:

1. It goes down the list from the highest `CR`. A `SingleSpawn` creature is added whatever it costs. Any other creature is added again and again while the budget lasts, and can go over it by up to 10%. Creatures with the same `CR` are picked at random.
2. If there are fewer than `RecCreatures`, it swaps stronger creatures for more of the weaker ones.
3. If there are still too few, it adds the weakest creatures until it reaches `RecCreatures`, whatever they cost. This can add a `SingleSpawn` creature a second time.

### TSL

TSL ignores the party's strength and the difficulty. It picks a random number from `RecCreatures` to `MaxCreatures` and fills that many places in this order:

1. Each `SingleSpawn` creature, once.
2. Each other creature, as many times as its `GuaranteedCount`.
3. Random picks from the creatures that aren't `SingleSpawn`, all equally likely.

It stops as soon as the places are full, so creatures with a low `CR` can be left out. If every creature is `SingleSpawn`, there may be fewer than `RecCreatures`.

## Where Creatures Appear

Creatures are created one at a time in quick succession, at the encounter's spawn points:

| | KotOR | TSL |
|---|-------|-----|
| Point used | The one farthest from the creature that walked in. All the creatures appear there | Creatures are shared out evenly between the points, in order |
| Direction faced | Always east (+X). The point's `Orientation` has no effect | The point's `Orientation` |

The game looks for free space within 20 metres of the point. If there are no spawn points or no space, it looks for a place out of sight within 40 metres of the encounter.

## Ending and Repeating

The encounter ends when the last of its creatures dies or is destroyed. `OnExhausted` runs, and the encounter turns itself off.

If `Reset` and `SpawnOption` are both 1, the encounter turns itself back on after `ResetTime` seconds, up to `Respawns` times. If an enemy is standing inside at that moment, it goes off at once. Otherwise it waits for the next one to walk in.

Without a reset, the encounter stays off unless a script turns it back on.

## Scripts

Each field is a ResRef that holds the name of a script. Leave it empty for no script. The games' templates only use `OnEntered`.

| Field | Runs when |
|-------|-----------|
| `OnEntered` | A creature walks in. This doesn't depend on whether the encounter goes off, or is active |
| `OnExit` | A creature leaves |
| `OnHeartbeat` | Every 6 seconds while the encounter is active |
| `OnExhausted` | The last of the encounter's creatures is gone |
| `OnUserDefined` | A script sends the encounter a user-defined event |

Scripts can also read and change an encounter:

| Functions | What they use |
|-----------|---------------|
| `GetEncounterActive`, `SetEncounterActive` | Whether the encounter is active |
| `GetEncounterSpawnsMax`, `SetEncounterSpawnsMax` | `Respawns` |
| `GetEncounterSpawnsCurrent`, `SetEncounterSpawnsCurrent` | How many times it has reset |
| `SetEncounterDifficulty` | Takes a row in `encdifficulty.2da` |
| `GetEncounterDifficulty` | Gives the `value` from that row, not the row number |
| `GetIsEncounterCreature` | Whether a creature came from an encounter |

## Encounters in Areas

The `Encounter List` in an area's GIT file places the encounters:

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | Template to use |
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position |
| `Geometry` | List | Corners of the encounter, in order around it |
| `SpawnPointList` | List | Points where creatures appear |

Each entry in `Geometry` is one corner, relative to the encounter's position:

| Field | Type | Description |
|-------|------|-------------|
| `X`, `Y`, `Z` | FLOAT | Position of the corner |

Each entry in `SpawnPointList` is a position in the area, not relative to the encounter:

| Field | Type | Description |
|-------|------|-------------|
| `X`, `Y`, `Z` | FLOAT | Position of the point |
| `Orientation` | FLOAT | Direction that creatures face, in radians clockwise from north (+Y). Only works in TSL |

## Technical Notes

- Make sure every creature in the list exists. If a template is missing, the encounter gets stuck on it: the creatures after it never appear, and the encounter may never end.
- `CreateObject` can't make encounters. They have to be placed in the area's GIT file.
- In TSL, an encounter with fewer creatures than spawn points puts them all at one point instead of spreading them out.
- Some of the games' templates have repeat settings that do nothing. TSL's `g_drdassagrou001` has `Reset` set to 1 but `SpawnOption` set to 0, and KotOR's `k38b_tukata` has unlimited `Respawns` but `Reset` set to 0. Neither repeats by itself.
