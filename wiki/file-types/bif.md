# BIF (Resource Archive)

BIF files hold most of the resources of *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL). They are in the game's `data` folder. A BIF stores the data and type of each resource but **not its name**: the names are in `chitin.key`, a [KEY file](key.md), so the two are read together.

All values are little-endian. Resources are not compressed.

## File Structure

### Header (20 bytes)

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | File type, `BIFF` |
| 0x04 | 4 | Version, `V1  ` (two trailing spaces) |
| 0x08 | 4 | Number of variable resources |
| 0x0C | 4 | Number of fixed resources. Always 0 in the games' files, and not used by the games |
| 0x10 | 4 | Offset to the variable resource table |

The games refuse a BIF with a different file type or version, or with no variable resources.

### Variable Resource Table

Each entry is 16 bytes.

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | Resource ID |
| 0x04 | 4 | Offset of the data from the start of the file |
| 0x08 | 4 | Size of the data in bytes |
| 0x0C | 4 | [Resource type](resource-types.md) |

### Resource IDs

| Bits | Meaning |
|------|---------|
| 0–19 | Position of the resource in this BIF's table |
| 20–31 | Position of the BIF in the KEY file's list of BIFs |

In the games' files, the low 20 bits always match the entry's position, so a resource can be read directly without searching.

## Reading a Resource

1. Find the resource's name and type in `chitin.key` and take its resource ID.
2. `id >> 20` gives the BIF. Its path is in the KEY file.
3. `id & 0xFFFFF` gives the entry in that BIF's variable resource table.
4. Read the data at the entry's offset.

There is a full example on the [KEY page](key.md#example).

## BIF Files in the Games

| Game | Files |
|------|-------|
| KotOR | `2da`, `_newbif`, `gui`, `items`, `layouts`, `legacy`, `lightmaps` (and `lightmaps2` to `lightmaps13`), `models`, `party`, `player`, `scripts`, `sounds`, `templates`, `textures` |
| TSL | `2da`, `dialogs`, `gui`, `layouts`, `legacy`, `lightmaps`, `models`, `scripts`, `sounds`, `templates`, `textures` |

## Differences from ERF

[ERF](erf.md) and [RIM](rim.md) archives contain the names of their resources and can be read on their own. A BIF can't be used without its KEY file.

## Modding Notes

Mods don't normally change BIF files. A file with the same name in the `Override` folder is used in place of the one in the archive.
