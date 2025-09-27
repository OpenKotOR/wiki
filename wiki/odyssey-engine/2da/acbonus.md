# AC Bonus (acbonus.2da)

The `acbonus.2da` file defines the Armor Class (AC) bonuses that each character class receives per level. This file is essential for calculating a character's total AC based on their class and level.

## File Structure

The acbonus.2da file is a 2D array where:
- **Rows**: Represent character levels (0-50+)
- **Columns**: Represent different character classes
- **Values**: AC bonus values for each class at each level

## Column Definitions

### KotOR I Columns

| Column | Class Code | Full Name | Description |
|--------|------------|-----------|-------------|
| `scd` | Scout | Scout | Light armor specialist, moderate AC progression |
| `sol` | Soldier | Soldier | Heavy armor specialist, best AC progression |
| `sct` | Scoundrel | Scoundrel | Light armor specialist, moderate AC progression |
| `jdc` | Jedi Consular | Jedi Consular | Light armor specialist, moderate AC progression |
| `jds` | Jedi Sentinel | Jedi Sentinel | Light armor specialist, moderate AC progression |
| `jdg` | Jedi Guardian | Jedi Guardian | Medium armor specialist, good AC progression |

### KotOR II Additional Columns

| Column | Class Code | Full Name | Description |
|--------|------------|-----------|-------------|
| `sas` | Sith Assassin | Sith Assassin | Light armor specialist, moderate AC progression |
| `sld` | Sith Lord | Sith Lord | Medium armor specialist, good AC progression |
| `sma` | Sith Marauder | Sith Marauder | Heavy armor specialist, best AC progression |
| `jwa` | Jedi Watchman | Jedi Watchman | Light armor specialist, moderate AC progression |
| `jma` | Jedi Master | Jedi Master | Medium armor specialist, good AC progression |
| `jwm` | Jedi Weapon Master | Jedi Weapon Master | Heavy armor specialist, best AC progression |
| `tec` | Tech Specialist | Tech Specialist | Light armor specialist, moderate AC progression |

## AC Bonus Progression Patterns

### High AC Classes (Heavy Armor)
- **Soldier (sol)**: Best AC progression, designed for heavy armor
- **Sith Marauder (sma)**: K2 equivalent to Soldier
- **Jedi Weapon Master (jwm)**: K2 prestige class with heavy armor focus

### Medium AC Classes (Medium Armor)
- **Jedi Guardian (jdg)**: Good AC progression, balanced for medium armor
- **Sith Lord (sld)**: K2 equivalent to Jedi Guardian
- **Jedi Master (jma)**: K2 prestige class with medium armor focus

### Low AC Classes (Light Armor)
- **Scout (scd)**: Moderate AC progression, designed for light armor
- **Scoundrel (sct)**: Moderate AC progression, designed for light armor
- **Jedi Consular (jdc)**: Moderate AC progression, designed for light armor
- **Jedi Sentinel (jds)**: Moderate AC progression, designed for light armor
- **Sith Assassin (sas)**: K2 equivalent to Scout/Scoundrel
- **Jedi Watchman (jwa)**: K2 prestige class with light armor focus
- **Tech Specialist (tec)**: K2 class with light armor focus

## Usage in Game

The acbonus.2da file is used to:

1. **Class AC Calculation**: Each character class gets a base AC bonus based on their level
2. **Total AC Computation**: Combined with armor AC, Dexterity bonus, and other modifiers
3. **Class Balance**: Ensures different classes have appropriate AC progression
4. **Armor Compatibility**: Matches AC bonuses to expected armor types for each class

## Technical Implementation

### Loading Process

```typescript
const acbonuses = GameState.TwoDAManager.datatables.get('acbonus');
if(acbonuses){
  this.acbonuses = Object.values(acbonuses.rows).map((row: any) => {
    const col = row[this.armorclasscolumn.toLowerCase()];
    return col ? TwoDAObject.normalizeValue(col, 'number', 0) : 0;
  });
}
```

### AC Calculation

```typescript
getACBonus(){
  return this.acbonuses[this.level];
}
```

## Data Tables

- [KotOR I AC Bonus Data](acbonus-k1.md) - Complete AC bonus progression for all K1 classes
- [KotOR II AC Bonus Data](acbonus-k2.md) - Complete AC bonus progression for all K2 classes including new Sith and prestige classes

## Technical Notes

- Each row represents a character level (0-based indexing)
- Values represent the AC bonus added to the character's total AC
- Higher values indicate better AC progression for that class
- The file supports up to level 50+ progression
- Empty or missing values default to 0
- Class codes correspond to the `skillstable` field in the class definitions

## Integration with Other Systems

- **Class System**: Referenced by `CreatureClass.armorclasscolumn`
- **Combat System**: Used in total AC calculations
- **Equipment System**: Works with armor AC values
- **Character Progression**: Updates automatically as characters level up
