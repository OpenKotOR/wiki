# LTR (Letter Tables)

LTR files hold the letter probabilities that *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) use to make up random names, such as the ones offered during character creation. The tables form a Markov chain: each letter is picked according to the letters before it.

All values are little-endian.

Both games have the same three files:

| File | Used for |
|------|----------|
| `humanm.ltr` | First names of male characters |
| `humanf.ltr` | First names of female characters |
| `humanl.ltr` | Last names |

The `RandomName` script function looks for a file called `names.ltr`, which neither game includes.

## File Structure

An LTR file has a header followed by three sets of tables. In the sizes and offsets below, `n` is the number of letters given in the header.

| Offset | Size | Description |
|--------|------|-------------|
| 0 | 9 | Header |
| 9 | 12 × n | Single-letter tables |
| 9 + 12n | 12 × n² | Double-letter tables |
| 9 + 12n + 12n² | 12 × n³ | Triple-letter tables |

### Header (9 bytes)

| Offset | Size | Description |
|--------|------|-------------|
| 0x00 | 4 | File type, `LTR ` (padded with a space) |
| 0x04 | 4 | Version, `V1.0` |
| 0x08 | 1 | Number of letters. 28 in every file of both games |

A letter's index is its position in this alphabet, counting from 0:

```text
abcdefghijklmnopqrstuvwxyz'-
```

With 28 letters, a file is always 273,177 bytes.

## Tables

Every table has three rows, and each row has one 32-bit float per letter:

1. **Start**: for the first three letters of a name.
2. **Middle**: for the letters after that.
3. **End**: for the last letter.

| Set | Number of tables | Chosen by |
|-----|------------------|-----------|
| Single | 1 | Nothing, as there is no letter before it |
| Double | n | The letter before |
| Triple | n² | The two letters before. The table for letters `a` and `b` is number `a × n + b` |

The values in a row are running totals, so they rise from one possible letter to the next, and the last one is 1. A value of 0 means that the letter can't be picked. A row of zeros means that no letter fits, which is the case for most rows.

To pick a letter, take a random number from 0 to 1. The letter is the first one in the row whose value is greater than that number.

## Making a Name

The game uses only five of the nine kinds of row:

| Letter | Table | Row |
|--------|-------|-----|
| First | Single | Start |
| Second | Double | Start |
| Third | Triple | Start |
| Following letters | Triple | Middle |
| Last | Triple | End |

The middle and end rows of the single and double tables are never read. In the single table of every file, those two rows don't rise the way the others do, so they can't be used to pick letters.

1. Pick the first three letters. If one of them can't be picked, start again.
2. Before each following letter, take a random whole number from 0 to 11. If it isn't higher than the number of letters so far, try to end the name with an end row. Otherwise, add a letter from a middle row.
3. If no middle letter fits, remove the last letter and try again. If the name can't be ended, start again. After five failed names, the result is empty.
4. Make the first letter a capital.
5. If the name is listed in [namefilter.2da](../odyssey-engine/2da/namefilter.md), make a new one.
