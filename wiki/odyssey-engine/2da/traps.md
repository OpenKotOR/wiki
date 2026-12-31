# traps.2da

Every trap, with its script, difficulty, name and model. For how mines use these rows, see [Mines](../../file-types/utt.md#mines).

## Contents

| Game | Rows | Columns | Table |
|------|------|---------|-------|
| KotOR | 14 | 11 | [Full table](traps-k1.md) |
| KotOR II | 27 | 11 | [Full table](traps-k2.md) |

## Columns

| Column | Values |
|--------|--------|
| `label` | Text, such as `TRAP_FLASH_STUN_MINOR` |
| `trapscript` | Text, such as `k_trp_generic` |
| `setdc` | Whole number, 10 to 125 |
| `detectdcmod` | Whole number, 10 to 140 |
| `disarmdcmod` | Whole number, 15 to 130 |
| `trapname` | Whole number, 1278 to 48590 |
| `resref` | Text, such as `g_i_trapkit001` |
| `iconresref` | Always empty |
| `name` | String reference |
| `model` | Text, such as `v_mnstun` |
| `explosionsound` | Text, such as `cb_gr_stun` |
