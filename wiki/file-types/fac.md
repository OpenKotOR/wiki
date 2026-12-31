# FAC (Factions)

A FAC file lists the factions of *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL), and how they feel about each other. It is a [GFF](gff.md) file with the type `FAC `.

The games normally only use this file in [saved games](sav.md#reputefac), where it is called `REPUTE.fac`. A new game takes its factions from [`repute.2da`](../odyssey-engine/2da/repute.md) instead, so that is the file to change in a mod.

Some of KotOR's modules also contain a `repute.fac`. It lists five factions, such as `Commoner` and `Merchant`, that the game doesn't have. These files are never used, because the games don't look for this file inside modules. TSL's modules have none.

A `repute.fac` in the `Override` folder would be used for a new game, in place of the usual setup from `repute.2da`. Mods don't need this, and should leave it out.

## File Structure

| Field | Type | Description |
|-------|------|-------------|
| `FactionList` | List | The [factions](#factions) |
| `RepList` | List | The [reputations](#reputations) |

### Factions

A faction's number is its position in the list, counting from 0. The numbers match the rows of `repute.2da`, and are the ones used in templates and scripts.

| Field | Type | Description |
|-------|------|-------------|
| `FactionName` | CExoString | Name, from the `label` column of `repute.2da` |
| `FactionParentID` | DWORD | Always 4294967295, for no parent |
| `FactionGlobal` | WORD | Always 1 |

### Reputations

Each entry says how one faction feels about another.

| Field | Type | Description |
|-------|------|-------------|
| `FactionID1` | DWORD | The faction that the feeling is about |
| `FactionID2` | DWORD | The faction that has the feeling |
| `FactionRep` | DWORD | Reputation, from 0 to 100 |

For example, an entry with `FactionID1` 0, `FactionID2` 1 and `FactionRep` 0 means that faction 1 is hostile to the player.

The two directions are separate. In both games, rancors are hostile to `Friendly_1`, but `Friendly_1` is neutral to rancors.

Faction 0 is the player, and has no feelings of its own. The games use the other faction's feelings about the player in both directions, and ignore entries with a `FactionID2` of 0.

Pairs with a reputation of 100 are left out of the file.

## What Reputation Means

| Reputation | Meaning |
|------------|---------|
| 0 to 10 | Hostile |
| 11 to 89 | Neutral |
| 90 to 100 | Friendly |

Party members count as faction 0, whatever faction is set in their template. They are always friendly to each other.

## Changing Factions in Scripts

| Function | Description |
|----------|-------------|
| `GetReputation` | Returns how one object feels about another |
| `AdjustReputation` | Changes how a creature's whole faction feels about the target's whole faction |
| `ChangeToStandardFaction` | Moves a creature or placeable to the faction with a given number. In TSL, this also works on doors |
| `ChangeFaction` | Moves a creature to the same faction as another creature |

`AdjustReputation` has some limits:

- It does nothing if the creature whose faction would change has `Plot` set.
- It can't change how a faction feels about itself.
- Between two factions other than the player's, the amount is added to the target's feelings about the creature, not to the creature's own. The result is then stored as the creature's feelings. This only matters where the two are different.

## Saving and Loading

The file is written when a module is stored, and read again when the next module or saved game is loaded. Loading works like this:

1. The factions in `FactionList` are created.
2. If `repute.2da` has more rows than the list, the extra rows are added as new factions.
3. All reputations are set from `repute.2da`.
4. The entries in `RepList` replace them.

This has some effects to watch for:

- **A faction added to the end of `repute.2da` also works in existing saved games.**
- Changes to other values in `repute.2da` mostly don't, because the saved values replace them.
- **A reputation that a script raises to exactly 100 is lost on the next load**, and goes back to the value in `repute.2da`. This is because values of 100 aren't saved. Raising it to 99 avoids this, and is still friendly.

## Adding a Faction

Add both a row and a column to the end of `repute.2da`:

- The row says how each of the other factions feels about the new one.
- The column says how the new faction feels about each of the others.

Fill in every cell. The games stop reading the table at the first empty one. That cell counts as 0, and every reputation after it stays at 100. The table has no column for the player.
