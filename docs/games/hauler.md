# Cinder Hauler

Cinder Hauler is a cargo lander game. The screen shows a rocky moon from the side. The player flies a small craft with one engine. Gravity pulls the craft down, and the engine pushes it in the direction of its tilt. Each level has three pads. The craft starts on the gray base pad, picks up a crate on the orange cargo pad and puts it down on the green target pad. A landing counts only when it is slow and upright. Every other touch is a crash. The game has 6 levels with fixed ground. Later levels add wind and moving blocks.

The source is `games/hauler.tl`. The test is `tests/test_game_hauler.js`. The shell command is `run hauler`.

## Rules

- The craft carries one crate at a time. A landing on the cargo pad picks up a crate if the craft is empty. A landing on the target pad puts the crate down. The pad to fly to next blinks.
- The squares below the cargo pad are the crates that wait. The target pad has one slot per crate, and a slot is filled when its crate arrives. The level is clear when every slot is filled.
- A landing needs four things at the moment of the touch. The whole craft is over one pad. The tilt is 0. The fall speed is at most 160. The sideways speed is at most 96 in either direction.
- The craft crashes when it touches the ground, the side of a hill, a moving block, or the left, right or top edge of the play area. It also crashes on a pad when one of the four landing conditions fails. The screen then shows the reason in one sentence.
- After a landing the engine stays off until the player lets go of the engine button and presses it again.
- Each frame of thrust uses 1 unit of fuel. With no fuel the engine does nothing. A craft that stands on a pad with no fuel, while crates are left, is lost in the same way as in a crash.
- The player has 3 craft. A crash costs one craft. The next craft starts on the base pad with full fuel. A crate that was on board goes back to the cargo pad. Crates on the target pad stay there. The game is over when no craft is left.
- A crate on board makes the craft heavier. The engine push is then 9 in place of 12.
- The game is won when level 6 is clear. The game over box and the win box show the score. Z or Space goes back to the title from both, and X returns to the shell.

### Score

| Event | Points |
|---|---|
| A crate is put down on the target pad | 100 |
| A level is clear | the fuel left divided by 4, rounded down |
| Level 6 is clear | 250 for each craft left |

### The numbers of the flight

Tally has only 32-bit whole numbers, so the game uses fixed-point values. One pixel is 256 units. Positions are in units, and speeds are in units per frame. The game runs at 60 frames per second. All of these values are named constants at the top of `games/hauler.tl`.

| Constant | Value | Meaning |
|---|---|---|
| `FP` | 256 | Units per pixel |
| `GRAVITY` | 4 | Added to the fall speed on every frame of flight |
| `THRUST` | 12 | Engine push per frame for an empty craft |
| `THRUST_LOADED` | 9 | Engine push per frame for a craft with a crate |
| `LAND_VY` | 160 | Largest fall speed for a landing |
| `LAND_VX` | 96 | Largest sideways speed for a landing |
| `MAX_TILT` | 3 | The tilt goes from -3 (left) to 3 (right) in steps of about 15 degrees |
| `SPEED_DIV` | 16 | The status line shows a speed divided by 16 and rounded up |
| `LOW_FUEL` | 100 | Below this value the fuel number is red and a beep sounds |

There is no sine function. The direction of the engine push comes from a table with one entry per tilt. Each entry is the sideways part and the upward part of a push of 16. The game multiplies the entry by the engine push and divides by 16, rounding toward zero.

| Tilt | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Table entry (sideways, up) | 0, 16 | 4, 15 | 8, 14 | 11, 11 |
| Empty craft, push 12 | 0, 12 | 3, 11 | 6, 10 | 8, 8 |
| Craft with a crate, push 9 | 0, 9 | 2, 8 | 4, 7 | 6, 6 |

A negative tilt gives the same values with the sideways part to the left.

On each frame of flight the game does these steps in this order. It reads the buttons and turns the craft. If the engine fires, it adds the push to the speed and takes 1 unit of fuel. It adds `GRAVITY` to the fall speed. On every second frame it adds the wind value to the sideways speed. It adds the speed to the position. Then it moves the blocks and checks what the craft touches. Nothing in the flight uses random numbers, so the same buttons on the same frames always give the same flight.

### The status lines

The first line shows the level, the score, the number of craft and the wind. The wind is shown as an arrow and a number, for example `2>` for a push of 2 to the right. Calm air shows 0.

The second line shows the fuel and the three values that decide a landing. `FALL` is the fall speed divided by 16. It is green from 0 to 10, red above 10 and gray with a minus sign when the craft rises. `SIDE` is the sideways speed divided by 16, with an arrow for the direction. It is green up to 6 and red above. `TILT` is green at 0 and red otherwise, for example `L2` for two steps to the left. A touch-down on a pad is a landing when all three are green.

### Levels

| Level | Crates | Fuel | Wind | Moving blocks |
|---|---|---|---|---|
| 1 | 1 | 600 | calm | none |
| 2 | 1 | 700 | calm | none. A ridge stands between the pads. |
| 3 | 2 | 1300 | 1 to the right | none |
| 4 | 2 | 1100 | calm | one block that moves sideways over the middle hill |
| 5 | 2 | 1600 | 2 to the left | one block that moves up and down |
| 6 | 3 | 2600 | 2, and it turns around every 300 frames | one block that moves sideways and one that moves up and down |

The ground of a level is a table of 30 heights, one for each column of 8 pixels. A block moves forward and back on a straight path. Its place depends only on the number of frames since the craft was put on the base pad.

## Controls

| Key | On the title screen | During a level | On the level clear box | On the game over box and the win box |
|---|---|---|---|---|
| Left arrow, Right arrow | | Tilt the craft by one step. A held key turns again after a short wait. | | |
| Z, Space or Up arrow | Z or Space starts a game | Fire the engine while the key is held | Z or Space starts the next level | Z or Space goes to the title screen |
| X | Quit to the shell | | | Quit to the shell |
| Enter | Start a game | | Start the next level | Go to the title screen |
| Esc | Quit (handled by the OS) | Quit (handled by the OS) | Quit (handled by the OS) | Quit (handled by the OS) |

## Sound

| Event | Sound |
|---|---|
| The engine fires | A 72 hertz tone of 100 milliseconds. It starts again every 5 frames while the engine fires. |
| A landing | Three rising notes (330, 440 and 554 hertz). A pickup adds a fourth note (659 hertz). A delivery adds a fifth (880 hertz). |
| A crash | Twelve short tones between 48 and 110 hertz, one every 3 frames. The quick changes sound like noise. |
| The fuel is below 100 in flight | A 988 hertz beep every 32 frames |

## How the code is organised

The game is one Tally file that uses only `lib/lib.tl`. The state is kept in global variables. `main` runs one loop per frame. It reads the buttons with `keys()`, plays the next note of the landing tune, and then acts on the global `state`, which is 0 on the title screen, 1 in flight, 2 on a pad, 3 in the pause after a crash, 4 on the level clear box, 5 on the game over box and 6 on the win box.

The level data is in four tables. `lvl_ter` holds the ground heights, `lvl_pad` the columns of the three pads, `lvl_set` the crates, the fuel and the wind, and `lvl_ob` the size and the path of the blocks. `load_level` copies the entries of the current level into the working arrays `ter`, `pad_c`, `pad_n` and the `ob_` arrays. `respawn` puts the craft on the base pad and draws the level.

`play_frame` does one frame of play. It calls `turn` for the tilt, applies the engine, gravity and wind, and moves the craft. `ob_step` computes the place of a block from the frame counter `ltime`. `touch` checks the craft box, which is 9 by 9 pixels, against the edges of the play area, the blocks and the ground columns under the craft. It returns 0 for no touch, -1 for a good landing, or one of the `WHY_` constants for a crash. `land` handles the pickup and the delivery. `crash` takes a craft away and starts the pause. `level_clear` adds the bonus and shows the result box.

Drawing is incremental. `draw_level` draws the whole screen once when the craft is put on the base pad. In a normal frame the game erases the craft box at the old place and draws the craft at the new place with a few rectangles. A block is drawn again only when it moved by a pixel. `hud_gauges` remembers the numbers that are on the status line and draws a number again only when it changed. An ordinary frame of flight needs about 5,000 instructions.

## Globals read by the test

| Global | Meaning |
|---|---|
| `state`, `level`, `score`, `lives`, `fuel` | Game state, level number, points, craft left, fuel left |
| `px`, `py` | Left and top edge of the craft box, in units |
| `vx`, `vy` | Speed in units per frame. `vy` is positive when the craft falls. |
| `tilt` | -3 to 3 |
| `carrying`, `waiting`, `delivered`, `ncrates` | Crate on board (0 or 1), crates on the cargo pad, crates on the target pad, crates in the level |
| `landings`, `crashes`, `crash_why` | Counters for this game, and the reason of the last crash |
| `wind`, `ltime`, `burning` | Wind value now, frames since the craft was put on the base pad, 1 in a frame where the engine fired |
| `ter[30]` | Top row of the ground for each column |
| `pad_c[3]`, `pad_n[3]` | First column and number of columns of the base, cargo and target pad |
| `ob_x[2]`, `ob_y[2]`, `ob_w[2]`, `ob_h[2]` | Place and size of each block. `ob_w` is 0 when there is no block. |
| `ob_x0[2]`, `ob_y0[2]`, `ob_axis[2]`, `ob_rng[2]` | Start, direction and length of the path of each block |

The values of `crash_why` are 1 ground, 2 edge of the play area, 3 block, 4 fell too fast on a pad, 5 sideways too fast on a pad, 6 not upright on a pad, 7 only partly over a pad, 8 no fuel on a pad.

The test contains a pilot written in JavaScript. On every frame the pilot reads these globals and decides which buttons to hold. It flies above the ground and above the paths of the blocks, stops over the pad and sinks onto it. The test presses buttons only through the keyboard device and never writes machine memory.
