# The picture

## Widescreen

The fighting games can be shown and played in **16:9**: the picture is wider at the same height, with everything
the same size, so more of the stage is in view. The extra columns are the game's own stage art, which the board
already holds and never showed; nothing is stretched. It's a switch on the launcher's first page under "Full screen",
and on the in-game menu's Display page. It's **off unless you switch it on**, because it changes how the game plays:
the players can go to the wide picture's edges.

![Widescreen in Street Fighter Alpha 2: Ryu and Ken at Sagat's stage, more of it on each side](screenshots/sfa2/widescreen.png)

**Invisible walls**, on the Display page, keeps the 16:9 picture and plays the game exactly as the board does: the
players are stopped where the board's picture ends, by walls that aren't seen.

## Display

The Display page (in the launcher and the in-game menu) says how the picture fits the window or screen:

| Row | Choices |
| --- | --- |
| Scaling | Sharp (each pixel a crisp block), Whole pixels (every pixel the same whole number of the screen's pixels tall, a border round it), Smooth |
| Picture shape | 4:3 (as the arcade's monitor showed it), Square pixels, Fill |
| Shader | Off, or one of RetroArch's shaders (below) |
| Window size | 3x the board's 224 lines, or 2x to 6x |
| Picture turned | A vertical game only (Dimahoo): Upright (its picture stood up in a tall window, 3:4, as the cabinet's monitor stood on end showed it), or On its side (as the board draws it, for a screen turned on its side) |

## Shaders

The picture through one of RetroArch's shaders, by
[librashader](https://github.com/SnowflakePowered/librashader): a curved CRT, CRT Lottes, CRT Royale, CRT Guest or
a light CRT; scanlines light, strong, as an OSSC draws them, or dark; or xBRZ and ScaleFX to smooth the pixels'
edges (the Display page's **Shader**). **Your own** takes any RetroArch slang preset (`.slangp`) you put in a
`shaders` folder beside the game's settings, with the files it names (a few need a newer OpenGL than macOS has; Linux and Windows have it).
Zoomed in, the camera closes in on the shaded picture, scanlines and all, as on a monitor. The menu is drawn over the picture without the shader. A shader that cannot be made leaves the
picture as it was.

| | | |
| --- | --- | --- |
| ![No shader](screenshots/shaders/off.png)<br>Off | ![CRT (crt-geom-mini)](screenshots/shaders/crt-geom-mini.png)<br>CRT | ![CRT Royale](screenshots/shaders/crt-royale.png)<br>CRT Royale |
| ![CRT Lottes](screenshots/shaders/crt-lottes.png)<br>CRT Lottes | ![Scanlines, light](screenshots/shaders/scanline-fract.png)<br>Scanlines, light | ![xBRZ](screenshots/shaders/xbrz.png)<br>xBRZ |

## Arcade monitor

For a CRT of 15 kHz: an arcade monitor, or a TV through an RGB or component converter. On Windows that's
[CRT Emudriver](http://geedorah.com/eiusdemmodi/forum/viewtopic.php?id=295) with EDID emulation on the CRT's output, and
nothing else: no modes to install with VMMaker. Elsewhere, a desktop of 15 kHz on that screen. Set on the launcher's
Settings page, under **Arcade monitor**; the in-game menu (Display > Arcade monitor) can only turn it back off, so a mode
the monitor can't take is never chosen while playing.

- **CRT output**: *TV* or *Arcade monitor* (the ranges the mode is made within: Switchres's `generic_15` for a consumer
  TV, `arcade_15` for a standard-resolution arcade monitor). The game goes full screen on the CRT:
  - On Windows, [Switchres](https://github.com/antonioginer/switchres) (GroovyMAME's) makes a super resolution of the
    board's lines at exactly the board's rate when the game starts, 2560 x 224 at 59.637 Hz, adds it to the driver's
    modes, and switches the CRT to it; at the end the desktop's mode comes back and the mode is taken out again. The
    lines are one for one, and the monitor blends the 2560 columns so each of the board's 384 comes out the same width,
    which a graphics card can't do at 384. Where the card can't make that, 384 x 224.
  - Where Switchres can't (another system, or a driver that won't take new modes), a mode the system lists: a super
    resolution of the board's lines (or of 240 lines, the picture in the middle), else 384 x 224, within 5 Hz of the
    board's rate; else the CRT's desktop as it is, the picture scaled into it.
  - In such a mode the game runs one frame for each of the screen's refreshes, with a frame delay: each frame's controls
    read and its picture made as late before the refresh as it can be (Windows; the log's "sync to the screen" line
    says the delay and the rate measured). Online, always the board's own clock.
  - The in-game menu is drawn compact on it, so a page fits in 224 lines. A vertical game is shown as the board sends
    it, for a monitor turned on its side. Turn Widescreen off with it.
- **CRT picture** (in the menu, Display > Arcade monitor; Windows, with the CRT output on): the picture's size and place
  on the CRT, set on the CRT itself. A test grid takes the game's place, its very edges marked: the d-pad (or the
  arrows) moves the picture, the shoulders (or Q and E) make it narrower or wider, X (or Delete) puts it back to 0, A
  (or Enter) keeps it and B (or Esc) puts back what it was. It changes the mode's own timings, as GroovyMAME's geometry
  does, so the picture is never scaled; the mode is made again once you stop pressing, which takes a second or two.
  Kept for every game on the computer (`crt.ini` in recomp's own folder), the other recomp ports too.
- **CRT screen**: *Auto* finds the CRT: the screen whose desktop has 576 lines or fewer (480i, say), else the main one.
  Or the main screen, or the second, third or fourth in the order the system lists them.

## The camera's zoom

In the fighting games, hold the left stick's click and press the left shoulder to zoom in on player 1's fighter,
the right shoulder for player 2's (keyboard: hold Left Shift and press Q or E). Each press goes a size up, 1.25x to
2x, then back to the whole picture. With the click held, the d-pad moves the camera; the right stick's click
(keyboard: Left Shift and W) keeps **both fighters** in the picture instead, as close as shows both whole. The zoom is
the window's alone: the game plays the same.

The menu's **Zoom** row (Display page) has these and one more, **By distance**, made for playing: the camera a little
closer than the whole picture as a round starts, a quarter closer than that as the fighters come together, and out to
the whole picture as they part (from four fifths of the way to the ends), with both fighters always in it. The health
bars, the clock and the rest of the game's panel stay where they are and at their size; only the fight is zoomed.
