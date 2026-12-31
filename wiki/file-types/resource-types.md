# Resource Types

Every resource in the archives of *Star Wars: Knights of the Old Republic* (KotOR) and *The Sith Lords* (TSL) has a number that says what type of file it is. [KEY](key.md), [BIF](bif.md), [ERF](erf.md) and [RIM](rim.md) files use this number in place of a file extension.

## Resource Type Table

This is the list of types that both games know. The **In archives** column marks the types that are found in the archives that ship with the games. Many of the others are left over from *Neverwinter Nights* and earlier versions of the engine. A dash means the purpose isn't documented.

| ID | Hex | Extension | Description | In archives |
|----|-----|-----------|-------------|-------------|
| 0 | 0x0000 | `.res` | Generic resource |  |
| 1 | 0x0001 | `.bmp` | Bitmap image |  |
| 2 | 0x0002 | `.mve` | Video |  |
| 3 | 0x0003 | `.tga` | [TGA image](./tga.md) | Yes |
| 4 | 0x0004 | `.wav` | [Audio](./audio-files.md) | Yes |
| 6 | 0x0006 | `.plt` | Layered texture with colours that can be changed |  |
| 7 | 0x0007 | `.ini` | [Settings](./ini.md) |  |
| 8 | 0x0008 | `.mp3` | MP3 audio |  |
| 9 | 0x0009 | `.mpg` | MPEG video |  |
| 10 | 0x000A | `.txt` | [Text](./txt.md) |  |
| 11 | 0x000B | `.wma` | Windows Media audio |  |
| 12 | 0x000C | `.wmv` | Windows Media video |  |
| 13 | 0x000D | `.xmv` | Xbox video |  |
| 2000 | 0x07D0 | `.plh` | — |  |
| 2001 | 0x07D1 | `.tex` | Texture |  |
| 2002 | 0x07D2 | `.mdl` | [Model](./mdl.md) | Yes |
| 2003 | 0x07D3 | `.thg` | — |  |
| 2005 | 0x07D5 | `.fnt` | Font |  |
| 2007 | 0x07D7 | `.lua` | Lua script |  |
| 2008 | 0x07D8 | `.slt` | — |  |
| 2009 | 0x07D9 | `.nss` | [Script source](./ncs.md) | Yes |
| 2010 | 0x07DA | `.ncs` | [Compiled script](./ncs.md) | Yes |
| 2011 | 0x07DB | `.mod` | [Module archive](./erf.md) |  |
| 2012 | 0x07DC | `.are` | [Area properties](./are.md) | Yes |
| 2013 | 0x07DD | `.set` | Tileset |  |
| 2014 | 0x07DE | `.ifo` | [Module information](./ifo.md) | Yes |
| 2015 | 0x07DF | `.bic` | [Player character](./bic.md) | Yes |
| 2016 | 0x07E0 | `.wok` | [Area walkmesh](./wok.md) | Yes |
| 2017 | 0x07E1 | `.2da` | [Data table](./2da.md) | Yes |
| 2018 | 0x07E2 | `.tlk` | [Talk table](./tlk.md) |  |
| 2022 | 0x07E6 | `.txi` | [Texture information](./txi.md) | Yes |
| 2023 | 0x07E7 | `.git` | [Objects placed in an area](./git.md) | Yes |
| 2024 | 0x07E8 | `.bti` | [Item template (old)](./btc.md) | Yes |
| 2025 | 0x07E9 | `.uti` | [Item template](./uti.md) | Yes |
| 2026 | 0x07EA | `.btc` | [Creature template (old)](./btc.md) | Yes |
| 2027 | 0x07EB | `.utc` | [Creature template](./utc.md) | Yes |
| 2029 | 0x07ED | `.dlg` | [Dialogue](./dlg.md) | Yes |
| 2030 | 0x07EE | `.itp` | [Toolset palette](./itp.md) | Yes |
| 2031 | 0x07EF | `.btt` | Trigger template (old) |  |
| 2032 | 0x07F0 | `.utt` | [Trigger template](./utt.md) | Yes |
| 2033 | 0x07F1 | `.dds` | [Compressed texture (old)](./dds.md) |  |
| 2034 | 0x07F2 | `.bts` | Sound template (old) |  |
| 2035 | 0x07F3 | `.uts` | [Sound template](./uts.md) | Yes |
| 2036 | 0x07F4 | `.ltr` | [Letter data for random names](./ltr.md) | Yes |
| 2037 | 0x07F5 | `.gff` | [Generic file format](./gff.md) |  |
| 2038 | 0x07F6 | `.fac` | [Factions](./fac.md) | Yes |
| 2039 | 0x07F7 | `.bte` | Encounter template (old) |  |
| 2040 | 0x07F8 | `.ute` | [Encounter template](./ute.md) | Yes |
| 2041 | 0x07F9 | `.btd` | Door template (old) |  |
| 2042 | 0x07FA | `.utd` | [Door template](./utd.md) | Yes |
| 2043 | 0x07FB | `.btp` | Placeable template (old) |  |
| 2044 | 0x07FC | `.utp` | [Placeable template](./utp.md) | Yes |
| 2045 | 0x07FD | `.dft` | Default values |  |
| 2046 | 0x07FE | `.gic` | Toolset comments |  |
| 2047 | 0x07FF | `.gui` | [Interface layout](./gui.md) | Yes |
| 2048 | 0x0800 | `.css` | — |  |
| 2049 | 0x0801 | `.ccs` | — |  |
| 2050 | 0x0802 | `.btm` | Merchant template (old) |  |
| 2051 | 0x0803 | `.utm` | [Merchant template](./utm.md) | Yes |
| 2052 | 0x0804 | `.dwk` | [Door walkmesh](./wok.md) | Yes |
| 2053 | 0x0805 | `.pwk` | [Placeable walkmesh](./wok.md) | Yes |
| 2054 | 0x0806 | `.btg` | — |  |
| 2055 | 0x0807 | `.utg` | — |  |
| 2056 | 0x0808 | `.jrl` | [Journal](./jrl.md) | Yes |
| 2057 | 0x0809 | `.sav` | [Save game](./sav.md) |  |
| 2058 | 0x080A | `.utw` | [Waypoint template](./utw.md) | Yes |
| 2059 | 0x080B | `.4pc` | [16-bit texture (old)](./dds.md#4pc) |  |
| 2060 | 0x080C | `.ssf` | [Sound set](./ssf.md) | Yes |
| 2061 | 0x080D | `.hak` | Hak pack |  |
| 2062 | 0x080E | `.nwm` | Module archive |  |
| 2063 | 0x080F | `.bik` | [Bink video](./bik.md) |  |
| 3000 | 0x0BB8 | `.lyt` | [Area layout](./lyt.md) | Yes |
| 3001 | 0x0BB9 | `.vis` | [Room visibility](./vis.md) | Yes |
| 3002 | 0x0BBA | `.rim` | [RIM archive](./rim.md) |  |
| 3003 | 0x0BBB | `.pth` | [Path points](./pth.md) | Yes |
| 3004 | 0x0BBC | `.lip` | [Lip sync](./lip.md) | Yes |
| 3005 | 0x0BBD | `.bwm` | Walkmesh |  |
| 3006 | 0x0BBE | `.txb` | Texture |  |
| 3007 | 0x0BBF | `.tpc` | [Texture](./tpc.md) | Yes |
| 3008 | 0x0BC0 | `.mdx` | [Model geometry](./mdl.md#mdx-contents) | Yes |
| 3009 | 0x0BC1 | `.rsv` | — |  |
| 3010 | 0x0BC2 | `.sig` | — |  |
| 3011 | 0x0BC3 | `.xbx` | Xbox texture |  |
| 9997 | 0x270D | `.erf` | [ERF archive](./erf.md) |  |
| 9998 | 0x270E | `.bif` | [BIF archive](./bif.md) |  |
| 9999 | 0x270F | `.key` | [KEY file](./key.md) |  |
| 65535 | 0xFFFF | — | No type |  |

## Technical Notes

- The number is stored as 16 bits in KEY and ERF files, and as 32 bits in BIF and RIM files.
- Two resources can share a name if their types are different. A model, for example, is a pair of `.mdl` and `.mdx` resources with the same name.
- The extension of a file in the `Override` folder sets its type.
- MP3 audio has its own type, but the games' MP3 files are stored as `.wav`. See [Audio Files](audio-files.md).
