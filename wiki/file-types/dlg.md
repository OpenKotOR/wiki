# DLG (Dialogue) File Format

The DLG (Dialogue) file format is a specialized GFF (Generic File Format) file used in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) to store conversation trees, dialogue scripts, and interactive dialogue systems. DLG files define the structure, flow, and content of all in-game conversations between characters, doors, and placeables.

## Overview

DLG files are built on top of the GFF format and contain structured data for:
- Conversation trees with entries and replies
- Conditional logic for dialogue branches
- Voice-over audio references
- Camera angles and animations
- Script execution and parameters
- Quest and journal integration
- Character animations

## File Structure

DLG files follow the standard GFF structure with specific field definitions for dialogue content. The root structure contains several key sections:

### Root Level Fields

| Field Name | Type | Description | K1 | K2 |
|------------|------|-------------|----|----|
| `ConversationType` | DWord | Type of conversation (0 = Human, 1 = Computer, etc...) | ☑ | ☑ |
| `VO_ID` | CExoString | Voice-over folder identifier | ☑ | ☑ |
| `CameraModel` | ResRef | Animated camera model reference | ☑ | ☑ |
| `EndConverAbort` | ResRef | Script to run when conversation is aborted | ☑ | ☑ |
| `EndConversation` | ResRef | Script to run when conversation ends | ☑ | ☑ |
| `AnimatedCut` | DWord | Whether this is an animated cutscene (0/1) | ☑ | ☑ |
| `AmbientTrack` | ResRef | Background music track reference | ☑ | ☑ |
| `UnequipHItem` | DWord | Whether to unequip head items (0/1) | ☑ | ☑ |
| `UnequipItems` | DWord | Whether to unequip all items (0/1) | ☑ | ☑ |
| `AlienRaceOwner` | DWord | Alien race identifier for owner | ☐ | ☑ |
| `RecordNoVO` | DWord | Whether to record without voice-over (0/1) | ☑ | ☑ |
| `OldHitCheck` | DWord | Use old hit check system (0/1) | ☑ | ☑ |
| `PostProcOwner` | DWord | Post-processing owner identifier | ☑ | ☑ |
| `EntryList` | List | Array of dialogue entry structures | ☑ | ☑ |
| `ReplyList` | List | Array of dialogue reply structures | ☑ | ☑ |
| `StartingList` | List | Array of starting condition structures | ☑ | ☑ |
| `StuntList` | List | Array of stunt actor structures | ☑ | ☑ |

## Entry and Reply Structures

Both entry and reply nodes share similar field structures with some variations:

### Common Node Fields

| Field Name | Type | Description | K1 | K2 |
|------------|------|-------------|----|----|
| `Text` | CExoLocString | Localized dialogue text | ☑ | ☑ |
| `Speaker` | CExoString | Speaker tag (empty = owner) | ☑ | ☑ |
| `Listener` | CExoString | Listener tag (empty = player) | ☑ | ☑ |
| `VO_ResRef` | ResRef | Voice-over audio file reference | ☑ | ☑ |
| `Sound` | ResRef | Sound effect reference | ☑ | ☑ |
| `CameraID` | DWord | Camera identifier | ☑ | ☑ |
| `CameraAngle` | DWord | Camera angle type | ☑ | ☑ |
| `CameraAnimation` | DWord | Camera animation type | ☑ | ☑ |
| `CamFieldOfView` | Float | Camera field of view | ☑ | ☑ |
| `CamVidEffect` | DWord | Video effect identifier | ☑ | ☑ |
| `Script` | ResRef | Primary script to execute | ☑ | ☑ |
| `Script2` | ResRef | Secondary script | ☐ | ☑ |
| `Delay` | DWord | Delay before next action (milliseconds) | ☑ | ☑ |
| `FadeType` | DWord | Fade effect type | ☑ | ☑ |
| `FadeLength` | DWord | Fade duration | ☑ | ☑ |
| `FadeDelay` | DWord | Fade delay | ☑ | ☑ |
| `NodeUnskippable` | DWord | Whether node can be skipped (0/1) | ☑ | ☑ |
| `AlienRaceNode` | DWord | Alien race node identifier | ☐ | ☑ |
| `Emotion` | DWord | Character emotion | ☐ | ☑ |
| `FacialAnim` | DWord | Facial animation type | ☐ | ☑ |
| `PostProcNode` | DWord | Post-processing node identifier | ☐ | ☑ |
| `RecordNoVOOverri` | DWord | Override record no VO setting | ☐ | ☑ |
| `RecordVO` | DWord | Record voice-over setting | ☐ | ☑ |
| `VOTextChanged` | DWord | Voice-over text changed flag | ☐ | ☑ |
| `Quest` | CExoString | Quest identifier | ☑ | ☑ |
| `QuestEntry` | DWord | Quest entry number | ☑ | ☑ |
| `PlotIndex` | DWord | Plot index | ☑ | ☑ |
| `PlotXPPercentage` | Float | Experience percentage | ☑ | ☑ |
| `RepliesList` | List | Available reply links (entries only) | ☑ | ☑ |
| `EntriesList` | List | Available entry links (replies only) | ☑ | ☑ |
| `AnimList` | List | Animation list | ☑ | ☑ |

### Script Parameters (K2 only)

In K2, entries and replies include additional script parameters:

| Field Name | Type | Description | K1 | K2 |
|------------|------|-------------|----|----|
| `ActionParam1` | DWord | Script parameter 1 | ☐ | ☑ |
| `ActionParam2` | DWord | Script parameter 2 | ☐ | ☑ |
| `ActionParam3` | DWord | Script parameter 3 | ☐ | ☑ |
| `ActionParam4` | DWord | Script parameter 4 | ☐ | ☑ |
| `ActionParam5` | DWord | Script parameter 5 | ☐ | ☑ |
| `ActionParamStrA` | CExoString | Script string parameter A | ☐ | ☑ |
| `ActionParam1b` | DWord | Script2 parameter 1 | ☐ | ☑ |
| `ActionParam2b` | DWord | Script2 parameter 2 | ☐ | ☑ |
| `ActionParam3b` | DWord | Script2 parameter 3 | ☐ | ☑ |
| `ActionParam4b` | DWord | Script2 parameter 4 | ☐ | ☑ |
| `ActionParam5b` | DWord | Script2 parameter 5 | ☐ | ☑ |
| `ActionParamStrB` | CExoString | Script2 string parameter B | ☐ | ☑ |

### Conditional Logic Fields

Nodes can have conditional logic for determining when they are active:

| Field Name | Type | Description | K1 | K2 |
|------------|------|-------------|----|----|
| `Index` | DWord | Index of the entry to link to | ☑ | ☑ |
| `Active` | ResRef | Condition script | ☑ | ☑ |
| `IsChild` | Byte | 0 node is the primary link, 1 node is a child link | ☑ | ☑ |
| `LinkComment` | CExoString | Link comment (Only exists if IsChild is 1) | ☑ | ☑ |
| `Active2` | ResRef | Secondary condition script | ☐ | ☑ |
| `Not` | DWord | Invert condition result | ☐ | ☑ |
| `Not2` | DWord | Invert secondary condition result | ☐ | ☑ |
| `Param1` | DWord | Condition parameter 1 | ☐ | ☑ |
| `Param2` | DWord | Condition parameter 2 | ☐ | ☑ |
| `Param3` | DWord | Condition parameter 3 | ☐ | ☑ |
| `Param4` | DWord | Condition parameter 4 | ☐ | ☑ |
| `Param5` | DWord | Condition parameter 5 | ☐ | ☑ |
| `ParamStrA` | CExoString | Condition string parameter A | ☐ | ☑ |
| `Param1b` | DWord | Condition2 parameter 1 | ☐ | ☑ |
| `Param2b` | DWord | Condition2 parameter 2 | ☐ | ☑ |
| `Param3b` | DWord | Condition2 parameter 3 | ☐ | ☑ |
| `Param4b` | DWord | Condition2 parameter 4 | ☐ | ☑ |
| `Param5b` | DWord | Condition2 parameter 5 | ☐ | ☑ |
| `ParamStrB` | CExoString | Condition2 string parameter B | ☐ | ☑ |
| `Logic` | DWord | Logic operator (AND/OR) | ☐ | ☑ |

## Starting Conditions

The `StartingList` contains conditions that determine which dialogue entries are available when a conversation begins:

### Starting Condition Structure

| Field Name | Type | Description | K1 | K2 |
|------------|------|-------------|----|----|
| `Index` | DWord | Index of the entry to link to | ☑ | ☑ |
| `Active` | ResRef | Condition script | ☑ | ☑ |
| `IsChild` | Byte | 0 node is the primary link, 1 node is a child link | ☑ | ☑ |
| `LinkComment` | CExoString | Link comment (Only exists if IsChild is 1) | ☑ | ☑ |
| `Active2` | ResRef | Secondary condition script | ☐ | ☑ |
| `Not` | DWord | Invert condition result | ☐ | ☑ |
| `Not2` | DWord | Invert secondary condition result | ☐ | ☑ |
| `Param1` | DWord | Condition parameter 1 | ☐ | ☑ |
| `Param2` | DWord | Condition parameter 2 | ☐ | ☑ |
| `Param3` | DWord | Condition parameter 3 | ☐ | ☑ |
| `Param4` | DWord | Condition parameter 4 | ☐ | ☑ |
| `Param5` | DWord | Condition parameter 5 | ☐ | ☑ |
| `ParamStrA` | CExoString | Condition string parameter A | ☐ | ☑ |
| `Param1b` | DWord | Condition2 parameter 1 | ☐ | ☑ |
| `Param2b` | DWord | Condition2 parameter 2 | ☐ | ☑ |
| `Param3b` | DWord | Condition2 parameter 3 | ☐ | ☑ |
| `Param4b` | DWord | Condition2 parameter 4 | ☐ | ☑ |
| `Param5b` | DWord | Condition2 parameter 5 | ☐ | ☑ |
| `ParamStrB` | CExoString | Condition2 string parameter B | ☐ | ☑ |
| `Logic` | Int | Logic operator (AND/OR) | ☐ | ☑ |

## Stunt Actors

The `StuntList` defines actors for animated cutscenes:

### Stunt Actor Structure

| Field Name | Type | Description |
|------------|------|-------------|
| `Participant` | CExoString | Actor tag (OWNER, PLAYER, or specific tag) |
| `StuntModel` | ResRef | Model reference for the actor |

## Animation Lists

The `AnimList` contains character animations for dialogue nodes:

### Animation Structure

| Field Name | Type | Description |
|------------|------|-------------|
| `Animation` | Word | Animation number (1200, 1201, etc...) |
| `Participant` | CExoString | Actor tag for the animation |

Example:
```json
{
  "Animation": 1200,
  "Participant": "PLAYER"
}
```

Example:
```json
{
  "Animation": 1400,
  "Participant": "end_trask"
}
```

#### Participant Animation Name:
The naming convention for animation names is `CUTXXX` and `CUTXXXL` where `XXX` is the animation index always 3 digits long padded with leading zeros. The `L` suffix indicates the animation is looping.

Example: 1200 is `CUT001`
Example: 1201 is `CUT001`

## Text Processing

Dialogue text supports several special tokens that are replaced at runtime:

| Token | Description |
|-------|-------------|
| `<FullName>` | Player's full name |
| `<FirstName>` | Player's first name |
| `<LastName>` | Player's last name |
| `<CUSTOM(n)>` | Custom token n from module |
| `##` | Comment delimiter (text after is ignored) |
| `{...}` | Script tags (removed during display) |

## Camera System

DLG files support various camera angles and animations:

### Camera Angle Types

- **0**: Default camera angle (Random between 1 and 3)
- **1**: Close-up on speaker (Close-up on the speaker, with a slight offset to the left)
- **2**: Wide shot (Beside listener and speaker, facing both with equal framing)
- **3**: Over-the-shoulder (Behind listener facing the speaker)
- **4**: Animated camera (uses CameraModel)
- **6**: Placeable camera (Cameras are defined in the area's GIT file under `CameraList`)

### Camera Animation Types

- **-1**: No animation
- **1200+**: Animation ID from camera model

#### Camera Model Animations:
The naming convention for animations is `CUTXXXW` where `XXX` is the animation index always 3 digits long padded with leading zeros. The `W` suffix indicates the animation is looping.

## Voice-Over Integration

DLG files integrate with the voice-over system:

1. **VO_ID**: Specifies the folder containing voice-over files
2. **VO_ResRef**: Individual voice-over file for each node
3. **LIP Files**: Corresponding lip-sync files (.lip) for facial animation
4. **RecordNoVO**: Controls whether to record without voice-over

## Quest and Journal Integration

Dialogue nodes can trigger quest and journal updates:

- **Quest**: Quest identifier string
- **QuestEntry**: Entry number in the quest
- **PlotIndex**: Plot index for story progression
- **PlotXPPercentage**: Experience percentage awarded

## Script Execution

DLG files support extensive scripting:

1. **Node Scripts**: Execute when the node is reached
2. **Condition Scripts**: Determine if a node is available
3. **End Scripts**: Execute when conversation ends or is aborted
4. **Parameter Passing**: Up to 5 numeric and 1 string parameter per script

## File Loading Process

1. **GFF Parsing**: Load the file as a standard GFF structure
2. **Root Initialization**: Parse conversation-level properties
3. **Entry Processing**: Load all dialogue entries
4. **Reply Processing**: Load all player reply options
5. **Starting Conditions**: Process initial conversation conditions
6. **Stunt Actors**: Load animated cutscene actors
7. **Script Loading**: Load and compile NWScript references

## Usage in Modding

DLG files are essential for:
- Creating custom conversations
- Modifying existing dialogue
- Adding new quest lines
- Implementing character interactions
- Creating cutscenes and story sequences

## Technical Notes

- All multi-byte values are stored in little-endian format
- String data uses the GFF localization system
- Script references must point to valid .ncs files
- Voice-over files must be in the correct audio format
- Camera models must be valid .mdl files
- Animation names must match those defined in the creature's model

## Differences Between K1 and K2

- **K2** adds support for `Script2` and additional parameter sets
- **K2** supports more complex conditional logic with `Logic` field
- **K2** changes how they handle Non-Human VO lines
