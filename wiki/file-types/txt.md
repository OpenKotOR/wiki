# Text Files

*Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) keep most of their text in the [talk table](tlk.md). A few loose `.txt` files are used for other purposes.

## Interface Text in TSL

The updated version of TSL adds text that isn't in the talk table. It is in two files in the `override` folder.

| File | Lines per language | Contents |
|------|--------------------|----------|
| `custom.txt` | 11 | Force Speed option, cloud saves, Steam messages and key names |
| `gamepad.txt` | 8 | Names of the actions in the gamepad menu |

Both are UTF-8, with one piece of text on each line. The languages follow one after another in this order: English, French, Italian, German and Spanish. The game finds text by its line number, so don't add or remove lines.

In `custom.txt`, `\n` stands for a new line and `%s` is replaced with a name.

## Console Commands

Both games look for `config.txt` and `startup.txt` when they start and run each line as a console command. The games don't come with either file.

- `config.txt` runs before anything else is loaded.
- `startup.txt` runs just before the main menu.
- Lines that start with `#` are skipped, and so are empty lines.

The folder that the files belong in hasn't been confirmed.

## Related Formats

- [TLK](tlk.md): the main text of the games
- [INI](ini.md): settings
