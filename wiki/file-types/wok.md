# WOK / DWK / PWK (Walkmesh)

Walkmeshes are simple 3D meshes that tell *Star Wars: Knights of the Old Republic* (KotOR) and *Knights of the Old Republic II: The Sith Lords* (TSL) where characters can walk and what blocks them. They are never drawn. The same format is used by three file types:

| Extension | Used for | File name |
|-----------|----------|-----------|
| `.wok` | Area rooms | Same as the room's [model](./mdl.md) |
| `.dwk` | Doors | Door model name plus `0`, `1` or `2`, one for each door state |
| `.pwk` | Placeables | Same as the placeable's model |

An area is made of many rooms, and each room can have its own WOK file. Rooms that cannot be entered, such as distant scenery, often have none.

## File Structure

- All values are little-endian.
- All offsets count from the start of the file.
- In the game files the blocks follow the header in the order of this page, with no gaps.
- If a count is 0, ignore the matching offset. It is not always 0.

If the file does not start with `BWM V1.0`, the game reads it as a text walkmesh.

### Header (136 bytes)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Char[4] | File signature (`BWM `, with a trailing space) |
| 0x04 | 4 | Char[4] | Version (`V1.0`) |
| 0x08 | 4 | UInt32 | [Walkmesh type](#walkmesh-types) |
| 0x0C | 12 | Float32[3] | Relative [use position](#use-positions) 1 |
| 0x18 | 12 | Float32[3] | Relative use position 2 |
| 0x24 | 12 | Float32[3] | Absolute use position 1 |
| 0x30 | 12 | Float32[3] | Absolute use position 2 |
| 0x3C | 12 | Float32[3] | Position of the walkmesh node in the source model |
| 0x48 | 4 | UInt32 | Vertex count |
| 0x4C | 4 | UInt32 | [Vertices](#vertices) offset |
| 0x50 | 4 | UInt32 | Face count |
| 0x54 | 4 | UInt32 | [Faces](#faces) offset |
| 0x58 | 4 | UInt32 | [Surface materials](#surface-materials) offset |
| 0x5C | 4 | UInt32 | [Face normals](#face-normals) offset |
| 0x60 | 4 | UInt32 | [Plane distances](#plane-distances) offset |
| 0x64 | 4 | UInt32 | Box count |
| 0x68 | 4 | UInt32 | [Box tree](#box-tree) offset |
| 0x6C | 4 | UInt32 | Index of the first box in the tree |
| 0x70 | 4 | UInt32 | Number of walkable faces |
| 0x74 | 4 | UInt32 | [Adjacency](#adjacency) offset |
| 0x78 | 4 | UInt32 | Edge count |
| 0x7C | 4 | UInt32 | [Edges](#edges) offset |
| 0x80 | 4 | UInt32 | Perimeter count |
| 0x84 | 4 | UInt32 | [Perimeters](#perimeters) offset |

The index at 0x6C is 0 in nearly all files. A few KotOR rooms hold leftover data there. When writing a file, put the first box at index 0 and set this field to 0.

### Vertices

One entry per vertex, 12 bytes each.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 12 | Float32[3] | X, Y and Z |

### Faces

One entry per face, 12 bytes each.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 12 | UInt32[3] | Indexes of the three vertices |

**In room files, all walkable faces come before all other faces.** The adjacency block depends on this order.

### Surface Materials

One UInt32 per face: a row of [surfacemat.2da](../odyssey-engine/2da/surfacemat.md). See [Surfaces](#surfaces).

### Face Normals

One entry per face, 12 bytes each.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 12 | Float32[3] | Face normal, length 1 |

For a face with vertices A, B and C, the normal points along `(B - A) × (C - A)`. In KotOR's placeable files all normals are 0.

### Plane Distances

One Float32 per face: minus the dot product of the normal and any vertex of the face.

### Box Tree

Room files sort their faces into a tree of boxes, which speeds up finding the face under a point. Door and placeable files have no tree. Each box is 44 bytes.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 12 | Float32[3] | Box minimum |
| 0x0C | 12 | Float32[3] | Box maximum |
| 0x18 | 4 | Int32 | Face index, or -1 if the box has children |
| 0x1C | 4 | UInt32 | Always 4, purpose unknown |
| 0x20 | 4 | UInt32 | Axis that separates the children, see below |
| 0x24 | 4 | Int32 | Index of the first child box, or -1 for none |
| 0x28 | 4 | Int32 | Index of the second child box, or -1 for none |

A box either holds one face or has two children, so a mesh with `n` faces has `2n - 1` boxes. Boxes that hold a face are normally 0.01 larger than the face on each side.

| Axis value | First child is on |
|------------|-------------------|
| 0 | The box holds a face |
| 1, 2, 4 | The lower side of X, Y or Z |
| 8, 16, 32 | The higher side of X, Y or Z |

The [walkmesh node of a model](./mdl.md#walkmesh-box-tree) has a similar tree, but its boxes are 40 bytes and refer to each other by offset.

### Adjacency

Room files only. One entry per **walkable** face, 12 bytes each.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Int32 | Neighbour across edge 0 (vertices 1 and 2) |
| 0x04 | 4 | Int32 | Neighbour across edge 1 (vertices 2 and 3) |
| 0x08 | 4 | Int32 | Neighbour across edge 2 (vertices 3 and 1) |

Each value is an **edge number**, not a face index:

```
edge number = face index × 3 + edge (0, 1 or 2)
```

It names the neighbouring face and the edge of that face that is shared. A value of -1 means there is no walkable face on that side.

### Edges

Room files only. Lists every edge with an adjacency of -1, which together form the border of the walkable area. Each entry is 8 bytes.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | UInt32 | Edge number, as described under [Adjacency](#adjacency) |
| 0x04 | 4 | Int32 | Transition: the room on the other side, or -1 for none |

Rooms are numbered from 0 in the order they are listed in the area's layout (`.lyt`) file. Transitions connect rooms in both directions: if room 3 leads to room 5, room 5 also has an edge that leads to room 3.

### Perimeters

Room files only. The edges are sorted into closed loops: the outer border of each walkable part, and any holes in it. Each UInt32 here is the number of edges up to and including the end of a loop.

For example, the values 12 and 20 describe two loops: edges 0 to 11, and edges 12 to 19. The last value always equals the edge count.

## Walkmesh Types

| Value | Used by | Coordinates |
|-------|---------|-------------|
| 0 | Doors and placeables | Relative to the object |
| 1 | Rooms | Area coordinates |

Room vertices already include the room's position in the area. Do not add the position from the layout file or the header again. When a room is moved, its vertices, plane distances and box tree must all be updated.

## Use Positions

These are the two places where a character can stand to use a door or placeable. Room files leave them at 0.

- **Placeables** only set the relative positions.
- **Doors** set both. In door files the absolute position is the relative position plus the position at 0x3C. The game uses the absolute position unless it is 0.

## Surfaces

Whether a face can be walked on depends only on its surface material. The file has no other flags. The `walk` column of [surfacemat.2da](../odyssey-engine/2da/surfacemat.md) holds 1 for walkable surfaces, and the `sound` column selects the footstep sound.

| Row | Name | Walkable |
|-----|------|----------|
| 0 | NotDefined | No |
| 1 | Dirt | Yes |
| 2 | Obscuring | No |
| 3 | Grass | Yes |
| 4 | Stone | Yes |
| 5 | Wood | Yes |
| 6 | Water | Yes |
| 7 | Nonwalk | No |
| 8 | Transparent | No |
| 9 | Carpet | Yes |
| 10 | Metal | Yes |
| 11 | Puddles | Yes |
| 12 | Swamp | Yes |
| 13 | Mud | Yes |
| 14 | Leaves | Yes |
| 15 | Lava | No |
| 16 | BottomlessPit | KotOR: no, TSL: yes |
| 17 | DeepWater | No |
| 18 | Door | Yes |
| 19 | NonWalkGrass | No |
| 30 | Trigger | Yes |

Rows 20 to 29 are unused. For the full tables, see [KotOR](../odyssey-engine/2da/surfacemat-k1.md) and [TSL](../odyssey-engine/2da/surfacemat-k2.md).

## Modding Notes

Changing a face's material in place is only safe if it stays walkable or stays non-walkable. Otherwise the face order, box tree, adjacency, edges and perimeters no longer match, and must be rebuilt.

Common mistakes:

- **Rooms do not connect**: the transitions are missing, or the rooms were reordered in the layout file without updating them.
- **Characters cannot enter part of a room**: neighbouring faces do not share the same edge, so there is no adjacency between them.
- **Wrong footstep sounds**: the faces use the wrong surface material.

## Example

This Python example reads a walkmesh and finds the walkable face under a point.

```python
import struct

WALKABLE = {1, 3, 4, 5, 6, 9, 10, 11, 12, 13, 14, 18, 30}  # KotOR


def read_walkmesh(path):
    with open(path, "rb") as file:
        data = file.read()
    if data[:8] != b"BWM V1.0":
        raise ValueError("Not a compiled walkmesh")

    vertex_count, vertex_offset, face_count, face_offset, material_offset = (
        struct.unpack_from("<5I", data, 0x48)
    )
    vertices = [
        struct.unpack_from("<3f", data, vertex_offset + i * 12)
        for i in range(vertex_count)
    ]
    faces = [
        struct.unpack_from("<3I", data, face_offset + i * 12)
        for i in range(face_count)
    ]
    materials = struct.unpack_from(f"<{face_count}I", data, material_offset)
    return vertices, faces, materials


def side(a, b, x, y):
    return (b[0] - a[0]) * (y - a[1]) - (b[1] - a[1]) * (x - a[0])


def find_walkable_face(vertices, faces, materials, x, y):
    for index, face in enumerate(faces):
        if materials[index] not in WALKABLE:
            continue
        a, b, c = (vertices[i] for i in face)
        sides = [side(a, b, x, y), side(b, c, x, y), side(c, a, x, y)]
        if min(sides) >= 0 or max(sides) <= 0:
            return index
    return None
```

## Tools

- **WalkSwitch**: walkmesh viewer and editor
- **MDLEdit**: model compiler with walkmesh support

## Related File Formats

- **[MDL / MDX](mdl.md)** - Room, door and placeable models
- **[2DA](2da.md)** - [surfacemat.2da](../odyssey-engine/2da/surfacemat.md) defines the surface materials
