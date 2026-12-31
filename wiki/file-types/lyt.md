# LYT (Area Layout)

LYT files say which room models make up an area in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL), and where each one goes. They also list door hooks, and the tracks and obstacles of swoop races and turret sequences.

An area's LYT file is used together with its [VIS](vis.md) file, which lists the rooms that can be seen from each other. Walkmeshes ([WOK](wok.md)) number the rooms in the order they appear here.

## File Structure

A LYT is plain text with one entry per line.

```text
#MAXLAYOUT ASCII
filedependancy M02ae.max
beginlayout
   roomcount 1
      M02ae_09a 110.0 110.0 0.0
   trackcount 0
   obstaclecount 0
   doorhookcount 1
      M02ae_09a door_03 0 123.25 110.0 0.0 0.707107 0.0 0.0 -0.707107
donelayout
```

| Line | Description |
|------|-------------|
| `#MAXLAYOUT ASCII` | First line of the file |
| `filedependancy` | The 3ds Max file the layout was made from. The keyword is spelled this way in the files |
| `beginlayout` | Start of the layout |
| `roomcount` | Number of rooms, followed by one line for each |
| `trackcount` | Number of tracks, followed by one line for each |
| `obstaclecount` | Number of obstacles, followed by one line for each |
| `doorhookcount` | Number of door hooks, followed by one line for each |
| `donelayout` | End of the layout |

Count lines are indented by three spaces, and the entries below them by six.

When writing a LYT file:

- Keep the four sections in this order. The game reads them by position, not by keyword.
- Write `beginlayout` and `donelayout` in lower case, with no spaces around them.
- Don't leave empty lines between `beginlayout` and `donelayout`.
- End every line with a carriage return and a line feed (CRLF). The game always skips two characters at the end of a line.

## Entries

### Rooms, Tracks and Obstacles

These three have the same values, separated by spaces.

| Value | Description |
|-------|-------------|
| Name | Name of the model, such as `M02ae_09a` |
| X, Y, Z | Position, as three decimal numbers. Very small values can be written with an exponent, such as `-4.37114e-007` |

Tracks and obstacles are used only in minigame areas. Other areas ignore them.

### Door Hooks

A door hook marks a place in a room where a door fits. Both games load the hooks, but never use them for anything. The doors in an area, with their positions and rotations, come from the [`Door List`](utd.md#doors-in-areas) in its [GIT](git.md) file, so changing a door hook has no effect in the game. Hooks are still useful in an editor, to show where doors belong.

| Value | Description |
|-------|-------------|
| Room | Name of the room, such as `M02ae_09a` |
| Name | Name of the hook, such as `door_03` |
| Number | A whole number. 0 in every file of both games |
| X, Y, Z | Position, as three decimal numbers |
| QW, QX, QY, QZ | Rotation, as a quaternion. **W comes first**, so a hook with no rotation is `1.0 0.0 0.0 0.0` |
