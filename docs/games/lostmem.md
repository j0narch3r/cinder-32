# Lost in Memory

Lost in Memory is a text adventure. The player is a small program that the kernel has loaded and called. The program is lost in the memory of this machine. The 20 rooms are the real parts of the machine, such as the vectors, the kernel code, the program store, the stack, video memory and the device registers. The goal is to end with exit code 0, so that the shell comes back.

The numbers in the room texts are read from the real memory and the real devices with `peek` and `peekw` while the game runs. The tick count, the button mask, the four vectors, the store directory and the return address on the stack are all live values.

The source is `games/lostmem.tl`. The test is `tests/test_game_lostmem.js`. Start the game from the shell with `run lostmem`.

## Rules

- The player types a command and presses Enter. A command is one verb, or a verb and a noun. Upper and lower case are the same. The words `the`, `a`, `to` and `at` are skipped.
- West is toward lower addresses and east is toward higher addresses. Some rooms also have exits north, south, up or down.
- The things that the player can take are five CINDER-32 instructions: `POP`, `STW`, `WAIT`, `COPY` and `SYS`. The player uses an instruction by typing its name. `WRITE` is another word for `STW`. The `IRET` at the end of the timer handler cannot be taken, and it can be used in that room.
- The game is won when the player runs `SYS 0`. System call 0 is `exit`, and the game ends the story with exit code 0.
- A walk into another room costs 1 move. The player has 150 moves, and the prompt shows the moves that are left. The game warns at 20 moves and at 5 moves.
- There are four ways to lose.
  - The moves run out. In the story the user holds Esc and the kernel ends the program with exit code -1.
  - The player writes to the program store with `STW`. In the story this is CPU fault 4.
  - The player walks east from the last byte of memory. In the story this is CPU fault 3.
  - The player walks into the zero bytes at the end of the kernel area. Opcode 0x00 is `HALT`, so in the story the CPU stops.
- Each of the last three actions gives a warning on the first try. The game is lost when the player repeats the action as the very next command.
- The game tells these faults as a story. It does not perform the bad write or the bad read, so no real CPU fault happens.
- `LOOK`, `EXAMINE`, `INVENTORY`, `HELP` and `HINT` cost no moves. `HINT` gives one hint for the next step.
- The first visit to a room shows the full text. A later visit shows the name, the items and the exits. `LOOK` shows the full text again with fresh live values.

## Controls

The game is played with typed commands. It needs a real keyboard.

| Key or command | Title screen | During the game | Win or lose screen |
|---|---|---|---|
| Enter | Start the game | Send the typed command | Go back to the title |
| Backspace | | Erase the last typed character | |
| Q | | | Leave to the shell (the program returns 0) |
| Up arrow, held down | | Sets bit 0 of the `KEYS` register. One puzzle needs this. | |
| Esc | Return to the shell (handled by the OS) | Same | Same |
| `N` `S` `E` `W` `U` `D`, or `NORTH` and so on, or `GO NORTH` | | Walk | |
| `LOOK` or `L` | | Show the room again | |
| `EXAMINE thing`, `X thing`, `READ thing` | | Describe an instruction | |
| `TAKE thing`, `GET thing` | | Take an instruction | |
| `DROP thing`, `PUSH thing` | | Put an instruction down. Only RAM rooms allow it. At the stack it becomes the top word. | |
| `INVENTORY`, `INV` or `I` | | List the instructions that the player holds | |
| `USE thing`, `RUN thing` | | Run an instruction that the player holds | |
| `POP`, `WRITE`, `WAIT`, `COPY`, `IRET`, `SYS number` | | The same as `USE` with that instruction | |
| `HELP` or `?` | | List the commands | |
| `HINT` | | Give a hint for the next step | |
| `QUIT`, `Q` or `EXIT`, typed twice | | Go back to the title | |

The line buffer keeps 30 characters. More characters on one line are ignored.

## The map

The main line of rooms follows the memory map from low to high addresses.

```
VECTORS - KERNEL CODE - (zero bytes) - STORE HEADER - DIRECTORY - STORED PROGRAMS - LOAD ADDRESS -
          up: SYSTEM CALL TABLE
          down: TIMER HANDLER

- GLOBALS AND STRINGS - FREE RAM - THE STACK - VIDEO MEMORY - UNLISTED MEMORY - DEVICE REGISTERS -
                                                                               north: KEYBOARD DEVICE
                                                                               south: TIMER DEVICE
                                                                               up: SOUND DEVICE
                                                                               down: SERIAL PORT

- FAULT REGISTER - EDGE OF MEMORY - (address 0x100000)
```

The zero bytes between the kernel code and the store header cannot be crossed. The player reaches the four kernel rooms with `WAIT` and leaves them with `IRET`.

## The puzzles and their answers

Each answer follows from `docs/isa.md` and `docs/os.md`.

| No. | Puzzle | Answer | Why it is true of this machine |
|---|---|---|---|
| 1 | `POP` is held at the keyboard device by bit 0 of `KEYS`. | Hold the Up arrow down while pressing Enter on `TAKE POP`. | `KEYS` shows the buttons held down right now, and bit 0 is the Up arrow. The game reads the real register with `peekw(0xF0000)`. |
| 2 | `STW` and `WAIT` lie on the stack, and `WAIT` is under `STW`. | Take them with `POP`, top word first. | `POP` reads the word at `sp`, so the last word pushed comes back first. |
| 3 | The kernel rooms cannot be reached on foot. | Type `WAIT` anywhere outside the kernel. | `WAIT` stops a program until an interrupt is taken. The timer interrupt makes the CPU load `pc` from the word at 0x08, which points to the timer handler in the kernel. |
| 4 | The timer handler has only one exit, and it leads further into the kernel. | Type `IRET` in the timer handler. | `IRET` pops the flags and `pc`, so the program continues where the interrupt found it. |
| 5 | The `SYS` instruction in the stored programs cannot be taken. | Take `COPY` in the kernel code, then type `COPY` at the stored programs. | The store is read-only. A read is allowed, and `COPY` only reads its source. |
| 6 | `SYS` needs the right call number. | `SYS 0`. The system call table room lists all 20 calls. | System call 0 is `exit`. A number of 20 or more, or a negative number, returns -1, and the game shows the value that the real kernel returns for `sys(99)`. |

The shortest solution is 19 moves long: `e e e e e e n`, `take pop` with the Up arrow held, `s w w w`, `pop`, `pop`, `wait`, `u`, `take copy`, `d`, `iret`, `w w w w`, `copy`, `sys 0`.

Some actions are not needed for the solution and act on the real machine. `WRITE` in video memory stores color 9 in the last 6 bytes of video memory, and 6 yellow pixels appear at the bottom right of the screen. `WRITE` at the sound device writes 440 to `SND_FREQ` and then 200 to `SND_DUR`, which plays a tone. `WRITE` at the serial port sends the byte 33 to the host console. `WRITE` in a RAM room adds 1 to the byte at 0x80000. `SYS 5`, `SYS 6`, `SYS 7` and `SYS 14` make the real system call and show the value it returns. `SYS 13` plays a tone.

## The facts in the game and their sources

Every statement about the machine was checked against the files below.

| Statement in the game | Source |
|---|---|
| The first 16 bytes are four vectors: reset 0x00, fault 0x04, timer interrupt 0x08, system call 0x0C. `SYS` loads `pc` from the word at 0x0C. | `docs/isa.md`, Vectors and the `SYS` row. The four values on screen are `peekw(0)`, `peekw(4)`, `peekw(8)` and `peekw(12)`. |
| The kernel holds the reset code, the fault handler, the console and the shell. | `os/boot.asm`, `os/kernel.tl` |
| The end of the kernel area holds zero bytes, and opcode 0x00 is `HALT`. | The kernel has about 10,000 bytes and its area ends at 0xFFFF. `src/cpu.js` `reset()` fills memory with 0. The room shows `peekw(0xFFFC)`. `docs/isa.md` lists opcode 0x00. |
| The shell waits inside its run command while a program runs. With the autorun word set, no shell is waiting and the kernel halts the CPU when the program ends. | `os/kernel.tl`, `prog_run`, `shell_exec` and `kmain`. The game picks the sentence from `peekw(0x10008)`. |
| The timer handler adds 1 to the kernel's tick count. While a program runs it reads `KEYS` and ends the program with exit code -1 if Esc (bit 7) is held. | `os/boot.asm`, `k_irq`. The count on screen is the result of the `ticks` system call. |
| The CPU clears IE when it takes an interrupt. `IRET` pops the flags and `pc`. | `docs/isa.md`, Interrupts and faults |
| `SYS n` puts n in `r0`. Arguments are in `r1` to `r5`, and the result is in `r0`. The kernel compares n with 20 as unsigned numbers and returns -1 when n is not lower. | `docs/os.md`, System calls. `os/boot.asm`, `k_sys` (`CMP r0, NSYS` and `JHS`). |
| The names and numbers of the 20 system calls. | `docs/os.md`, System calls |
| The store begins with the bytes `HSTR`. The word at 0x10004 is the number of programs. The word at 0x10008 is the autorun word, and 0 starts the shell. | `docs/os.md`, The program store. The room shows the live bytes and words. |
| A directory entry has 32 bytes: 16 for the name, then the address, the size and the address of the description. | `docs/os.md`, The program store. The list on screen is read from the real directory. |
| The store ends at 0x3FFFF and is read-only. A write causes fault 4, and the kernel ends the program. | `docs/isa.md`, Memory map and fault codes. `os/boot.asm`, `k_fault`. |
| Stored programs hold many `SYS` instructions. | `lib/lib.tl`. Each library function compiles to a `SYS` instruction. |
| The kernel copies a program to 0x40000 and calls it. The first byte is 0x96, which is opcode 0x16 (`JMP`) with the long bit 0x80. | `docs/os.md`, Running a program. `docs/language.md`, What the compiler generates. `docs/isa.md`, Instruction encoding. The room shows `peek(0x40000)` and `peekw(0x40002)`. |
| RAM for the running program goes from 0x40000 to 0xDFFFF. | `docs/isa.md`, Memory map |
| The compiler puts the code first, then the globals, then the strings. | `src/compiler.js`, end of `compile`. The two addresses on screen are the address of the array `loc` and the address of the room text itself. |
| The kernel does not clear RAM before it loads a program. | `os/kernel.tl`, `prog_run` |
| The stack starts at 0xE0000 and grows toward lower addresses. `PUSH` lowers `sp` by 4. `POP` reads the word at `sp` and raises `sp` by 4. The program shares the stack with the kernel. | `docs/isa.md`, Registers and the `PUSH` and `POP` rows. `docs/os.md`, Running a program. |
| The kernel pushed a return address when it called the program. | `os/boot.asm`, `f_exec` (`CALL r0`). `main` reads the word at `fp + 4` at its start. The test checks that it equals the kernel label `k_exec_ret`. |
| The screen is 240 by 160 pixels, one byte per pixel, 38,400 bytes, up to 0xE95FF. The low 4 bits pick one of 16 colors. Color 9 is yellow. | `docs/isa.md`, Memory map and Screen colors |
| The memory map lists nothing from 0xE9600 to 0xEFFFF, which is 27,136 bytes, and the emulator treats it as plain memory. | `docs/isa.md`, Memory map. `src/cpu.js`, `read8` and `write8`. |
| `KEYS` at 0xF0000 shows the buttons held now. Bit 0 is Up, bit 6 is Enter, bit 7 is Esc. | `docs/isa.md`, Devices |
| `KEYCH` at 0xF0004 gives the next character and removes it. The queue holds 64 characters. | `docs/isa.md`, Devices. `src/cpu.js`, `pushChar`. The game never reads `KEYCH` for show. |
| `TICKS` at 0xF0008 counts ticks since reset, 60 per second. Bit 0 of `TIMER_CTL` at 0xF000C enables the timer interrupt. | `docs/isa.md`, Devices. The room shows `peekw(0xF0008)` and `peekw(0xF000C)`. |
| If IE is 1, the CPU takes the interrupt before the next instruction. It pushes `pc` and the flags, clears IE and loads `pc` from the word at 0x08. `WAIT` stops until an interrupt arrives. | `docs/isa.md`, Interrupts and faults |
| A write of 0 to `TIMER_CTL` would stop the timer interrupt, and `frame()` would wait forever. | `src/cpu.js`, `ioWrite`. `os/kernel.tl`, `sys_frame`. |
| A write to `SND_DUR` starts a square-wave tone at the frequency in `SND_FREQ`. A length of 0 stops the sound. Both registers are write-only, and a read gives 0. | `docs/isa.md`, Devices. `src/cpu.js`, `ioRead`. |
| A byte written to `SERIAL` at 0xF0018 goes to the host console. The kernel sends every console character there. | `docs/isa.md`, Devices. `os/kernel.tl`, `con_putc`. |
| `FAULT` at 0xF001C holds the code of the last fault. The codes are 1 unknown opcode, 2 division by zero, 3 address outside memory, 4 write to the store. The kernel ends a faulting program with exit code -2. | `docs/isa.md`, Interrupts and faults. `os/boot.asm`, `k_fault`. |
| Memory has 1 MiB and its last byte is at 0xFFFFF. Past the device registers a read gives 0 and a write is ignored. An access at 0x100000 causes fault 3. | `docs/isa.md`. `src/cpu.js`, `read8`, `ioRead` and `ioWrite`. |
| The opcodes and effects of `POP` (0x15), `STW` (0x12), `WAIT` (0x1B), `COPY` (0x1E), `SYS` (0x19) and `IRET` (0x1A). | `docs/isa.md`, Instructions |
| On a fault the CPU puts the code in `FAULT` and jumps through the fault vector at 0x04. The shell prints "Stopped by CPU fault N." After Esc it prints "Stopped with Esc." | `docs/isa.md`. `os/kernel.tl`, `prog_run`. |
| A halted CPU is not started again by an interrupt. | `src/cpu.js`, `step` |
| On `exit` the kernel restores its own stack pointer. | `os/boot.asm`, `k_kill` |
| The kernel uses `COPY` to scroll the screen and to load programs. | `os/kernel.tl`, `con_putc` and `prog_run` |

The story parts are fiction. The player does not really move through memory, the instructions are not really lost, and the user does not really press Esc when the moves run out. The win screen says that the shell is back, and that is the end of the story. The real program keeps running until the player presses Q or Esc.

## How the code is organised

The game is one Tally file. The state is in global variables and arrays, because Tally has no structures.

- **Data tables.** `rname[]` and `rdesc[]` hold the name and the text of each room. A room text can contain `%d`, `%x` and `%s`, which `say` fills from the array `arg[]`. `exits[]` holds one word per room with six 5-bit fields, one for each direction. `raddr[]` holds the address of the live byte that most room texts show. `wtext[]` and `wcode[]` are the word list of the parser. `iname[]` and `idesc[]` describe the five items, and `loc[]` holds the room of each item or the value 100 when the player holds it.
- **Output.** All long text goes through `outc`. It collects one word in `wbuf` and prints it when the word ends. A word that does not fit in 39 columns starts a new line. Column 39 stays free, so the console never wraps a line by itself. `nl` ends a line and then calls `frame()`, so each frame prints one line at most. `outn` prints a decimal number and `outx` prints a hexadecimal number.
- **Input.** `read_line` prints the prompt with the moves left, shows an underscore as the cursor, and reads characters with `getc()`. It waits with `frame()` when no character is there. It handles Backspace, turns letters into lower case and keeps 30 characters.
- **Parser.** `parse` splits the line at spaces. `lookup` turns each word into a code: a direction, a verb, an item, a skipped word or a number. The first code becomes `verb` and the second becomes `noun`. An unknown word is kept in `badword` for the reply.
- **Actions.** `act` calls one function per verb: `walk`, `take`, `drop`, `examine`, `inventory`, `use`, `help` and `hint`. `use` calls `do_pop`, `do_write`, `do_wait`, `do_copy` or `do_sys`. The variable `dare` remembers a dangerous command that was warned about. The danger happens when the player repeats the action as the very next command.
- **Rooms.** `show_room` prints a room. `room_args` reads the live values for the room text. `room_extras` prints the parts that need a loop or a condition, such as the directory list.
- **Screens.** `title` shows the rules and waits for Enter. `ending` shows the win screen or one of the four lose screens. `main` runs the loop of title, game and ending.

The first statement of `main` reads the return address that the kernel pushed. `main` declares a one-word local array `a` as its first local, so `a` is at `fp - 4` and `a[2]` is the word at `fp + 4`.

## Globals read by the test

| Global | Meaning |
|---|---|
| `state` | 0 title, 1 playing, 2 won, 3 lost |
| `room` | Number of the current room, 0 to 19 in the order of the map above with the side rooms after their main room (vectors 0, kernel code 1, timer handler 2, system call table 3, store header 4, directory 5, stored programs 6, load address 7, globals 8, free RAM 9, stack 10, video 11, unlisted 12, device registers 13, keyboard 14, timer 15, sound 16, serial 17, fault 18, edge 19) |
| `moves` | Moves left |
| `why` | Reason for a lost game: 1 no moves left, 2 fault 4, 3 fault 3, 4 HALT |
| `ready` | 0 busy, 1 waiting for a command, 2 waiting at the title, 3 waiting at an end screen |
| `turns` | Number of command lines read |
| `loc[5]` | Place of `POP`, `STW`, `WAIT`, `COPY` and `SYS`: a room number, or 100 when the player holds it |
| `pile[]`, `npile` | The items on the stack, bottom first, and their number |
| `ret_room` | The room where the timer interrupt found the player |

The test types each command through the keyboard device and waits until `ready` is not 0. It reads the replies from the serial device, because the kernel sends all console output there.
