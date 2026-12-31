# INI (Settings)

*Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) keep the player's settings in a text file in the game folder.

| File | Game | Contents |
|------|------|----------|
| `swkotor.ini` | KotOR | Settings |
| `swkotor2.ini` | TSL | Settings |
| `devicedefaults.ini` | TSL | [Graphics cards](#graphics-cards) that need lower settings |
| `swplayer.ini` | TSL | Left over from *Neverwinter Nights*. The game doesn't read it |

## File Structure

The file has sections in square brackets. Each holds lines with a name, `=` and a value.

```ini
[Sound Options]
Music Volume=85
Movie Volume=100
```

The games are strict about how it is written:

- **Names must match exactly**, including capital letters and spaces. `DisableVertexBufferObjects` isn't the same as `Disable Vertex Buffer Objects`.
- **A setting only works in its own section.** The same line in another section does nothing.
- If a section appears twice, only the first one is used. The same goes for a name that appears twice in a section.
- The value is everything after the first `=`. There are no comments.
- A line can have up to 511 characters.

The games read the file when they start. They also write to it, for example when the player changes a setting, so edit it while the game is closed. If the file is read-only, changes made in the game aren't kept.

## Settings

The defaults are used when a line is missing. A dash means the game doesn't have the setting, and a blank means the default isn't known. Unless the table says otherwise, `1` is on and `0` is off.

### Game Options

| Name | KotOR | TSL | Description |
|------|-------|-----|-------------|
| `Difficulty Level` | 1 | 1 | Difficulty |
| `Auto Level Up NPCs` | 0 | 0 | Level up party members automatically |
| `AutoSave` | 1 | 1 | Save when moving between areas |
| `Combat Movement` | 1 | 1 | Move automatically in combat |
| `Mouse Look` | 0 | 0 | Turn the camera with the mouse |
| `Mouse Sensitivity` | 44 | 44 | Mouse speed |
| `Reverse Mouse Buttons` | 0 | 0 | Swap the left and right buttons |
| `Enable Mouse Teleporting To Buttons` | | | Move the pointer to the chosen button |
| `Reverse Minigame YAxis` | 0 | 0 | Swap up and down in minigames |
| `Reverse Ingame YAxis` | — | 0 | Swap up and down in the main game |
| `Keyboard Camera DPS` | 200 | 200 | Camera turning speed from the keyboard, in degrees per second |
| `Keyboard Camera Acceleration` | 500 | 500 | How quickly the turn speeds up |
| `Keyboard Camera Deceleration` | 2000 | 2000 | How quickly the turn slows down |
| `Subtitles` | 1 | 1 | Show dialogue text |
| `Mini Map` | 1 | 1 | Show the small map |
| `Floating Numbers` | 1 | 1 | Show damage numbers |
| `Status Summary` | 1 | 1 | Show the summary of items and experience received |
| `Tutorial Popups` | 1 | 1 | Show tutorial messages |
| `Enable Tooltips` | 1 | 1 | Show tooltips |
| `TooltipDelay Sec` | 1 | 1 | Seconds before a tooltip appears |
| `Hide Unequippable` | 0 | 0 | Hide items that the character can't use |
| `Use Small Fonts` | 0 | 0 | Use smaller text |
| `Hide InGame GUI` | 0 | 0 | Hide the interface |
| `EnableScreenShot` | 0 | 0 | Let the Print Screen key save a [screenshot](tga.md#files-the-games-write) |
| `GUIsInScreenShot` | 1 | — | Include the interface in screenshots |
| `Disable Movies` | 0 | 0 | Turn off all [movies](bik.md) |
| `EnableCheats` | 0 | 0 | Allow the [cheat console](#cheat-console) |
| `EnableReleaseLogging` | | | Write a log file |

TSL also keeps `CurSithLord`, `GameCompleted`, `PCGender`, `AppearanceType`, `BodyVariation`, `TextureVariation` and `UnlockedPlanetSongs` here. The game sets these itself. `UnlockedPlanetSongs` has one bit for each of the 11 planet songs in the music menu, and the first is always unlocked.

### Autopause Options

| Name | KotOR | TSL | Pauses when |
|------|-------|-----|-------------|
| `End Of Combat Round` | 0 | 0 | A combat round ends |
| `Enemy Sighted` | 1 | 1 | An enemy is seen |
| `Mine Sighted` | 1 | 0 | A mine is seen |
| `Party Killed` | 1 | 1 | A party member goes down |
| `Action Menu` | 0 | 0 | The action menu is used |
| `New Target Selected` | 1 | 1 | A new target is chosen |

### Graphics Options

| Name | KotOR | TSL | Description |
|------|-------|-----|-------------|
| `Width`, `Height` | | | Size of the window (see [Screen Size](#screen-size)) |
| `RefreshRate` | | | Refresh rate in hertz |
| `AllowHighMonitorFrequency` | 0 | — | Allow a refresh rate above 85 |
| `FullScreen` | 0 | 1 | Fill the screen |
| `AllowWindowedMode` | | | Allow the game to run in a window |
| `V-Sync` | 0 | 1 | Wait for the monitor before drawing |
| `Brightness` | 57 | 57 | Brightness |
| `Texture Quality` | 0 | 2 | 0 is low, 1 is medium and 2 is high (see [Texture Packs](tpc.md#texture-packs)) |
| `Anti Aliasing` | 0 | 4 | Edge smoothing |
| `Anisotropy` | 1 | 4 | Sharpness of textures seen at an angle |
| `Frame Buffer` | 1 | 1 | Full-screen effects, such as Force Speed |
| `ForceSpeed` | — | 1 | The effect of Force Speed on the screen |
| `Shadows` | 1 | 1 | Shadows |
| `Soft Shadows` | 1 | 1 | Shadows with soft edges |
| `AllowSoftShadows` | | | Read by both games, but its effect isn't documented |
| `Grass` | 1 | 1 | Grass |
| `EnableHardwareMouse` | 1 | 1 | Use the system's mouse pointer |
| `Disable Vertex Buffer Objects` | | | Turn off a way of storing models on the graphics card |
| `Disable Write-Only VBO` | | | Turn off a faster form of the same thing |

### Sound Options

| Name | KotOR | TSL | Description |
|------|-------|-----|-------------|
| `Music Volume` | 85 | 85 | Volume of music |
| `Voiceover Volume` | 85 | 85 | Volume of speech |
| `Sound Effects Volume` | 85 | 85 | Volume of other sounds |
| `Movie Volume` | 100 | 85 | Volume of movies |
| `Disable Sound` | 0 | 0 | Turn off all sound |
| `EAX` | | | Level of EAX sound effects, up to 3 |
| `Force Software` | 0 | 0 | Don't use the sound card's own features |
| `Number 2D Voices` | | 64 | Ordinary sounds that can play at once |
| `Number 3D Voices` | 16 | 64 | Positioned sounds that can play at once |
| `2D3D Bias` | | | Balance between ordinary and positioned sounds |
| `Environment Effects Nonstreaming` | | | Echo effects on short sounds |
| `Environment Effects Streaming` | | | Echo effects on music and speech |
| `Lip Delay` | — | | Shifts [lip sync](lip.md), in seconds |
| `Sound Init` | 0 | 0 | Set by the game while it starts the sound |

The games set `Sound Init` to `1`, start the sound, then set it back to `0`. If it is still `1` the next time, the last start failed. The game then turns off EAX and uses software sound.

### Display Options

TSL reads one setting here, `Compass`. It turns the compass on or off, and is on by default.

### Movies Shown

`Movie 0` to `Movie10` record the [movies the player has seen](bik.md#movies-menu). Single-digit names have a space before the number.

### Alias

These lines give the folders for each type of file, such as `OVERRIDE=.\Override`. The game uses its normal folder for any that are missing.

### Keymapping

Each line gives the key for an action, using the action numbers from [keymap.2da](../odyssey-engine/2da/keymap.md). Some actions can have two keys, and their names end in `A` and `B`.

```ini
[Keymapping]
Action285A=9
Action285B=10
```

An action with no line gets its default key from the table, and the game adds the line.

## Screen Size

KotOR accepts only these sizes and uses 800 × 600 for anything else:

- 800 × 600
- 1024 × 768
- 1280 × 960
- 1280 × 1024
- 1600 × 1200

TSL accepts any size.

A refresh rate below 60 is raised to 60. TSL only does this if the width is under 2000. KotOR also changes a rate above 85 to 60, unless `AllowHighMonitorFrequency` is `1`.

## Cheat Console

When `EnableCheats` is exactly `1`, the `` ` `` key opens a line for typing cheats. The German version uses `°`. Save games [record](sav.md) that cheats were used.

## Settings That Do Nothing

Both games come with lines that they don't read:

| Line | Game | Why |
|------|------|-----|
| `Disable Movies` under `[Display Options]` | TSL | It belongs under `[Game Options]` |
| `DisableVertexBufferObjects` | TSL | The real name has spaces |
| `Width`, `Height`, `RefreshRate` and `FullScreen` under `[Display Options]` | TSL | They belong under `[Graphics Options]` |
| `Disable Intro Movies`, `Sort Modules`, `BitsPerPixels` | TSL | No such setting |
| `Memory Access`, `Memory Level` | KotOR | No such setting |
| `Environment Effects`, `Environment Effects Level` | KotOR | No such setting |
| `Emitters` and `firstrun` | KotOR | Only used by the separate configuration program |

## Graphics Cards

`devicedefaults.ini` lists graphics cards that should start with lower settings. It has a section for each maker, and a line for each card with its device number in hexadecimal, its quality level and its name.

```ini
[vendor=0x10DE]	;NVidia
0x0A29=0, Nvidia 330M
```

Every card in the file has quality 0. On these cards, shadows, soft shadows and anti-aliasing are off by default. Lines that start with `;` are ignored.

## Related Formats

- [2DA](2da.md): the format of `keymap.2da`
- [TPC](tpc.md): textures, including the packs that Texture Quality chooses
- [Text Files](txt.md): the other loose text files
