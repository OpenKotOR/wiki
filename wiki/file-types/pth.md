# PTH (Path Points)

A PTH file holds the path points of an area in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): a set of spots on the ground, and the links between them. Creatures use them to find their way around walls and corners. It is a [GFF](gff.md) file with the type `PTH `.

The file has the same name as the area's [ARE](are.md) file, and is stored in the module's `_s.rim` file. Every area in both games has one, but some small areas and minigames have a file with no points.

Path points are not the same as [waypoints](utw.md). They have no tag, so scripts can't find them.

## File Structure

| Field | Type | Description |
|-------|------|-------------|
| `Path_Points` | List | The [points](#points) |
| `Path_Conections` | List | The [links](#links) between points |

The spelling `Conections`, with one N in the middle, is what the games look for. A field spelled correctly is ignored.

### Points

Each entry in `Path_Points` has the structure type 2. The games skip entries with any other type.

| Field | Type | Description |
|-------|------|-------------|
| `X`, `Y` | FLOAT | Position in the area. There is no height |
| `Conections` | DWORD | Number of links from this point |
| `First_Conection` | DWORD | Position in `Path_Conections` of this point's first link, counting from 0 |

**The points must be sorted by `X`, lowest first.** The games depend on this when they look for the nearest point, and can miss points that are out of order. Every file in both games is sorted this way.

### Links

Each entry in `Path_Conections` has the structure type 3. The games skip entries with any other type.

| Field | Type | Description |
|-------|------|-------------|
| `Destination` | DWORD | Point that the link leads to, as a position in `Path_Points`, counting from 0 |

A point's links are stored together, one after the other. If a point has a `First_Conection` of 4 and `Conections` of 3, its links are entries 4, 5 and 6.

A link only goes one way. For creatures to walk in both directions, each of the two points needs a link to the other. All links in the games' files are paired like this.

## How Creatures Find a Path

1. If nothing blocks a straight line to the destination, the creature walks straight there. Path points aren't used.
2. Otherwise, the game finds the point nearest to the creature and the point nearest to the destination. A point only counts if a straight line can reach it.
3. It then follows links to get from the first point to the second.
4. The finished path is smoothed, so a creature doesn't always walk over each point exactly.

If there is no way to get there, the creature normally walks straight towards the destination and stops where something blocks it. The games also give up on a path that takes more than 100 attempts to work out.

An area with no points is searched in small steps instead, going around obstacles as they are found.

While following links, the games check what is in the way:

| In the way | Result |
|------------|--------|
| Placeable, or a door marked [static](utd.md) | The link isn't used |
| Any other door | The link is used |
| Creature | The link is used, but counts as longer because of the way around the creature |
| Wall | The link is still used |

## Editing Path Points

- Place points on walkable ground, where every part of the area has a straight, clear line to at least one of them.
- Don't link two points through a wall. The games don't check for this, so a path can lead into the wall.
- Put points on both sides of a doorway and link them.
- After adding, removing or moving a point, sort the points by `X` again and update every `First_Conection` and `Destination`, since both are positions in a list.
- Don't make a door static or put a placeable on a link that creatures need.

The largest file in KotOR has 345 points, and the largest in TSL has 433. Linked points are mostly 3 to 15 units apart in KotOR, and 2 to 10 in TSL.
