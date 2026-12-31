# BIC (Player Character)

A BIC file holds one player character in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL). The games only use it for a moment, to pass a new character from the character creation screens to the first module.

**Save games don't use BIC files.** To change the character in a save, see [Editing the Character](#editing-the-character).

## File Structure

A BIC file is a [GFF file](gff.md) with the type `BIC `. Its fields are mostly those of a [creature template](utc.md), and the games read them with the same rules.

The tables below list what the games write when a new character is created.

### Identity

| Field | Type | Description |
|-------|------|-------------|
| `FirstName`, `LastName` | CExoLocString | Name. TSL puts the whole name in `FirstName` and leaves `LastName` empty |
| `Description` | CExoLocString | Description |
| `Conversation` | ResRef | [Dialog](dlg.md) |
| `Gender` | BYTE | Row in [`gender.2da`](../odyssey-engine/2da/gender.md) |
| `Race` | BYTE | Row in [`racialtypes.2da`](../odyssey-engine/2da/racialtypes.md) |
| `SubraceIndex` | BYTE | Row in [`subrace.2da`](../odyssey-engine/2da/subrace.md) |
| `Subrace`, `Deity` | CExoString | Text |
| `Age` | INT | Age |
| `StartingPackage` | BYTE | Starting package |
| `PlayerCreated` | INT | TSL only. Always 1, which marks the character as the one the player made. Scripts check it with `GetIsPlayerMadeCharacter` |

### Appearance and Sound

| Field | Type | Description |
|-------|------|-------------|
| `Appearance_Type` | WORD | Row in [`appearance.2da`](../odyssey-engine/2da/appearance.md) |
| `Appearance_Head` | BYTE | Head number |
| `DuplicatingHead`, `UseBackupHead` | BYTE | Head settings |
| `Phenotype` | INT | Row in [`phenotype.2da`](../odyssey-engine/2da/phenotype.md) |
| `PortraitId` | WORD | Row in [`portraits.2da`](../odyssey-engine/2da/portraits.md) |
| `Portrait` | ResRef | Portrait image. Only read if `PortraitId` is missing, 65534 or 65535 |
| `SoundSetFile` | WORD | Row in [`soundset.2da`](../odyssey-engine/2da/soundset.md) |
| `Color_Skin`, `Color_Hair`, `Color_Tattoo1`, `Color_Tattoo2` | BYTE | Colours |

### Abilities and Statistics

| Field | Type | Description |
|-------|------|-------------|
| `Str`, `Dex`, `Con`, `Int`, `Wis`, `Cha` | BYTE | Ability scores, without the changes from the character's race |
| `HitPoints` | SHORT | Vitality, without the bonus from Constitution |
| `CurrentHitPoints` | SHORT | Current vitality. Has no effect, because the character always starts with full vitality |
| `ForcePoints`, `CurrentForce` | SHORT | Force points and current Force points, without the bonus from abilities |
| `Experience` | DWORD | Experience points |
| `SkillPoints` | WORD | Skill points not spent yet |
| `GoodEvil` | BYTE | Alignment, from 0 (dark side) to 100 (light side) |
| `BaseCNPCAlignment` | CHAR | TSL only. Starting alignment. If it is missing or -1, the game uses `GoodEvil` |
| `Gold` | DWORD | Credits |
| `ItemComponent`, `Chemicals` | DWORD | TSL only. Components and chemicals |

### Lists

| Field | Description |
|-------|-------------|
| `ClassList` | One [class](utc.md#classes), with any Force powers in `KnownList0` |
| `SkillList` | One struct for each skill, in the order of [`skills.2da`](../odyssey-engine/2da/skills.md). `Rank` (BYTE) is the skill's rank |
| `FeatList` | Feats. `Feat` (WORD) is a row in [`feat.2da`](../odyssey-engine/2da/feat.md) |
| `LvlStatList` | What the character gained at each level (see [Level History](#level-history)) |
| `ItemList` | Starting items. `InventoryRes` (ResRef) is an [item template](uti.md) |

### Level History

A new character has one struct in `LvlStatList`, for level 1.

| Field | Type | Description |
|-------|------|-------------|
| `LvlStatClass` | BYTE | Class taken, a row in [`classes.2da`](../odyssey-engine/2da/classes.md) |
| `LvlStatHitDie` | BYTE | Vitality from the class |
| `SkillPoints` | WORD | Skill points not spent |
| `SkillList` | List | Skill ranks gained, in the same form as the main list |
| `FeatList` | List | Feats gained |
| `KnownList0` | List | Force powers gained |

### Scripts

The games always write the same scripts, which are the standard ones for party members. They use the field names of a [creature template](utc.md#scripts).

| Field | Script |
|-------|--------|
| `ScriptHeartbeat` | `k_hen_heartbt01` |
| `ScriptOnNotice` | `k_hen_percept01` |
| `ScriptSpellAt` | `k_def_spellat01` |
| `ScriptAttacked` | `k_hen_attacked01` |
| `ScriptDamaged` | `k_def_damage01` |
| `ScriptEndRound` | `k_hen_combend01` |
| `ScriptDialogue` | `k_hen_dialogue01` |
| `ScriptSpawn` | `k_hen_spawn01` |
| `ScriptUserDefine` | `k_def_userdef01` |
| `ScriptOnBlocked` | `k_def_blocked01` |

The scripts for disturbed, rested, death and end of dialogue are empty.

### Fields the Games Don't Read

The games write these fields but don't read them back from a BIC file:

- `MaxHitPoints`, `PregameCurrent` and `MaxForcePoints`
- `ArmorClass`
- `FortSaveThrow`, `RefSaveThrow` and `WillSaveThrow`
- `MClassLevUpIn`
- `Tail` and `Wings`

## How the Games Use It

When the player finishes creating a character:

1. The game writes the character to `temp.bic` in its `temp` folder.
2. It starts loading the first module.
3. It copies the file to `temp_char.bic` in the same folder and creates the character from it.
4. It empties the `temp` folder.

From then on, the character is stored in the [save game](sav.md).

### LocalVault

If the character's name is set to `test`, both games load `LocalVault\test.bic` from the game folder instead. This happens when a module is picked from the module list on the main menu. The list looks like a leftover testing tool: the games hide it, along with the button that opens it (`BTN_WARP`), when the menu loads. That button is the only way to open the list.

### Leftover File

`templates.bif` has a `temp_char.bic` in both games. It is an unused test character: a level 8 wizard called George Lucas. The games write their own `temp_char.bic` before they load one.

## Editing the Character

| To change | Edit |
|-----------|------|
| The current character in a save | `Mod_PlayerList` in `Module.ifo` (see [SAV](sav.md)) |
| The current character in an autosave | `pifo.ifo` in the save folder |
| The main character while playing as a companion | `PC.utc` in `SAVEGAME.sav` |

## Related Pages

- **[UTC](utc.md)** - Creature templates, which share most of these fields
- **[SAV](sav.md)** - Save games
- **[GFF](gff.md)** - The container format
