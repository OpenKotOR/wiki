# GUI (Interface Layout)

A GUI file holds the layout of one interface screen in *Star Wars: Knights of the Old Republic* (KotOR) or *The Sith Lords* (TSL): where each button, label and list goes, and which images, fonts and text it uses. It is a [GFF](gff.md) file with the type `GUI `.

The files are stored in `gui.bif`, 84 in KotOR and 159 in TSL. A changed copy in the `Override` folder replaces the original.

A GUI file only sets how a screen looks. What a button does is part of the game itself, so a file can't add new buttons that work or change what a button does.

## How the Games Use a File

Each screen in the game looks for a file by name, then looks for each control it needs by its `TAG`. This means:

- **A control must keep its `TAG`.** Upper and lower case must match.
- A control with a `TAG` that the screen doesn't look for is ignored.
- The screen decides what kind of control each `TAG` is. Changing `CONTROLTYPE` doesn't turn a label into a button.
- If two controls have the same `TAG`, only the first is used.

Some screens set text, images, positions or visibility themselves after loading the file, so a change to one of these in the file may have no effect.

## File Structure

The top level of the file is the panel, the area that holds everything else.

| Field | Type | Description |
|-------|------|-------------|
| `CONTROLTYPE` | INT | Always 2. Not used by the games |
| `TAG` | CExoString | Name of the panel. Not used by the games |
| `EXTENT` | Struct | [Position and size](#position-and-size) on the screen |
| `BORDER` | Struct | [Border and background](#borders) |
| `COLOR` | Vector | Background colour, drawn behind everything else. -1, -1, -1 is no colour |
| `ALPHA` | FLOAT | How solid the panel is, from 0 (invisible) to 1 (solid). Always 1 in the games' files |
| `CONTROLS` | List | The [controls](#controls), each with the structure type 0 |

Colours are red, green and blue, from 0 to 1.

## Controls

Every control has these fields:

| Field | Type | Description |
|-------|------|-------------|
| `CONTROLTYPE` | INT | Kind of control, from the table below |
| `TAG` | CExoString | Name that the game looks for |
| `ID` | INT | Number of the control. Must be different for each control in the file |
| `Obj_ParentID` | INT | `ID` of the control that this one belongs to, or -1 for none |
| `EXTENT` | Struct | [Position and size](#position-and-size) |
| `BORDER` | Struct | [Border and background](#borders) |
| `Obj_Parent` | CExoString | `TAG` of the parent or panel. Not used by the games |
| `Obj_Locked` | BYTE | Not used by the games |

**Controls are drawn in order of `ID`, lowest first**, so a control with a higher `ID` covers one with a lower `ID`. Their order in the list doesn't matter.

`Obj_ParentID` doesn't move a control. A control with a parent is still placed from the corner of the panel.

| `CONTROLTYPE` | Control | Extra fields |
|---------------|---------|--------------|
| 2 | Panel | See [File Structure](#file-structure) |
| 4 | Label | `TEXT` |
| 5 | Label with highlight | `TEXT`, `HILIGHT` |
| 6 | Button | `TEXT`, `HILIGHT`, `MOVETO` |
| 7 | Toggle button, such as a checkbox | `TEXT`, `HILIGHT`, `SELECTED`, `HILIGHTSELECTED`, `ISSELECTED`, `MOVETO` |
| 8 | [Slider](#sliders-and-progress-bars) | `HILIGHT`, `THUMB`, `MAXVALUE`, `CURVALUE`, `MOVETO` |
| 9 | [Scroll bar](#scroll-bars) | Only found inside a list box |
| 10 | [Progress bar](#sliders-and-progress-bars) | `PROGRESS`, `MAXVALUE`, `CURVALUE`, `STARTFROMLEFT` |
| 11 | [List box](#list-boxes) | `PROTOITEM`, `SCROLLBAR` and others |

The games only read `CONTROLTYPE` for the `PROTOITEM` of a list box.

### Position and Size

`EXTENT` has four INT fields, all in pixels: `LEFT`, `TOP`, `WIDTH` and `HEIGHT`. `LEFT` and `TOP` are measured from the top left corner of the screen for a panel, and from the top left corner of the panel for a control.

### Borders

`BORDER` is the normal look of a control. These fields hold other looks, and have the same contents:

| Field | When it is used |
|-------|-----------------|
| `HILIGHT` | The control is highlighted, such as when the mouse is over it |
| `SELECTED` | The toggle button is on |
| `HILIGHTSELECTED` | The toggle button is on and highlighted |
| `PROGRESS` | Filled part of a progress bar |

`HILIGHT` replaces `BORDER` on a button instead of being drawn over it.

| Field | Type | Description |
|-------|------|-------------|
| `CORNER` | CResRef | Image for the top left corner. It is turned or flipped for the other three |
| `EDGE` | CResRef | Image for the top edge, repeated along the side. It is turned for the other three. Only drawn if there is a `CORNER` |
| `FILL` | CResRef | Image for the middle |
| `FILLSTYLE` | INT | How `FILL` is drawn: 0 is repeated, 1 is centred, 2 is stretched to fit. Nearly always 2 |
| `DIMENSION` | INT | Width of the border in pixels. 0 uses the size of the images |
| `INNEROFFSET` | INT | Pixels that the contents may go over the border. A negative number moves them inwards |
| `INNEROFFSETY` | INT | TSL only. The same for the top and bottom. If it is 0, `INNEROFFSET` is used |
| `COLOR` | Vector | Colour that tints the images. 1, 1, 1 leaves them as they are |
| `PULSING` | BYTE | 0 is off. 1 and 2 make parts of the border fade in and out |

The left and right sides never use more of `INNEROFFSET` than `DIMENSION`.

### Text

`TEXT` is a structure with these fields:

| Field | Type | Description |
|-------|------|-------------|
| `STRREF` | DWORD | Line in the [TLK](tlk.md) file. 4294967295 is none |
| `TEXT` | CExoString | Text to use when there is no `STRREF` |
| `FONT` | CResRef | [Font](#fonts). `dialogfont16x16` if missing |
| `COLOR` | Vector | Text colour |
| `ALIGNMENT` | INT | Position of the text, from the table below. 9 if missing |
| `PULSING` | BYTE | 1 makes the text fade in and out |

| `ALIGNMENT` | Left | Centre | Right |
|-------------|------|--------|-------|
| Top | 9 | 10 | 12 |
| Middle | 17 | 18 | 20 |
| Bottom | 33 | 34 | 36 |

The games' files don't use 33 or 36. Text wraps to fit inside the border, and on a button it also has to fit inside the `HILIGHT` border.

### Fonts

The games add a letter to the font name to choose between a small and a large version. `FONT` holds the name without the letter, such as `dialogfont16x16`.

| Game | Version used |
|------|--------------|
| KotOR | `a` or `b`, from the player's font size setting. If that isn't set, `a` on screens less than 1280 wide and `b` on wider ones |
| TSL | Always `b` |

To replace the font `dialogfont16x16`, change the textures `dialogfont16x16a` and `dialogfont16x16b` in KotOR, or `dialogfont16x16b` in TSL. `fnt_console` never gets a letter.

See [TXI](txi.md#fonts) for how a font texture is set up.

### Moving Between Controls

`MOVETO` has four INT fields, `UP`, `DOWN`, `LEFT` and `RIGHT`. Each is the `ID` of the control to go to when the player presses that direction, or -1 for none.

Always give all four. A field missing from `MOVETO` counts as 0, which is the `ID` of a real control in most files.

### Sliders and Progress Bars

| Field | Type | Description |
|-------|------|-------------|
| `MAXVALUE` | INT | Highest value |
| `CURVALUE` | INT | Value when the screen opens |
| `THUMB` | Struct | Sliders only. [Image](#images) of the part that moves |
| `STARTFROMLEFT` | BYTE | Progress bars only. 1 fills from the left or top, 0 from the right or bottom |

A progress bar fills up and down if it is taller than it is wide, and sideways if not. The game normally sets the values itself.

### List Boxes

| Field | Type | Description |
|-------|------|-------------|
| `PROTOITEM` | Struct | Pattern for the rows, with the fields of a control. Its `CONTROLTYPE` can be 4 to 8 |
| `SCROLLBAR` | Struct | The [scroll bar](#scroll-bars) |
| `LEFTSCROLLBAR` | BYTE | 1 puts the scroll bar on the left, 0 on the right. 1 if missing |
| `PADDING` | INT | Pixels between rows and around the edge |
| `LOOPING` | BYTE | 1 goes from the last row back to the first |
| `COLOR` | Vector | Background colour behind the rows. -1, -1, -1 is no colour |
| `MOVETO` | Struct | See [Moving Between Controls](#moving-between-controls) |

If `COLOR` is missing, the list has a black background.

### Scroll Bars

A scroll bar has an `EXTENT` and a `BORDER`, plus these fields:

| Field | Type | Description |
|-------|------|-------------|
| `DIR` | Struct | [Image](#images) of the up arrow. It is flipped for the down arrow |
| `THUMB` | Struct | [Image](#images) of the part that moves |
| `DRAWMODE` | BYTE | 0 shows the whole bar. 1 shows only the arrows, and only when there is more to see in that direction |
| `MAXVALUE`, `VISIBLEVALUE`, `CURVALUE` | INT | Set by the list box when it is filled |

Only the `WIDTH` of its `EXTENT` matters. The list box sets the position and height.

### Images

`DIR` and `THUMB` have these fields:

| Field | Type | Description |
|-------|------|-------------|
| `IMAGE` | CResRef | Image to use |
| `ALIGNMENT` | INT | Position of the image when `DRAWSTYLE` is 1. Uses the same numbers as [text](#text). Always 18 |
| `DRAWSTYLE` | INT | 0 stretches the image to fit. 1 keeps its own size, or shrinks it if it is too big. Always 0 |
| `FLIPSTYLE` | INT | 0 for none, 4 to flip top to bottom, 8 to flip left to right. Has no effect on `DIR`, which the game flips itself. Always 0 |
| `ROTATE` | FLOAT | Angle in degrees, rounded to the nearest quarter turn. Always 0 |

## Screen Sizes

### KotOR

KotOR doesn't scale its screens. Most are 640×480 and stay that size at any resolution. The panels that stay open while playing have a separate file for each screen size:

| Screen size | In-game interface | Tooltips |
|-------------|-------------------|----------|
| 1024 wide | `mipc210x7` | `tooltip10x8` |
| 1280×960 | `mipc212x9` | `tooltip12x9` |
| 1280×1024 | `mipc212x10` | `tooltip12x10` |
| 1600 wide | `mipc216x12` | `tooltip16x12` |
| 800 wide | `mipc28x6` | `tooltip8x6` |
| Any other width | `mipc28x6` | `tooltip6x4` |

`mipc212x10` and `tooltip12x10` aren't in `gui.bif`.

The main menu always uses `mainmenu`. KotOR never uses `mainmenu8x6`, `mainmenu10x7`, `mainmenu12x9`, `mainmenu16x12`, `mi8x6`, or the `mipc` files without the 2, such as `mipc10x7`.

### TSL

TSL scales its screens to fit the resolution. The one exception is the conversation screen, `dialog_p`, which the game sizes and places itself. For the others, TSL treats a file's positions and sizes as if the screen were 800×600, whatever the size of the panel.

File names end in `_p` for PC or `_x` for Xbox. **The PC version only uses the `_p` files.**

Only one file is used for each screen at every resolution: `mainmenu8x6_p` for the main menu, `mipc28x6_p` for the in-game interface and `tooltip8x6_p` for tooltips. The versions for other sizes are never used.

On a wide screen, the in-game interface isn't stretched sideways. Each control keeps its shape and its distance from the nearest side of the screen. Some controls in the middle stay centered instead. Other screens that are scaled are stretched to fit.

In TSL, a label with `LBL_BAR` in its `TAG` always has its `FILL` stretched.

## Editing a GUI File

- Copy the file from `gui.bif` to `Override` and edit the copy.
- Check that you have the file the game uses at your resolution. See [Screen Sizes](#screen-sizes).
- To hide a control, move it outside the panel. Deleting it can cause problems, because the game still expects it.
- Keep the panel inside the screen. The games don't draw a panel that goes past the edge.
- When you move a button, check whether its `MOVETO` still makes sense.
- Images are [TPC](tpc.md) or TGA textures.
