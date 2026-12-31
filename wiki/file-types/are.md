# ARE (Area Properties)

An ARE file describes an area of *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): its name, light, fog, weather, grass, map, rooms and scripts. It is a [GFF](gff.md) file with the type `ARE `.

An area needs other files too. The [LYT](lyt.md) file places its rooms, the [VIS](vis.md) file says which rooms can be seen from each other, the [GIT](git.md) file lists the creatures, doors and other objects in it, and the [PTH](pth.md) file helps creatures find their way around it.

## File Structure

"TSL only" means that KotOR doesn't read the field.

### General

| Field | Type | Description |
|-------|------|-------------|
| `Name` | CExoLocString | Name shown to the player |
| `Tag` | CExoString | Tag that scripts use to find the area. The games change it to lower case |
| `Flags` | DWORD | Bit 1 marks an interior, which has no weather. See [Weather](#weather). Bits 1 and 2 also change how well creatures [hear through walls](#hearing) |
| `CameraStyle` | INT | Row of [camerastyle.2da](../odyssey-engine/2da/camerastyle.md) |
| `DefaultEnvMap` | ResRef | Default environment map texture. Used by three KotOR areas and empty in all of TSL's |
| `AlphaTest` | FLOAT | Threshold for the alpha test. 0.2 in most areas |
| `LoadScreenID` | WORD | Load screen number. 0 in every area |
| `Unescapable` | BYTE | 1 to stop the player from changing the party. See [Leaving the Area](#leaving-the-area) |
| `DisableTransit` | BYTE | TSL only. 1 to turn off travel from the map screen |
| `RestrictMode` | BYTE | 1 to take the party out of stealth. Not in any of the games' files |
| `ModListenCheck` | INT | Added to creatures' rolls to [hear](#hearing) someone in stealth. 0 in every area |

### Light and Fog

See [Light and Fog](#light-fog-and-time-of-day) for how these work together. Colors are described in [Colors](#colors).

| Field | Type | Description |
|-------|------|-------------|
| `SunAmbientColor`, `SunDiffuseColor` | DWORD | Color of the sun |
| `SunFogOn` | BYTE | 1 to turn on fog |
| `SunFogNear`, `SunFogFar` | FLOAT | Distances where fog starts and where it hides everything |
| `SunFogColor` | DWORD | Color of the fog |
| `MoonAmbientColor`, `MoonDiffuseColor` | DWORD | Color of the moon |
| `MoonFogNear`, `MoonFogFar` | FLOAT | Fog distances at night |
| `MoonFogColor` | DWORD | Color of the fog at night |
| `MoonFogOn` | BYTE | Doesn't turn on fog when the area loads. `SunFogOn` does that for both day and night |
| `DynAmbientColor` | DWORD | Ambient color of the whole scene |
| `ShadowOpacity` | BYTE | How dark shadows are, in hundredths. 205 in most areas |
| `DayNightCycle` | BYTE | 1 if the light changes with the time of day |
| `IsNight` | BYTE | If `DayNightCycle` is 0, 1 for night and 0 for day |

### Weather and Wind

See [Weather](#weather).

| Field | Type | Description |
|-------|------|-------------|
| `ChanceRain` | INT | Chance of rain, as a percentage |
| `ChanceSnow` | INT | Chance of snow, as a percentage |
| `ChanceLightning` | INT | Chance of lightning, as a percentage |
| `WindPower` | INT | 0 for none, 1 for light wind and 2 for strong wind |

### Grass

See [Grass](#grass).

| Field | Type | Description |
|-------|------|-------------|
| `Grass_TexName` | ResRef | Grass texture. `grass` if empty |
| `Grass_Density` | FLOAT | How much grass there is |
| `Grass_QuadSize` | FLOAT | Size of each piece of grass |
| `Grass_Ambient`, `Grass_Diffuse` | DWORD | Color of the grass |
| `Grass_Emissive` | DWORD | TSL only. Color that the grass gives off |
| `Grass_Prob_LL`, `Grass_Prob_LR`, `Grass_Prob_UL`, `Grass_Prob_UR` | FLOAT | How often each quarter of the texture is used: lower left, lower right, upper left and upper right. Usually 0.25 each |

### Stealth Experience

See [Stealth Experience](#stealth-experience-bonus).

| Field | Type | Description |
|-------|------|-------------|
| `StealthXPEnabled` | BYTE | 1 if the area has a stealth bonus |
| `StealthXPMax` | DWORD | Bonus that the party starts with |
| `StealthXPLoss` | DWORD | Amount lost each time the player is noticed |

### Scripts

| Field | Runs when |
|-------|-----------|
| `OnEnter` | A creature enters the area |
| `OnExit` | A creature leaves the area |
| `OnHeartbeat` | Every 6 seconds |
| `OnUserDefined` | A script sends the area a user-defined event |

### Lists and Structures

| Field | Type | Description |
|-------|------|-------------|
| `Rooms` | List | Settings for each room. See [Rooms](#rooms) |
| `Map` | Struct | How the map image fits the area. See [Map](#map) |
| `MiniGame` | Struct | Swoop race or turret game. See [Minigames](#minigames) |
| `Dirty...` | INT | TSL only. Twelve fields for generated textures. See [Dirty Textures](#dirty-textures) |

### Fields With No Known Effect

The games load these, but nothing was found that uses them:

- `ModSpotCheck`, which is 0 in every area
- `SunShadows` and `MoonShadows`
- `ID`, `Creator_ID` and `Version`
- `LightingScheme`, `NoRest`, `Comments` and `Expansion_List`
- `ChanceFog`, which none of the games' files have

The games don't read `PlayerVsPlayer`, `NoHangBack` or `PlayerOnly` at all.

## Colors

Colors are whole numbers with red in the lowest byte, then green, then blue. Written in hexadecimal, a color is `0x00BBGGRR`, so pure red is `0x000000FF`, or 255.

## Light, Fog and Time of Day

An area has two sets of light and fog values, one for day (`Sun...`) and one for night (`Moon...`).

- With `DayNightCycle` set to 0, `IsNight` chooses a set and the area keeps it. Almost every area works this way.
- With `DayNightCycle` set to 1, the area follows the module's clock. At dawn and dusk the colors and fog distances blend from one set to the other.

Dynamic objects such as characters are also lit by `DynAmbientColor` and by the lights in the room models.

`ShadowOpacity` is divided by 100, so 205 becomes 2.05 and 50 becomes 0.5.

The script function `SetAreaFogColor` changes the fog color during play. None of the games' scripts use it.

## Hearing

A creature can notice someone in stealth by sight or by hearing. `ModListenCheck` is added to every hearing roll in the area, so a negative number makes stealth easier.

A wall or object between the two makes hearing harder:

| `Flags` | Effect |
|---------|--------|
| Bit 1 or 2 set | Takes 2 off the roll |
| Neither set | Takes 5 off the roll for each metre of thickness |

## Weather

The games decide the weather when the area loads and again every 5 minutes. They pick a number from 0 to 99, and the weather is on if the number is below the chance. A chance of 100 is always on.

Rain comes first. The chance of snow is used only if the chance of rain is 0.

Lightning needs other weather in KotOR: an area that has only `ChanceLightning` never has any. In TSL, lightning can happen alone.

While the weather is on, the game tries for lightning every 5 to 10 seconds, using `ChanceLightning`. Half of the successful tries give a flash as well as thunder.

None of this happens if `Flags` has the interior bit. The games then treat all the chances and `WindPower` as 0.

These areas have weather:

| Game | Area | Weather |
|------|------|---------|
| TSL | `261tel` | Snow |
| TSL | `401dxn`, `402dxn`, `410dxn` | Rain and lightning |
| TSL | `901mal`, `902mal` | Lightning only |

No KotOR area sets any of the three chances.

In TSL, a room with `DisableWeather` set to 1 hides the weather while the player is in it.

## Grass

Grass grows on the walkable surface of the rooms, on faces whose material has `Grass` set in [surfacemat.2da](../odyssey-engine/2da/surfacemat.md). To add or remove grass in a spot, change the material of the faces in the room's [WOK](wok.md) file.

The texture holds four pictures of grass, one in each quarter. The four `Grass_Prob` fields say how often each is used.

## Rooms

`Rooms` has an entry for each room. The games match entries to the rooms in the [LYT](lyt.md) file by name, so the order doesn't matter.

| Field | Type | Description |
|-------|------|-------------|
| `RoomName` | CExoString | Name of the room, without regard to upper and lower case |
| `EnvAudio` | INT | EAX preset for the room's echo, from 0 to 22. See [EAX Presets](#eax-presets) |
| `AmbientScale` | FLOAT | Volume of sounds while the player is in the room, from 0 to 1. It changes gradually, over about a second |
| `ForceRating` | INT | TSL only. How strong the Force is here, from -100 to 50. See [Force Rating](#force-rating) |
| `DisableWeather` | BYTE | TSL only. 1 to hide weather in this room |
| `PartSounds` | List | Sounds attached to parts of the room's model |

Each `PartSounds` entry has these fields. Only two KotOR rooms and one TSL room have any.

| Field | Type | Description |
|-------|------|-------------|
| `ModelPart` | CExoString | Name of the part that the sound comes from |
| `OmenEvent` | CExoString | Animation event that plays the sound. If empty, the sound plays right away |
| `Sound` | ResRef | Audio file |
| `Looping` | BYTE | 1 to repeat the sound |

### EAX Presets

EAX is a sound card feature that adds echo to suit a place. `EnvAudio` picks one of the standard EAX presets, such as 2 for a room, 8 for a cave, 10 for a hangar or 12 for a hallway. The names of all of them are in [soundeax.2da](../odyssey-engine/2da/soundeax-k1.md), although the games don't read that table.

In KotOR, the preset changes when the player walks into a room with a different number. The settings for each preset are built into the game. 23 is the same as 0, and 24 or more removes the preset's room type. Ten KotOR rooms have numbers from 40 to 88.

TSL still reads `EnvAudio`, but the current Steam version has no EAX support and does nothing with the number.

### Force Rating

In TSL, the `ForceRating` of the room that a character is standing in changes what they can do with the Force. It helps the light side and hurts the dark side, and a negative rating does the opposite.

| Effect | Light side (alignment 60 or more) | Dark side |
|--------|-----------------------------------|-----------|
| Cost of Force powers | 1 less for every 20 points of rating, but at least 1 | 1 more for every 20 points, if alignment is below 50 |
| Force points regained | Higher by the rating, as a percentage | Lower by the rating, as a percentage, if alignment is 40 or less |
| Saving throws | Rating is added to the roll | Rating is taken away from the roll, if alignment is 40 or less |

Characters with an alignment from 50 to 59 aren't affected. From 41 to 49, only the cost changes.

## Map

The map image is a texture named `lbl_map` followed by the name of the area, such as `lbl_mapm02aa`. An area has a map only if it has that texture, a `Map` structure and a `MapResX` that isn't 0.

| Field | Type | Description |
|-------|------|-------------|
| `MapPt1X`, `MapPt1Y` | FLOAT | First point on the map image, as fractions of its size |
| `WorldPt1X`, `WorldPt1Y` | FLOAT | Where that point is in the area |
| `MapPt2X`, `MapPt2Y` | FLOAT | Second point on the map image |
| `WorldPt2X`, `WorldPt2Y` | FLOAT | Where the second point is in the area |
| `NorthAxis` | INT | Which way the map is turned |
| `MapResX` | INT | Number of columns in the grid that uncovers the map as the player explores, up to 88 |
| `MapZoom` | INT | Zoom. 1 in every area |

The two pairs of points give the scale and position of the map. They should be far apart, and must differ both across and down.

The map points are fractions of an image that is 440 by 256 pixels in KotOR and 588 by 294 in TSL. If `MapPt1X` is stored as an INT instead of a FLOAT, the games read all four as pixels.

| `NorthAxis` | North (+Y) on the map |
|-------------|-----------------------|
| 0 | Up |
| 1 | Down |
| 2 | Left |
| 3 | Right |

A larger `MapResX` uncovers the map in smaller pieces.

## Stealth Experience Bonus

An area can reward the player for getting through it unseen. The bonus starts at `StealthXPMax` and shrinks when the player is noticed:

1. A creature notices the player or the party leader.
2. After 6 seconds the bonus drops by `StealthXPLoss`. If the creature attacks the leader first, it drops at once.
3. The bonus can't go below 0.

The area doesn't give the bonus by itself. A script must call `AwardStealthXP`, which gives what is left to the party and turns the bonus off.

16 KotOR areas have a bonus. TSL still supports it, but none of its areas use it.

## Leaving the Area

`Unescapable` and `DisableTransit` are for places the player shouldn't be able to leave yet.

| Field | KotOR | TSL |
|-------|-------|-----|
| `Unescapable` | The player can't change the party or use the map screen to return to the hideout or the ship | The player can't change the party |
| `DisableTransit` | Not read | The player can't use the map screen to travel |

A script can still open the party selection screen in an unescapable area, if it makes the player choose.

Doors and triggers that lead to other areas keep working in both games.

Scripts can change both with `SetAreaUnescapable` and, in TSL, `SetDisableTransit`.

## Dirty Textures

TSL can generate up to three noise textures for each area. A texture uses one if its [TXI](txi.md#animation) file has `proceduretype dirty`, `dirty2` or `dirty3`.

Each has four fields, ending in `One`, `Two` or `Three`. A size of 0 leaves the texture blank.

| Field | Description |
|-------|-------------|
| `DirtyARGB...` | Color, as `0xAARRGGBB` |
| `DirtySize...` | Width and height in pixels. 4, 8 or 32 in the games' files |
| `DirtyFormula...` | 1 in the games' files. No effect was found |
| `DirtyFunc...` | 0 for random specks and 1 for smooth noise |

GFF field names can't be longer than 16 characters, so the third formula is stored as `DirtyFormulaThre`.

14 TSL areas set these fields: `105per`, `151har` to `153har`, `301nar` to `303nar`, `306nar`, `502ond`, `503ond`, `511ond`, `512ond`, `601dan` and `610dan`. `601dan` has only sizes, with a color of 0.

## Minigames

`MiniGame` turns an area into a swoop race or a turret game. Four KotOR areas and six TSL areas have it.

| Field | Type | Description |
|-------|------|-------------|
| `Type` | DWORD | 1 for a swoop race and 2 for a turret game |
| `Near_Clip`, `Far_Clip` | FLOAT | Nearest and farthest distances that are drawn. 0.1 and 100 if missing |
| `CameraViewAngle` | FLOAT | Viewing angle of the camera. 65 if missing |
| `MovementPerSec` | FLOAT | How fast the player moves. If missing, 6 in a race and 90 in a turret game |
| `LateralAccel` | FLOAT | Sideways acceleration. 60 if missing |
| `UseInertia` | BYTE | In KotOR, 1 pushes the player sideways when the track bends, as in a real turn. It has no effect in TSL. Both games set it to 1 in every race and 0 in turret games |
| `DoBumping` | BYTE | 1 if the player and enemies can [bump each other](#touching-an-enemy) |
| `Bump_Plane` | DWORD | In KotOR, the axis that inertia and bumps can't push the player along: 0 for none, 1 for X, 2 for Y and 3 for Z. It has no effect in TSL, where bumps can push in any direction |
| `DOF` | DWORD | Meant to be the directions that the player can move in, from 0 to 7. Both games load it but never use it. The `Tunnel` fields set the limits |
| `Music` | ResRef | Music to play |
| `Mouse` | Struct | `AxisX` and `AxisY` choose the axes that the mouse controls. `FlipAxisX` and `FlipAxisY` reverse them |
| `Player` | Struct | The player's vehicle or turret |
| `Enemies` | List | Enemies, along with mines and accelerator pads |
| `Obstacles` | List | Obstacles, matched by `Name` to the ones in the [LYT](lyt.md#rooms-tracks-and-obstacles) file |

### Player and Enemies

The player and each enemy have these fields:

| Field | Type | Description |
|-------|------|-------------|
| `Models` | List | Models to show. Each has a `Model` (ResRef) and a `RotatingModel` (BYTE) |
| `Track` | ResRef | Track to follow, from the [LYT](lyt.md#rooms-tracks-and-obstacles) file |
| `Num_Loops` | INT | Number of times to follow the track. -1 is used for tracks that repeat |
| `Hit_Points`, `Max_HPs` | DWORD | Hit points. The two are the same in the games' files |
| `Sphere_Radius` | FLOAT | Size used to detect hits |
| `Invince_Period` | FLOAT | Time in seconds that it can't be hurt after a hit |
| `Bump_Damage` | INT | Damage from bumps |
| `Sounds` | Struct | `Engine` and `Death` sounds |
| `Gun_Banks` | List | Guns. See [Guns](#guns) |
| `Scripts` | Struct | Scripts. See [Minigame Scripts](#minigame-scripts) |

Enemies also have `Trigger` (BYTE). See [Touching an Enemy](#touching-an-enemy). The player also has these:

| Field | Type | Description |
|-------|------|-------------|
| `Camera` | ResRef | Camera model. A turret game needs one |
| `CameraRotate` | BYTE | 1 if the camera turns with the player |
| `Minimum_Speed`, `Maximum_Speed` | FLOAT | Slowest and fastest speeds along the track |
| `Accel_Secs` | FLOAT | Seconds to go from the slowest speed to the fastest |
| `Start_Offset_X`, `_Y`, `_Z` | FLOAT | Starting position, relative to the track |
| `Target_Offset_X`, `_Y`, `_Z` | FLOAT | Moves the point that enemies aim at |
| `TunnelXPos`, `TunnelXNeg` and the same for Y and Z | FLOAT | How far the player can move in each direction |
| `TunnelInfinite` | Vector | Axes on which the player has no limit |

The games won't create a player without at least one model and a track.

### Touching an Enemy

`Trigger` decides what happens when the player touches an enemy:

| `Trigger` | What happens |
|-----------|--------------|
| 1 | The player passes through, and `OnHitFollower` runs for both. This works even if `DoBumping` is 0. Accelerator pads and mines in races use it |
| 0 | If `DoBumping` is 1, the player is pushed away, both take damage and `OnHitFollower` runs for both. If `DoBumping` is 0, nothing happens |

In a bump, the enemy loses the player's `Bump_Damage`, and the player loses the enemy's. Neither is hurt again until its `Invince_Period` is over.

### Guns

| Field | Type | Description |
|-------|------|-------------|
| `BankID` | DWORD | Number of the gun |
| `Gun_Model` | ResRef | Model of the gun |
| `Fire_Sound` | ResRef | Sound when it fires |
| `Bullet` | Struct | What it fires |
| `Inaccuracy`, `Sensing_Radius`, `Horiz_Spread`, `Vert_Spread` | FLOAT | Enemies only. How well the enemy aims, and how far away and how widely it can fire |

`Bullet` has `Bullet_Model`, `Damage`, `Lifespan` (seconds), `Rate_Of_Fire`, `Speed`, `Collision_Sound` and `Target_Type`. The player's bullets use a `Target_Type` of 2 and enemies' use 1.

A gun is left out if its models or any of the numbers in `Bullet` are missing. The sounds are optional.

### Minigame Scripts

| Fields | Used by |
|--------|---------|
| `OnCreate`, `OnHeartbeat`, `OnAnimEvent`, `OnHitBullet`, `OnHitFollower` | Player, enemies and obstacles |
| `OnDamage`, `OnDeath`, `OnFire`, `OnHitObstacle`, `OnTrackLoop` | Player and enemies |
| `OnAccelerate`, `OnBrake`, `OnHitWorld` | Player and enemies, TSL only |

An `OnDeath` script replaces the usual death. Without one, the sound and the `die` animation play and the object is removed.

## Saved Games

A [saved game](sav.md) contains the ARE file as it was in the module. Anything that has changed is kept in the `AreaProperties` structure of the area's GIT file, and replaces the values from the ARE file when the game is loaded:

- `Unescapable`
- `StealthXPEnabled`, `StealthXPMax`, `StealthXPLoss` and the current bonus, `StealthXPCurrent`
- `SunFogColor`

Two fields are saved but not restored properly. `DisableTransit` goes back to its value in the ARE file, and so does `RestrictMode`. Scripts that change them need to do it again after loading.
