# 2DA (Two-Dimensional Array)

A 2DA file is a table of text values with named columns and labelled rows. *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) use them for most of their rules and settings, such as base items, classes and appearances. See the [2DA reference](../odyssey-engine/2da/index.md) for the contents of each table.

The 2DA files in the games' archives are all in the binary `V2.b` layout described here. A few in KotOR use a [different separator](#null-separated-tables). All values are little-endian.

## File Structure

The blocks follow each other with no padding, and there are no offsets to them, so a file has to be read from start to end.

| Order | Block | Size |
|-------|-------|------|
| 1 | Signature: `2DA V2.b` and a newline (0x0A) | 9 bytes |
| 2 | Column names | Varies |
| 3 | Row count | 4 bytes |
| 4 | Row labels | Varies |
| 5 | Cell offsets | 2 bytes for each cell |
| 6 | Cell data size | 2 bytes |
| 7 | Cell data | Varies |

### Column Names

Each name is followed by a tab (0x09), including the last one. A null byte (0x00) ends the block.

Names can't contain spaces, because the games count the columns by splitting this block at spaces and tabs.

### Row Labels

Each label is followed by a tab. There is **no null byte** after the last label, so use the row count to know when to stop.

Labels are usually the row number, but not always: 20 of the 209 tables in KotOR and 57 of the 424 in TSL have labels that don't match. When another file refers to a row, it means the position of the row, counting from 0.

### Null-Separated Tables

KotOR's `rims/global.rim` and `rims/miniglobal.rim` each hold 13 tables, including `appearance`, `baseitems` and `placeables`, with a null byte in place of every tab. The column names then end at an empty name (two null bytes in a row). Everything else is the same as in the normal copy of the table, so a reader should accept either separator.

### Cell Offsets

One 16-bit offset for each cell, row by row (`rows × columns` in total). Each is a byte offset from the start of the cell data. Cells with the same value can share an offset.

### Cell Data

Null-terminated strings. The size before this block is its length in bytes. Both this size and the cell offsets are 16-bit, so the cell data can't be larger than 65,535 bytes. Reusing the offset of a value that already exists keeps large tables under that limit.

An empty cell is stored as an empty string. Tools and this wiki show empty cells as `****` like the [text version](#text-version) does.

## Text Version

Both games also read 2DA files written as plain text, although neither game comes with any. The signature is `2DA V2.0`.

```text
2DA V2.0

        label           name    hitdie
0       Soldier         134     10
1       "Jedi Guardian" ****    10
```

- Values are separated by spaces or tabs. A value with a space in it needs double quotes.
- The first line after the signature has the column names. Each line after that is a row, starting with its label.
- `****` is an empty cell.
- A line such as `DEFAULT: 0` before the column names sets the value for cells that are missing from the end of a row. Without it they are empty.
- A value can't be longer than 255 characters.

## Example

```python
import struct


def read_2da(data):
    if data[:9] != b"2DA V2.b\n":
        raise ValueError("not a binary 2DA")

    def read_name(pos):
        end = pos
        while data[end] not in b"\t\0":
            end += 1
        return data[pos:end].decode("cp1252"), end + 1

    columns = []
    pos = 9
    while data[pos] != 0:
        name, pos = read_name(pos)
        columns.append(name)
    pos += 1
    (rows,) = struct.unpack_from("<I", data, pos)
    pos += 4
    labels = []
    for _ in range(rows):
        label, pos = read_name(pos)
        labels.append(label)
    cells = rows * len(columns)
    offsets = struct.unpack_from(f"<{cells}H", data, pos)
    pos += cells * 2 + 2
    values = [data[pos + o:data.index(b"\0", pos + o)].decode("cp1252")
              for o in offsets]
    width = len(columns)
    table = [values[i * width:(i + 1) * width] for i in range(rows)]
    return columns, labels, table
```

## Common Tables

| Table | Contents |
|-------|----------|
| [`appearance`](../odyssey-engine/2da/appearance.md) | Creature appearances |
| [`baseitems`](../odyssey-engine/2da/baseitems.md) | Item types |
| [`classes`](../odyssey-engine/2da/classes.md) | Character classes |
| [`feat`](../odyssey-engine/2da/feats.md) | Feats |
| [`itempropdef`](../odyssey-engine/2da/itempropdef.md) | Item properties |
| [`placeables`](../odyssey-engine/2da/placeables.md) | Placeable appearances |
| [`skills`](../odyssey-engine/2da/skills.md) | Skills |
| [`spells`](../odyssey-engine/2da/spells.md) | Force powers and other special abilities |

## Modding Notes

- Other files refer to rows by position. Add new rows at the end, and don't delete or reorder rows.
- A 2DA in the `Override` folder replaces the whole table. Two mods that each ship their own copy of a table will conflict, which is why installers such as TSLPatcher edit the table instead.
- Many columns hold string references into [`dialog.tlk`](tlk.md) or resource names rather than text.
