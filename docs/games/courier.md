# Tin Courier

Tin Courier is a programming puzzle. A robot stands on a grid of 9 by 8 cells. The player writes a short list of commands, then runs the list and watches the robot follow it. In some levels the robot must reach a flag. In the other levels it must pick up every parcel. Each level has a limit on the number of lines in the list. A shorter list earns more stars. The game has 14 levels, and each level teaches one idea.

The source is `games/courier.tl`. The test is `tests/test_game_courier.js`. The shell command is `run courier`.

## Rules

### The grid

- A cell is floor, wall, the flag or a parcel. The robot has a position and a heading (up, right, down or left).
- The cells outside the grid count as walls.
- A level has either one flag or one or more parcels. The robot picks up a parcel when it moves onto its cell.

### The commands

The list holds one command per line. There are 9 kinds of command. The number is the value stored in `prog[]`.

| Kind | Command | Effect |
|---|---|---|
| 0 | `FORWARD` | The robot moves one cell ahead. If the cell ahead is a wall, the robot does not move and the run fails. |
| 1 | `LEFT` | The robot turns a quarter turn to the left. It stays on its cell. |
| 2 | `RIGHT` | The robot turns a quarter turn to the right. It stays on its cell. |
| 3 to 6 | `REPEAT 2` to `REPEAT 5` | Starts a block. The lines from here to the matching `END` run 2, 3, 4 or 5 times. |
| 7 | `IF WALL` | Starts a block. If a wall is ahead of the robot, the lines up to the matching `END` run once. If no wall is ahead, the run goes on after the matching `END`. There is no "else" part. |
| 8 | `END` | Closes the nearest open `REPEAT` or `IF WALL`. |

- Blocks can be put inside other blocks. An `END` always belongs to the nearest block above it that is still open.
- Every line counts toward the limit, and `END` counts too.
- The game runs a list only if every `REPEAT` and `IF WALL` has its `END` and no `END` is left over. The list must have at least one line.

### A run

- A run starts at line 1 with the robot on its start cell. All parcels are back in place.
- Each executed line is one step. A `REPEAT` line is one step when the run enters it. Each `IF WALL` test is one step. Each `END` that the run reaches is one step. When an `IF WALL` finds no wall, the run jumps past its `END`, and that `END` is not a step.
- At the `END` of a `REPEAT` the game takes 1 from the number of rounds left. If rounds are left, the run goes back to the line after the `REPEAT`. The `END` of an `IF WALL` does nothing.
- The goal is checked after every step. The run stops as soon as the robot stands on the flag, or as soon as no parcel is left. Lines after that point do not run.
- The run fails in three cases. The robot drives `FORWARD` into a wall. The list ends before the goal is met. The battery is empty, which happens after 300 steps.
- After each step the game checks the wall first, then the goal, then the end of the list, then the battery.
- A failed run is the lose state. The screen says why the run failed. The robot goes back to its start cell, and the player edits the same list again. There is no limit on the number of runs.

### Rating

Each level stores the smallest number of lines that can solve it. The screen shows this number as `BEST`. A list with at most `BEST` lines earns 3 stars. A list with one line more earns 2 stars. A longer list within the limit earns 1 star. The game keeps the best rating of each level until the program ends. After the last level an end screen shows the stars of every level and the total out of 42.

### The levels

| Level | Name | Idea | Goal | Limit | Best |
|---|---|---|---|---|---|
| 1 | Go forward | `FORWARD` | Flag | 5 | 3 |
| 2 | Turn right | `RIGHT` | Flag | 7 | 5 |
| 3 | Left and right | `LEFT` and `RIGHT` in one path | Flag | 9 | 7 |
| 4 | Repeat | A first `REPEAT` | Flag | 4 | 3 |
| 5 | Long road | Two commands in a `REPEAT` | Flag | 6 | 4 |
| 6 | Stairs | Turns inside a `REPEAT` | Flag | 8 | 6 |
| 7 | Parcels | The parcel goal | Parcels | 7 | 5 |
| 8 | Round the block | A `REPEAT` inside a `REPEAT` | Parcels | 8 | 6 |
| 9 | If wall | A first `IF WALL` inside a `REPEAT` | Flag | 6 | 6 |
| 10 | Uneven stairs | An `IF WALL` with three commands | Flag | 10 | 8 |
| 11 | Spiral | An `IF WALL` inside two `REPEAT` blocks | Flag | 10 | 8 |
| 12 | Ring road | Following a wall with sides of different lengths | Parcels | 9 | 8 |
| 13 | Double step | A wall test on every second cell | Flag | 8 | 7 |
| 14 | The long way | Commands before and after the wall test | Flag | 10 | 9 |

From level 4 on, the limit is too small for a list of plain commands, so the list needs a block. Levels 10 to 14 cannot be solved within the limit without `IF WALL`. Level 9 can also be solved with a `REPEAT` alone. The test proves these three statements with a search.

## Controls

| Key | Title screen | Editor | Run | Failed run | Solved level | End screen |
|---|---|---|---|---|---|---|
| Up, Down | | Move the cursor through the list rows | | | | |
| Left, Right | Pick the start level | Change the line under the cursor to the previous or next kind | | | | |
| Z or Space | Start the level | Add a `FORWARD` line below the cursor row. On the `TITLE SCREEN` row it goes to the title screen. | Run one line and stay in single-step mode | Back to the editor | Next level | Title screen |
| X | Quit to the shell | Delete the line under the cursor | Stop the run and go back to the editor | Back to the editor | Edit the same list again | |
| Enter | Start the level | Check the list and get a run ready | Let the run go on by itself | Title screen | Title screen | Title screen |
| Esc | Quit (handled by the OS) | Quit (handled by the OS) | Quit (handled by the OS) | Quit (handled by the OS) | Quit (handled by the OS) | Quit (handled by the OS) |

The list has two extra rows. The `START` row is above line 1, so that Z or Space can add a line at the top. The `TITLE SCREEN` row is below the last line. Left and Right walk through the kinds in the order of the table above and wrap around at both ends.

After Enter in the editor the run is ready and waits in single-step mode. The first line is marked. Enter again lets the run go on by itself. A `FORWARD`, `LEFT` or `RIGHT` step then takes 13 frames, and every other step takes 6 frames. Z or Space runs one line and waits for the next key. Each step plays a short tone, and the line that runs next is marked in yellow. The line where a run failed is marked in red.

The run screen has no key of its own for the title screen. X stops the run, and the editor then offers the `TITLE SCREEN` row.

## How the code is organised

The game is one Tally file. The state is kept in global variables. `state` selects the title screen (0), the editor (1), the run (2), the failed run (3), the solved level (4) or the end screen (5). `main` runs one loop per frame. It reads the buttons with `keys()`, compares them with the buttons of the frame before, and acts only on buttons that just went down.

The levels are data. `maps[]` holds 8 strings of 9 characters for each level. In these strings `#` is a wall, `.` is floor, `F` is the flag, `p` is a parcel, and `^`, `>`, `v` or `<` is the robot with its heading. `lv_limit[]` holds the line limits, `lv_best[]` the smallest line counts, `lv_name[]` the names and `lv_hint[]` the one-line hints. `load_level` copies the map of the current level into `grid[]` and sets the robot. It runs again before every edit, which puts the parcels back.

`check_blocks` pairs every block start with its `END` and stores the partner line in `match[]`. `do_step` runs the line at `pc`. It uses `match[]` for the jumps and `count[]` for the rounds that a `REPEAT` still has to run. Then it checks the wall, the goal, the end of the list and the battery, in this order. `level_solved` works out the stars.

The screen is drawn with `rect` and `text`. `draw_level` draws the whole level screen and runs only when the player enters the editor. A cursor move redraws two list rows. A change to the list redraws the list. A step of a run redraws at most two grid cells, two list rows and the battery number.

## Globals read by the test

| Global | Meaning |
|---|---|
| `nlevels`, `maps[]`, `lv_limit[]`, `lv_best[]` | The level table, as described above. The test reads the map strings through the addresses in `maps[]`. |
| `state`, `level` | The screen and the level number (from 1). |
| `prog[]`, `nprog`, `cursor` | The list, its length, and the cursor row (0 is `START`, 1 to `nprog` are lines, `nprog + 1` is `TITLE SCREEN`). |
| `msg` | The editor message. 0 means none, 1 means the list is full, 2 means an `END` is missing or left over, 3 means the list is empty. |
| `rx`, `ry`, `rdir`, `parcels_left` | The robot column, row and heading (0 up, 1 right, 2 down, 3 left), and the parcels still on the grid. |
| `pc`, `steps`, `stepmode` | The index of the next line, the steps of this run, and 1 while the run is in single-step mode. |
| `fail` | The reason the last run failed. 1 means a wall, 2 means the list ended, 3 means the battery is empty. |
| `last_stars`, `stars[]`, `solved_count`, `total_stars` | The stars of the latest solved run, the best stars per level, the number of solved runs, and the total shown on the end screen. |

The test holds its own JavaScript model of the rules above. It reads the levels from machine memory and searches for a shortest list for each level. This proves that every level can be solved within its limit and that every value in `lv_best[]` is the smallest possible. The test then types the found lists with key presses and checks that the game marks all 14 levels as solved with 3 stars. It also runs 120 changed and random lists in the game and compares the result, the robot position and the step count with the model.
