# Tidewalker

Tidewalker is an action game about collecting shells on a beach. The screen shows the beach from the side. A dune with a basket is on the left, and the sand slopes down to the sea on the right. The sea moves in and out in waves. Each wave reaches a different point on the sand, and later waves are faster and reach further. The player walks down the beach to pick up shells and must carry them back to the basket before the water arrives.

## Rules

- Shells appear on the sand. A shell is worth 10 to 50 points. Shells further right are worth more, because the water covers them for a longer time.
- The player picks up a shell by walking over it. A shell under water cannot be picked up. It is drawn in a dull color.
- The player can carry at most 3 shells.
- The points of the carried shells are added to the score when the player reaches the basket.
- If the water line reaches the player, the player loses one life and all carried shells, and starts again on the dune.
- The player has 3 lives. The game ends when no lives are left.
- Running is twice as fast as walking. Running uses the stamina bar. The bar refills when the player does not run. An empty bar must refill to one third before the player can run again.
- The tide gauge is the strip below the top line. The white mark and the blue part show how far the current wave will reach. The gauge changes while the sea is still out, so the player can plan the next trip.
- The game over screen shows the final score and the best score of the session.

## Controls

| Key | Button | Effect |
|---|---|---|
| Left arrow, Right arrow | Left, Right | Walk |
| Z or Space | A | Hold to run. Start the game on the title screen. Play again on the game over screen. |
| X | B | Quit to the shell on the game over screen |
| Esc | Esc | End the program at any time (handled by the operating system) |

## How the code is organised

The game is one Tally file, `games/tidewalker.tl`, and uses only `lib/lib.tl`. The function `main` runs one loop per frame and reads the global `state` (0 title, 1 playing, 2 game over) to choose what to do. During play, `play_frame` calls `tide_step` to move the water line, moves the player, checks shell pickup, banking and the sweep, and then draws. The water position is kept as a fixed-point number (`wx16`, pixels times 16) so that slow waves are possible. `new_wave` chooses the reach and speed of each wave from the wave number. Drawing is incremental. `draw_scene` draws the whole beach only at the start of a game and after a sweep. In a normal frame, `draw_water` draws only the rows of water that changed, and the game erases and redraws the player, the shells and the stamina bar with small rectangles. Shells are stored in the parallel arrays `shell_x` and `shell_on`. The test in `tests/test_game_tidewalker.js` reads the globals `score`, `lives`, `state`, `banks`, `player_x`, `water_x`, `carry`, `reach`, `wave`, `best`, `shell_x` and `shell_on`.
