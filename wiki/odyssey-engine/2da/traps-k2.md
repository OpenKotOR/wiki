# traps.2da - KotOR II

This table shows the complete traps data for Star Wars: Knights of the Old Republic II - The Sith Lords.

## Description

Trap definitions

## Data Table

| row label | label | trapscript | setdc | detectdcmod | disarmdcmod | trapname | resref | iconresref | name | model | explosionsound |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | TRAP_FLASH_STUN_MINOR | k_trp_generic | 10 | 10 | 15 | 1278 | g_i_trapkit001 | **** | 1278 | v_mnstun | cb_gr_stun |
| 1 | TRAP_FLASH_STUN_AVERAGE | k_trp_generic | 15 | 15 | 20 | 1279 | g_i_trapkit002 | **** | 1279 | v_mnstun | cb_gr_stun |
| 2 | TRAP_FLASH_STUN_DEADLY | k_trp_generic | 25 | 25 | 30 | 1280 | g_i_trapkit003 | **** | 1280 | v_mnstun | cb_gr_stun |
| 3 | TRAP_FRAGMENTATION_MINE_MINOR | k_trp_generic | 10 | 10 | 15 | 1281 | g_i_trapkit004 | **** | 1281 | v_mnfrag | cb_gr_fragment |
| 4 | TRAP_FRAGMENTATION_MINE_AVERAGE | k_trp_generic | 15 | 15 | 20 | 1282 | g_i_trapkit005 | **** | 1282 | v_mnfrag | cb_gr_fragment |
| 5 | TRAP_FRAGMENTATION_MINE_DEADLY | k_trp_generic | 25 | 25 | 30 | 1283 | g_i_trapkit006 | **** | 1283 | v_mnfrag | cb_gr_fragment |
| 6 | TRAP_PLASMA_MINOR | k_trp_generic | 10 | 10 | 15 | 1284 | g_i_trapkit007 | **** | 1284 | v_mnplasma | cb_gr_plasma |
| 7 | TRAP_PLASMA_AVERAGE | k_trp_generic | 15 | 15 | 20 | 1285 | g_i_trapkit008 | **** | 1285 | v_mnplasma | cb_gr_plasma |
| 8 | TRAP_PLASMA_DEADLY | k_trp_generic | 25 | 25 | 30 | 1286 | g_i_trapkit009 | **** | 1286 | v_mnplasma | cb_gr_plasma |
| 9 | TRAP_POISON_GAS_MINOR | k_trp_generic | 10 | 10 | 15 | 1287 | g_i_trapkit010 | **** | 1287 | v_mngas | cb_gr_poison |
| 10 | TRAP_POISON_GAS_AVERAGE | k_trp_generic | 15 | 15 | 20 | 1288 | g_i_trapkit011 | **** | 1288 | v_mngas | cb_gr_poison |
| 11 | TRAP_POISON_GAS_DEADLY | k_trp_generic | 25 | 25 | 30 | 1289 | g_i_trapkit012 | **** | 1289 | v_mngas | cb_gr_poison |
| 12 | TRAP_ROCK_FALL_2 | k_kor_rocks02 | 125 | 140 | 130 | 41892 | **** | **** | 41892 | v_mndeadfall_2 | pl_rooffall |
| 13 | TRAP_ROCK_FALL_1 | k_kor_rocks01 | 125 | 140 | 130 | 38488 | **** | **** | 38488 | v_mndeadfall_1 | pl_rooffall |
| 14 | TRAP_SONIC_MINOR | k_trp_generic | 10 | 10 | 15 | 48369 | g_i_trapkit013 | **** | 48369 | v_mnstun | cb_gr_sonic |
| 15 | TRAP_SONIC_AVERAGE | k_trp_generic | 15 | 15 | 20 | 48370 | g_i_trapkit014 | **** | 48370 | v_mnstun | cb_gr_sonic |
| 16 | TRAP_SONIC_DEADLY | k_trp_generic | 25 | 25 | 30 | 48371 | g_i_trapkit015 | **** | 48371 | v_mnstun | cb_gr_sonic |
| 17 | TRAP_FLASH_STUN_STRONG | k_trp_generic | 20 | 20 | 25 | 48581 | g_i_trapkit016 | **** | 48581 | v_mnstun | cb_gr_stun |
| 18 | TRAP_FLASH_STUN_DEVASTATING | k_trp_generic | 30 | 30 | 35 | 48582 | g_i_trapkit017 | **** | 48582 | v_mnstun | cb_gr_stun |
| 19 | TRAP_FRAGMENTATION_MINE_STRONG | k_trp_generic | 20 | 20 | 25 | 48583 | g_i_trapkit018 | **** | 48583 | v_mnfrag | cb_gr_fragment |
| 20 | TRAP_FRAGMENTATION_MINE_DEVASTATING | k_trp_generic | 30 | 30 | 35 | 48584 | g_i_trapkit019 | **** | 48584 | v_mnfrag | cb_gr_fragment |
| 21 | TRAP_PLASMA_STRONG | k_trp_generic | 20 | 20 | 25 | 48585 | g_i_trapkit020 | **** | 48585 | v_mnplasma | cb_gr_plasma |
| 22 | TRAP_PLASMA_DEVASTATING | k_trp_generic | 30 | 30 | 35 | 48586 | g_i_trapkit021 | **** | 48586 | v_mnplasma | cb_gr_plasma |
| 23 | TRAP_POISON_GAS_STRONG | k_trp_generic | 20 | 20 | 25 | 48587 | g_i_trapkit022 | **** | 48587 | v_mngas | cb_gr_poison |
| 24 | TRAP_POISON_GAS_DEVASTATING | k_trp_generic | 30 | 30 | 35 | 48588 | g_i_trapkit023 | **** | 48588 | v_mngas | cb_gr_poison |
| 25 | TRAP_SONIC_STRONG | k_trp_generic | 20 | 20 | 25 | 48589 | g_i_trapkit024 | **** | 48589 | v_mnstun | cb_gr_sonic |
| 26 | TRAP_SONIC_DEVASTATING | k_trp_generic | 30 | 30 | 35 | 48590 | g_i_trapkit025 | **** | 48590 | v_mnstun | cb_gr_sonic |

## Analysis

This 2DA file contains data used by the game engine for trap definitions.

### Key Observations

- **File Format**: 2D Array (2DA) format
- **Game**: KotOR II
- **Purpose**: Trap definitions

