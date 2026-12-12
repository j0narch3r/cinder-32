// Standard library for Tally programs that run under Hearth.
// Use it with:  include "lib.tl";
// Each function below makes one system call. See docs/os.md.

const SCREEN_W = 240;
const SCREEN_H = 160;

// Button bits returned by keys().
const KEY_UP = 1;
const KEY_DOWN = 2;
const KEY_LEFT = 4;
const KEY_RIGHT = 8;
const KEY_A = 16;       // Z or Space
const KEY_B = 32;       // X
const KEY_ENTER = 64;
const KEY_ESC = 128;

// Character codes returned by getc() for special keys.
const CH_BACKSPACE = 8;
const CH_ENTER = 10;
const CH_ESC = 27;
const CH_UP = 17;
const CH_DOWN = 18;
const CH_LEFT = 19;
const CH_RIGHT = 20;

// Colors.
const BLACK = 0;
const DARK_BLUE = 1;
const DARK_PURPLE = 2;
const DARK_GREEN = 3;
const BROWN = 4;
const DARK_GRAY = 5;
const LIGHT_GRAY = 6;
const RED = 7;
const ORANGE = 8;
const YELLOW = 9;
const GREEN = 10;
const BLUE = 11;
const LAVENDER = 12;
const PINK = 13;
const PEACH = 14;
const WHITE = 15;

func exit(code) { sys(0, code); }                 // end the program
func putc(c) { return sys(1, c); }                // print a character at the text cursor
func puts(s) { return sys(2, s); }                // print a string at the text cursor
func putn(n) { return sys(3, n); }                // print a signed decimal number
func getc() { return sys(4); }                    // next typed character, or 0
func keys() { return sys(5); }                    // bit mask of held buttons
func frame() { return sys(6); }                   // wait for the next 1/60 second tick; returns the tick count
func ticks() { return sys(7); }                   // tick count since boot
func cls(c) { return sys(8, c); }                 // fill the screen with color c and home the text cursor
func pset(x, y, c) { return sys(9, x, y, c); }    // set one pixel
func rect(x, y, w, h, c) { return sys(10, x, y, w, h, c); }   // filled rectangle, clipped to the screen
func text(x, y, s, c) { return sys(11, x, y, s, c); }         // draw a string at a pixel position; returns the x after it
func num(x, y, n, c) { return sys(12, x, y, n, c); }          // draw a number at a pixel position; returns the x after it
func tone(freq, ms) { return sys(13, freq, ms); } // play a square wave
func rand(n) { return sys(14, n); }               // random number from 0 to n - 1 (n up to 32768)
func srand(s) { return sys(15, s); }              // set the random seed
func locate(col, row) { return sys(16, col, row); }  // move the text cursor (40 columns, 20 rows)
func color(f, b) { return sys(17, f, b); }        // set text colors for putc, puts and putn
func pget(x, y) { return sys(18, x, y); }         // read one pixel
func blit(x, y, w, h, src) { return sys(19, x, y, w, h, src); }  // draw a picture: one word per pixel, 0 is transparent

// Helpers written in Tally.
func abs(x) { if (x < 0) return -x; return x; }
func min(a, b) { if (a < b) return a; return b; }
func max(a, b) { if (a > b) return a; return b; }

func strlen(s) {
    var n = 0;
    while (peek(s + n)) n += 1;
    return n;
}

// Returns 0 when the strings are equal, a negative number when a sorts first, a positive number otherwise.
func strcmp(a, b) {
    while (peek(a) && peek(a) == peek(b)) { a += 1; b += 1; }
    return peek(a) - peek(b);
}

// Wait n ticks.
func pause(n) {
    while (n > 0) { frame(); n -= 1; }
}
