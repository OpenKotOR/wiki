# classes.2da - KotOR II

This table shows the complete classes data for Star Wars: Knights of the Old Republic II - The Sith Lords.

## Description

Character class definitions

## Data Table

| row label | label | name | plural | lower | description | icon | hitdie | attackbonustable | featstable | savingthrowtable | skillstable | skillpointbase | spellgaintable | spellknowntable | playerclass | spellcaster | str | dex | con | wis | int | cha | primaryabil | alignrestrict | alignrstrcttype | constant | forcedie | armorclasscolumn | featgain |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | Soldier | 134 | **** | **** | 1308 | IR_SOLDIER | 10 | CLS_ATK_1 | SOL | CLS_ST_SOLDIER | SOL | 1 | **** | **** | 1 | 0 | 16 | 14 | 14 | 12 | 10 | 10 | CON | 0x00 | 0x0 | CCLASS_SOLDIER | 0 | SOL | SOL |
| 1 | Scout | 133 | **** | **** | 1307 | IR_SCOUT | 8 | CLS_ATK_1 | SCT | CLS_ST_SCOUT | SCT | 3 | **** | **** | 1 | 0 | 12 | 16 | 12 | 12 | 14 | 10 | DEX | 0x00 | 0x0 | CCLASS_SOLDIER | 0 | SCT | SCT |
| 2 | Scoundrel | 135 | **** | **** | 1310 | IR_SCOUNDREL | 6 | CLS_ATK_1 | SCD | CLS_ST_SCNDRL | SCD | 4 | **** | **** | 1 | 0 | 10 | 16 | 10 | 12 | 14 | 14 | DEX | 0x00 | 0x0 | CCLASS_SOLDIER | 0 | SCD | SCD |
| 3 | JediGuardian | 353 | **** | **** | 1311 | IR_GUARDIAN | 10 | CLS_ATK_1 | JGD | CLS_ST_JEDI_G | JGD | 1 | JGD | **** | 1 | 1 | 14 | 14 | 14 | 12 | 14 | 10 | STR | 0x00 | 0x0 | CCLASS_SOLDIER | 4 | JDG | JGD |
| 4 | JediConsular | 354 | **** | **** | 1312 | IR_CONSULAR | 6 | CLS_ATK_1 | JCN | CLS_ST_JEDI_C | JCN | 2 | JCN | **** | 1 | 1 | 10 | 14 | 14 | 14 | 12 | 14 | WIS | 0x00 | 0x0 | CCLASS_SOLDIER | 8 | JDC | JCN |
| 5 | JediSentinel | 355 | **** | **** | 1313 | IR_SENTINEL | 8 | CLS_ATK_1 | JSN | CLS_ST_JEDI_S | JSN | 3 | JSN | **** | 1 | 1 | 12 | 14 | 14 | 12 | 14 | 12 | DEX | 0x00 | 0x0 | CCLASS_SOLDIER | 6 | JDS | JSN |
| 6 | CombatDroid | 356 | **** | **** | 1314 | IR_COMBATDRD | 12 | CLS_ATK_1 | DRC | CLS_ST_CM_DRD | DRC | 1 | **** | **** | 1 | 0 | 14 | 14 | 16 | 8 | 8 | 8 | CON | 0x00 | 0x0 | CCLASS_SOLDIER | 0 | SCD | DRC |
| 7 | ExpertDroid | 357 | **** | **** | 1315 | IR_EXPERTDRD | 8 | CLS_ATK_1 | DRX | CLS_ST_EX_DRD | DRX | 1 | **** | **** | 1 | 0 | 10 | 14 | 10 | 16 | 16 | 8 | DEX | 0x00 | 0x0 | CCLASS_SOLDIER | 0 | SCD | DRX |
| 8 | Minion | 41906 | **** | **** | **** | **** | 10 | CLS_ATK_1 | SOL | CLS_ST_MINION | SOL | 1 | **** | **** | 1 | 0 | 16 | 14 | 14 | 12 | 10 | 10 | STR | 0x00 | 0x0 | CCLASS_SOLDIER | 0 | SOL | SOL |
| 9 | TechSpecialist | 47996 | **** | **** | **** | IR_TECHSPEC | 6 | CLS_ATK_1 | TEC | CLS_ST_TECHSPEC | TEC | 4 | **** | **** | 1 | 0 | 10 | 16 | 10 | 12 | 14 | 14 | DEX | 0x00 | 0x0 | CCLASS_SOLDIER | 0 | TEC | TEC |
| 10 | BountyHunter(CUT!!!) | **** | **** | **** | **** | **** | 10 | CLS_ATK_1 | SOL | CLS_ST_SOLDIER | SOL | 1 | **** | **** | 1 | 0 | 16 | 14 | 14 | 12 | 10 | 10 | STR | 0x00 | 0x0 | CCLASS_SOLDIER | 0 | SOL | SOL |
| 11 | JediWeaponmaster | 47998 | **** | **** | **** | IR_JWEAPMAS | 10 | CLS_ATK_1 | JWM | CLS_ST_JWEAPMAS | JWM | 1 | JWM | **** | 1 | 1 | 14 | 14 | 14 | 14 | 12 | 10 | STR | 0x00 | 0x0 | CCLASS_SOLDIER | 6 | JWM | JWM |
| 12 | JediMaster | 47999 | **** | **** | **** | IR_JMASTER | 6 | CLS_ATK_1 | JMA | CLS_ST_JMASTER | JMA | 2 | JMA | **** | 1 | 1 | 10 | 16 | 10 | 14 | 14 | 12 | WIS | 0x00 | 0x0 | CCLASS_SOLDIER | 10 | JMA | JMA |
| 13 | JediWatchman | 48000 | **** | **** | **** | IR_JWATCH | 8 | CLS_ATK_1 | JWA | CLS_ST_JWATCH | JWA | 3 | JWA | **** | 1 | 1 | 12 | 14 | 14 | 10 | 14 | 12 | DEX | 0x00 | 0x0 | CCLASS_SOLDIER | 8 | JWA | JWA |
| 14 | SithMarauder | 48001 | **** | **** | **** | IR_SITHMAR | 10 | CLS_ATK_1 | SMA | CLS_ST_SITHMAR | SMA | 1 | SMA | **** | 1 | 1 | 14 | 14 | 14 | 14 | 12 | 10 | STR | 0x00 | 0x0 | CCLASS_SOLDIER | 6 | SMA | SMA |
| 15 | SithLord | 48002 | **** | **** | **** | IR_SITHLORD | 6 | CLS_ATK_1 | SLD | CLS_ST_SITHLORD | SLD | 2 | SLD | **** | 1 | 1 | 10 | 16 | 10 | 14 | 14 | 12 | WIS | 0x00 | 0x0 | CCLASS_SOLDIER | 10 | SLD | SLD |
| 16 | SithAssassin | 48003 | **** | **** | **** | IR_SITHASS | 8 | CLS_ATK_1 | SAS | CLS_ST_SITHASS | SAS | 3 | SAS | **** | 1 | 1 | 12 | 14 | 14 | 10 | 14 | 12 | DEX | 0x00 | 0x0 | CCLASS_SOLDIER | 8 | SAS | SAS |

## Analysis

This 2DA file contains data used by the game engine for character class definitions.

### Key Observations

- **File Format**: 2D Array (2DA) format
- **Game**: KotOR II
- **Purpose**: Character class definitions

