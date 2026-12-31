# NCS / NSS (Scripts)

Scripts control the events, quests, conversations and AI of *Star Wars: Knights of the Old Republic* (KotOR) and *Knights of the Old Republic II: The Sith Lords* (TSL). There are two file types:

- **NSS** is the source code: a plain text file written in NWScript, a language similar to C.
- **NCS** is the compiled script. This is the only one the games run, so an NSS file has no effect until it is compiled.

Both games use the same NCS format and the same instructions. They differ in the [functions](#engine-functions) that scripts can call.

Other files refer to a script by its name without an extension, up to 16 characters. If the NCS file does not exist, nothing runs.

## Source Files (NSS)

The source of many of the games' scripts is included in `data/scripts.bif`: 1,774 files in KotOR and 638 in TSL. The scripts stored in module archives have no source there.

A source file is one of these:

| Kind | Starts from | Used for |
|------|-------------|----------|
| Action script | `void main()` | Events and conversation actions |
| Conditional script | `int StartingConditional()` | Conversation checks. Returns `TRUE` or `FALSE` |
| Include file | Neither | Shared code, added to other scripts with `#include "name"`. It has no NCS file of its own |

### nwscript.nss

`nwscript.nss` lists every engine function and constant. Compilers read it to turn function names into numbers, so a script must be compiled with the `nwscript.nss` of the game it is for. The games do not read it when they run a script.

## Compiled Files (NCS)

**All values are big-endian**, unlike most of the games' other formats.

### Header (13 bytes)

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 4 | Char[4] | File type, `NCS ` (padded with a space) |
| 0x04 | 4 | Char[4] | Version, `V1.0` |
| 0x08 | 1 | UInt8 | Always 0x42 (`B`). The game rejects the file if it is anything else |
| 0x09 | 4 | UInt32 | Size of the whole file, including the header. The game does not use it |

The instructions start at offset 0x0D and run to the end of the file.

### Instruction Layout

Every instruction starts with the same two bytes:

| Offset | Size | Type | Description |
|--------|------|------|-------------|
| 0x00 | 1 | UInt8 | [Instruction](#instructions) |
| 0x01 | 1 | UInt8 | [Type](#types), which says what kind of values it works on |
| 0x02 | varies | - | Arguments, if the instruction has any |

### Types

| Value | Type |
|-------|------|
| 0x00 | None |
| 0x03 | Integer |
| 0x04 | Float |
| 0x05 | String |
| 0x06 | Object |
| 0x10 | Effect |
| 0x11 | Event |
| 0x12 | Location |
| 0x13 | Talent |

Instructions that work on two values use one type for the pair:

| Value | First value | Second value |
|-------|-------------|--------------|
| 0x20 | Integer | Integer |
| 0x21 | Float | Float |
| 0x22 | Object | Object |
| 0x23 | String | String |
| 0x24 | Structure | Structure |
| 0x25 | Integer | Float |
| 0x26 | Float | Integer |
| 0x30 | Effect | Effect |
| 0x31 | Event | Event |
| 0x32 | Location | Location |
| 0x33 | Talent | Talent |
| 0x3A | Vector | Vector |
| 0x3B | Vector | Float |
| 0x3C | Float | Vector |

## The Stack

A script keeps all its values on a stack. Each entry is 4 bytes, and a vector takes three entries, one float each. Strings, effects and other engine types also take one entry each.

Stack positions in instructions are in bytes and count back from a pointer, so they are negative: -4 is the top entry, -8 the one below it. There are two pointers:

- The **stack pointer** (SP) is the top of the stack. Local variables are found from here.
- The **base pointer** (BP) is a fixed place set with `SAVEBP`. Global variables are found from here, so that functions can reach them wherever the top of the stack is.

## Instructions

Sizes include the two bytes at the start. In the descriptions, A is the first value and B the second. B is on top of the stack. Both are removed and the result is added.

### Values and Variables

| Code | Name | Size | Arguments | Description |
|------|------|------|-----------|-------------|
| 0x01 | CPDOWNSP | 8 | Int32 position, Int16 size | Copies the top `size` bytes down to a position counted from SP. Used to set a local variable |
| 0x02 | RSADD | 2 | - | Adds an empty value: 0, an empty string or an invalid object |
| 0x03 | CPTOPSP | 8 | Int32 position, Int16 size | Copies `size` bytes from a position counted from SP to the top. Used to read a local variable |
| 0x04 | CONST | varies | See [constants](#constants) | Adds a constant |
| 0x1B | MOVSP | 6 | Int32 amount | Removes entries from the top. The amount is negative |
| 0x21 | DESTRUCT | 8 | Int16 size, Int16 position, Int16 kept size | Removes `size` bytes from the top, except for a part that is kept. The position of that part counts from the start of the removed bytes |
| 0x23 | DECISP | 6 | Int32 position | Subtracts 1 from an integer counted from SP |
| 0x24 | INCISP | 6 | Int32 position | Adds 1 to an integer counted from SP |
| 0x26 | CPDOWNBP | 8 | Int32 position, Int16 size | Same as CPDOWNSP, counted from BP. Used to set a global variable |
| 0x27 | CPTOPBP | 8 | Int32 position, Int16 size | Same as CPTOPSP, counted from BP. Used to read a global variable |
| 0x28 | DECIBP | 6 | Int32 position | Subtracts 1 from an integer counted from BP |
| 0x29 | INCIBP | 6 | Int32 position | Adds 1 to an integer counted from BP |
| 0x2A | SAVEBP | 2 | - | Adds the current BP to the stack, then sets BP to where the top was before |
| 0x2B | RESTOREBP | 2 | - | Removes the saved BP from the stack and goes back to it |

### Logic and Maths

All of these are 2 bytes long, apart from comparisons of structures.

| Code | Name | Types | Result |
|------|------|-------|--------|
| 0x06 | LOGAND | 0x20 | `A && B` |
| 0x07 | LOGOR | 0x20 | `A \|\| B` |
| 0x08 | INCOR | 0x20 | `A \| B` |
| 0x09 | EXCOR | 0x20 | `A ^ B` |
| 0x0A | BOOLAND | 0x20 | `A & B` |
| 0x0B | EQUAL | 0x20-0x24, 0x30-0x33 | `A == B` |
| 0x0C | NEQUAL | 0x20-0x24, 0x30-0x33 | `A != B` |
| 0x0D | GEQ | 0x20, 0x21 | `A >= B` |
| 0x0E | GT | 0x20, 0x21 | `A > B` |
| 0x0F | LT | 0x20, 0x21 | `A < B` |
| 0x10 | LEQ | 0x20, 0x21 | `A <= B` |
| 0x11 | SHLEFT | 0x20 | `A << B` |
| 0x12 | SHRIGHT | 0x20 | `A >> B`. Negative numbers are rounded towards 0 |
| 0x13 | USHRIGHT | 0x20 | `A >>> B`. The sign is kept, so this is not a true unsigned shift |
| 0x14 | ADD | 0x20, 0x21, 0x23, 0x25, 0x26, 0x3A | `A + B`. Joins strings |
| 0x15 | SUB | 0x20, 0x21, 0x25, 0x26, 0x3A | `A - B` |
| 0x16 | MUL | 0x20, 0x21, 0x25, 0x26, 0x3B, 0x3C | `A * B` |
| 0x17 | DIV | 0x20, 0x21, 0x25, 0x26, 0x3B | `A / B` |
| 0x18 | MOD | 0x20 | `A % B` |
| 0x19 | NEG | 0x03, 0x04 | `-A` |
| 0x1A | COMP | 0x03 | `~A` |
| 0x22 | NOT | 0x03 | `!A` |

- **Comparing strings ignores case**: `"Bastila" == "bastila"` is true.
- Comparing structures (0x24) adds a UInt16 with the size of one structure in bytes, which makes the instruction 4 bytes long. Vectors are compared this way, with a size of 12.
- Dividing by zero, or taking the remainder of a division by zero, stops the script.

### Program Flow

| Code | Name | Size | Arguments | Description |
|------|------|------|-----------|-------------|
| 0x05 | ACTION | 5 | UInt16 function, UInt8 argument count | Calls an [engine function](#engine-functions) |
| 0x1C | STORE_STATEALL | 2 | - | Older form of STORE_STATE that saves no variables. Not used in the games' scripts |
| 0x1D | JMP | 6 | Int32 distance | Jumps |
| 0x1E | JSR | 6 | Int32 distance | Calls a function in the script |
| 0x1F | JZ | 6 | Int32 distance | Removes an integer and jumps if it is 0 |
| 0x20 | RETN | 2 | - | Returns from a function, or ends the script |
| 0x25 | JNZ | 6 | Int32 distance | Removes an integer and jumps if it is not 0 |
| 0x2C | STORE_STATE | 10 | Int32 global size, Int32 local size | Saves the script for a [delayed action](#delayed-actions) |

Distances count from the **start of the jump instruction**, not from the end. They can be negative.

Any other instruction code stops the script.

### Constants

| Type | Argument | Description |
|------|----------|-------------|
| 0x03 Integer | Int32 | The value |
| 0x04 Float | Float32 | The value |
| 0x05 String | UInt16 length, then the text | No null terminator. The instruction is 4 bytes plus the length |
| 0x06 Object | Int32 | 0 = `OBJECT_SELF`, the object running the script. 1 = `OBJECT_INVALID` |

## Engine Functions

`ACTION` calls a function by number. The number is the function's position in `nwscript.nss`, counting from 0 at `Random`.

| Game | Functions | Numbers |
|------|-----------|---------|
| KotOR | 772 | 0-771 |
| TSL | 877 | 0-876 |

The arguments are added to the stack in reverse, so the first argument is on top. The function removes them and adds its return value, if it has one. A vector counts as one argument.

### Script Parameters

- **TSL conversations** can pass up to five numbers and one string to a script. These are set in the [DLG file](dlg.md). The script reads them with `GetScriptParameter(1)` to `GetScriptParameter(5)`, and `GetScriptStringParameter()`. Any other index gives 0.
- **Both games** can pass one number with the third argument of `ExecuteScript`. The other script reads it with `GetRunScriptVar`.

## Script Structure

Compilers start a script with a short piece of code that calls the main function:

| Script | First instructions |
|--------|--------------------|
| `void main()` | `JSR`, `RETN` |
| `int StartingConditional()` | `RSADD` (integer, for the return value), `JSR`, `RETN` |

In a script with global variables, this calls a function that sets up the globals, uses `SAVEBP`, calls the main function, and then uses `RESTOREBP`.

A conditional script must end with one integer on the stack. That is the result.

### Example

This is `k_con_bastnpm.ncs` from KotOR, 64 bytes long. It checks that Bastila is not in the active party:

```c
int StartingConditional()
{
    return !IsNPCPartyMember(0);
}
```

| Offset | Bytes | Instruction |
|--------|-------|-------------|
| 0x0D | `02 03` | RSADD integer: space for the result |
| 0x0F | `1E 00 00 00 00 08` | JSR +8, to 0x17 |
| 0x15 | `20 00` | RETN: end of the script |
| 0x17 | `04 03 00 00 00 00` | CONST integer 0 |
| 0x1D | `05 00 02 BB 01` | ACTION 699 (`IsNPCPartyMember`), 1 argument |
| 0x22 | `22 03` | NOT |
| 0x24 | `01 01 FF FF FF F8 00 04` | CPDOWNSP -8, 4 bytes: store the result |
| 0x2C | `1B 00 FF FF FF FC` | MOVSP -4 |
| 0x32 | `1D 00 00 00 00 0C` | JMP +12, to 0x3E |
| 0x38 | `1B 00 FF FF FF FC` | MOVSP -4, never reached |
| 0x3E | `20 00` | RETN |

### Delayed Actions

Functions such as `DelayCommand`, `AssignCommand` and `ActionDoCommand` take an action as an argument and run it later. This is compiled as:

1. `STORE_STATE`, with the size of the global and local variables to save. Its type byte is 0x10.
2. `JMP`, which skips over the code of the action.
3. The code of the action, ending with `RETN`.
4. The `ACTION` that calls the function.

The type byte is the distance from `STORE_STATE` to the code of the action: 10 bytes for `STORE_STATE` and 6 for `JMP`. The variables are copied when the function is called, so later changes to them do not affect the action.

## Limits

| Limit | Value |
|-------|-------|
| Instructions in one run | 131,071. Scripts started with `ExecuteScript` share the count of the script that started them |
| Scripts running inside each other | 8 |
| Function calls inside each other | 126, including the call to `main`. Scripts started with `ExecuteScript` share this limit, and each one uses up one more call |

A script that goes over a limit stops at that point. Whatever it has already done stays done. A delayed action starts with a new count.

## Reading a Script

This Python function splits an NCS file into its instructions:

```python
import struct

SIZES = {
    0x01: 8, 0x03: 8, 0x05: 5, 0x1B: 6, 0x1D: 6, 0x1E: 6, 0x1F: 6, 0x21: 8,
    0x23: 6, 0x24: 6, 0x25: 6, 0x26: 8, 0x27: 8, 0x28: 6, 0x29: 6, 0x2C: 10,
}

def read_ncs(data):
    if data[:9] != b"NCS V1.0B":
        raise ValueError("not a compiled script")
    instructions = []
    pos = 13
    while pos < len(data):
        code, kind = data[pos], data[pos + 1]
        size = SIZES.get(code, 2)
        if code == 0x04:
            size = 6
            if kind == 0x05:
                size = 4 + struct.unpack_from(">H", data, pos + 2)[0]
        elif code in (0x0B, 0x0C) and kind == 0x24:
            size = 4
        instructions.append((pos, code, kind, data[pos + 2:pos + size]))
        pos += size
    return instructions
```

## Related Pages

- **[Script variables](../odyssey-engine/script-variables/index.md)** - Local and global variables that scripts can save
- **[DLG](dlg.md)** - Conversations, which use action and conditional scripts
- **[BIF](bif.md)**, **[ERF](erf.md)** and **[RIM](rim.md)** - Archives that contain scripts
- **[Resource types](resource-types.md)** - File type numbers
