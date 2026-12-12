# Emberdeep

Emberdeep is a turn-based dungeon crawler. The player carries an ember down eight floors of cold cellars and lights the hearth on the last floor. Every floor is built from a seed number and the floor number. The player chooses the seed on the title screen, and the same seed with the same key presses always gives the same game.

The source is `games/emberdeep.tl`. The test is `tests/test_game_emberdeep.js`. The shell command is `run emberdeep`.

## Rules

- A floor is a map of 30 by 17 cells. It has six rooms joined by corridors, one stairs cell, items and creatures. The screen shows the seed, the floor number, the hit points (HP), the gold, the bells and the score.
- The game is turn-based. Nothing moves until the player acts. A step, a strike, a wait and a bell ring each use one turn. After the player's action every creature takes its turn. A step into a wall uses no turn.
- The player sees floor cells up to 6 cells away when no wall is in the line between. A wall is seen when it touches a floor cell that is seen. Cells in view are drawn bright. Cells seen before are drawn dim, and creatures on them are not drawn. Cells never seen are black.
- The player starts with 12 HP and has one life. A step into a creature strikes it for 2 HP.
- A step onto the green stairs goes down one floor at once. HP, gold and bells are kept. On floor 8 the stairs cell is the yellow hearth. A step onto the hearth adds 20 gold and wins the game.
- The score is the floor number plus the gold.
- When HP reaches 0 the game is over. The lose screen and the win screen show the floor, the gold, the score and the seed. Z or Space returns to the title screen from both.

### Creatures

Floor `d` has `2 + d` creatures. Each one is one of four kinds, chosen at random. A creature attacks when its move would take it onto the player's cell. Creatures walk only on plain floor, so they never stand on the stairs.

| Kind | HP | Damage | Movement rule |
|---|---|---|---|
| Moth | 2 | 1 | Every turn it picks one of the four directions at random and steps there if the cell is free. |
| Rat | 4 | 2 | It acts only on turns when its cell is in the player's view. Then it steps toward the player. Out of view it stands still. |
| Slug | 6 | 3 | It steps toward the player on even turns only. It does not need to see the player. |
| Husk | 4 | 2 | It sleeps and stands still until the player is on one of the 8 cells around it, or strikes it. From the next turn on it steps toward the player every turn. A woken husk has yellow eyes. |

A creature that steps toward the player tries the axis with the larger distance first and the other axis second. It does not search for a path, so walls can stop it.

### Items

The player takes an item by stepping onto its cell.

| Item | Effect |
|---|---|
| Gold | Adds the floor number to the gold. |
| Bread | Heals 4 HP, up to 12. Bread stays on the floor when the player has 12 HP. |
| Flare | Marks every cell of the floor as seen, so the whole map is drawn. |
| Bell | The player carries it. Z or Space rings one bell. The creatures then miss 5 turns, starting with the turn of the ring. The top row shows the stunned turns that are left. |

## Controls

| Key | On the title screen | During play | On the win or lose screen |
|---|---|---|---|
| Left, Right | Change the seed by 1 | Move or strike | |
| Up, Down | Change the seed by 10 | Move or strike | |
| Z or Space | Start the game | Ring a bell | Return to the title |
| X | Quit to the shell | Wait one turn | |
| Enter | Pick a seed from the clock | | |
| Esc | Quit (handled by the OS) | Quit (handled by the OS) | Quit (handled by the OS) |

The seed runs from 0 to 999 and wraps around. An arrow key that is held repeats after 16 frames, then every 4 frames.

## How the code is organised

The game is one Tally file. The state is kept in global variables. The per-cell arrays `map`, `item`, `occ`, `seen`, `vis` and `shown` hold one byte per cell, row by row, and the code reads and writes them with `peek` and `poke`. The creatures are in the parallel arrays `cr_kind`, `cr_x`, `cr_y`, `cr_hp` and `cr_awake`.

`rnd(n)` is a linear congruential generator with its state in the global `rng`. The game does not call the kernel's `rand`, because the kernel mixes the start time into its seed.

`gen_floor(s, d)` builds floor `d` of seed `s`. It first sets `rng` from `s` and `d` only, so a floor does not depend on the floors before it. It splits the map into 3 by 2 sectors and cuts one room into each sector. Then `tunnel` cuts corridors that join the rooms in the fixed order 0, 1, 2, 5, 4, 3, so all six rooms are connected. Two more corridors are added at random. The player and the stairs are put in two different rooms. This is why the stairs can always be reached. The stairs are never on the edge of their room, so they do not cut off any other cell. Items and creatures are put on random plain floor cells, and creatures start at least 6 steps from the player. `rng` keeps running during play for the moths, so the creature moves on a floor depend only on the seed, the floor number and the player's actions on that floor.

`look` works out `vis[]` with a straight line test (`los`) for each floor cell near the player and marks those cells in `seen[]`. `cell_code` gives each cell a picture number from its tile, the thing on it and whether it is in view. `refresh` compares that number with `shown[]` and calls `draw_cell` only for cells that changed, so a turn redraws few cells. `draw_cell` and `draw_top` draw with `rect` only.

`main` runs one loop per frame. It reads the buttons with `keys()` and acts on buttons that just went down. `title_keys` handles the title screen. `play_keys` handles one turn: `step` or `ring` for the player, then `look`, `creatures`, `refresh` and `hud`. `step` also calls `pickup` and handles the stairs. `creatures` applies the rule of each kind and uses `chase` and `cr_go` to move or attack. The variable `state` selects the title screen (0), play (1), the lose screen (2) or the win screen (3).

## Speed

The page gives the CPU 500,000 instructions per frame. The title screen takes about 300,000 instructions in the one frame that draws it. A turn takes about 67,000 instructions on average and at most about 125,000. A new floor takes about 135,000, the win or lose screen about 180,000, and a flare about 250,000, because a flare redraws the whole map.

## Globals read by the test

`state`, `seed`, `depth`, `hp`, `gold`, `bells`, `score`, `turn` (turns used in this game), `stun` (turns the creatures still miss), `px`, `py` (player cell), `stx`, `sty` (stairs cell), `ncr` (creatures made on this floor), `cr_kind[]`, `cr_x[]`, `cr_y[]`, `cr_hp[]` (0 or less for a destroyed creature), `cr_awake[]`, and the byte arrays `map[]` (0 wall, 1 floor, 2 stairs), `item[]` (0 none, 1 gold, 2 bread, 3 flare, 4 bell), `occ[]` (0, or 1 plus the index of the creature on the cell), `seen[]` and `vis[]`.

## How the test checks the generator

The test builds a second program from the game source. It replaces only the function `main` with a loop that calls `gen_floor(seed, depth)` and waits one tick per floor. This program runs under the real kernel on the emulated CPU. The test reads each map from memory and runs its own flood fill from the player's start cell. It does this for 400 seeds and floors 1 to 5. In the bot games of the real game, the test also checks that every floor the bot enters is equal to the floor that the second program made for the same seed and floor number.
