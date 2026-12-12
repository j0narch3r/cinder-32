# The Tally language

Tally is the high-level language of this machine. The compiler is `src/compiler.js`. It reads Tally source and writes CINDER-32 assembly text, which the assembler in `src/asm.js` turns into machine code. The operating system and all programs in the program store are written in Tally.

## Values

Every value is a 32-bit signed integer. There are no other types. A string, an array and a function are each used through their memory address, which is also an integer.

Arithmetic wraps around on overflow. For example `2147483647 + 1` is `-2147483648`.

## A first program

```
include "lib.tl";

func main() {
    var i;
    for (i = 1; i <= 3; i++) {
        putn(i * i);
        putc('\n');
    }
    return 0;
}
```

A program starts in the function `main`, which takes no parameters. When `main` returns, the program ends and the shell comes back. The return value is the exit code.

## Comments

`// text` runs to the end of the line. `/* text */` can span lines.

## Numbers, characters and strings

| Form | Example | Value |
|---|---|---|
| Decimal | `42` | 42 |
| Hexadecimal | `0xFF` | 255. A value above `0x7FFFFFFF` wraps to a negative number. |
| Character | `'A'` | 65 |
| String | `"hi\n"` | The address of the bytes `h`, `i`, newline, 0 |

The escapes in characters and strings are `\n`, `\t`, `\0`, `\\`, `\'` and `\"`. A string ends with a zero byte. Read the bytes of a string with `peek`.

## Top-level declarations

```
include "lib.tl";            // insert another source file (each file is included once)
const LIMIT = 10 * 4;        // a named constant; must be declared before it is used
var score;                   // a global variable, starts at 0
var lives = 3;               // a global variable with a start value
var name = "Ada";            // a global variable holding the address of a string
var grid[64];                // a global array of 64 words, all 0
var primes[] = {2, 3, 5, 7}; // a global array with start values; the size is the number of values
var table[8] = {1, 2};       // the rest of the array is 0
func add(a, b) { return a + b; }
extern func exec(addr);      // a function defined in assembly as the label f_exec
```

Global start values must be constants or strings. An array can hold strings: `var names[] = {"ab", "cd"};`. Functions and global variables can be used before the line that declares them. Constants cannot.

## Statements

```
var x;                 // local variable, starts at 0
var y = x + 1;         // local variable with a start value
var buf[16];           // local array of 16 words; its contents are not cleared
x = 5;                 // assignment
buf[2] = x;            // assignment to an array element
x += 2;                // also -=  *=  /=  %=  &=  |=  ^=  <<=  >>=
x++;                   // same as x += 1; x-- is the same as x -= 1
if (x > 3) { ... } else { ... }
while (x > 0) { ... }
for (x = 0; x < 10; x++) { ... }
break;                 // leave the nearest loop
continue;              // start the next round of the nearest loop
return x;              // leave the function; "return;" returns 0
add(1, 2);             // call a function and ignore the result
```

An assignment is a statement. It cannot be used inside an expression. `x++` is also a statement. In `a[i] += v` the index `i` is evaluated twice.

A local variable belongs to the block `{ ... }` that declares it. An inner block can declare a name again, and a local can have the same name as a global; the nearest declaration is used. A `var x;` inside a loop body is set to 0 on every round. A function that reaches its end returns 0.

## Expressions

Operators, from lowest to highest precedence. Operators on one line have the same precedence and group from left to right.

| Operators | Meaning |
|---|---|
| `\|\|` | logical or; gives 1 or 0; the right side is skipped if the left side is true |
| `&&` | logical and; gives 1 or 0; the right side is skipped if the left side is false |
| `\|` | bitwise or |
| `^` | bitwise exclusive or |
| `&` | bitwise and |
| `==` `!=` | equal, not equal; give 1 or 0 |
| `<` `<=` `>` `>=` | signed comparison; give 1 or 0 |
| `<<` `>>` | shift left; arithmetic shift right. Only the low 5 bits of the count are used. |
| `+` `-` | add, subtract |
| `*` `/` `%` | multiply, divide, remainder |
| `-x` `!x` `~x` | negate; logical not (1 if x is 0, otherwise 0); bitwise complement |
| `a[i]` `f(x)` | array element; function call |

Division rounds toward zero, so `-7 / 2` is `-3`. The remainder has the sign of the left operand, so `-7 % 2` is `-1`. Dividing by zero with `/` or `%` causes CPU fault 2, and the operating system stops the program. Function arguments are evaluated from left to right.

Note that `&`, `|` and `^` bind less tightly than comparisons, so write `(x & 1) == 0`.

## Arrays and memory

`a[i]` is the 32-bit word at address `a + 4 * i`. The name of an array is the address of its first word. `a` can be any expression that gives an address, so an array can be passed to a function and indexed there. There is no bounds check.

These built-in functions work on memory directly.

| Built-in | Effect |
|---|---|
| `peek(addr)` | the byte at `addr`, as a number from 0 to 255 |
| `poke(addr, v)` | store the low byte of `v` at `addr` |
| `peekw(addr)` | the 32-bit word at `addr` |
| `pokew(addr, v)` | store the word `v` at `addr` |
| `fill(addr, v, n)` | store the byte `v` in `n` bytes starting at `addr` (the `FILL` instruction) |
| `copy(dst, src, n)` | copy `n` bytes from `src` to `dst` (the `COPY` instruction) |
| `sys(n, a, b, c, d, e)` | system call number `n` with up to 5 arguments; `n` must be a constant |
| `wait()` | the `WAIT` instruction |
| `halt()` | the `HALT` instruction |
| `ien(x)` | the `IEN` instruction |

For example, this function returns the length of a string.

```
func strlen(s) {
    var n = 0;
    while (peek(s + n)) n += 1;
    return n;
}
```

A local array of `n` words can be used as a buffer of `4 * n` bytes.

## Functions

A function takes zero or more integer parameters and returns an integer. Functions can call themselves. The compiler checks the number of arguments in a call.

A function name used without `(` gives the address of the function. If a variable holds such an address, calling the variable calls the function: `var f = add; f(1, 2);`. The number of arguments is not checked in that case.

## The library

`lib/lib.tl` defines the system call wrappers (`puts`, `rect`, `keys`, `frame` and so on), color and key constants, and helpers (`abs`, `min`, `max`, `strlen`, `strcmp`, `pause`). See `docs/os.md` for the system calls.

## What the compiler generates

- A function `name` becomes the label `f_name`. A global becomes `g_name`. Strings become `S0`, `S1` and so on.
- The caller pushes the arguments from left to right, executes `CALL`, then removes the arguments.
- A function saves `fp`, sets `fp = sp` and reserves stack space for its locals. Parameters are at `fp+8` and above. Locals are below `fp`.
- An expression leaves its value in `r0`. `r1` and `r2` are scratch registers. A function call may change every register except `fp` and `sp`.
- A program is assembled at address 0x40000 and starts with `JMP f_main`.

## Limits

- One type only. There are no structures, no floating point numbers and no unsigned comparison.
- No assignment inside expressions, and no `switch`.
- A local variable must be declared before use. Two locals in the same block cannot share a name.
