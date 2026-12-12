# Weighbridge

Weighbridge is a puzzle game about balance. A beam rests on a pivot and has eight slots, four on each side. Each level gives a queue of crates with weights from 1 to 9. The player puts the crates on the beam one at a time, in queue order. A crate pushes its side down with a force equal to its weight times its distance from the pivot. The level is solved when all crates are on the beam and the left total equals the right total.

The source is `games/weighbridge.tl`. The test is `tests/test_game_weighbridge.js`.

## Rules

- The beam has 8 slots. The left slots are at distances 4, 3, 2 and 1 from the pivot. The right slots are at distances 1, 2, 3 and 4.
- The whole queue is visible from the start. The next crate has a yellow edge, and its weight is also shown above the cursor arrow.
- A crate can go on any free slot. The cursor arrow is gray when the selected slot is taken.
- The force of a crate is its weight times its distance. The screen shows the left total and the right total, and the beam tilts toward the heavier side.
- When the last crate is placed and the totals are equal, the level is solved. When the totals differ, a low tone plays and a message says that the beam does not balance and that X takes a crate back.
- X (button B) takes back the last placed crate. This can be repeated until the beam is empty. Each crate taken back adds 1 to the undo count.
- Enter takes all crates back. Each of them counts as one undo.
- A solved level gives 10 points times the level number, minus 1 point per undo, with a minimum of 1 point.
- Level 1 has 3 crates, level 2 has 4, level 3 has 5, and every later level has 6. The largest weight grows from 4 in level 1 to 9 in level 10. From level 8 the smallest weight grows as well, up to 5 in level 14.

## Controls

The prompts on the screen name the keyboard keys Z and X. The on-screen buttons of the page call them A and B.

| Key | On the title screen | During a level | On the solved screen |
|---|---|---|---|
| Left, Right | | Move the cursor. It wraps around at the ends. | |
| Z or Space (button A) | Start a game | Place the next crate on the selected slot | Go to the next level |
| X (button B) | Quit to the shell | Take the last crate back | Quit to the shell |
| Enter | | Restart the level | |
| Esc | Quit (handled by the OS) | Quit (handled by the OS) | Quit (handled by the OS) |

## How the code is organised

The game is one Tally file with no structures, so the state is kept in global variables and parallel arrays. `crate_w[]` holds the weights in queue order, `slot_w[8]` holds the weight on each slot (0 for a free slot), and `put_slot[]` records the slot the player chose for each crate, which is what undo needs. `main` runs one loop per frame. It reads the buttons with `keys()`, compares them with the buttons of the frame before, and acts only on buttons that just went down. The variable `state` selects the title screen (0), the level (1) or the solved screen (2). `weigh` adds up `left_total` and `right_total` and sets `tilt`. `place_crate` and `take_back` change the beam and then call `draw_all`, which redraws the whole screen. A cursor move calls only `draw_cursor`, which redraws the strip above the beam. Nothing is drawn in a frame where nothing changed. `make_level` builds a level that can be solved. It shuffles the slot numbers 0 to 7, gives the first `ncrates` slots to the crates in queue order, picks a random weight for each crate with `rand()`, and repeats all of this until the left total equals the right total. The slots it used are kept in `sol_slot[]` as one known solution. Because the slots are shuffled, the queue order is random with respect to the positions. When the player presses Z on the title screen, the game mixes the tick count into the random seed, so games started at different times get different levels.

## Globals read by the test

Besides `score`, `level`, `state`, `solved`, `placed`, `ncrates`, `cursor`, `crate_w[]`, `slot_w[]` and `sol_slot[]`, the test reads `undos` (crates taken back in this level), `left_total` and `right_total` (the two force totals).
