# The CINDER-32 processor

CINDER-32 is the invented CPU of this machine. It is a 32-bit processor with 1 MiB of memory. This document is the full reference for the instruction set, the memory map, the interrupts and the devices. The emulator is in `src/cpu.js`.

## Registers

There are 16 register numbers. Each register holds 32 bits.

| Number | Name | Use |
|---|---|---|
| 0 to 12 | `r0` to `r12` | General use. Compiled code uses `r0` for results and `r1` to `r5` for system call arguments. |
| 13 | `fp` (also `r13`) | Frame pointer in compiled code. |
| 14 | `sp` (also `r14`) | Stack pointer. The stack grows toward lower addresses. |
| 15 | `z` | Always reads as 0. Writes to it are ignored. |

The program counter `pc` and the flags register are separate. Instructions cannot name them directly.

## Flags

| Bit | Name | Meaning |
|---|---|---|
| 0 | Z | The result was zero. |
| 1 | N | Bit 31 of the result was 1. |
| 2 | C | Carry out of an addition, borrow in a subtraction, or the last bit shifted out. |
| 3 | V | Signed overflow in an addition or subtraction. |
| 4 | IE | Interrupts are enabled. |

`ADD`, `SUB`, `CMP` and `NEG` set Z, N, C and V. `MUL`, `DIV`, `MOD`, `AND`, `OR`, `XOR` and `NOT` set Z and N and clear C and V. The shifts set Z and N, put the last bit shifted out in C (0 when the count is 0) and clear V. No other instruction changes Z, N, C or V, except `IRET`, which restores all flags.

## Instruction encoding

Every instruction is 2 bytes or 6 bytes long.

```
byte 0   opcode. Bit 7 is the "long" bit. Bits 0 to 6 select the operation.
byte 1   register byte. The high 4 bits are register a. The low 4 bits are register b.
bytes 2 to 5 (long form only)   a 32-bit immediate, least significant byte first.
```

Most instructions take a source value `S`.

- In the short form, `S` is the value of register b.
- In the long form, `S` is the value of register b plus the immediate. The assembler uses `z` as register b when the source is a plain number, so `S` is then just the number.

This means every source operand can be a register, a number, or a register plus a number. For example `ADD r1, r2+8` adds `r2 + 8` to `r1`.

All multi-byte values in memory are little-endian.

## Instructions

`a` is register a. `S` is the source value. `mem32[x]` is the 32-bit word at address `x`. `mem8[x]` is one byte.

| Opcode | Mnemonic | Effect |
|---|---|---|
| 0x00 | `HALT` | Stop the CPU. |
| 0x01 | `MOV a, S` | a = S |
| 0x02 | `ADD a, S` | a = a + S |
| 0x03 | `SUB a, S` | a = a - S |
| 0x04 | `MUL a, S` | a = low 32 bits of a * S |
| 0x05 | `DIV a, S` | a = a / S, signed, rounded toward zero. Fault 2 if S is 0. |
| 0x06 | `MOD a, S` | a = remainder of a / S. The sign follows a. Fault 2 if S is 0. |
| 0x07 | `AND a, S` | a = a AND S |
| 0x08 | `OR a, S` | a = a OR S |
| 0x09 | `XOR a, S` | a = a XOR S |
| 0x0A | `SHL a, S` | a = a shifted left by (S AND 31) bits |
| 0x0B | `SHR a, S` | a = a shifted right by (S AND 31) bits, filling with zeros |
| 0x0C | `SAR a, S` | a = a shifted right by (S AND 31) bits, filling with the sign bit |
| 0x0D | `CMP a, S` | Set the flags as for a - S. Do not change a. |
| 0x0E | `NEG a, S` | a = 0 - S |
| 0x0F | `NOT a, S` | a = bitwise complement of S |
| 0x10 | `LDW a, [S]` | a = mem32[S] |
| 0x11 | `LDB a, [S]` | a = mem8[S], zero-extended |
| 0x12 | `STW a, [S]` | mem32[S] = a |
| 0x13 | `STB a, [S]` | mem8[S] = low byte of a |
| 0x14 | `PUSH S` | sp = sp - 4, then mem32[sp] = S |
| 0x15 | `POP a` | a = mem32[sp], then sp = sp + 4 |
| 0x16 | `JMP S` | pc = S |
| 0x17 | `CALL S` | Push the address of the next instruction, then pc = S |
| 0x18 | `RET` | Pop pc |
| 0x19 | `SYS S` | System call. Push the address of the next instruction, push the flags, set r0 = S, then pc = mem32[0x0C]. |
| 0x1A | `IRET` | Pop the flags, then pop pc. |
| 0x1B | `WAIT` | Stop running until an interrupt arrives. |
| 0x1C | `IEN S` | Set the IE flag to bit 0 of S. |
| 0x1D | `FILL a, S` | Store the low byte of S into r0 bytes starting at address a. Afterward a points past the block and r0 is 0. |
| 0x1E | `COPY a, S` | Copy r0 bytes from address S to address a, lowest address first. Afterward a points past the block and r0 is 0. |
| 0x20 to 0x27 | `JEQ JNE JLT JGE JGT JLE JLO JHS S` | Jump to S if the condition holds. |
| 0x28 to 0x2F | `SEQ SNE SLT SGE SGT SLE SLO SHS a` | a = 1 if the condition holds, otherwise a = 0. |

Jump targets are absolute addresses. When an instruction has no source operand, the assembler writes `z` as register b, so `HALT` is the bytes `00 0F`.

### Conditions

| Suffix | Holds when | Meaning after `CMP x, y` |
|---|---|---|
| EQ | Z = 1 | x = y |
| NE | Z = 0 | x ≠ y |
| LT | N ≠ V | x < y, signed |
| GE | N = V | x ≥ y, signed |
| GT | Z = 0 and N = V | x > y, signed |
| LE | Z = 1 or N ≠ V | x ≤ y, signed |
| LO | C = 1 | x < y, unsigned |
| HS | C = 0 | x ≥ y, unsigned |

## Memory map

| Addresses | Contents |
|---|---|
| 0x00000 to 0x0000F | Vectors. See below. |
| 0x00010 to 0x0FFFF | Operating system code and data. |
| 0x10000 to 0x3FFFF | Program store. This region is read-only. A write causes fault 4. |
| 0x40000 to 0xDFFFF | RAM for the running program. Programs load at 0x40000. The stack starts at 0xE0000 and grows down. |
| 0xE0000 to 0xE95FF | Video memory. 240 × 160 pixels, one byte per pixel, row by row. |
| 0xF0000 to 0xF00FF | Device registers. |

### Vectors

| Address | Use |
|---|---|
| 0x00 | Reset. The CPU loads pc from this word at reset. |
| 0x04 | Fault handler address. If it is 0, a fault halts the CPU. |
| 0x08 | Timer interrupt handler address. |
| 0x0C | System call handler address, used by `SYS`. |

At reset all registers are 0 except `sp`, which is 0xE0000. The flags are 0, so interrupts are disabled.

## Interrupts and faults

The timer device requests an interrupt 60 times per second when its control register allows it. The CPU takes the interrupt before the next instruction if IE is 1. To take it, the CPU pushes pc, pushes the flags, clears IE and loads pc from the word at 0x08. The handler ends with `IRET`, which restores the flags and pc. If IE is 0 the request stays pending.

`WAIT` stops the CPU until an interrupt is taken. Execution then continues after the `WAIT` once the handler returns.

A fault happens when the CPU cannot run an instruction. The fault codes are:

| Code | Cause |
|---|---|
| 1 | Unknown opcode |
| 2 | Division by zero |
| 3 | Memory address outside 0x00000 to 0xFFFFF |
| 4 | Write to the read-only program store |

On a fault the CPU stores the code in the `FAULT` device register. If the fault vector is not 0, the CPU pushes the address of the faulting instruction, pushes the flags, clears IE and jumps to the handler. If the vector is 0, the CPU halts.

There is no memory protection between the operating system and programs apart from the read-only program store.

## Devices

All device registers are 32-bit words.

| Address | Name | Access | Function |
|---|---|---|---|
| 0xF0000 | `KEYS` | read | Buttons held down right now. Bit 0 up, bit 1 down, bit 2 left, bit 3 right, bit 4 button A, bit 5 button B, bit 6 Enter, bit 7 Esc. |
| 0xF0004 | `KEYCH` | read | The next character from the keyboard queue, or 0 if the queue is empty. Reading removes the character. |
| 0xF0008 | `TICKS` | read | Number of timer ticks since reset. The timer ticks 60 times per second. |
| 0xF000C | `TIMER_CTL` | read, write | Bit 0 enables the timer interrupt. |
| 0xF0010 | `SND_FREQ` | write | Tone frequency in hertz. |
| 0xF0014 | `SND_DUR` | write | Tone length in milliseconds. Writing this register starts a square-wave tone at the frequency in `SND_FREQ`. A length of 0 stops the sound. |
| 0xF0018 | `SERIAL` | write | Send one byte to the host console. The tests read program output here. |
| 0xF001C | `FAULT` | read | Code of the last fault. |

### Keyboard character codes

The keyboard queue holds ASCII codes for printable keys. Special keys use these codes.

| Code | Key |
|---|---|
| 8 | Backspace |
| 10 | Enter |
| 27 | Esc |
| 17, 18, 19, 20 | Up, down, left, right arrow |

### Screen colors

A pixel byte selects one of 16 fixed colors by its low 4 bits.

| Value | Color | Value | Color |
|---|---|---|---|
| 0 | black | 8 | orange |
| 1 | dark blue | 9 | yellow |
| 2 | dark purple | 10 | light green |
| 3 | dark green | 11 | sky blue |
| 4 | brown | 12 | lavender |
| 5 | dark gray | 13 | pink |
| 6 | light gray | 14 | peach |
| 7 | red | 15 | white |

## Assembler syntax

The assembler is in `src/asm.js`. One statement per line. A comment starts with `;`.

```
start:                  ; a label
    MOV  r0, 5          ; number
    MOV  r1, r0+3       ; register plus number
    LDW  r2, [fp-4]     ; memory operand
    STW  r2, [counter]
    CMP  r2, 10
    JLT  start
    HALT
counter: .word 0
```

Numbers can be decimal, hexadecimal with `0x`, or a character in single quotes. An operand can be a sum or difference of numbers and symbols. If the first term is a register, the rest is the offset.

| Directive | Meaning |
|---|---|
| `.org N` | Set the address of the next byte. |
| `.word a, b, ...` | Emit 32-bit words. |
| `.byte a, b, ...` | Emit bytes. |
| `.ascii "text"` | Emit the characters. `.asciz` adds a zero byte. |
| `.zero N` | Emit N zero bytes. |
| `.align N` | Emit zero bytes until the address is a multiple of N. |
| `.equ NAME, value` | Define a symbol. |
| `.include "file"` | Insert another source file here. This is how several sources are linked. |

Labels can be used before they are defined. The values of `.org`, `.zero`, `.align` and `.equ` must use only symbols that are already defined.
