# JRL

A JRL file holds the text of the journal in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL): each quest, and the entries that it can show. It is a [GFF](gff.md) file with the type `JRL `.

Each game has one journal file, `global.jrl`, and only reads that one. A few of KotOR's modules also contain a `module.jrl`, which is never used.

The file doesn't say how far the player has got. That is kept in the [saved game](sav.md#journal-entries).

## File Structure

The file has one list, `Categories`, with an entry for each quest. KotOR has 101 quests and TSL has 117.

### Quests

| Field | Type | Description |
|-------|------|-------------|
| `Tag` | CExoString | Name that conversations and scripts use for the quest. Upper and lower case are treated the same |
| `Name` | CExoLocString | Title shown in the journal |
| `EntryList` | List | The quest's [entries](#entries) |
| `Priority` | DWORD | Used to [sort](#order-in-the-journal) the journal. 0 is the highest priority, and the games' files use 0 to 4 |
| `PlanetID` | INT | Row in [`planetary.2da`](../odyssey-engine/2da/planetary.md). The planet's name is shown above the entry's text. -1 for no planet |
| `PlotIndex` | INT | Row in [`plot.2da`](../odyssey-engine/2da/plot.md), used to work out [experience](#experience). -1 for none |
| `Picture` | WORD | Only in two of KotOR's quests, always 65535. The games load it, but their journal screens don't show it |
| `Comment` | CExoString | Note for the file's author. The games don't use it |

### Entries

| Field | Type | Description |
|-------|------|-------------|
| `ID` | DWORD | Number of the entry. Each one in a quest needs its own |
| `Text` | CExoLocString | Text shown in the journal |
| `End` | WORD | 1 if this entry finishes the quest, otherwise 0 |
| `XP_Percentage` | FLOAT | How much of the plot's [experience](#experience) to give. 1 is all of it |

The entries can be in any order in the file. The number is what matters.

## Updating a Quest

A quest appears in the journal once one of its entries is set. This is done by:

- a line of [conversation](dlg.md#quests), with its `Quest` and `QuestEntry` fields
- a script, with `AddJournalQuestEntry`

The journal shows only the current entry of each quest, not the earlier ones. An entry replaces the current one only if its number is higher, so later stages of a quest need higher numbers. Entries can be skipped. The games' files mostly count in tens, which leaves room to add more.

Scripts can go back to a lower number by passing `TRUE` as the third argument of `AddJournalQuestEntry`. Conversations can't.

A quest whose current entry has `End` set to 1 moves to the list of completed quests. It moves back if a later entry has `End` set to 0. A quest can have several entries that end it, one for each outcome.

Two more script functions work with quests:

| Function | Description |
|----------|-------------|
| `GetJournalEntry` | Returns the number of the quest's current entry |
| `RemoveJournalQuestEntry` | Takes the quest out of the journal |

`GetJournalQuestExperience` reads a field called `XP` from the quest. No quest in either `global.jrl` has that field, so it always returns 0.

## Experience

When an entry is set, the party gets the `xp` value from the quest's row in [`plot.2da`](../odyssey-engine/2da/plot.md), multiplied by the entry's `XP_Percentage` and rounded to the nearest whole number. For example, a row worth 1000 and a percentage of 0.25 give 250 experience.

Any entry can give experience, not only one that ends the quest. An entry with an `XP_Percentage` of 0 gives none.

A line of conversation can also give plot experience itself, with its own `PlotIndex` and `PlotXPPercentage` fields. That is separate from the journal.

## Order in the Journal

The player can choose how the journal is sorted:

| Order | KotOR | TSL |
|-------|-------|-----|
| Most recently updated first | Yes | Yes |
| By name | Yes | Yes |
| By priority, lowest number first | Yes | No |
| By planet, highest `PlanetID` first | Yes | Yes |

Quests with the same priority or planet are sorted by date. TSL's files still set `Priority`, but the player has no way to sort by it.

## Changing the Journal

A saved game only stores each quest's tag and the number of its current entry. The text comes from `global.jrl` each time the game is loaded, so changes to it also show up in existing saved games.

KotOR shows the text exactly as it is written, so tokens such as `<FullName>` aren't replaced. TSL does replace them.

Because there is only one file, two mods that each include their own `global.jrl` can't both work. Their quests have to be merged into one file.
