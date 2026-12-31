# VIS (Room Visibility)

VIS files list which rooms of an area can be seen from each room in *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). The game draws the room the player is in and the rooms listed for it, and skips the others. This makes large areas faster.

An area's VIS file uses the room names from its [LYT](lyt.md) file.

## File Structure

A VIS is plain text. There is no header.

```text
m33ab_01 1
  m33ab_02
m33ab_02 1
  m33ab_01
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
- Visibility works both ways. If room A lists room B, room A can also be seen from room B, even if B doesn't list it.
- Names that aren't in the LYT file are ignored.
- If an area has no VIS file, all of its rooms are drawn. Some areas in both games have none.
- In `m38ab.vis` (KotOR) and `710kor.vis` (KotOR II), some numbers are one too high. The game then reads the next room's line as a visible room, and the lines after it as rooms with no number. Treat a missing number as 0.
