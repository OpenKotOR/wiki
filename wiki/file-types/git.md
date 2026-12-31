# GIT

A GIT file lists what is in an area of *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): its creatures, doors, placeables, triggers, sounds, cameras and other objects. It also sets the area's music and background sound. It is a [GFF](gff.md) file with the type `GIT `.

Each area has one GIT file with the same name as its [ARE](are.md) file, which holds the area's light, weather, map and scripts.

## File Structure

| Field | Type | Entry type | Contents |
|-------|------|------------|----------|
| `UseTemplates` | BYTE | | 1 if the objects come from templates. See [Templates](#templates) |
| `AreaProperties` | Struct | | [Music and background sound](#music-and-background-sound) |
| `Creature List` | List | 4 | [Creatures](#creatures) |
| `Door List` | List | 8 | [Doors](utd.md#doors-in-areas) |
| `Encounter List` | List | 7 | [Encounters](ute.md#encounters-in-areas) |
| `List` | List | 0 | [Items](#items) on the ground |
| `Placeable List` | List | 9 | [Placeables](utp.md#placeables-in-areas) |
| `SoundList` | List | 6 | [Sounds](uts.md#sounds-in-areas) |
| `StoreList` | List | 11 | [Merchants](utm.md) |
| `TriggerList` | List | 1 | [Triggers](utt.md#triggers-in-areas) |
| `WaypointList` | List | 5 | [Waypoints](utw.md#waypoints-in-areas) |
| `CameraList` | List | 14 | [Cameras](#cameras) |

"Entry type" is the struct type of each entry in the list. The games skip an entry that has the wrong one, except in `CameraList`, where they don't check.

Positions are in meters, and Z is up.

## Templates

With `UseTemplates` set to 1, most entries only name a template and say where the object goes. The rest comes from the template file, such as a [UTC](utc.md) for a creature. All of the games' own files work this way.

With 0, or if the field is missing, every entry has to hold all of the object's fields itself. [Saved games](#saved-games) use this.

Waypoints always hold all of their fields.

## Creatures

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | [UTC](utc.md) template to use |
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position |
| `XOrientation`, `YOrientation` | FLOAT | Direction the creature faces. 0, 1 is along the Y axis and 1, 0 is along the X axis |

If a creature doesn't fit where it is placed, the games look for a free spot up to 20 meters away. If they don't find one, it stays where it was placed.

A creature isn't created if its template is missing.

## Items

`List` places items on the ground.

| Field | Type | Description |
|-------|------|-------------|
| `TemplateResRef` | ResRef | [UTI](uti.md) template to use |
| `XPosition`, `YPosition`, `ZPosition` | FLOAT | Position |
| `XOrientation`, `YOrientation` | FLOAT | Direction, in the same form as a creature's |

The games hardly use this list. Only two areas in KotOR have any items in it, and none in TSL do. Yavin Station (`m50aa`, in the module `liv_m99aa`) has 49, and `m14ae` has one. Items are normally put in containers instead.

## Cameras

These are the fixed cameras that conversations and scripts can switch to.

| Field | Type | Description |
|-------|------|-------------|
| `CameraID` | INT | Number of the camera. Each one in an area needs its own |
| `Position` | Vector | Position of the camera's base |
| `Height` | FLOAT | Height of the camera above `Position` |
| `Orientation` | Orientation | Direction the camera faces. The games' files only use it to turn the camera left or right |
| `Pitch` | FLOAT | Tilt, in degrees. 0 is straight down and 90 is level |
| `FieldOfView` | FLOAT | Viewing angle, in degrees. 55 if missing |
| `MicRange` | FLOAT | How far in front of the camera sounds are heard from. 0 is at the camera. Always 0 in TSL's files |

A line of a [conversation](dlg.md#cameras) uses one of these cameras when its `CameraAngle` is 6 and its `CameraID` matches. If no camera in the area has that number, the view goes to position 0, 0, 0. Scripts choose a camera with `SetDialogPlaceableCamera`.

An area can have up to 50 cameras in KotOR and 70 in TSL. If the list has more than that, none of them are loaded.

## Music and Background Sound

These fields are in `AreaProperties`:

| Field | Type | Description |
|-------|------|-------------|
| `MusicDay`, `MusicNight` | INT | Music, as rows in [`ambientmusic.2da`](../odyssey-engine/2da/ambientmusic.md) |
| `MusicBattle` | INT | Music during combat, from the same table |
| `MusicDelay` | INT | Pause between the end of the music and playing it again, in milliseconds |
| `AmbientSndDay`, `AmbientSndNight` | INT | Background sound loops, as rows in [`ambientsound.2da`](../odyssey-engine/2da/ambientsound.md) |
| `AmbientSndDayVol`, `AmbientSndNitVol` | INT | Volume of the background sound, from 0 to 127 |
| `EnvAudio` | INT | Not read. Echo is set for each room in the [ARE](are.md#eax-presets) file |

The day values also play at dawn, and the night values at dusk. The time comes from the [module's clock](ifo.md#time-of-day), not from `IsNight` in the ARE file. Nearly all of the games' areas use the same music and sounds for both.

When combat ends, the games play a short piece from the `stinger` columns of the battle music's row, if it has one. The normal music then starts again.

Scripts can change these while the game runs, with functions such as `MusicBackgroundChangeDay` and `AmbientSoundChangeDay`.

## Saved Games

A [saved game](sav.md) has its own GIT file for each area that the player has visited. It lists what is in the area now, so objects that were destroyed are gone and ones that scripts created are included. `UseTemplates` is left out and each entry is a full copy of the object, so changing a template or the module's own GIT file has no effect on an area that is already saved.

Saved files add these fields:

| Field | Type | Description |
|-------|------|-------------|
| `ObjectId` (in each object's entry) | DWORD | Number that identifies the object |
| `SWVarTable`, `VarTable` | Struct, List | The area's [local variables](../odyssey-engine/script-variables/index.md) |
| `CurrentWeather`, `WeatherStarted` | BYTE | Weather in the area. Ignored for interiors |
| `AreaEffectList` | List | Areas of effect, such as gas clouds. Entry type 13 |
| `AreaMap` | Struct | Which parts of the map have been explored |

`AreaProperties` also gets the values from the ARE file that can change during play. See [Saved Games](are.md#saved-games) on the ARE page.
