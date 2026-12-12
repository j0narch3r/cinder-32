// about: Text adventure inside this machine.
// Lost in Memory. A text adventure. The player is a small program that is lost
// in the memory of this machine. The rooms are the real parts of the machine,
// and the numbers in the room texts are read from the real memory and devices
// with peek and peekw while the game runs. See docs/games/lostmem.md.
include "lib.tl";

const WIDTH = 39;        // longest text line; column 39 stays free so the console never wraps by itself
const MOVES = 150;       // walks allowed in one game
const INV = 100;         // item location: the player holds it

// Rooms. The first four are kernel memory, the next three are the program store,
// then RAM (with video memory), then the device registers.
const VEC = 0;
const KERN = 1;
const IRQ = 2;
const TABLE = 3;
const HDR = 4;
const DIR = 5;
const SHELF = 6;
const LOAD = 7;
const DATA = 8;
const FREE = 9;
const STACK = 10;
const VIDEO = 11;
const GAP = 12;
const DEV = 13;
const KEYB = 14;
const TIMER = 15;
const SOUND = 16;
const SERIAL = 17;
const FAULT = 18;
const EDGE = 19;

// Items. Each one is a CINDER-32 instruction.
const POP = 0;
const STW = 1;
const WAIT = 2;
const COPY = 3;
const SYS = 4;

// Word codes from the parser. 0 to 5 are the directions n, s, e, w, u, d.
const V_GO = 10;
const V_LOOK = 11;
const V_EXAM = 12;
const V_TAKE = 13;
const V_DROP = 14;
const V_INV = 15;
const V_USE = 16;
const V_HELP = 17;
const V_HINT = 18;
const V_QUIT = 19;
const W_ITEM = 30;       // 30 to 34 are the items, 35 is IRET
const W_IRET = 35;
const W_NUM = 60;        // a number
const W_FILL = 99;       // a word that is skipped

// ---- globals that the test reads ---------------------------------------------
var state;               // 0 title, 1 playing, 2 won, 3 lost
var room;                // current room
var moves;               // walks left
var why;                 // why the game was lost: 1 no moves left, 2 fault 4, 3 fault 3, 4 HALT
var ready;               // 0 busy, 1 waiting for a command, 2 waiting at the title, 3 waiting at an end screen
var turns;               // command lines read so far
var loc[5];              // where each item is: a room number or INV
var pile[8];             // the items on the stack, bottom first
var npile;               // number of items on the stack
var seen[20];            // 1 when the room has been visited
var ret_room;            // the room where the timer interrupt found the player
var ret_addr;            // the return address that the kernel pushed when it called main

// ---- other globals -----------------------------------------------------------
var dare;                // a dangerous action that was warned about and may be repeated
var dared;               // the value of dare when the current command started
var arg[4];              // values for %d, %x and %s in say()
var wbuf[10];            // the word that is being collected for output, as 40 bytes
var wlen;                // its length
var col;                 // text column of the cursor
var line[8];             // the typed line, as 32 bytes
var tmp[2];              // room for a 4-byte string
var verb;                // parser result: code of the first word, or -1
var noun;                // code of the second word, or -1
var numv;                // the number in the line
var hasnum;              // 1 when the line holds a number
var badword;             // address of the first unknown word, or 0

// The words that the parser knows. A 0 ends the list.
var wtext[] = {
    "n", "north", "s", "south", "e", "east", "w", "west", "u", "up", "d", "down",
    "go", "walk", "look", "l", "examine", "x", "read", "take", "get", "drop", "push",
    "inventory", "i", "inv", "use", "run", "help", "?", "hint", "quit", "q", "exit",
    "pop", "stw", "write", "wait", "copy", "sys", "iret", "the", "a", "to", "at", 0
};
// The code of each word in wtext[], in the same order.
var wcode[] = {
    0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5,
    V_GO, V_GO, V_LOOK, V_LOOK, V_EXAM, V_EXAM, V_EXAM, V_TAKE, V_TAKE, V_DROP, V_DROP,
    V_INV, V_INV, V_INV, V_USE, V_USE, V_HELP, V_HELP, V_HINT, V_QUIT, V_QUIT, V_QUIT,
    W_ITEM + POP, W_ITEM + STW, W_ITEM + STW, W_ITEM + WAIT, W_ITEM + COPY, W_ITEM + SYS, W_IRET,
    W_FILL, W_FILL, W_FILL, W_FILL
};

var iname[] = { "POP", "STW", "WAIT", "COPY", "SYS" };
var idesc[] = {
    "POP a, opcode 0x15. a = mem32[sp], then sp = sp + 4. It takes the top word off the stack.",
    "STW a, [S], opcode 0x12. mem32[S] = a. It writes one word to memory. Type WRITE to use it.",
    "WAIT, opcode 0x1B. It stops the program until an interrupt arrives.",
    "COPY a, S, opcode 0x1E. It copies r0 bytes from address S to address a, lowest address first.",
    "SYS S, opcode 0x19. It pushes the address of the next instruction, pushes the flags, sets r0 = S and loads pc from the word at 0x0C. Type SYS and a number to use it."
};

// The names of the 20 system calls, in table order.
var sname[] = {
    "exit", "putc", "puts", "putn", "getc", "keys", "frame", "ticks", "cls", "pset",
    "rect", "text", "num", "tone", "rand", "srand", "locate", "color", "pget", "blit"
};

var rname[] = {
    "VECTORS (0x00000)",
    "KERNEL CODE (0x00010)",
    "TIMER HANDLER",
    "SYSTEM CALL TABLE",
    "STORE HEADER (0x10000)",
    "DIRECTORY (0x10010)",
    "STORED PROGRAMS",
    "LOAD ADDRESS (0x40000)",
    "GLOBALS AND STRINGS",
    "FREE RAM",
    "THE STACK",
    "VIDEO MEMORY (0xE0000)",
    "UNLISTED MEMORY (0xE9600)",
    "DEVICE REGISTERS (0xF0000)",
    "KEYBOARD DEVICE",
    "TIMER DEVICE",
    "SOUND DEVICE",
    "SERIAL PORT (0xF0018)",
    "FAULT REGISTER (0xF001C)",
    "EDGE OF MEMORY (0xFFFFF)"
};

// Room texts. %x and %d are filled with live values by room_args().
var rdesc[] = {
    "The first 16 bytes of memory are four vectors. Reset at 0x00 reads %x. Fault at 0x04 reads %x. Timer interrupt at 0x08 reads %x. System call at 0x0C reads %x. SYS loads pc from that last word. Address 0 is the lowest address, so nothing lies west.",
    "This is the code of Hearth, the operating system. It holds the reset code, the fault handler, the console that draws every letter you read, and the shell. The timer handler is down. The system call table is up. East is the unused end of the kernel area. Its bytes are 0, and opcode 0x00 is HALT.",
    "The word at 0x08 points here. The handler adds 1 to the kernel's tick count, which is %d now. While a program runs it also reads KEYS. If Esc is held, it ends the program with exit code -1. The CPU cleared IE when it took the interrupt, so no other interrupt is taken in here. The handler ends with IRET, which pops the flags and pc.",
    "SYS n puts n in r0 and enters the kernel. Arguments are in r1 to r5, and the result comes back in r0. The kernel compares n with 20. A lower number selects one of the 20 entries here. Any other number returns -1. The entries follow.",
    "The program store begins here. Its first four bytes read %s. The word at 0x10004 is the number of programs and reads %d. The word at 0x10008 is the autorun word and reads %d. With 0 there, the kernel starts the shell at boot. West is the unused end of the kernel area. The word at 0xFFFC reads %d, and opcode 0x00 is HALT.",
    "Each program has a 32-byte entry. It holds 16 bytes for the name, then the address, the size and the address of the description. The entries follow.",
    "The programs lie here byte after byte. The store ends at 0x3FFFF. All of it is read-only. A write causes fault 4, and the kernel ends the program that tried it. Programs call the kernel with SYS, so these bytes hold many SYS instructions.",
    "The kernel copies a program from the store to this address and calls it. You are that program. Your first byte reads %x. That is opcode 0x16, JMP, with the long bit 0x80. It jumps to main at %x. RAM for the running program goes from here to 0xDFFFF. West is toward lower addresses and east toward higher ones.",
    "The compiler puts your code first, then your global variables, then your strings. The table that says where each instruction lies starts at %x. The sentence you are reading starts at %x.",
    "No code or data of yours is here. The kernel does not clear RAM before it loads a program, so old bytes can remain. The byte at 0x80000 reads %d.",
    "The stack starts at 0xE0000 and grows toward lower addresses. PUSH lowers sp by 4 and stores a word. POP reads the word at sp and raises sp by 4, so the last word pushed is the first one back. You share this stack with the kernel. A local variable of the function that built this text is at %x. The kernel pushed the return address %x when it called you.",
    "The screen is 240 by 160 pixels with one byte per pixel, row by row. That is 38400 bytes, up to 0xE95FF. The low 4 bits of a byte pick one of 16 colors. The kernel draws every letter by writing bytes here. The first byte reads %d.",
    "Video memory ends at 0xE95FF and the device registers start at 0xF0000. The memory map lists nothing in between. The emulator treats these 27136 bytes as plain memory. The byte at 0xE9600 reads %d.",
    "The device registers are 32-bit words that start at 0xF0000. KEYS and KEYCH, the keyboard, are north. TICKS and TIMER_CTL, the timer, are south. SND_FREQ and SND_DUR, the sound, are up. SERIAL is down. FAULT is east.",
    "KEYS at 0xF0000 shows the buttons held down right now. Bit 0, value 1, is the Up arrow. Bit 6, value 64, is Enter. KEYS reads %d now. KEYCH at 0xF0004 gives the next typed character and removes it from the queue. The queue holds 64 characters.",
    "TICKS at 0xF0008 counts timer ticks since reset. The timer ticks 60 times per second. TICKS reads %d now, which is %d seconds. Bit 0 of TIMER_CTL at 0xF000C enables the timer interrupt, and TIMER_CTL reads %d. If IE is 1, the CPU takes the interrupt before the next instruction. It pushes pc and the flags, clears IE and loads pc from the word at 0x08. WAIT stops a program until that happens.",
    "SND_FREQ at 0xF0010 takes a frequency in hertz. SND_DUR at 0xF0014 takes a length in milliseconds. A write to SND_DUR starts a square-wave tone at the frequency in SND_FREQ, so the frequency has to be written first. A length of 0 stops the sound. Both registers are write-only. A read of SND_FREQ gives %d.",
    "A byte written to SERIAL goes to the host console outside this machine. The kernel sends every console character this way, so each letter you read has already left through here. The register is write-only, and nothing comes back in. A read gives %d.",
    "FAULT holds the code of the last fault. 1 is an unknown opcode. 2 is a division by zero. 3 is an address outside memory. 4 is a write to the program store. It reads %d now. When a running program faults, the kernel ends it with exit code -2. The last byte of memory is east.",
    "Memory has 1 MiB. Its last byte is at 0xFFFFF and reads %d. Past the device registers a read gives 0 and a write is ignored. East of here is 0x100000, which is outside memory. An access there causes fault 3."
};

// Exits of each room. One word per room holds six 5-bit fields in the order
// n, s, e, w, u, d. A field holds the room number plus 3, or one of these values.
const NO = 2;            // no exit
const ZEROS = 1;         // the zero bytes at the end of the kernel area
const OUT = 0;           // the address after the last byte of memory
var exits[] = {
    NO | NO << 5 | (KERN + 3) << 10 | NO << 15 | NO << 20 | NO << 25,                       // VEC
    NO | NO << 5 | ZEROS << 10 | (VEC + 3) << 15 | (TABLE + 3) << 20 | (IRQ + 3) << 25,     // KERN
    NO | NO << 5 | NO << 10 | NO << 15 | (KERN + 3) << 20 | NO << 25,                       // IRQ
    NO | NO << 5 | NO << 10 | NO << 15 | NO << 20 | (KERN + 3) << 25,                       // TABLE
    NO | NO << 5 | (DIR + 3) << 10 | ZEROS << 15 | NO << 20 | NO << 25,                     // HDR
    NO | NO << 5 | (SHELF + 3) << 10 | (HDR + 3) << 15 | NO << 20 | NO << 25,               // DIR
    NO | NO << 5 | (LOAD + 3) << 10 | (DIR + 3) << 15 | NO << 20 | NO << 25,                // SHELF
    NO | NO << 5 | (DATA + 3) << 10 | (SHELF + 3) << 15 | NO << 20 | NO << 25,              // LOAD
    NO | NO << 5 | (FREE + 3) << 10 | (LOAD + 3) << 15 | NO << 20 | NO << 25,               // DATA
    NO | NO << 5 | (STACK + 3) << 10 | (DATA + 3) << 15 | NO << 20 | NO << 25,              // FREE
    NO | NO << 5 | (VIDEO + 3) << 10 | (FREE + 3) << 15 | NO << 20 | NO << 25,              // STACK
    NO | NO << 5 | (GAP + 3) << 10 | (STACK + 3) << 15 | NO << 20 | NO << 25,               // VIDEO
    NO | NO << 5 | (DEV + 3) << 10 | (VIDEO + 3) << 15 | NO << 20 | NO << 25,               // GAP
    (KEYB + 3) | (TIMER + 3) << 5 | (FAULT + 3) << 10 | (GAP + 3) << 15 | (SOUND + 3) << 20 | (SERIAL + 3) << 25,   // DEV
    NO | (DEV + 3) << 5 | NO << 10 | NO << 15 | NO << 20 | NO << 25,                        // KEYB
    (DEV + 3) | NO << 5 | NO << 10 | NO << 15 | NO << 20 | NO << 25,                        // TIMER
    NO | NO << 5 | NO << 10 | NO << 15 | NO << 20 | (DEV + 3) << 25,                        // SOUND
    NO | NO << 5 | NO << 10 | NO << 15 | (DEV + 3) << 20 | NO << 25,                        // SERIAL
    NO | NO << 5 | (EDGE + 3) << 10 | (DEV + 3) << 15 | NO << 20 | NO << 25,                // FAULT
    NO | NO << 5 | OUT << 10 | (FAULT + 3) << 15 | NO << 20 | NO << 25                      // EDGE
};

// For most rooms the text shows one live byte. This is its address (0 for none).
var raddr[] = {
    0, 0, 0, 0, 0, 0, 0, 0x40000, 0, 0x80000, 0, 0xE0000, 0xE9600,
    0, 0xF0000, 0, 0xF0010, 0xF0018, 0xF001C, 0xFFFFF
};

// ---- output with word wrap -----------------------------------------------------
// All long text goes through outc(). It collects one word and prints it when the
// word ends. A word that does not fit on the line starts a new line.

// Start a new line. One frame passes, so a long text never costs much in one frame.
func nl() {
    putc(10);
    col = 0;
    frame();
}

// Print the collected word.
func flush() {
    var i;
    if (wlen == 0) return;
    if (col + wlen > WIDTH) nl();
    for (i = 0; i < wlen; i++) putc(peek(wbuf + i));
    col += wlen;
    wlen = 0;
}

func outc(c) {
    if (c == 32 || c == 10) {
        flush();
        if (c == 10) nl();
        else if (col > 0 && col < WIDTH) { putc(32); col += 1; }
        return;
    }
    if (wlen < WIDTH) { poke(wbuf + wlen, c); wlen += 1; }
}

func outs(s) {
    while (peek(s)) { outc(peek(s)); s += 1; }
}

// Decimal number.
func outn(n) {
    if (n < 0) {
        outc('-');
        if (n == -n) { outs("2147483648"); return; }
        n = -n;
    }
    if (n >= 10) outn(n / 10);
    outc('0' + n % 10);
}

// Hexadecimal number with 0x in front, without leading zeros.
func outx(n) {
    var sh = 28;
    var started = 0;
    var dgt;
    outs("0x");
    while (sh >= 0) {
        dgt = (n >> sh) & 15;
        if (dgt || started || sh == 0) { outc(peek("0123456789ABCDEF" + dgt)); started = 1; }
        sh -= 4;
    }
}

// Print a text. %d, %x and %s take the next value from arg[].
func say(s) {
    var c;
    var ai = 0;
    while (1) {
        c = peek(s);
        if (c == 0) break;
        s += 1;
        if (c == '%') {
            c = peek(s);
            s += 1;
            if (c == 'd') outn(arg[ai]);
            else if (c == 'x') outx(arg[ai]);
            else outs(arg[ai]);
            ai += 1;
        } else outc(c);
    }
    flush();
}

// Print a text and end the line.
func sayl(s) {
    say(s);
    nl();
}

// ---- the world ---------------------------------------------------------------

// 0 kernel memory, 1 program store, 2 RAM, 3 device registers.
func kind(r) {
    if (r <= TABLE) return 0;
    if (r <= SHELF) return 1;
    if (r <= GAP) return 2;
    return 3;
}

// The room in direction d of room r: a room number, -1 for no exit,
// -2 for the zero bytes at the end of the kernel area, -3 for the address after memory.
func exit_to(r, d) {
    return ((exits[r] >> (d * 5)) & 31) - 3;
}

// Set the text color on a black background.
func ink(c) {
    color(c, BLACK);
}

// Print head and the names of the items at place w. Returns the number of items.
func list_at(w, head) {
    var i;
    var n = 0;
    for (i = 0; i < 5; i++) {
        if (loc[i] == w) {
            if (n) outc(','); else say(head);
            outc(32);
            outs(iname[i]);
            n += 1;
        }
    }
    if (n) { outc('.'); flush(); nl(); }
    return n;
}

// The directory entry of this program in the store, or 0.
func find_self() {
    var i;
    var e;
    for (i = 0; i < peekw(0x10004); i++) {
        e = 0x10010 + i * 32;
        if (strcmp(e, "lostmem") == 0) return e;
    }
    return 0;
}

// Read the live values that the text of the current room shows.
func room_args() {
    var here[1];
    var t;
    arg[0] = peek(raddr[room]);
    if (room == VEC) { arg[0] = peekw(0); arg[1] = peekw(4); arg[2] = peekw(8); arg[3] = peekw(12); }
    else if (room == IRQ) arg[0] = ticks();
    else if (room == HDR) {
        copy(tmp, 0x10000, 4);
        arg[0] = tmp; arg[1] = peekw(0x10004); arg[2] = peekw(0x10008); arg[3] = peekw(0xFFFC);
    }
    else if (room == LOAD) arg[1] = peekw(0x40002);
    else if (room == DATA) { arg[0] = loc; arg[1] = rdesc[DATA]; }
    else if (room == STACK) { arg[0] = here; arg[1] = ret_addr; }
    else if (room == TIMER) { t = peekw(0xF0008); arg[0] = t; arg[1] = t / 60; arg[2] = peekw(0xF000C); }
}

// The lines of a room text that need a loop or a condition.
func room_extras() {
    var i;
    var n;
    var e;
    if (room == KERN) {
        if (peekw(0x10008) == 0) sayl("The shell waits inside its run command until the running program ends.");
        else sayl("The autorun word is set, so the kernel started you at boot and no shell is waiting. The kernel halts the CPU when you end.");
    } else if (room == TABLE) {
        for (i = 0; i < 20; i++) {
            if (i) outc(',');
            outc(32);
            outn(i);
            outc(':');
            outs(sname[i]);
        }
        outc('.');
        flush();
        nl();
    } else if (room == DIR) {
        n = peekw(0x10004);
        for (i = 0; i < n && i < 12; i++) {
            e = 0x10010 + i * 32;
            arg[0] = e; arg[1] = peekw(e + 20); arg[2] = peekw(e + 16);
            sayl("%s: %d bytes at %x");
        }
    } else if (room == SHELF) {
        e = find_self();
        if (e) {
            arg[0] = peekw(e + 16); arg[1] = peekw(e + 20);
            sayl("Your own stored copy starts at %x and has %d bytes.");
        }
    } else if (room == KEYB) {
        if (loc[POP] == KEYB) sayl("A POP instruction is held by bit 0 of KEYS. It comes free only while that bit is 1.");
    }
}

// Print the room. full = 1 prints the whole text with live values.
func show_room(full) {
    var i;
    var n = 0;
    ink(YELLOW);
    sayl(rname[room]);
    ink(WHITE);
    if (full) {
        room_args();
        sayl(rdesc[room]);
        room_extras();
    }
    if (room == STACK) {
        if (npile) {
            say("On the stack, top word first:");
            for (i = npile - 1; i >= 0; i--) {
                outc(32);
                outs(iname[pile[i]]);
                if (i) outc(',');
            }
            outc('.');
            flush();
            nl();
        }
    } else list_at(room, "You see:");
    ink(LIGHT_GRAY);
    say("Exits:");
    n = 0;
    for (i = 0; i < 6; i++) {
        if (exit_to(room, i) >= 0) {
            if (n) outc(',');
            outc(32);
            outs(wtext[i * 2 + 1]);
            n += 1;
        }
    }
    outc('.');
    flush();
    nl();
    ink(WHITE);
}

// Show the room after a walk: the whole text on the first visit, a short form later.
func enter_room() {
    show_room(seen[room] == 0);
    seen[room] = 1;
}

func new_game() {
    var i;
    for (i = 0; i < 20; i++) seen[i] = 0;
    loc[POP] = KEYB;
    loc[STW] = STACK;
    loc[WAIT] = STACK;
    loc[COPY] = KERN;
    loc[SYS] = SHELF;
    pile[0] = WAIT;
    pile[1] = STW;
    npile = 2;
    dare = 0;
    why = 0;
    room = LOAD;
    ret_room = LOAD;
    moves = MOVES;
    state = 1;
}

func lose(w) {
    why = w;
    state = 3;
}

// ---- input ---------------------------------------------------------------------

// Show the prompt and read one line into line[], in lower case. Returns its length.
// The prompt shows the moves left. An underscore marks the cursor.
func read_line() {
    var n = 0;
    var c;
    ink(GREEN);
    putn(moves);
    puts("> ");
    ink(PEACH);
    putc('_');
    ready = 1;
    while (1) {
        c = getc();
        if (c == 0) { frame(); continue; }
        if (c == CH_ENTER) break;
        if (c == CH_BACKSPACE) {
            if (n > 0) { n -= 1; putc(8); putc(8); putc('_'); }
        } else if (c >= 32 && c < 127 && n < 30) {
            putc(8);
            putc(c);
            putc('_');
            if (c >= 'A' && c <= 'Z') c += 32;
            poke(line + n, c);
            n += 1;
        }
    }
    ready = 0;
    turns += 1;
    putc(8);
    putc(10);
    col = 0;
    poke(line + n, 0);
    ink(WHITE);
    return n;
}

// The code of one word. A number sets numv and hasnum.
func lookup(p) {
    var i;
    var q = p;
    var v = 0;
    var neg = 0;
    var nd = 0;
    if (peek(q) == '-') { neg = 1; q += 1; }
    while (peek(q) >= '0' && peek(q) <= '9') {
        if (nd < 9) v = v * 10 + peek(q) - '0';
        nd += 1;
        q += 1;
    }
    if (nd > 0 && peek(q) == 0) {
        if (neg) v = -v;
        numv = v;
        hasnum = 1;
        return W_NUM;
    }
    for (i = 0; wtext[i]; i++) {
        if (strcmp(p, wtext[i]) == 0) return wcode[i];
    }
    return -1;
}

// Split the line into words and set verb, noun, numv, hasnum and badword.
func parse() {
    var p = line;
    var q;
    var code;
    var more;
    verb = -1;
    noun = -1;
    hasnum = 0;
    badword = 0;
    while (1) {
        while (peek(p) == 32) p += 1;
        if (peek(p) == 0) break;
        q = p;
        while (peek(q) && peek(q) != 32) q += 1;
        more = peek(q);
        poke(q, 0);
        code = lookup(p);
        if (code == -1) {
            if (badword == 0) badword = p;
        } else if (code != W_FILL) {
            if (verb == -1) verb = code;
            else if (noun == -1 && code != W_NUM) noun = code;
        }
        if (more == 0) break;
        p = q + 1;
    }
}

// ---- actions -------------------------------------------------------------------

func walk(dir) {
    var t = exit_to(room, dir);
    if (t == -1) { sayl("You cannot go that way."); return; }
    if (t == -2) {
        if (dared != 10 + dir) {
            sayl("That way lies the unused end of the kernel area. Its bytes are 0, and opcode 0x00 is HALT. The CPU would stop and never start again. Type the direction again to go anyway.");
            dare = 10 + dir;
            return;
        }
        lose(4);
        return;
    }
    if (t == -3) {
        if (dared != 10 + dir) {
            sayl("East of here is 0x100000. An access there is fault 3, and the kernel would end you. Type the direction again to reach out anyway.");
            dare = 10 + dir;
            return;
        }
        lose(3);
        return;
    }
    room = t;
    moves -= 1;
    if (moves <= 0) { lose(1); return; }
    enter_room();
    if (moves == 20 || moves == 5) {
        ink(PINK);
        arg[0] = moves;
        sayl("Only %d moves are left.");
        ink(WHITE);
    }
}

// Take item it off the stack. Only the top word can be taken, and only with POP.
func pop_item(it) {
    if (loc[POP] != INV) {
        sayl("The words are on the stack. Only POP takes a word off the stack, and you hold no POP.");
        return;
    }
    if (pile[npile - 1] != it) {
        arg[0] = iname[it]; arg[1] = iname[pile[npile - 1]];
        sayl("%s is not the top word. POP gives only the word at sp, and that is %s.");
        return;
    }
    npile -= 1;
    loc[it] = INV;
    arg[0] = iname[it];
    sayl("POP reads the word at sp and raises sp by 4. You hold %s now.");
}

func take() {
    var it;
    if (noun < 0) { sayl("Take what?"); return; }
    if (noun < W_ITEM || noun >= W_IRET) { sayl("You cannot take that."); return; }
    it = noun - W_ITEM;
    arg[0] = iname[it];
    if (loc[it] == INV) { sayl("You already hold %s."); return; }
    if (loc[it] != room) { sayl("You see no %s here."); return; }
    if (it == SYS && room == SHELF) {
        sayl("That SYS is a part of the read-only store. Taking it away would change the store. Reading is allowed, so it can be copied.");
        return;
    }
    if (it == POP && room == KEYB) {
        arg[0] = peekw(0xF0000);
        if ((arg[0] & 1) == 0) {
            sayl("POP does not come free. KEYS reads %d, so bit 0 is 0. Hold the Up arrow down while you press Enter.");
            return;
        }
        loc[POP] = INV;
        sayl("KEYS reads %d. Bit 0 is 1, and POP comes free. You hold POP now.");
        return;
    }
    if (room == STACK) { pop_item(it); return; }
    loc[it] = INV;
    sayl("You take %s.");
}

func drop() {
    var it;
    var k = kind(room);
    if (noun < 0) { sayl("Drop what?"); return; }
    if (noun < W_ITEM || noun >= W_IRET) { sayl("You cannot drop that."); return; }
    it = noun - W_ITEM;
    arg[0] = iname[it];
    if (loc[it] != INV) { sayl("You do not hold %s."); return; }
    if (k == 1) { sayl("Putting %s down here would be a write to the store. The store is read-only, so you keep it."); return; }
    if (k != 2) { sayl("You can put an instruction down only in RAM. You keep %s."); return; }
    if (room == STACK) {
        if (it == POP) { sayl("If you pushed POP, you would have no POP to get it back. You keep it."); return; }
        pile[npile] = it;
        npile += 1;
        loc[it] = STACK;
        sayl("PUSH lowers sp by 4 and stores the word. %s is now the top word of the stack.");
        return;
    }
    loc[it] = room;
    sayl("You put %s down.");
}

func examine() {
    var it;
    if (noun < 0) { sayl("Examine what?"); return; }
    if (noun == W_IRET) {
        if (room == IRQ) sayl("IRET, opcode 0x1A. It pops the flags, then pops pc. It is the last instruction of the handler. Type IRET to use it.");
        else sayl("You see no IRET here.");
        return;
    }
    if (noun < W_ITEM) { sayl("LOOK shows the room. EXAMINE describes an instruction."); return; }
    it = noun - W_ITEM;
    arg[0] = iname[it];
    if (loc[it] != INV && loc[it] != room) { sayl("You see no %s here."); return; }
    sayl(idesc[it]);
}

func inventory() {
    if (list_at(INV, "You hold:") == 0) sayl("You hold nothing.");
}

func do_pop() {
    if (room != STACK) { sayl("The words you pushed are at the stack, just below 0xE0000. POP is of use there."); return; }
    if (npile == 0) { sayl("Only the return address is left. If you popped it, main could not return to the kernel. You leave it."); return; }
    pop_item(pile[npile - 1]);
}

// STW writes a word. What happens depends on the kind of memory in the room.
func do_write() {
    var k = kind(room);
    if (k == 1) {
        if (dared != 3) {
            sayl("The store is read-only. A write here is fault 4, and the kernel would end you. Type it again to write anyway.");
            dare = 3;
            return;
        }
        lose(2);
        return;
    }
    if (k == 0) { sayl("Nothing protects the kernel from a write. You would damage the code that has to take you back, so you do not write."); return; }
    if (room == VIDEO) {
        sayl("You store the byte 9 in the last 6 bytes of video memory, 0xE95FA to 0xE95FF. Color 9 is yellow. Look at the bottom right corner of the screen.");
        fill(0xE95FA, 9, 6);
        return;
    }
    if (room == SOUND) {
        pokew(0xF0010, 440);
        pokew(0xF0014, 200);
        sayl("You write 440 to SND_FREQ and then 200 to SND_DUR. The second write starts the tone.");
        return;
    }
    if (room == SERIAL) {
        pokew(0xF0018, 33);
        sayl("You write the byte 33 to SERIAL. It goes to the host console as an exclamation mark.");
        return;
    }
    if (room == TIMER) { sayl("A write of 0 to TIMER_CTL would stop the timer interrupt. Then frame() would wait forever. You do not write."); return; }
    if (k == 3) { sayl("You write a word. This register does not take writes, so nothing changes."); return; }
    poke(0x80000, peek(0x80000) + 1);
    arg[0] = peek(0x80000);
    sayl("You add 1 to the byte at 0x80000 and store it. It reads %d now.");
}

// WAIT: the next timer interrupt takes the player to the handler in the kernel.
func do_wait() {
    if (kind(room) == 0) {
        sayl("The CPU cleared IE when it took the interrupt. With IE at 0 no interrupt is taken, so WAIT would never end. You do not wait.");
        return;
    }
    sayl("You stop and wait. Within 1/60 second the timer ticks. The CPU pushes your pc and the flags, clears IE and loads pc from the word at 0x08.");
    ret_room = room;
    room = IRQ;
    enter_room();
}

func do_iret() {
    if (room == IRQ) {
        sayl("IRET pops the flags and pc. You are back where the interrupt found you.");
        room = ret_room;
        enter_room();
        return;
    }
    if (kind(room) == 0) sayl("The IRET is the last instruction of the timer handler.");
    else sayl("You see no IRET here.");
}

func do_copy() {
    if (room == SHELF && loc[SYS] == SHELF) {
        loc[SYS] = INV;
        sayl("COPY reads the bytes of one SYS instruction from the store and writes them to your own RAM. The store has not changed. You hold SYS now.");
        return;
    }
    sayl("COPY works, but nothing here is worth copying.");
}

// SYS n. Call 0 is exit and wins the game. Some other calls are really made.
func do_sys() {
    var v;
    if (hasnum == 0) { sayl("SYS needs a call number, as in SYS 7."); return; }
    arg[0] = numv;
    if (numv < 0 || numv > 19) {
        arg[1] = sys(99);
        sayl("The kernel compares %d with 20 as unsigned numbers. It is not lower, so the kernel returns %d and does nothing else.");
        return;
    }
    if (numv == 0) { state = 2; return; }
    arg[1] = sname[numv];
    if (numv == 13) {
        tone(660, 150);
        sayl("Call 13 is tone. It plays 660 hertz for 150 milliseconds and returns. You are still lost.");
        return;
    }
    if (numv == 5) v = keys();
    else if (numv == 6) v = frame();
    else if (numv == 7) v = ticks();
    else if (numv == 14) v = rand(100);
    else {
        sayl("Call %d is %s. It would do its work and return to you. You would still be lost, so you do not make it.");
        return;
    }
    arg[2] = v;
    sayl("Call %d is %s. The kernel runs it and returns %d in r0. You are still lost.");
}

func use() {
    var it;
    if (noun < 0) { sayl("Use what?"); return; }
    if (noun == W_IRET) { do_iret(); return; }
    if (noun < W_ITEM) { sayl("You cannot use that."); return; }
    it = noun - W_ITEM;
    arg[0] = iname[it];
    if (loc[it] != INV) { sayl("You hold no %s."); return; }
    if (it == POP) do_pop();
    else if (it == STW) do_write();
    else if (it == WAIT) do_wait();
    else if (it == COPY) do_copy();
    else do_sys();
}

func help() {
    sayl("Walk with N, S, E, W, U and D. LOOK or L shows the room again. EXAMINE or X describes an instruction. TAKE, DROP and INVENTORY or I work on instructions. USE runs an instruction you hold. The names POP, WRITE, WAIT, COPY and IRET work as commands too, and so does SYS with a number. HINT gives a hint. QUIT goes back to the title. Esc returns to the real shell.");
}

// One hint for the next step of the shortest way.
func hint() {
    if (loc[SYS] == INV) sayl("SYS n makes system call n. The system call table in the kernel lists the numbers. Call 0 is exit. Type SYS 0.");
    else if (loc[COPY] == INV) {
        if (kind(room) == 0) sayl("IRET at the end of the timer handler takes you back out of the kernel.");
        else sayl("Programs call the kernel with SYS. The stored programs are west of the load address. The store is read-only, but COPY only reads it.");
    }
    else if (kind(room) == 0) sayl("The kernel uses COPY to scroll the screen and to load programs. It lies in the kernel code, up from the timer handler.");
    else if (loc[WAIT] == INV) sayl("WAIT stops a program until an interrupt is taken. The timer interrupt makes the CPU jump into the kernel. Type WAIT.");
    else if (loc[POP] == INV) sayl("The words you once pushed are on the stack, west of video memory. POP takes the top word first.");
    else sayl("POP is at the keyboard device, north of the device registers at 0xF0000. Bit 0 of KEYS has to be 1, so hold the Up arrow down while you press Enter on TAKE POP.");
}

// Carry out the parsed command.
func act() {
    dared = dare;
    dare = 0;
    if (badword) {
        arg[0] = badword;
        sayl("I do not know the word \"%s\". Type HELP for the words I know.");
        return;
    }
    if (verb < 0) { sayl("Type a command and press Enter. HELP lists the words."); return; }
    if (verb == W_NUM) { sayl("A number alone does nothing. SYS takes a number, as in SYS 7."); return; }
    if (verb <= 5) { walk(verb); return; }
    if (verb >= W_ITEM) { noun = verb; verb = V_USE; }
    if (verb == V_GO) {
        if (noun >= 0 && noun <= 5) walk(noun);
        else sayl("Go where? Type N, S, E, W, U or D.");
    }
    else if (verb == V_LOOK && noun < 0) show_room(1);
    else if (verb == V_LOOK || verb == V_EXAM) examine();
    else if (verb == V_TAKE) take();
    else if (verb == V_DROP) drop();
    else if (verb == V_INV) inventory();
    else if (verb == V_USE) use();
    else if (verb == V_HELP) help();
    else if (verb == V_HINT) hint();
    else {
        if (dared != 4) { sayl("This ends the game. Type QUIT again to go back to the title."); dare = 4; }
        else state = 0;
    }
}

// ---- screens -------------------------------------------------------------------

// The title screen with the rules. Waits for Enter.
func title() {
    var c;
    state = 0;
    cls(BLACK);
    col = 0;
    ink(YELLOW);
    sayl("LOST IN MEMORY");
    nl();
    ink(WHITE);
    sayl("You are a small program. The kernel loaded you at 0x40000 and called you. Now you are lost in the memory of this machine.");
    sayl("Find a way to end with exit code 0, so that the shell comes back. The rooms are real parts of the machine, and the numbers are read from it as you look.");
    arg[0] = MOVES;
    sayl("You have %d moves. A walk into another room costs 1. At 0 moves the user presses Esc and the kernel stops you. A CPU fault or a HALT also loses the game.");
    nl();
    ink(GREEN);
    sayl("Type a command and press Enter. HELP lists the words.");
    say("Enter starts. Esc returns to the shell.");
    ready = 2;
    while (1) {
        c = getc();
        if (c == CH_ENTER) break;
        if (c == 0) frame();
    }
    ready = 0;
}

// The win or lose screen. Returns 1 when the player wants to leave to the shell.
func ending() {
    var c;
    cls(BLACK);
    col = 0;
    ink(WHITE);
    if (state == 2) {
        sayl("You run SYS 0. The CPU pushes the address of your next instruction and the flags, sets r0 to 0 and loads pc from the word at 0x0C. The kernel finds entry 0, exit. It restores its own stack pointer. That ends the program.");
        nl();
        ink(GREEN);
        sayl("> _");
        nl();
        ink(YELLOW);
        arg[0] = MOVES - moves;
        arg[1] = MOVES;
        sayl("YOU WIN. You ended with exit code 0 and the shell is back. You used %d of %d moves.");
        tone(523, 100);
        pause(7);
        tone(659, 100);
        pause(7);
        tone(784, 200);
    } else {
        if (why == 1) sayl("Your moves are used up. The user holds Esc. The timer handler reads bit 7 of KEYS and ends you with exit code -1. The shell prints \"Stopped with Esc.\"");
        else if (why == 2) sayl("You write a word to the store. The store is read-only. The CPU puts 4 in the FAULT register and jumps through the fault vector at 0x04. The kernel ends you with exit code -2. The shell prints \"Stopped by CPU fault 4.\"");
        else if (why == 3) sayl("You read the byte at 0x100000. No memory is there. The CPU puts 3 in the FAULT register and jumps through the fault vector at 0x04. The kernel ends you with exit code -2. The shell prints \"Stopped by CPU fault 3.\"");
        else sayl("You enter the unused end of the kernel area, and the CPU runs the bytes there. They are 0. Opcode 0x00 is HALT. The CPU stops, and no interrupt starts it again. The shell never comes back.");
        nl();
        ink(PINK);
        sayl("YOU LOSE. You did not end with exit code 0.");
        tone(110, 400);
    }
    nl();
    ink(GREEN);
    sayl("Press Enter for the title. Press Q to leave to the real shell.");
    ready = 3;
    while (1) {
        c = getc();
        if (c == CH_ENTER) break;
        if (c == 'q' || c == 'Q') break;
        if (c == 0) frame();
    }
    ready = 0;
    return c != CH_ENTER;
}

func main() {
    var a[1];            // must be the first local: a is at fp - 4
    // The kernel called this program with CALL, so the return address is at fp + 4.
    ret_addr = a[2];
    while (1) {
        title();
        new_game();
        cls(BLACK);
        col = 0;
        enter_room();
        while (state == 1) {
            read_line();
            parse();
            act();
        }
        if (state) {
            if (ending()) return 0;
        }
    }
}
