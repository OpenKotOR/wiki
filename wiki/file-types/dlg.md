# DLG (Dialogue)

A DLG file holds one conversation in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): the lines, the player's replies, the conditions that choose between them, and the cameras, animations and scripts that go with them. Cutscenes and computer terminals are DLG files too.

It is a [GFF](gff.md) file with the type `DLG `.

## File Structure

A conversation has two lists of nodes. **Entries** are lines spoken by characters, and **replies** are the player's options. An entry links to replies, and a reply links to entries.

A conversation starts at the first link in `StartingList` whose condition is true. When an entry is shown, its reply links are checked and the ones that pass become the player's options. Choosing a reply follows its first link that passes. The conversation ends when there is nothing left to follow.

Nodes are linked by position, so the same node can be reached from several places.

A starting link is also passed over when its entry has a `Speaker` that the game can't find.

### One-Line Conversations

When the starting entry has no replies, or has a single reply that leads nowhere, the game doesn't open the conversation screen. It shows the line as floating text, runs the scripts of the entry and the reply, and ends.

Set `ConversationType` to 2 to open the conversation screen anyway. In TSL, computer conversations (type 1) always open it too.

### Root Fields

| Field | Type | Description | KotOR | TSL |
|-------|------|-------------|-------|-----|
| `EntryList` | List | All entries | ☑ | ☑ |
| `ReplyList` | List | All replies | ☑ | ☑ |
| `StartingList` | List | Links to the entries that can start the conversation | ☑ | ☑ |
| `StuntList` | List | Models used in animated cutscenes (see [Stunt Actors](#stunt-actors)) | ☑ | ☑ |
| `ConversationType` | INT | 0 for a normal conversation, 1 for a computer, 2 for a conversation that is never shown as floating text (see [One-Line Conversations](#one-line-conversations)) | ☑ | ☑ |
| `ComputerType` | BYTE | Computer screen to use: a row in [`comptypes.2da`](../odyssey-engine/2da/comptypes.md) | ☑ | ☑ |
| `VO_ID` | CExoString | Voice-over name, for the toolset. Neither game reads it (see [Voice-Over](#voice-over)) | ☑ | ☑ |
| `CameraModel` | ResRef | Model with the camera animations | ☑ | ☑ |
| `AmbientTrack` | ResRef | Music to play during the conversation | ☑ | ☑ |
| `EndConversation` | ResRef | Script to run when the conversation ends normally | ☑ | ☑ |
| `EndConverAbort` | ResRef | Script to run when the conversation is cut short | ☑ | ☑ |
| `Skippable` | BYTE | 1 if the player can skip lines. This is the default | ☑ | ☑ |
| `AnimatedCut` | BYTE | 1 if this is an animated cutscene | ☑ | ☑ |
| `UnequipItems` | BYTE | 1 to hide the characters' weapons and other held items | ☑ | ☑ |
| `UnequipHItem` | BYTE | 1 to hide the characters' headgear | ☑ | ☑ |
| `OldHitCheck` | BYTE | 1 to use the older check for whether the camera is blocked | ☑ | ☑ |
| `DelayEntry` | DWORD | Default delay before entries | ☑ | ☑ |
| `DelayReply` | DWORD | Default delay before replies | ☑ | ☑ |
| `NumWords` | DWORD | Word count, for the toolset | ☑ | ☑ |
| `AlienRaceOwner` | INT | Alien voice of the conversation's owner (see [Alien Voices](#alien-voices)) | ☐ | ☑ |
| `PostProcOwner` | INT | Voice processing for the conversation's owner. Not read by the game | ☐ | ☑ |
| `RecordNoVO` | INT | Voice recording note, for the toolset | ☐ | ☑ |
| `NextNodeID` | INT | Next free node ID, for the toolset | ☐ | ☑ |
| `DeletedVOFiles` | CExoString | Voice recording note, for the toolset | ☐ | ☑ |
| `EditorInfo` | CExoString | Version of the editor that saved the file. Only in five files, and not read by the game | ☐ | ☑ |

## Entries and Replies

Entries and replies have the same fields, except that only entries have `Speaker`.

### Text and Sound

| Field | Type | Description | KotOR | TSL |
|-------|------|-------------|-------|-----|
| `Text` | CExoLocString | The line | ☑ | ☑ |
| `Speaker` | CExoString | Tag of the speaker. Empty for the conversation's owner. Entries only | ☑ | ☑ |
| `Listener` | CExoString | Tag of the listener. Empty for the player | ☑ | ☑ |
| `VO_ResRef` | ResRef | Voice-over file. KotOR only uses it when `Sound` is empty | ☑ | ☑ |
| `Sound` | ResRef | Sound file. In TSL files too, but TSL doesn't read it | ☑ | ☑ |
| `SoundExists` | BYTE | Whether the sound file exists | ☑ | ☑ |
| `Delay` | DWORD | Time to stay on this node, in **seconds**. 0xFFFFFFFF uses the length of the voice-over or a default | ☑ | ☑ |
| `WaitFlags` | DWORD | What to wait for before moving on (see [Wait Flags](#wait-flags)) | ☑ | ☑ |
| `Comment` | CExoString | Toolset comment | ☑ | ☑ |
| `NodeUnskippable` | INT | 1 if the player can't skip this line | ☐ | ☑ |
| `AlienRaceNode` | INT | Alien voice for this line (see [Alien Voices](#alien-voices)) | ☐ | ☑ |
| `PostProcNode` | INT | Voice processing for this line. Not read by the game | ☐ | ☑ |
| `Emotion` | INT | Row in [`emotion.2da`](../odyssey-engine/2da/emotion.md). Chooses the tone of an alien voice | ☐ | ☑ |
| `FacialAnim` | INT | Row in [`facialanim.2da`](../odyssey-engine/2da/facialanim.md) | ☐ | ☑ |
| `NodeID` | INT | Node ID, for the toolset | ☐ | ☑ |
| `RecordVO`, `RecordNoVOOverri` | INT | Voice recording notes, for the toolset | ☐ | ☑ |
| `VOTextChanged`, `Changed` | BYTE | Voice recording notes, for the toolset | ☐ | ☑ |

### Links

Entries have a `RepliesList` and replies have an `EntriesList`. See [Links and Conditions](#links-and-conditions).

### Quests

| Field | Type | Description |
|-------|------|-------------|
| `Quest` | CExoString | Tag of the [journal quest](jrl.md#updating-a-quest) to update |
| `QuestEntry` | DWORD | Journal entry to set |
| `PlotIndex` | INT | Row in [`plot.2da`](../odyssey-engine/2da/plot.md) to give experience for, or -1 |
| `PlotXPPercentage` | FLOAT | How much of that experience to give. 1 is all of it |

### Camera and Screen

| Field | Type | Description |
|-------|------|-------------|
| `CameraAngle` | DWORD | Kind of camera (see [Cameras](#cameras)) |
| `CameraID` | INT | Placed camera to use when `CameraAngle` is 6 |
| `CameraAnimation` | WORD | Animation of the camera model (see [Animation Numbers](#animation-numbers)) |
| `CamFieldOfView` | FLOAT | Field of view |
| `CamHeightOffset` | FLOAT | Change to the height of the camera |
| `TarHeightOffset` | FLOAT | Change to the height of the point the camera looks at |
| `CamVidEffect` | INT | Row in [`videoeffects.2da`](../odyssey-engine/2da/videoeffects.md), or -1 for none (see [Video Effects](#video-effects)) |
| `FadeType` | BYTE | Screen fade (see [Fades](#fades)) |
| `FadeColor` | Vector | Colour of the fade |
| `FadeLength` | FLOAT | Length of the fade in seconds |
| `FadeDelay` | FLOAT | Delay before the fade in seconds |

### Scripts

| Field | Type | Description | KotOR | TSL |
|-------|------|-------------|-------|-----|
| `Script` | ResRef | Script to run when the node is reached | ☑ | ☑ |
| `ActionParam1` to `ActionParam5` | INT | Number parameters for `Script` | ☐ | ☑ |
| `ActionParamStrA` | CExoString | Text parameter for `Script` | ☐ | ☑ |
| `Script2` | ResRef | Second script to run | ☐ | ☑ |
| `ActionParam1b` to `ActionParam5b` | INT | Number parameters for `Script2` | ☐ | ☑ |
| `ActionParamStrB` | CExoString | Text parameter for `Script2` | ☐ | ☑ |

## Links and Conditions

The structs in `StartingList`, `RepliesList` and `EntriesList` are links to other nodes.

| Field | Type | Description | KotOR | TSL |
|-------|------|-------------|-------|-----|
| `Index` | DWORD | Position of the node in `EntryList` or `ReplyList` | ☑ | ☑ |
| `Active` | ResRef | Condition script. If empty, the link always passes | ☑ | ☑ |
| `IsChild` | BYTE | 1 if the toolset shows this as a link to a node that belongs elsewhere. Not in `StartingList` | ☑ | ☑ |
| `LinkComment` | CExoString | Toolset comment. Only when `IsChild` is 1 | ☑ | ☑ |
| `DisplayInactive` | BYTE | Reply links only. 1 to show the reply even when its condition fails. Not in any of the games' files | ☑ | ☑ |
| `Param1` to `Param5` | INT | Number parameters for `Active` | ☐ | ☑ |
| `ParamStrA` | CExoString | Text parameter for `Active` | ☐ | ☑ |
| `Not` | BYTE | 1 to reverse the result of `Active` | ☐ | ☑ |
| `Active2` | ResRef | Second condition script | ☐ | ☑ |
| `Param1b` to `Param5b` | INT | Number parameters for `Active2` | ☐ | ☑ |
| `ParamStrB` | CExoString | Text parameter for `Active2` | ☐ | ☑ |
| `Not2` | BYTE | 1 to reverse the result of `Active2` | ☐ | ☑ |
| `Logic` | INT | How to combine the two conditions: 0 means both must pass, 1 means either | ☐ | ☑ |

`Logic` only matters when both scripts are set. With one script, its result is used alone.

## Stunt Actors

Each struct in `StuntList` gives a character a special model for the length of the conversation, usually one with the cutscene's animations.

| Field | Type | Description |
|-------|------|-------------|
| `Participant` | CExoString | `OWNER`, `PLAYER` or the character's tag |
| `StuntModel` | ResRef | Model to use |

## Animations

Each struct in a node's `AnimList` plays an animation on one character.

| Field | Type | Description |
|-------|------|-------------|
| `Participant` | CExoString | `OWNER`, `PLAYER` or the character's tag |
| `Animation` | WORD | Animation number |

### Animation Numbers

| Number | Animation |
|--------|-----------|
| Below 1000 | Row in [`animations.2da`](../odyssey-engine/2da/animations.md) |
| 1000–1127 | `CUT001` to `CUT128` |
| 1200–1327 | `CUT001W` to `CUT128W` |
| 1400–1527 | `CUT001L` to `CUT128L`, looping |
| 1600–1727 | `CUT001WL` to `CUT128WL`, looping |
| 10000 and up | Row in [`dialoganimations.2da`](../odyssey-engine/2da/dialoganimations.md), after subtracting 10000 |

The `CUT` names are the animations of cutscene models. The number in the name is one more than the last digits of the animation number: 1200 is `CUT001W`, and 1201 is `CUT002W`. An `L` on the end means that the animation loops.

The numbers for `CUT029` (1028, 1228, 1428 and 1628) don't work in KotOR: they play `CUT039` instead.

Most ordinary conversations use the last group. For example, 10038 is normal talking, 10040 is forceful talking and 10042 is sad talking.

## Cameras

| `CameraAngle` | Camera |
|---------------|--------|
| 0 | Chosen by the game |
| 1 | Close-up of the speaker |
| 2 | Side view of the speaker and the listener |
| 3 | Over the listener's shoulder, facing the speaker |
| 4 | Animated camera, using `CameraModel` and `CameraAnimation` |
| 5 | Leaves the camera where it is, and keeps the speaker and listener of the line before |
| 6 | Camera placed in the area, chosen by `CameraID` |

When a conversation has a `CameraModel` and a line's `CameraAnimation` is from 1000 to 1727, the animated camera plays whatever `CameraAngle` is. The games' own files use 4 for these lines.

`CameraAnimation` uses the same numbers and `CUT` names as character animations, from 1000 to 1727. Placed cameras are in the `CameraList` of the area's [GIT](git.md) file.

### Video Effects

`CamVidEffect` puts a full-screen effect on a line. -1 and -2 mean something different in a computer conversation (`ConversationType` 1), where the player looks through security cameras:

| Value | Computer conversation | Other conversations |
|-------|-----------------------|---------------------|
| 0 or more | That row of `videoeffects.2da` | That row of `videoeffects.2da` |
| -1 | Row 0, the security camera view | None |
| -2 | None. KotOR leaves on the effect that is already there | None |

A computer conversation only uses a camera, and so an effect, on lines with `CameraAngle` 6. In other conversations:

- KotOR shows the effect only on lines with a placed camera (`CameraAngle` 6). A placed camera with -1 or -2 keeps the effect that is already on, and the camera angles from 0 to 3 turn it off.
- TSL shows it with every `CameraAngle` except 5. -1 and -2 turn off the effect, unless a script turned it on with `EnableVideoEffect`.
- In both games, `CameraAngle` 5 leaves the effect as it was.
- The value isn't used while an animated camera plays.

In TSL computer conversations, the "live feed" message is hidden when the value is -2 or 10.

## Fades

| `FadeType` | Effect |
|------------|--------|
| 0 | None |
| 1 | Cut to the fade colour |
| 2 | Cut from the fade colour back to the scene |
| 3 | Fade in from the fade colour, over `FadeLength` |
| 4 | Fade out to the fade colour, over `FadeLength` |

Types 1 and 2 ignore `FadeLength`.

## Wait Flags

`WaitFlags` is a set of bits. The conversation stays on the node until its time has passed and everything it waits for has finished.

| Bit | Waits for |
|-----|-----------|
| 0x01 | The camera animation |
| 0x02 | The voice-over |
| 0x04 | The character animations |
| 0x08 | The fade |

## Text Processing

The game replaces these tokens when it shows a line:

| Token | Replaced with |
|-------|---------------|
| `<FullName>` | The player's full name |
| `<FirstName>` | The player's first name |
| `<LastName>` | The player's last name |
| `<CUSTOM0>`, `<CUSTOM1>` and so on | The custom token with that number, set by a script with `SetCustomToken` |

A pair of hash signs (`##`) splits a long line into parts, up to eight. The first part is shown on this node, and each of the next entries shows one more part in place of its own text.

## Voice-Over

`Sound` or `VO_ResRef` names the file for each line. The games work out the folder from the file name, and `VO_ID` plays no part. See [Voice-Over Folders](audio-files.md#voice-over-folders).

### Alien Voices

TSL can give a line a stock alien voice from [`alienvo.2da`](../odyssey-engine/2da/alienvo.md):

- The row is `AlienRaceNode`. If that is 0 and `Speaker` is empty, it is `AlienRaceOwner`.
- The column is the one with the same name as the `Emotion` row of `emotion.2da`.

If the row is above 0 and that cell has a sound, the game plays it **instead of** `VO_ResRef`. Otherwise it plays `VO_ResRef`.

The cell holds the start of the file name. The game adds 1, 2 or 3 at random, so `AVO_ChandAngL` plays `AVO_ChandAngL1`, `AVO_ChandAngL2` or `AVO_ChandAngL3`. A new set of voices needs all three files.

### Mouth Movements

Each voice-over file can have a [LIP file](lip.md) with the same name for the speaker's mouth movements.

## Technical Notes

- Nodes are linked by position. Removing or reordering a node means updating every link that points to it.
- Scripts are named without an extension, and the compiled [`.ncs` file](ncs.md) is what runs.
- TSL conversations take their sound from the DLG and not from [`dialog.tlk`](tlk.md), where almost no entries have a sound name.
