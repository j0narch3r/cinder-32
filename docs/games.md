# The games

The program store holds seven games. Each game is written in Tally, compiled by `src/compiler.js`, assembled by `src/asm.js` and started from the Hearth shell with `run NAME`. The games use only the system calls in `docs/os.md`. The emulator contains no game code.

| Program | Game | Kind | Source | Rules |
|---|---|---|---|---|
| `tidewalker` | Tidewalker | Action | `games/tidewalker.tl` | [games/tidewalker.md](games/tidewalker.md) |
| `weighbridge` | Weighbridge | Puzzle | `games/weighbridge.tl` | [games/weighbridge.md](games/weighbridge.md) |
| `beacon` | Beacon Night | Two-phase strategy | `games/beacon.tl` | [games/beacon.md](games/beacon.md) |
| `lostmem` | Lost in Memory | Text adventure | `games/lostmem.tl` | [games/lostmem.md](games/lostmem.md) |
| `emberdeep` | Emberdeep | Turn-based dungeon crawler | `games/emberdeep.tl` | [games/emberdeep.md](games/emberdeep.md) |
| `hauler` | Cinder Hauler | Cargo lander | `games/hauler.tl` | [games/hauler.md](games/hauler.md) |
| `courier` | Tin Courier | Programming puzzle | `games/courier.tl` | [games/courier.md](games/courier.md) |

## Short rules

**Tidewalker.** You collect shells on a beach while the tide moves in and out. Shells further out are worth more. You can carry three shells. Points count only when you bring the shells back to the basket on the dune. If the water reaches you, you lose a life and the shells you carry.

**Weighbridge.** A beam rests on a pivot and has four slots on each side. You place a queue of numbered crates on the slots one at a time. The turning force of a crate is its weight times its distance from the pivot. The level is solved when all crates are placed and both sides have the same total.

**Beacon Night.** By day you place five beacons on a sea map with rocks. Each beacon lights the cells within two steps. At night eight boats cross the map from left to right. A boat on a lit cell steers around rocks. A boat in the dark sails straight and is wrecked if it meets a rock. You can fire two flares that light the whole map for a short time. You win the round if five boats arrive.

**Lost in Memory.** You are a small program that is lost in the memory of this machine. You type commands such as `e`, `look`, `take pop` and `hint`. The 20 rooms are the real parts of the machine, from the vectors at address 0 to the last byte at 0xFFFFF, and the numbers in the room texts are read from the real memory and devices while you play. You collect five instructions (`POP`, `STW`, `WAIT`, `COPY`, `SYS`) by solving six puzzles that follow the real rules of the machine. You win when you run `SYS 0`, which is the `exit` system call. You lose when your 150 moves run out, or when you repeat an action that the game has warned would cause a CPU fault or a `HALT`.

**Emberdeep.** You carry an ember down eight floors and light the hearth on floor 8. Each floor is built from a seed number and the floor number, so the same seed always gives the same floors. You see only the cells in view, and cells you saw before are drawn dim. Each step is one turn for you and for every creature. A moth moves at random, a rat hunts while you can see it, a slug moves every second turn, and a husk sleeps until you stand next to it. Gold adds to the score, bread heals, a flare shows the floor and a bell makes the creatures miss 5 turns. You have 12 hit points and one life. The score is the floor number plus the gold.

**Cinder Hauler.** You fly a craft with gravity, a main engine and seven tilt steps. You pick up a crate by landing on the orange pad and deliver it by landing on the green pad. A landing counts only when the whole craft is over one pad, the craft is upright, and the fall speed and the sideways speed are under the limits. Any other touch is a crash. Fuel is limited, and a crate makes the craft heavier. There are six levels. Wind starts in level 3 and moving blocks start in level 4. You have three craft.

**Tin Courier.** You write a list of up to 10 lines for a robot on a grid. The commands are FORWARD, LEFT, RIGHT, REPEAT 2 to REPEAT 5, IF WALL and END. You can watch the list run or run it one line at a time. A level is solved when the robot reaches the flag or has picked up every parcel. FORWARD into a wall ends the run. Each of the 14 levels has a line limit, and a shorter list earns more stars.

## Controls shared by all games

| Key | Button |
|---|---|
| Arrow keys | Move, or pick a value |
| Z or Space | Button A |
| X | Button B |
| Enter | Enter |
| Esc | Stop the game and return to the shell (handled by the operating system) |

The prompts on the screen name the keyboard keys Z and X. The on-screen buttons of the page call them A and B. Lost in Memory is played by typing words and pressing Enter.

## How the games are tested

Each game has a test file `tests/test_game_NAME.js`. The test boots the real kernel with the game, presses buttons through the keyboard device, and reads game variables from machine memory to check the result. The test never writes to machine memory. Each test runs several thousand frames and checks that no CPU fault happened and that a scoring event was reached.

The four later games have these extra checks.

| Game | Extra checks |
|---|---|
| Lost in Memory | A typed walkthrough solves the six puzzles and reaches the win screen. About 90 wrong and nonsense lines each get a fitting reply with no CPU fault. The live numbers in the replies are compared with the machine: the four vectors, the tick count, the button mask, the store directory and the return address on the stack. All four ways to lose are played. |
| Emberdeep | A second program built from the game source with only `main` replaced runs the real floor generator for 400 seeds and floors 1 to 5. The test reads each map from memory and flood fills it from the start cell to the stairs. A bot plays the real game, goes down at least 3 floors on three seeds and wins on one, and each floor it enters must equal the generator program's floor. The same seed and keys replay exactly. |
| Cinder Hauler | A pilot in the test reads position, speed, tilt and fuel from memory and presses buttons. It lands, scores and wins all 6 levels. Six kinds of crash are each counted as a crash. An empty tank stops the engine. The same buttons replay the same flight. |
| Tin Courier | The test reads all 14 levels from memory and searches for a shortest list for each level within its line limit. The length it finds must equal the best count stored in the game. The found lists are entered with key presses and clear all 14 levels. 120 other lists are run in the game and in the test's own model, and the results must match. |
