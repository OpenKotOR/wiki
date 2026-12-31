# surfacemat.2da

Types of ground, with whether creatures can walk on them and which footstep sounds they use. Faces of a [walkmesh](../../file-types/wok.md) refer to it by row number.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 31 | 7 | [Full table](surfacemat-k1.md) |
| KotOR II | 31 | 7 | [Full table](surfacemat-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `NotDefined` |
| `walk` | `0` or `1` |
| `walkcheck` | `0` or `1` |
| `lineofsight` | `0` or `1` |
| `grass` | `0` or `1` |
| `sound` | Text, such as `DT` |
| `name` | Text, such as `Dirt` |
