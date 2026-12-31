# LYT (Area Layout)

LYT files say which room models make up an area in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL), and where each one goes. They also place door hooks, and the tracks and obstacles of swoop races and turret sequences.

An area's LYT file is used together with its [VIS](vis.md) file, which lists the rooms that can be seen from each other. Walkmeshes ([WOK](wok.md)) number the rooms in the order they appear here.

## File Structure

A LYT is plain text with one entry per line.

```text
#MAXLAYOUT ASCII
filedependancy m02ae.max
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

## Entries

### Rooms, Tracks and Obstacles

These three have the same values, separated by spaces.

| Value | Description |
|-------|-------------|
| Name | Name of the model, such as `M02ae_09a` |
| X, Y, Z | Position, as three decimal numbers |

### Door Hooks

A door hook marks a place in a room where a door fits.

| Value | Description |
|-------|-------------|
| Room | Name of the room, such as `M02ae_09a` |
| Name | Name of the hook, such as `door_03` |
| Number | A whole number, often 0 |
| X, Y, Z | Position, as three decimal numbers |
| QX, QY, QZ, QW | Rotation, as a quaternion |
