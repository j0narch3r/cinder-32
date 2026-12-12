# CINDER-32

CINDER-32 is a small computer that was built from scratch and runs in one web page. It has its own 32-bit processor, assembler, programming language, operating system and seven games. Every layer was made for this project.

**Play it at [j0narch3r.github.io/cinder-32](https://j0narch3r.github.io/cinder-32/).** Click the screen and type `run tidewalker`.

![The CINDER-32 page. The screen of the machine shows the game Tidewalker.](docs/screenshot.png)

## What is inside

| Layer | What it is | Where |
|---|---|---|
| CPU | CINDER-32, an invented 32-bit instruction set | [docs/isa.md](docs/isa.md) |
| Devices | Pixel screen, keyboard, timer, sound, serial port | [docs/isa.md](docs/isa.md), `src/cpu.js` |
| Emulator | Plain JavaScript, runs in the browser and under Node | `src/cpu.js` |
| Assembler | Labels, data directives, includes, a disassembler | `src/asm.js` |
| Language | Tally, a small language with a compiler that emits CINDER-32 assembly | [docs/language.md](docs/language.md), `src/compiler.js` |
| Operating system | Hearth: boot, text console, shell, program store, system calls | [docs/os.md](docs/os.md), `os/kernel.tl`, `os/boot.asm` |
| Programs | `hello`, `primes` and seven games | [docs/games.md](docs/games.md), `programs/`, `games/` |
| Page | Screen, keyboard and touch input, debugger, source view | `index.html` |

## Open it

Open `index.html` in a browser. It works from the file system. It needs no server, no build step and no network.

Click the screen, then type `help`, `list` or `run tidewalker`. The games are `tidewalker`, `weighbridge`, `beacon`, `lostmem`, `emberdeep`, `hauler` and `courier`. In the games, Z or Space is button A and X is button B. The Up and Down keys pick a program, and Enter runs it. Esc stops a running program.

## The games

All seven games are written in Tally, compiled by the Tally compiler, and run as machine code on the emulated processor.

| Command | Game | What you do |
|---|---|---|
| `run tidewalker` | Tidewalker | Collect shells on a beach between waves. |
| `run weighbridge` | Weighbridge | Place crates on a beam so both sides balance. |
| `run beacon` | Beacon Night | Place beacons by day so boats pass the rocks at night. |
| `run courier` | Tin Courier | Write a short list of commands for a robot, then watch it run. |
| `run lostmem` | Lost in Memory | A text adventure set inside this machine's real memory map. |
| `run emberdeep` | Emberdeep | Go down 8 floors of a dungeon that is built from a seed. |
| `run hauler` | Cinder Hauler | Fly crates from pad to pad with limited fuel. |

## The layering rule

JavaScript implements only the CPU and the hardware devices. The operating system, the text drawing, the shell and the games are machine code that runs on the emulated CPU. The page loads the prebuilt binaries from `dist/image.js`, copies them into the machine memory and runs the CPU. It draws the video memory to a canvas and passes key presses to the keyboard device.

## Build

```
node build.js
```

This one command compiles `os/kernel.tl` and every program in `programs/` and `games/` with the Tally compiler, assembles the results with the assembler, packs the program store and writes `dist/`. The build has no dependencies besides Node. The same sources always give the same bytes. A test checks that the files in `dist/` match a fresh build.

| Output | Contents |
|---|---|
| `dist/kernel.bin` | The operating system, loaded at address 0 |
| `dist/store.bin` | The read-only program store, loaded at address 0x10000 |
| `dist/NAME.bin` | Each program alone, as loaded at address 0x40000 |
| `dist/NAME.asm`, `dist/kernel.tl.asm` | The assembly text that the compiler produced |
| `dist/image.js` | The kernel, the store, the kernel symbols and the sources, for the page |

## Test

```
node test.js
```

| Test file | What it checks |
|---|---|
| `tests/test_cpu.js` | Each instruction: its effect on registers, flags and memory. Faults, interrupts and devices. |
| `tests/test_asm.js` | Known source to known bytes, every directive, errors, and a round trip through the disassembler. |
| `tests/test_compiler.js` | Small Tally programs with their expected output, and compile errors. |
| `tests/test_os.js` | The kernel boots to the shell prompt. `list`, `run`, Esc, faults and the system calls work with scripted keys. |
| `tests/test_game_*.js` | Each game runs for thousands of frames with scripted input, without a CPU fault, and reaches a scoring event. The tests press keys and read machine memory. They never write it. [docs/games.md](docs/games.md) lists the extra checks per game. |

`node test.js NAME` runs only the test files whose name contains NAME.

## Directory layout

```
index.html        the page
build.js          builds dist/ from source
test.js           runs all tests
src/cpu.js        emulator: CPU and devices
src/asm.js        assembler and disassembler
src/compiler.js   Tally compiler
os/               operating system source (Tally and assembly)
lib/lib.tl        library for Tally programs
programs/, games/ program sources
tools/machine.js  helpers used by build.js and the tests
tests/            test files
docs/             reference documents
dist/             prebuilt binaries
```

## How it was built

This project was built in one afternoon with Claude Code. A person chose what to build and reviewed the results. Claude agents wrote the code, the documents and the tests.

- One agent first wrote down the instruction set and the system calls. Every other part depends on those two documents.
- Other agents then built the emulator tests, the compiler tests, the page and the games at the same time, each from the written documents.
- Each layer has tests. For the processor, the compiler and four of the games, a test was shown to fail when the code was broken on purpose.
- A later pass added four more games and the page design.

## Limits

- The CPU has no memory protection and no user mode. A program can overwrite the kernel. Only the program store is read-only.
- The program store cannot be changed while the machine runs. There is no file system.
- Tally has one data type, the 32-bit integer.
- Sound is one square-wave channel.
- Nobody tuned the games by hand. Test programs that press keys and read memory judged the difficulty.

## Licence

MIT. See [LICENSE](LICENSE).
