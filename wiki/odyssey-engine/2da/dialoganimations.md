# dialoganimations.2da

Animations that can be used in dialogue and whether each one loops, plays once or is laid over another animation. See [DLG](../../file-types/dlg.md) for how a line chooses its animations.

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 227 | 6 | [Full table](dialoganimations-k1.md) |
| KotOR II | 512 | 6 | [Full table](dialoganimations-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `name` | Text, such as `Dead` |
| `looping` | `0` or `1` |
| `fireforget` | `0` or `1` |
| `dialog` | `0` or `1` |
| `overlay` | `0` or `1` |
| `cu_pb_range` | Number, 0 to 2.6 |
