# LTR (Letter Tables)

LTR files hold the letter probabilities that *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) use to make up random names, such as the ones offered during character creation. The tables form a Markov chain: each letter is picked according to the letters before it.

All values are little-endian.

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
| 0x08 | 1 | Number of letters, 26 or 28 |

The number of letters sets the alphabet. A letter's index is its position in it, counting from 0.

| Letters | Alphabet |
|---------|----------|
| 26 | `abcdefghijklmnopqrstuvwxyz` |
| 28 | `abcdefghijklmnopqrstuvwxyz'-` |

## Tables

Every table has three rows, and each row has one 32-bit float per letter:

1. **Start**: used for the first three letters of a name.
2. **Middle**: used for the letters after that.
3. **End**: used for the last letter.

| Set | Number of tables | Chosen by |
|-----|------------------|-----------|
| Single | 1 | Nothing, as there is no letter before it |
| Double | n | The letter before |
| Triple | n² | The two letters before. The table for letters `a` and `b` is number `a × n + b` |

To pick a letter, take a random number from 0 up to 1. The letter is the first one in the row whose value is greater than that number.
