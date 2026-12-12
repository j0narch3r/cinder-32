# The Hearth operating system

Hearth is the operating system of this machine. It is written in Tally (`os/kernel.tl`) with a small assembly file for the entry points (`os/boot.asm`). It runs as machine code on the emulated CINDER-32 CPU. The emulator contains no operating system code.

## Boot

1. At reset the CPU loads `pc` from address 0. This points to `k_reset` in `boot.asm`.
2. `k_reset` sets the stack pointer and calls `kmain` in `kernel.tl`.
3. `kmain` turns on the timer interrupt, clears the screen, prints a banner and starts the shell.

## The text console

The screen has 240 × 160 pixels. The kernel draws text itself with a 5 × 7 pixel font stored in the kernel. Each character cell is 6 × 8 pixels, which gives 40 columns and 20 rows. When the cursor passes the last row, the kernel scrolls the screen up by one row with the `COPY` instruction.

Every character printed on the console is also sent to the `SERIAL` device. The tests read the console output there.

## The shell

| Command | Effect |
|---|---|
| `help` | Show the commands. |
| `list` or `ls` | Show the programs in the store with their sizes. The size starts in column 14, or one space after the name when the name is longer. |
| `run NAME` or just `NAME` | Run a program. |
| `cls` | Clear the screen. |
| `time` | Show the seconds since boot. |
| `about` | Show a short text about the system. |

The Up and Down keys put `run NAME` on the command line for the next or previous program. This makes it possible to start programs with only the on-screen buttons.

## The program store

The program store is the read-only memory region from 0x10000 to 0x3FFFF. `build.js` fills it with the compiled programs. The CPU faults on any write to this region. The region holds 196,608 bytes. `node build.js` prints how many bytes the store uses, and the build stops with the error `program store is full` if the programs do not fit.

| Offset | Contents |
|---|---|
| 0 | The bytes `HSTR` |
| 4 | Number of programs |
| 8 | Autorun. 0 starts the shell. A value n starts program n - 1 at boot and halts the CPU when the program ends. The tests use this batch mode. |
| 16 | One 32-byte entry per program: 16 bytes for the name, then the address of the program, its size in bytes and the address of its description. |

## Running a program

To run a program the kernel copies it from the store to address 0x40000, saves its own stack pointer and calls address 0x40000. The program uses the same stack as the kernel.

A program ends in one of four ways.

- `main` returns. The return value is the exit code.
- The program calls `exit(code)`.
- The user holds Esc. The timer interrupt handler sees the Esc button and ends the program with code -1.
- The CPU faults, for example on division by zero. The fault handler ends the program with code -2 and the shell prints the fault code.

In each case the kernel restores its stack pointer and the shell continues. If the program drew graphics, the kernel clears the screen first.

There is no memory protection. A program can overwrite the kernel. The only protected region is the program store.

## System calls

A program makes a system call with the instruction `SYS n`. The arguments are in `r1` to `r5`. The result comes back in `r0`. In Tally this is `sys(n, a, b, c, d, e)`. The library `lib/lib.tl` gives every call a name.

| No. | Library function | Effect |
|---|---|---|
| 0 | `exit(code)` | End the program. |
| 1 | `putc(c)` | Print a character at the text cursor. Code 10 starts a new line. Code 8 erases the last character. |
| 2 | `puts(s)` | Print a string. |
| 3 | `putn(n)` | Print a signed decimal number. |
| 4 | `getc()` | Return the next typed character, or 0 if there is none. |
| 5 | `keys()` | Return the bit mask of buttons held down now. |
| 6 | `frame()` | Wait for the next timer tick (1/60 second). Return the tick count. |
| 7 | `ticks()` | Return the tick count since boot. |
| 8 | `cls(c)` | Fill the screen with color `c`, set the text background to `c` and move the text cursor to the top left. |
| 9 | `pset(x, y, c)` | Set one pixel. |
| 10 | `rect(x, y, w, h, c)` | Draw a filled rectangle. |
| 11 | `text(x, y, s, c)` | Draw a string at a pixel position without a background. Return the x position after the string. |
| 12 | `num(x, y, n, c)` | Draw a decimal number at a pixel position. Return the x position after it. |
| 13 | `tone(freq, ms)` | Play a square wave of `freq` hertz for `ms` milliseconds. `tone(0, 0)` stops the sound. |
| 14 | `rand(n)` | Return a random number from 0 to n - 1. n can be at most 32768. |
| 15 | `srand(s)` | Set the random seed. |
| 16 | `locate(col, row)` | Move the text cursor. |
| 17 | `color(fg, bg)` | Set the text colors used by `putc`, `puts` and `putn`. |
| 18 | `pget(x, y)` | Return the color of one pixel. |
| 19 | `blit(x, y, w, h, src)` | Draw a picture of `w` by `h` pixels. `src` is an array with one word per pixel, row by row. Value 0 is transparent. |

All drawing calls skip pixels outside the screen. Coordinates start at the top left. x runs from 0 to 239 and y from 0 to 159.

### Buttons

`keys()` returns these bits. The names are constants in `lib.tl`.

| Bit value | Constant | Key |
|---|---|---|
| 1 | `KEY_UP` | Up arrow |
| 2 | `KEY_DOWN` | Down arrow |
| 4 | `KEY_LEFT` | Left arrow |
| 8 | `KEY_RIGHT` | Right arrow |
| 16 | `KEY_A` | Z or Space |
| 32 | `KEY_B` | X |
| 64 | `KEY_ENTER` | Enter |
| 128 | `KEY_ESC` | Esc. The kernel ends the program when this is held. |

### A typical game loop

```
include "lib.tl";

func main() {
    var x = 100;
    cls(BLACK);
    while (1) {
        var k = keys();
        rect(x, 80, 8, 8, BLACK);          // erase the old position
        if (k & KEY_LEFT) x -= 1;
        if (k & KEY_RIGHT) x += 1;
        if (k & KEY_B) return 0;           // back to the shell
        rect(x, 80, 8, 8, YELLOW);         // draw the new position
        frame();                           // wait for the next tick
    }
}
```

## Speed

The page gives the CPU a fixed number of instructions per tick. A program that draws a lot per frame runs slower than 60 frames per second if it uses more than that. `rect` and `cls` use the `FILL` instruction and are cheap. `text` costs about 1,000 instructions per character. `pset` costs about 60 instructions per pixel.
