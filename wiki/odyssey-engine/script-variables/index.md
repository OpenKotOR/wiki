# Script Variables

Scripts can keep state in two places: global variables, which belong to the whole game, and local variables, which belong to one object. These pages list what the shipped games use each one for and which are free for mods.

| | Global variables | Local variables |
|---|---|---|
| **Belongs to** | The whole game | One object, area or module |
| **Picked by** | Name | Slot number |
| **Declared in** | [`globalcat.2da`](../2da/globalcat.md) | Nowhere; every object has the same slots |
| **Types** | Boolean, number, location, string | Boolean, number |
| **Limits in KotOR I** | 900 booleans, 500 numbers, 100 locations, 5 strings | 96 booleans, 8 numbers |
| **Limits in KotOR II** | 900 booleans, 1000 numbers, 100 locations, 5 strings | 160 booleans, 32 numbers |
| **Number range** | -128 to 127 | Set -128 to 127, read back as 0 to 255 |
| **Setting a number outside the range** | Wraps round | Ignored; the old value stays |

## Global variables

- [KotOR I](global-variables-k1.md)
- [KotOR II](global-variables-k2.md)

## Local variables

- [KotOR I](local-variables-k1.md)
- [KotOR II](local-variables-k2.md)
