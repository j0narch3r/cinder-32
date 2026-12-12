# Beacon Night

Beacon Night is a strategy game with two phases. In the day the player sees a sea map with rocks and places 5 beacons on it. In the night 8 boats cross the map from left to right. The rocks are hidden in the dark, and a boat avoids a rock only when it stands on a lit cell. The player wins a round when at least 5 boats arrive. Each new round has more rocks.

The game is written in Tally (`games/beacon.tl`) and runs as machine code under Hearth. Start it from the shell with `run beacon`.

## Rules

- The map has 14 columns and 8 rows of sea cells. Some cells hold rocks. Round 1 has 14 rocks. Each later round has 2 more, up to 34.
- The first and the last column never hold rocks. Every rock has a free cell directly above or below it, so no column is fully blocked.
- In the day the player places up to 5 beacons on free sea cells. A beacon lights every cell that is at most 2 steps away, counted along rows and columns. Lit cells are drawn in a lighter blue.
- Enter starts the night once at least one beacon is placed.
- In the night 8 boats start one after another in column 0, each in a random row. A new boat starts every 3 steps. A step takes 20 frames.
- Each step a boat moves one column to the right. A boat in the last column leaves the map and has arrived.
- A boat on a dark cell sails straight ahead. If the cell ahead holds a rock, the boat is lost. The game marks the cell with a red cross.
- A boat on a lit cell that has a rock ahead steers one row up or down while it moves one column right. It takes the row that is free. If both rows are free, it takes the lit one, and it goes up if that does not decide it.
- If both rows are blocked, the boat waits one step. A boat that waits 3 steps in a row is lost. The map rule above means that this case does not happen on a normal map.
- Rocks on dark cells are not drawn in the night. Rocks on lit cells are drawn.
- The player has 2 flares per night. A flare makes the whole map count as lit for the next 3 steps. Only one flare burns at a time.
- Each boat that arrives gives 10 points. The score is kept from round to round.
- When all 8 boats have arrived or are lost, the night ends and the whole map is shown. With 5 or more arrivals the round is won and the next round starts. With fewer the game is over, and the screen shows the score and the best score.

## Controls

| Key | Title screen | Day | Night | Round result | Game over |
|---|---|---|---|---|---|
| Arrow keys | | Move the cursor one cell. A held key repeats. | | | |
| Z or Space (button A) | Start the game | Place a beacon on the cursor cell | Fire a flare | Start the next round | Start a new game |
| X (button B) | Quit to the shell | Remove the beacon on the cursor cell | | | Quit to the shell |
| Enter | | Start the night | | | |
| Esc | Quit to the shell (handled by the OS) | Same | Same | Same | Same |

## How the code is organised

The game state is in global variables and parallel arrays, because Tally has no structures. The map uses four arrays of 112 words with the index `row * 14 + col`: `rock`, `beacon`, `lit` and `wreck_at`. The boats use `boat_col`, `boat_row`, `boat_on` and `boat_wait` with one entry per boat. `main` reads the buttons once per frame, finds the buttons that were pressed in this frame, adds a repeat for a held arrow key, and calls the handler for the current `state` (0 title, 1 day, 2 night, 3 round result, 4 game over). `day_input` moves the cursor and places or removes beacons. `relight` builds `lit` again from all beacons and redraws only the cells within 2 steps of the changed beacon. `night_tick` counts frames and calls `night_step` every 20 frames. `night_step` erases the boats, calls `move_boat` for each one, starts a new boat, and draws the boats again. `draw_cell` is the only function that draws a map cell, and it decides from `state`, `lit` and `flare_steps` whether the cell is shown as lit and whether its rock is visible. The whole map is redrawn only when a phase starts or ends and when a flare starts or ends. `put_val` redraws one number in the status area when its value changes. The test also reads two globals that the brief did not name. They are `beacon` (1 if the cell holds a beacon) and `best` (the best score since the program started).
