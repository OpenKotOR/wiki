# VIS (Room Visibility)

VIS files list which rooms of an area can be seen from each room in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). The game does not draw the other rooms, which makes large areas faster.

An area's VIS file uses the room names from its [LYT](lyt.md) file.

## File Structure

A VIS is plain text. There is no header.

```text
m01aa_01 3
  m01aa_02
  m01aa_03
  m01aa_04
m01aa_02 1
  m01aa_01
```

Each room has a line with its name and the number of rooms that can be seen from it. That many lines follow, each with the name of one visible room.

| Line | Values |
|------|--------|
| Room | Room name, then the number of lines that follow for this room |
| Visible room | Room name, indented by two spaces |

## Technical Notes

- Room names are not case-sensitive.
- Rely on the number to tell the two kinds of line apart. The indentation is only there to make the file easier to read.
- The rooms can be in any order.
