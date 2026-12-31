# MDL / MDX (Model)

MDL and MDX files hold the 3D models of *Star Wars: Knights of the Old Republic* (KotOR) and *Knights of the Old Republic II: The Sith Lords* (TSL): characters, items, placeables, doors, area rooms and visual effects. Each model is a pair of files with the same name:

- **MDL** holds the node tree, faces, animations, controllers and all other structure.
- **MDX** holds the vertex data that is sent to the graphics card.

Both games use the same format. The only layout difference is 8 extra bytes in the TSL mesh header. This page covers the PC version.

## Conventions

- All values are little-endian.
- **All offsets stored in the MDL count from byte 12**, the end of the file header. An offset of 0x50 is at file position 0x5C.
- Offsets in the tables below count from the start of the structure being described.
- Strings are fixed-size, null-terminated and padded. Bytes after the terminator can hold leftover data.
- Fields marked *runtime* are filled in by the game after loading. Ignore them when reading and write 0.

### Array Reference

Most lists are stored as a 12-byte array reference:

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | UInt32 | Offset of the first entry |
| 0x04 | 4 | UInt32 | Number of entries |
| 0x08 | 4 | UInt32 | Allocated entries (same value as the count) |

If the count is 0, the offset is ignored.

## File Header (12 bytes)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | UInt32 | Always 0 |
| 0x04 | 4 | UInt32 | Size of the MDL data (file size minus 12) |
| 0x08 | 4 | UInt32 | Size of the MDX file |

The first byte tells a compiled model from a text (ASCII) model: if it is not 0, the games read the file as text.

## Geometry Header (80 bytes)

The model and each of its animations start with this header.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | UInt32 | Function pointer 1, replaced on load |
| 0x04 | 4 | UInt32 | Function pointer 2, replaced on load |
| 0x08 | 32 | Char[32] | Model or animation name |
| 0x28 | 4 | UInt32 | Offset of the root node |
| 0x2C | 4 | UInt32 | Node count |
| 0x30 | 24 | - | Two array references, *runtime* |
| 0x48 | 4 | - | *Runtime* |
| 0x4C | 1 | UInt8 | Geometry type: 2 = model, 5 = animation |
| 0x4D | 3 | - | Padding, can hold leftover data |

The function pointers identify the game the file was built for:

| Game | Model pointer 1 | Model pointer 2 | Animation pointer 1 | Animation pointer 2 |
|------|-----------------|-----------------|---------------------|---------------------|
| KotOR | 4273776 | 4216096 | 4273392 | 4451552 |
| TSL | 4285200 | 4216320 | 4284816 | 4522928 |

Without a supermodel, the node count is normally the number of names in the model. With one, it is normally the number of names, plus the supermodel's own node count, plus 1. Some models, including many doors, store a lower value, so do not use it as the size of the name list.

## Model Header (196 bytes)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 80 | - | [Geometry header](#geometry-header-80-bytes) |
| 0x50 | 1 | UInt8 | [Classification](#classification) |
| 0x51 | 1 | UInt8 | 0, 2 or 4. Models with 2 store animation orientations [uncompressed](#orientation-keys). 4 is only found on models with the placeable classification, and affects [line of sight and the camera](#line-of-sight-and-camera) |
| 0x52 | 1 | UInt8 | Purpose unknown, 0 in the game files |
| 0x53 | 1 | UInt8 | Fog: 1 in nearly all models |
| 0x54 | 4 | UInt32 | *Runtime* |
| 0x58 | 12 | Array | Offsets of the [animations](#animations) (UInt32 each) |
| 0x64 | 4 | UInt32 | Supermodel pointer, *runtime* |
| 0x68 | 12 | Float32[3] | Bounding box minimum |
| 0x74 | 12 | Float32[3] | Bounding box maximum |
| 0x80 | 4 | Float32 | Bounding radius |
| 0x84 | 4 | Float32 | Animation scale |
| 0x88 | 32 | Char[32] | [Supermodel](#supermodels) name, or `NULL` |
| 0xA8 | 4 | UInt32 | Offset of the node that animations are attached to |
| 0xAC | 4 | UInt32 | Start of the vertex data in the MDX, 0 in the game files |
| 0xB0 | 4 | UInt32 | Size of the MDX file |
| 0xB4 | 4 | UInt32 | *Runtime* |
| 0xB8 | 12 | Array | Offsets of the node names (UInt32 each) |

The node at 0xA8 is normally the root node. Head models use `neck_g` instead, so that a head only follows the part of the body animation from the neck up.

The name list holds one null-terminated string per name. Nodes refer to it by index.

### Classification

| Value | Description |
|-------|-------------|
| 0x00 | Other, including area rooms |
| 0x01 | Effect |
| 0x02 | Tile, found on a few effects such as `v_fpush_imp` |
| 0x04 | Character |
| 0x08 | Door |
| 0x10 | Lightsaber |
| 0x20 | Placeable, also used by most items |
| 0x40 | Flyer, such as `c_brith` |

### Line of Sight and Camera

The games check whether the player's character can see an object before they let the player target it. The follow, combat and death cameras make a similar check, so that they don't move through objects. Both checks skip models with the character or lightsaber classification, and those with the placeable classification unless the value at 0x51 is 4.

For a placeable, the value only matters to the camera, and only if `hitcheck` is 1 in [`placeables.2da`](../odyssey-engine/2da/placeables.md). Placeables never block the character's view, because that check ignores any placeable that is in the way.

The value also matters when the model is used for something else. TSL's door model `dor_nar10` has the placeable classification, so without the 4 it wouldn't block the view when closed.

### Supermodels

A model can name another model as its supermodel and use its animations. When the game looks for an animation it checks the model first, then its supermodel, then that model's supermodel, and so on. Names are compared without regard to case. If nothing matches, the game looks for an animation called `default`.

Nodes are matched by [node number](#node-header-80-bytes), not by position in the name list. In a model with a supermodel the two values can differ.

## Node Header (80 bytes)

Nodes form a tree. Every node starts with this header, followed by data for its type.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 2 | UInt16 | [Node type](#node-types) |
| 0x02 | 2 | UInt16 | Node number |
| 0x04 | 2 | UInt16 | Index into the name list |
| 0x06 | 2 | - | Padding |
| 0x08 | 4 | UInt32 | Offset of the model (0) or animation this node belongs to |
| 0x0C | 4 | UInt32 | Offset of the parent node, 0 for the root |
| 0x10 | 12 | Float32[3] | Position relative to the parent |
| 0x1C | 16 | Float32[4] | Orientation relative to the parent, stored as W, X, Y, Z |
| 0x2C | 12 | Array | Offsets of the child nodes (UInt32 each) |
| 0x38 | 12 | Array | [Controllers](#controllers) (16 bytes each) |
| 0x44 | 12 | Array | Controller data (Float32 each) |

### Node Types

The type is a set of flags, but only these combinations are loaded:

| Value | Type | Contents after the node header |
|-------|------|--------------------------------|
| 0x001 | Dummy | None |
| 0x003 | Light | [Light](#light-nodes) |
| 0x005 | Emitter | [Emitter](#emitter-nodes) |
| 0x009 | Camera | None |
| 0x011 | Reference | [Reference](#reference-nodes) |
| 0x021 | Mesh | [Mesh](#mesh-nodes) |
| 0x061 | Skinned mesh | Mesh + [skin](#skinned-mesh) |
| 0x0A1 | Animated mesh | Mesh + [animated mesh](#animated-mesh) |
| 0x121 | Dangly mesh | Mesh + [dangly](#dangly-mesh) |
| 0x221 | Walkmesh | Mesh + [box tree](#walkmesh-box-tree) |
| 0x401 | Trigger | None |
| 0x821 | Lightsaber | Mesh + [lightsaber](#lightsaber-mesh) |

| Flag | Meaning |
|------|---------|
| 0x001 | Has a node header |
| 0x002 | Light |
| 0x004 | Emitter |
| 0x008 | Camera |
| 0x010 | Reference |
| 0x020 | Mesh |
| 0x040 | Skin |
| 0x080 | Animated mesh |
| 0x100 | Dangly |
| 0x200 | Walkmesh box tree |
| 0x400 | Trigger |
| 0x800 | Lightsaber |

The games' own models have no camera, animated mesh or trigger nodes.

## Controllers

A controller sets one property of a node, either to a fixed value or over time. Nodes in the main tree use controllers for fixed values. Nodes in an animation use them for keyframes.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Int32 | [Controller number](#controller-numbers) |
| 0x04 | 2 | Int16 | Offset of the matching field in the node header, or -1 for none. See [position keys](#position-keys) |
| 0x06 | 2 | UInt16 | Number of keys |
| 0x08 | 2 | UInt16 | Index of the first key time in the controller data |
| 0x0A | 2 | UInt16 | Index of the first value in the controller data |
| 0x0C | 1 | UInt8 | Column count, see below |
| 0x0D | 3 | - | Padding, can hold leftover data |

Both indexes count 4-byte entries in the node's controller data. The key times are stored together, followed by the values for each key in turn.

The low 4 bits of the column count give the number of values per key. If 0x10 is also set, the controller uses [Bezier keys](#bezier-keys).

Before the first key the first value is used, and after the last key the last value is used. Values between keys are interpolated in a straight line, and orientations by spherical interpolation (slerp).

### Position Keys

In animations, position controllers have 16 (0x10) at offset 0x04, the position field of the node header. Their keys are therefore **relative to the node's position in the main tree**: add the two to get the animated position. Animated orientations have 28 (0x1C) there, the orientation field, but they are absolute: they replace the node's own orientation and nothing is added.

### Orientation Keys

Orientations come in two forms:

- **4 columns**: four floats in the order X, Y, Z, W. This differs from the node header, which stores W first.
- **2 columns**: one packed UInt32 per key, despite the column count of 2.

| Bits | Component | Decoded value |
|------|-----------|---------------|
| 0-10 | X | bits / 1023 - 1 |
| 11-21 | Y | bits / 1023 - 1 |
| 22-31 | Z | bits / 511 - 1 |

W is the square root of `1 - (X² + Y² + Z²)`. If the sum of the squares is greater than 1, W is 0 and X, Y and Z are scaled to a length of 1.

### Bezier Keys

Each key holds three values per column: all columns of the value, then of the incoming control point, then of the outgoing control point. Control points are relative to the key's value. A position controller with Bezier keys has a column count of 0x13 and 9 floats per key.

Between keys A and B the curve is a cubic Bezier through A, A + A's outgoing point, B + B's incoming point, and B.

### Controller Numbers

Numbers from 76 up have different meanings depending on the node type. They are the same in both games.

#### All Nodes

| Number | Property | Columns |
|--------|----------|---------|
| 8 | Position | 3 |
| 20 | Orientation | 4 or 2 |
| 36 | Scale | 1 |

#### Meshes

| Number | Property | Columns |
|--------|----------|---------|
| 100 | Self-illumination colour | 3 |
| 132 | Alpha | 1 |

#### Lights

| Number | Property | Columns |
|--------|----------|---------|
| 76 | Colour | 3 |
| 88 | Radius | 1 |
| 96 | Shadow radius | 1 |
| 100 | Vertical displacement | 1 |
| 140 | Multiplier | 1 |

#### Emitters

Names are those used in text models. The three colours have 3 columns.

| Number | Property | Number | Property |
|--------|----------|--------|----------|
| 80 | alphaEnd | 172 | xsize |
| 84 | alphaStart | 176 | ysize |
| 88 | birthrate | 180 | blurlength |
| 92 | bounce_co | 184 | lightningDelay |
| 96 | combinetime | 188 | lightningRadius |
| 100 | drag | 192 | lightningScale |
| 104 | fps | 196 | lightningSubDiv |
| 108 | frameEnd | 200 | lightningZigzag |
| 112 | frameStart | 216 | alphaMid |
| 116 | grav | 220 | percentStart |
| 120 | lifeExp | 224 | percentMid |
| 124 | mass | 228 | percentEnd |
| 128 | p2p_bezier2 | 232 | sizeMid |
| 132 | p2p_bezier3 | 236 | sizeMid_y |
| 136 | particleRot | 240 | m_fRandomBirthRate |
| 140 | randvel | 252 | targetsize |
| 144 | sizeStart | 256 | numcontrolpts |
| 148 | sizeEnd | 260 | controlptradius |
| 152 | sizeStart_y | 264 | controlptdelay |
| 156 | sizeEnd_y | 268 | tangentspread |
| 160 | spread | 272 | tangentlength |
| 164 | threshold | 284 | colorMid |
| 168 | velocity | 380 | colorEnd |
| 502 | detonate | 392 | colorStart |

## Animations

Each animation has a header of 136 bytes and its own node tree. Animation nodes use only the node header, with type 0x001, and are matched to the nodes of the main tree by node number.

The game goes down both trees together. For each node in the main tree, it looks for the same number among the children of the matching animation node, so an animation needs the same parent and child structure as the model. Nodes without a match are ignored, along with everything below them. A few animations in the game files have nodes with numbers that the main tree does not use, and these have no effect on the model.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 80 | - | [Geometry header](#geometry-header-80-bytes), with the animation's name |
| 0x50 | 4 | Float32 | Length in seconds |
| 0x54 | 4 | Float32 | Transition time in seconds |
| 0x58 | 32 | Char[32] | Name of the node the animation starts from |
| 0x78 | 12 | Array | Events (36 bytes each) |
| 0x84 | 4 | UInt32 | *Runtime* |

### Events

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Float32 | Time in seconds |
| 0x04 | 32 | Char[32] | Event name, such as `snd_footstep`, `snd_hitground`, `Hit` or `detonate` |

## Mesh Nodes

Offsets count from the start of the node, so the mesh data begins at 0x50. All mesh types share this part.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x50 | 8 | UInt32[2] | Function pointers, replaced on load |
| 0x58 | 12 | Array | [Faces](#faces) (32 bytes each) |
| 0x64 | 12 | Float32[3] | Bounding box minimum |
| 0x70 | 12 | Float32[3] | Bounding box maximum |
| 0x7C | 4 | Float32 | Radius, measured from the average point |
| 0x80 | 12 | Float32[3] | Average of the vertex positions |
| 0x8C | 12 | Float32[3] | Diffuse colour |
| 0x98 | 12 | Float32[3] | Ambient colour |
| 0xA4 | 4 | UInt32 | Transparency hint |
| 0xA8 | 32 | Char[32] | Texture name, or `NULL` |
| 0xC8 | 32 | Char[32] | Second texture name, normally the lightmap |
| 0xE8 | 12 | Array | Unused, empty in the game files |
| 0xF4 | 12 | Array | Unused, empty in the game files |
| 0x100 | 12 | Array | Triangle list lengths (one UInt32) |
| 0x10C | 12 | Array | Offsets of the [triangle lists](#faces) (one UInt32) |
| 0x118 | 12 | Array | One UInt32, replaced on load |
| 0x124 | 4 | Int32 | Extra index list offset. Normally -1, but can hold leftover data when there is no list |
| 0x128 | 4 | Int32 | Extra index list, -1 = none |
| 0x12C | 4 | UInt32 | Extra index list length, 0 |
| 0x130 | 4 | UInt32 | How the triangle list is drawn: 3 = separate triangles, 4 = triangle strip plus the extra index list. The game files use 3; lightsaber blades and empty meshes can hold leftover data |
| 0x134 | 4 | UInt32 | *Runtime* |
| 0x138 | 4 | UInt32 | 1 = animate the texture coordinates |
| 0x13C | 4 | Float32 | Texture movement, X |
| 0x140 | 4 | Float32 | Texture movement, Y |
| 0x144 | 4 | Float32 | Texture jitter |
| 0x148 | 4 | Float32 | Texture jitter speed |
| 0x14C | 4 | UInt32 | Bytes per vertex in the MDX |
| 0x150 | 4 | UInt32 | [MDX contents](#mdx-contents) flags |
| 0x154 | 44 | Int32[11] | [MDX offsets](#mdx-contents) of each vertex attribute |
| 0x180 | 2 | UInt16 | Vertex count |
| 0x182 | 2 | UInt16 | Texture count |
| 0x184 | 1 | UInt8 | Has a lightmap |
| 0x185 | 1 | UInt8 | Rotate texture, 0 in the game files |
| 0x186 | 1 | UInt8 | Background geometry, only used in TSL's files |
| 0x187 | 1 | UInt8 | Casts a shadow |
| 0x188 | 1 | UInt8 | Beaming, 0 in the game files |
| 0x189 | 1 | UInt8 | Is drawn |

The rest of the header depends on the game.

**KotOR** (mesh node size: 412 bytes, 0x19C)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x18A | 2 | - | Padding, can hold leftover data |
| 0x18C | 4 | Float32 | Total surface area, 0 in some models |
| 0x190 | 4 | UInt32 | 0 |
| 0x194 | 4 | UInt32 | Offset of this mesh's vertex data in the MDX |
| 0x198 | 4 | UInt32 | Offset of the vertex positions in the MDL |

**TSL** (mesh node size: 420 bytes, 0x1A4)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x18A | 1 | UInt8 | Dirt enabled |
| 0x18B | 1 | - | Padding, can hold leftover data |
| 0x18C | 2 | UInt16 | Dirt texture |
| 0x18E | 2 | UInt16 | Dirt world space |
| 0x190 | 1 | UInt8 | Do not draw when the model is shown as a hologram |
| 0x191 | 3 | - | Padding, can hold leftover data |
| 0x194 | 4 | Float32 | Total surface area, 0 in some models |
| 0x198 | 4 | UInt32 | 0 |
| 0x19C | 4 | UInt32 | Offset of this mesh's vertex data in the MDX |
| 0x1A0 | 4 | UInt32 | Offset of the vertex positions in the MDL |

The MDL keeps its own copy of the vertex positions, 12 bytes per vertex. They match the positions in the MDX.

### Faces

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 12 | Float32[3] | Face normal |
| 0x0C | 4 | Float32 | Plane distance: minus the dot product of the normal and any vertex of the face |
| 0x10 | 4 | UInt32 | Material. On walkmeshes, a row of [surfacemat.2da](../odyssey-engine/2da/surfacemat.md) |
| 0x14 | 6 | Int16[3] | Adjacent faces across the edges 1-2, 2-3 and 3-1, or -1 for none. Leftover data in lightsaber blades |
| 0x1A | 6 | UInt16[3] | Vertex indexes |

The triangle list at 0x10C holds the same vertex indexes again as plain UInt16 values, three per face. This is the list the game draws from, so a tool that changes the faces must update both.

### MDX Contents

The MDX has no header. Each mesh has one block, starting at the offset in its node, with one row per vertex. All attributes of a vertex are stored together in its row.

| Flag at 0x150 | Offset field | Attribute | Size |
|---------------|--------------|-----------|------|
| 0x001 | 0x154 | Position | 12 (Float32[3]) |
| 0x020 | 0x158 | Normal | 12 (Float32[3]) |
| 0x040 | 0x15C | Vertex colour | 3 bytes |
| 0x002 | 0x160 | Texture coordinates 1 | 8 (Float32[2]) |
| 0x004 | 0x164 | Texture coordinates 2 (lightmap) | 8 (Float32[2]) |
| 0x008 | 0x168 | Texture coordinates 3 | 8 (Float32[2]) |
| 0x010 | 0x16C | Texture coordinates 4 | 8 (Float32[2]) |
| 0x080 | 0x170 | Tangent space 1 | 36 (Float32[9]) |
| 0x100 | 0x174 | Tangent space 2 | 36 (Float32[9]) |
| 0x200 | 0x178 | Tangent space 3 | 36 (Float32[9]) |
| 0x400 | 0x17C | Tangent space 4 | 36 (Float32[9]) |

Each offset field is the position of the attribute within a row, or -1 if it is absent. The game files only use positions, normals, the first two sets of texture coordinates and tangent space 1. Skinned meshes add weights and bone numbers, which have no flag of their own.

Tangent space is stored for bump-mapped meshes as three vectors: one along the V texture direction, one opposite to the U direction, and the normal. The sign of the first depends on whether the texture is mirrored.

Every block ends with one extra row after the last vertex. Its position is 10,000,000 on all three axes for normal meshes and 1,000,000 for skinned meshes. It is not part of the vertex count. Blocks start at a multiple of 8 bytes, usually 16, and skinned meshes come last. Always use the offset in the node to find a block.

## Mesh Types

The tables below give offsets from the start of the node for each game.

### Skinned Mesh

| KotOR | TSL | Size | Type | Description |
|-------|-----|------|------|-------------|
| 0x19C | 0x1A4 | 12 | Array | Weights, empty in compiled models |
| 0x1A8 | 0x1B0 | 4 | Int32 | Offset of the bone weights within an MDX row |
| 0x1AC | 0x1B4 | 4 | Int32 | Offset of the bone numbers within an MDX row |
| 0x1B0 | 0x1B8 | 4 | UInt32 | Offset of the bone map |
| 0x1B4 | 0x1BC | 4 | UInt32 | Bone map length |
| 0x1B8 | 0x1C0 | 12 | Array | Bone rotations (Float32[4] each: W, X, Y, Z) |
| 0x1C4 | 0x1CC | 12 | Array | Bone translations (Float32[3] each) |
| 0x1D0 | 0x1D8 | 12 | Array | One entry per name, *runtime* |
| 0x1DC | 0x1E4 | 34 | Int16[17] | Name index of the node used by each bone number |
| 0x1FE | 0x206 | 2 | - | Padding, can hold leftover data |

- Each vertex has 4 weights and 4 bone numbers, all stored as Float32. Unused bone numbers are -1.
- The bone map, rotations and translations have one entry for every name in the model's name list. The bone map holds a Float32: the bone number of that node, or -1 if the mesh does not use it.
- A mesh can use up to 17 bones. Entries after the last used bone in the list of 17 can hold leftover data, so take the number of bones from the bone map.
- The rotation and translation convert a vertex from the space of the mesh to the space of the bone in the bind pose: rotate first, then translate.

### Dangly Mesh

Used for cloth, hair and other parts that swing.

| KotOR | TSL | Size | Type | Description |
|-------|-----|------|------|-------------|
| 0x19C | 0x1A4 | 12 | Array | Constraints (one Float32 per vertex) |
| 0x1A8 | 0x1B0 | 4 | Float32 | Displacement |
| 0x1AC | 0x1B4 | 4 | Float32 | Tightness |
| 0x1B0 | 0x1B8 | 4 | Float32 | Period |
| 0x1B4 | 0x1BC | 4 | UInt32 | Offset of another copy of the vertex positions |

### Walkmesh (Box Tree)

| KotOR | TSL | Size | Type | Description |
|-------|-----|------|------|-------------|
| 0x19C | 0x1A4 | 4 | UInt32 | Offset of the first box |

The faces are sorted into a tree of boxes, which speeds up finding the face under a point. Each box is 40 bytes:

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 12 | Float32[3] | Box minimum |
| 0x0C | 12 | Float32[3] | Box maximum |
| 0x18 | 4 | UInt32 | Offset of the first child, 0 = none |
| 0x1C | 4 | UInt32 | Offset of the second child, 0 = none |
| 0x20 | 4 | Int32 | Face index, or -1 if the box has children |
| 0x24 | 4 | UInt32 | Axis that separates the children |

The axis is 1, 2 or 4 for X, Y or Z when the first child is on the lower side, and 8, 16 or 32 when it is on the higher side. It is 0 for a box that holds a face.

Rooms also have a separate walkmesh file, described on the [WOK](./wok.md) page.

### Lightsaber Mesh

| KotOR | TSL | Size | Type | Description |
|-------|-----|------|------|-------------|
| 0x19C | 0x1A4 | 4 | UInt32 | Offset of the vertex positions (12 bytes each) |
| 0x1A0 | 0x1A8 | 4 | UInt32 | Offset of the texture coordinates (8 bytes each) |
| 0x1A4 | 0x1AC | 4 | UInt32 | Offset of the normals (12 bytes each) |
| 0x1A8 | 0x1B0 | 8 | UInt32[2] | Replaced on load |

Lightsaber blades always have 176 vertices. They have no data in the MDX and their MDX contents flags are 0.

### Animated Mesh

The game can load this type, but none of the game models checked use it.

| KotOR | TSL | Size | Type | Description |
|-------|-----|------|------|-------------|
| 0x19C | 0x1A4 | 4 | Float32 | Sample period |
| 0x1A0 | 0x1A8 | 12 | Array | Animated vertex positions |
| 0x1AC | 0x1B4 | 12 | Array | Animated texture coordinates |
| 0x1B8 | 0x1C0 | 28 | - | Further offsets and counts, not documented here |

## Light Nodes

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x50 | 4 | Float32 | Flare radius |
| 0x54 | 12 | Array | *Runtime* |
| 0x60 | 12 | Array | Flare sizes (Float32 each) |
| 0x6C | 12 | Array | Flare positions (Float32 each) |
| 0x78 | 12 | Array | Flare colour shifts (Float32[3] each) |
| 0x84 | 12 | Array | Offsets of the flare texture names (UInt32 each) |
| 0x90 | 4 | Int32 | Priority, normally 1 to 5. A lower number is more important when the game picks the light that casts shadows |
| 0x94 | 4 | UInt32 | Ambient only |
| 0x98 | 4 | UInt32 | [Dynamic type](#dynamic-type) |
| 0x9C | 4 | UInt32 | Affects dynamic objects, even when the dynamic type is 0 |
| 0xA0 | 4 | UInt32 | Casts shadows |
| 0xA4 | 4 | UInt32 | Generates a flare. 0 in all the game files, and [not needed for flares](#light-nodes) |
| 0xA8 | 4 | UInt32 | Fading light: 1 = fades in when it comes into use, 0 = appears at full brightness |

Colour, radius and brightness are set by [controllers](#lights).

A light has flares if its list of flare colour shifts isn't empty. The games don't check the "generates a flare" field.

Flares are drawn only while the camera is within the flare radius, and get smaller and dimmer towards its edge. The size, position, colour shift and texture lists have one entry per flare.

### Dynamic Type

| Value | Meaning |
|-------|---------|
| 0 | Static light |
| 1 | Dynamic. When the game limits lighting to these lights, all others are left out |
| 2 | Dynamic. Used by nearly all lights in the game files |

## Emitter Nodes

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x50 | 4 | Float32 | Dead space |
| 0x54 | 4 | Float32 | Blast radius |
| 0x58 | 4 | Float32 | Blast length |
| 0x5C | 4 | UInt32 | Number of branches |
| 0x60 | 4 | Float32 | Control point smoothing |
| 0x64 | 4 | UInt32 | Texture grid columns |
| 0x68 | 4 | UInt32 | Texture grid rows |
| 0x6C | 4 | UInt32 | Spawn type |
| 0x70 | 32 | Char[32] | Update: `Fountain`, `Single`, `Explosion` or `Lightning` |
| 0x90 | 32 | Char[32] | Render, see below |
| 0xB0 | 32 | Char[32] | Blend, see below |
| 0xD0 | 32 | Char[32] | Texture name |
| 0xF0 | 16 | Char[16] | Name of a model to use as the particle, empty if none |
| 0x100 | 4 | UInt32 | Two-sided texture |
| 0x104 | 4 | UInt32 | Loop |
| 0x108 | 2 | UInt16 | Render order |
| 0x10A | 1 | UInt8 | Frame blending |
| 0x10B | 32 | Char[32] | Depth texture name, `NULL` or empty |
| 0x12B | 1 | - | Padding, can hold leftover data |
| 0x12C | 4 | UInt32 | [Emitter flags](#emitter-flags) |

Render values found in the game files are `Normal`, `Linked`, `Motion_Blur`, `Billboard_to_Local_Z`, `Billboard_to_World_Z`, `Aligned_to_World_Z` and `Aligned_to_Particle_Dir`. The case must match exactly.

Blend values are `Normal`, `Punch-Through` (also written `PunchThrough`) and `Lighten`, in any case. The game treats every other value as `Lighten`.

### Emitter Flags

| Flag | Description |
|------|-------------|
| 0x0001 | Point to point |
| 0x0002 | Point to point selection (`p2p_sel`) |
| 0x0004 | Affected by wind |
| 0x0008 | Tinted |
| 0x0010 | Bounce |
| 0x0020 | Random |
| 0x0040 | Inherit |
| 0x0080 | Inherit velocity |
| 0x0100 | Inherit local |
| 0x0200 | Splat |
| 0x0400 | Inherit part |
| 0x0800 | Uses the depth texture, not set in the game files |
| 0x1000 | Random order |

In text models, `random` sets two flags: a value of 1 is random, 2 is random order and 3 is both.

## Reference Nodes

A reference node attaches another model, such as a plant or an effect.

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x50 | 32 | Char[32] | Model name |
| 0x70 | 4 | UInt32 | Reattachable |

## Related File Formats

- **[TPC](tpc.md)** - Textures used by models
- **[TXI](txi.md)** - Extra texture settings, such as bump maps
- **[WOK](wok.md)** - Walkmeshes for area rooms
- **[LIP](lip.md)** - Lip-sync data for head models
- **[2DA](2da.md)** - Tables such as [appearance.2da](../odyssey-engine/2da/appearance.md) that link game objects to models
- **[BIF](bif.md)** and **[ERF](erf.md)** - Archives that contain models
