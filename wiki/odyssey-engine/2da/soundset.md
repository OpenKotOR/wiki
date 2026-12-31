# soundset.2da

Every sound set. The `SoundSetFile` field of a creature chooses a row. For the files themselves, see [SSF](../../file-types/ssf.md).

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 90 | 5 | [Full table](soundset-k1.md) |
| KotOR II | 66 | 5 | [Full table](soundset-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `Bantha` |
| `resref` | Text, such as `c_bantha` |
| `strref` | String reference |
| `gender` | `0` or `1`, or empty |
| `type` | Always empty |
