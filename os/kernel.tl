// Hearth: the operating system of this machine, written in Tally.
// It runs as CINDER-32 machine code. See docs/os.md.
// The entry points (reset, interrupt, fault, system call) are in os/boot.asm.

const VRAM = 0xE0000;
const SW = 240;
const SH = 160;
const COLS = 40;
const ROWS = 20;
const IO_KEYS = 0xF0000;
const IO_KEYCH = 0xF0004;
const IO_TIMER = 0xF000C;
const IO_SNDF = 0xF0010;
const IO_SNDD = 0xF0014;
const IO_SERIAL = 0xF0018;
const IO_FAULT = 0xF001C;
const STORE = 0x10000;       // read-only program store
const LOAD = 0x40000;        // programs are copied here and started here
const ENTRY = 32;            // size of one directory entry in the store

var ticks;                   // counted by the timer interrupt handler
var running;                 // 1 while a program from the store runs
var saved_sp;                // kernel stack pointer while a program runs
var cur_prog;                // 0 in the shell, otherwise 1 + index of the running program
var used_gfx;                // set when the program draws graphics
var cx;                      // text cursor column
var cy;                      // text cursor row
var fg = 15;
var bg = 0;
var seed = 20261211;
var sel = -1;                // program picked with the up and down keys
var line[24];                // input line, used as 96 bytes

extern func exec(addr);
extern func kill(code);

// 5 x 7 pixel font for ASCII 32 to 126. Five column bytes per character. Bit 0 is the top row.
var font[] = {
  0x00,0x00,0x00,0x00,0x00, 0x00,0x00,0x5F,0x00,0x00, 0x00,0x07,0x00,0x07,0x00, 0x14,0x7F,0x14,0x7F,0x14,
  0x24,0x2A,0x7F,0x2A,0x12, 0x23,0x13,0x08,0x64,0x62, 0x36,0x49,0x55,0x22,0x50, 0x00,0x05,0x03,0x00,0x00,
  0x00,0x1C,0x22,0x41,0x00, 0x00,0x41,0x22,0x1C,0x00, 0x14,0x08,0x3E,0x08,0x14, 0x08,0x08,0x3E,0x08,0x08,
  0x00,0x50,0x30,0x00,0x00, 0x08,0x08,0x08,0x08,0x08, 0x00,0x60,0x60,0x00,0x00, 0x20,0x10,0x08,0x04,0x02,
  0x3E,0x51,0x49,0x45,0x3E, 0x00,0x42,0x7F,0x40,0x00, 0x42,0x61,0x51,0x49,0x46, 0x21,0x41,0x45,0x4B,0x31,
  0x18,0x14,0x12,0x7F,0x10, 0x27,0x45,0x45,0x45,0x39, 0x3C,0x4A,0x49,0x49,0x30, 0x01,0x71,0x09,0x05,0x03,
  0x36,0x49,0x49,0x49,0x36, 0x06,0x49,0x49,0x29,0x1E, 0x00,0x36,0x36,0x00,0x00, 0x00,0x56,0x36,0x00,0x00,
  0x08,0x14,0x22,0x41,0x00, 0x14,0x14,0x14,0x14,0x14, 0x00,0x41,0x22,0x14,0x08, 0x02,0x01,0x51,0x09,0x06,
  0x32,0x49,0x79,0x41,0x3E, 0x7E,0x11,0x11,0x11,0x7E, 0x7F,0x49,0x49,0x49,0x36, 0x3E,0x41,0x41,0x41,0x22,
  0x7F,0x41,0x41,0x22,0x1C, 0x7F,0x49,0x49,0x49,0x41, 0x7F,0x09,0x09,0x09,0x01, 0x3E,0x41,0x49,0x49,0x7A,
  0x7F,0x08,0x08,0x08,0x7F, 0x00,0x41,0x7F,0x41,0x00, 0x20,0x40,0x41,0x3F,0x01, 0x7F,0x08,0x14,0x22,0x41,
  0x7F,0x40,0x40,0x40,0x40, 0x7F,0x02,0x0C,0x02,0x7F, 0x7F,0x04,0x08,0x10,0x7F, 0x3E,0x41,0x41,0x41,0x3E,
  0x7F,0x09,0x09,0x09,0x06, 0x3E,0x41,0x51,0x21,0x5E, 0x7F,0x09,0x19,0x29,0x46, 0x46,0x49,0x49,0x49,0x31,
  0x01,0x01,0x7F,0x01,0x01, 0x3F,0x40,0x40,0x40,0x3F, 0x1F,0x20,0x40,0x20,0x1F, 0x3F,0x40,0x38,0x40,0x3F,
  0x63,0x14,0x08,0x14,0x63, 0x07,0x08,0x70,0x08,0x07, 0x61,0x51,0x49,0x45,0x43, 0x00,0x7F,0x41,0x41,0x00,
  0x02,0x04,0x08,0x10,0x20, 0x00,0x41,0x41,0x7F,0x00, 0x04,0x02,0x01,0x02,0x04, 0x40,0x40,0x40,0x40,0x40,
  0x00,0x01,0x02,0x04,0x00, 0x20,0x54,0x54,0x54,0x78, 0x7F,0x48,0x44,0x44,0x38, 0x38,0x44,0x44,0x44,0x20,
  0x38,0x44,0x44,0x48,0x7F, 0x38,0x54,0x54,0x54,0x18, 0x08,0x7E,0x09,0x01,0x02, 0x0C,0x52,0x52,0x52,0x3E,
  0x7F,0x08,0x04,0x04,0x78, 0x00,0x44,0x7D,0x40,0x00, 0x20,0x40,0x44,0x3D,0x00, 0x7F,0x10,0x28,0x44,0x00,
  0x00,0x41,0x7F,0x40,0x00, 0x7C,0x04,0x18,0x04,0x78, 0x7C,0x08,0x04,0x04,0x78, 0x38,0x44,0x44,0x44,0x38,
  0x7C,0x14,0x14,0x14,0x08, 0x08,0x14,0x14,0x18,0x7C, 0x7C,0x08,0x04,0x04,0x08, 0x48,0x54,0x54,0x54,0x20,
  0x04,0x3F,0x44,0x40,0x20, 0x3C,0x40,0x40,0x20,0x7C, 0x1C,0x20,0x40,0x20,0x1C, 0x3C,0x40,0x30,0x40,0x3C,
  0x44,0x28,0x10,0x28,0x44, 0x0C,0x50,0x50,0x50,0x3C, 0x44,0x64,0x54,0x4C,0x44, 0x00,0x08,0x36,0x41,0x00,
  0x00,0x00,0x7F,0x00,0x00, 0x00,0x41,0x36,0x08,0x00, 0x08,0x04,0x08,0x10,0x08
};

// ---- drawing ---------------------------------------------------------------

// Draw one character with its top left corner at pixel (x, y). Pixels outside the screen are skipped.
func glyph(x, y, c, color) {
    var col;
    var bits;
    var px;
    var py;
    if (c < 32 || c > 126) c = 63;
    c = (c - 32) * 5;
    for (col = 0; col < 5; col++) {
        bits = font[c + col];
        px = x + col;
        if (px >= 0 && px < SW) {
            py = y;
            while (bits) {
                if ((bits & 1) && py >= 0 && py < SH) poke(VRAM + py * SW + px, color);
                bits = bits >> 1;
                py += 1;
            }
        }
    }
}

func draw_rect(x, y, w, h, c) {
    var p;
    if (x < 0) { w += x; x = 0; }
    if (y < 0) { h += y; y = 0; }
    if (x + w > SW) w = SW - x;
    if (y + h > SH) h = SH - y;
    if (w <= 0 || h <= 0) return 0;
    p = VRAM + y * SW + x;
    while (h > 0) {
        fill(p, c, w);
        p += SW;
        h -= 1;
    }
    return 0;
}

func draw_text(x, y, s, color) {
    while (peek(s)) {
        glyph(x, y, peek(s), color);
        x += 6;
        s += 1;
    }
    return x;
}

// Write n as decimal digits into buf (bytes). Returns buf.
func to_dec(n, buf) {
    var tmp[3];
    var i = 0;
    var p = buf;
    var neg = 0;
    if (n < 0) { neg = 1; }
    // Work with negative values so that -2147483648 is handled.
    if (n > 0) n = -n;
    poke(tmp, 48 - n % 10);
    n = n / 10;
    i = 1;
    while (n) {
        poke(tmp + i, 48 - n % 10);
        n = n / 10;
        i += 1;
    }
    if (neg) { poke(p, 45); p += 1; }
    while (i > 0) {
        i -= 1;
        poke(p, peek(tmp + i));
        p += 1;
    }
    poke(p, 0);
    return buf;
}

// ---- text console ------------------------------------------------------------

func cell_clear(col, row) {
    draw_rect(col * 6, row * 8, 6, 8, bg);
}

func con_putc(c) {
    pokew(IO_SERIAL, c);
    if (c == 10) {
        cx = 0;
        cy += 1;
    } else if (c == 8) {
        if (cx > 0) { cx -= 1; cell_clear(cx, cy); }
    } else {
        cell_clear(cx, cy);
        glyph(cx * 6, cy * 8, c, fg);
        cx += 1;
        if (cx >= COLS) { cx = 0; cy += 1; }
    }
    if (cy >= ROWS) {
        copy(VRAM, VRAM + 8 * SW, SW * (SH - 8));
        fill(VRAM + SW * (SH - 8), bg, 8 * SW);
        cy = ROWS - 1;
    }
}

func con_puts(s) {
    while (peek(s)) { con_putc(peek(s)); s += 1; }
}

func con_putn(n) {
    var buf[3];
    con_puts(to_dec(n, buf));
}

func con_cls(c) {
    fill(VRAM, c, SW * SH);
    bg = c;
    cx = 0;
    cy = 0;
}

// ---- system calls --------------------------------------------------------------
// boot.asm calls these through its table. Each one has five parameters.

func sys_exit(code, u2, u3, u4, u5) { kill(code); }
func sys_putc(c, u2, u3, u4, u5) { con_putc(c); return 0; }
func sys_puts(s, u2, u3, u4, u5) { con_puts(s); return 0; }
func sys_putn(n, u2, u3, u4, u5) { con_putn(n); return 0; }
func sys_getc(u1, u2, u3, u4, u5) { return peekw(IO_KEYCH); }
func sys_keys(u1, u2, u3, u4, u5) { return peekw(IO_KEYS); }
func sys_frame(u1, u2, u3, u4, u5) { wait(); return ticks; }
func sys_ticks(u1, u2, u3, u4, u5) { return ticks; }
func sys_cls(c, u2, u3, u4, u5) { used_gfx = 1; con_cls(c); return 0; }
func sys_pset(x, y, c, u4, u5) {
    used_gfx = 1;
    if (x >= 0 && x < SW && y >= 0 && y < SH) poke(VRAM + y * SW + x, c);
    return 0;
}
func sys_rect(x, y, w, h, c) { used_gfx = 1; return draw_rect(x, y, w, h, c); }
func sys_text(x, y, s, c, u5) { used_gfx = 1; return draw_text(x, y, s, c); }
func sys_num(x, y, n, c, u5) {
    var buf[3];
    used_gfx = 1;
    return draw_text(x, y, to_dec(n, buf), c);
}
func sys_tone(freq, ms, u3, u4, u5) {
    pokew(IO_SNDF, freq);
    pokew(IO_SNDD, ms);
    return 0;
}
func sys_rand(n, u2, u3, u4, u5) {
    seed = seed * 1103515245 + 12345;
    if (n <= 0) return 0;
    return ((seed >> 16) & 0x7FFF) % n;
}
func sys_srand(s, u2, u3, u4, u5) { seed = s; return 0; }
func sys_locate(col, row, u3, u4, u5) {
    if (col >= 0 && col < COLS) cx = col;
    if (row >= 0 && row < ROWS) cy = row;
    return 0;
}
func sys_color(f, b, u3, u4, u5) { fg = f; bg = b; return 0; }
func sys_pget(x, y, u3, u4, u5) {
    if (x >= 0 && x < SW && y >= 0 && y < SH) return peek(VRAM + y * SW + x);
    return 0;
}
// Draw a w by h picture. src points to one word per pixel. Value 0 is transparent.
func sys_blit(x, y, w, h, src) {
    var i;
    var j;
    var c;
    var px;
    var py;
    used_gfx = 1;
    for (j = 0; j < h; j++) {
        py = y + j;
        if (py >= 0 && py < SH) {
            for (i = 0; i < w; i++) {
                c = src[i];
                px = x + i;
                if (c && px >= 0 && px < SW) poke(VRAM + py * SW + px, c);
            }
        }
        src += w * 4;
    }
    return 0;
}

// ---- program store ---------------------------------------------------------------
// Store layout: word 0 magic, word 1 program count, word 2 autorun (0 or 1 + index).
// Then one 32-byte entry per program: 16 name bytes, address, size, address of the about text.

func prog_count() { return peekw(STORE + 4); }
func prog_entry(i) { return STORE + 16 + i * ENTRY; }

func streq(a, b) {
    while (peek(a) && peek(a) == peek(b)) { a += 1; b += 1; }
    return peek(a) == peek(b);
}

func prog_find(name) {
    var i;
    for (i = 0; i < prog_count(); i++) {
        if (streq(name, prog_entry(i))) return i;
    }
    return -1;
}

// Copy program i into RAM and run it. Returns its exit code.
func prog_run(i) {
    var e = prog_entry(i);
    var code;
    copy(LOAD, peekw(e + 16), peekw(e + 20));
    while (peekw(IO_KEYCH)) { }
    seed = seed + ticks * 7919;
    used_gfx = 0;
    cur_prog = i + 1;
    code = exec(LOAD);
    cur_prog = 0;
    sys_tone(0, 0, 0, 0, 0);
    fg = 15;
    if (used_gfx || code < 0) con_cls(0);
    bg = 0;
    while (peekw(IO_KEYCH)) { }
    // In the shell, start the prompt on a fresh line. Batch mode leaves the output as it is.
    if (cx > 0 && peekw(STORE + 8) == 0) con_putc(10);
    if (code == -1) con_puts("Stopped with Esc.\n");
    if (code == -2) {
        con_puts("Stopped by CPU fault ");
        con_putn(peekw(IO_FAULT));
        con_puts(".\n");
    }
    return code;
}

// ---- shell -----------------------------------------------------------------------

func list() {
    var i;
    var e;
    for (i = 0; i < prog_count(); i++) {
        e = prog_entry(i);
        con_puts("  ");
        con_puts(e);
        // At least one space after the name, then pad to column 14.
        con_putc(32);
        while (cx < 14) con_putc(32);
        con_putn(peekw(e + 20));
        con_puts(" bytes\n    ");
        con_puts(peekw(e + 24));
        con_putc(10);
    }
}

func help() {
    con_puts("Commands:\n");
    con_puts("  list       show the programs\n");
    con_puts("  run NAME   run a program\n");
    con_puts("  cls        clear the screen\n");
    con_puts("  time       show seconds since boot\n");
    con_puts("  about      about this system\n");
    con_puts("Up and Down pick a program.\n");
    con_puts("Esc stops a running program.\n");
}

func about() {
    con_puts("Hearth runs on the CINDER-32 CPU.\n");
    con_puts("The kernel and all programs are\n");
    con_puts("machine code built by the Tally\n");
    con_puts("compiler and the assembler.\n");
}

// Read one line from the keyboard into line. Returns its length.
func readline() {
    var n = 0;
    var c;
    var count = prog_count();
    var name;
    while (1) {
        c = peekw(IO_KEYCH);
        if (c == 0) {
            // Blink a cursor under the next character cell.
            if ((ticks / 20) & 1) draw_rect(cx * 6, cy * 8 + 7, 5, 1, bg);
            else draw_rect(cx * 6, cy * 8 + 7, 5, 1, fg);
            wait();
            continue;
        }
        draw_rect(cx * 6, cy * 8 + 7, 5, 1, bg);
        if (c == 10) {
            poke(line + n, 0);
            con_putc(10);
            return n;
        }
        if (c == 8) {
            if (n > 0) { n -= 1; con_putc(8); }
        } else if ((c == 17 || c == 18) && count > 0) {
            if (c == 18) sel = (sel + 1) % count;
            else if (sel <= 0) sel = count - 1;
            else sel -= 1;
            while (n > 0) { n -= 1; con_putc(8); }
            copy(line, "run ", 4);
            n = 4;
            name = prog_entry(sel);
            while (peek(name)) { poke(line + n, peek(name)); n += 1; name += 1; }
            poke(line + n, 0);
            con_puts(line);
        } else if (c >= 32 && c < 127 && n < 36) {
            poke(line + n, c);
            n += 1;
            con_putc(c);
        }
    }
}

func shell_exec() {
    var p = line;
    var arg;
    var i;
    while (peek(p) == 32) p += 1;
    if (peek(p) == 0) return 0;
    arg = p;
    while (peek(arg) && peek(arg) != 32) arg += 1;
    if (peek(arg)) {
        poke(arg, 0);
        arg += 1;
        while (peek(arg) == 32) arg += 1;
    }
    if (streq(p, "help")) help();
    else if (streq(p, "list") || streq(p, "ls")) list();
    else if (streq(p, "cls")) con_cls(0);
    else if (streq(p, "about")) about();
    else if (streq(p, "time")) { con_putn(ticks / 60); con_puts(" seconds\n"); }
    else {
        if (streq(p, "run")) p = arg;
        i = prog_find(p);
        if (i >= 0) prog_run(i);
        else if (peek(p) == 0) con_puts("Usage: run NAME\n");
        else { con_puts("Unknown: "); con_puts(p); con_puts("\nType help for commands.\n"); }
    }
    return 0;
}

func kmain() {
    var auto;
    pokew(IO_TIMER, 1);
    ien(1);
    con_cls(0);
    auto = peekw(STORE + 8);
    if (auto) {
        // Batch mode for tests: run one program, then halt.
        prog_run(auto - 1);
        halt();
    }
    fg = 9;
    con_puts("HEARTH 1.0 on CINDER-32\n");
    fg = 15;
    con_putn(prog_count());
    con_puts(" programs in the store.\n");
    con_puts("Type help for commands.\n");
    while (1) {
        fg = 10;
        con_puts("> ");
        fg = 15;
        readline();
        shell_exec();
    }
}
