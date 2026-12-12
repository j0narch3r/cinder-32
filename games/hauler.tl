// about: Fly crates from pad to pad.
// Cinder Hauler. The player flies a small craft with one engine over a rocky moon.
// The craft takes crates from the orange pad and puts them down on the green pad.
// A landing counts only when it is slow and upright. Any other touch is a crash.
//
// Globals that the test reads:
//   state      0 title, 1 flying, 2 landed, 3 crash pause, 4 level clear, 5 game over, 6 won
//   level, score, lives, fuel
//   px, py     left and top edge of the craft box, in 1/256 pixel
//   vx, vy     speed in 1/256 pixel per frame (vy is positive when the craft falls)
//   tilt       -3 to 3, 0 is upright
//   carrying   1 while a crate is on board
//   waiting    crates still on the cargo pad      delivered  crates on the target pad
//   ncrates    crates in this level               landings, crashes   counters for this game
//   crash_why  reason of the last crash (the WHY_ constants)
//   wind       sideways push, added to vx on every second frame of flight
//   ltime      frames since the craft was put on the base pad
//   burning    1 in a frame where the engine fired
//   ter[30]    top row of the ground for each 8 pixel column
//   pad_c[3], pad_n[3]   first column and number of columns of the base, cargo and target pad
//   ob_x[2], ob_y[2], ob_w[2], ob_h[2]   the moving blocks (ob_w is 0 when there is no block)
//   ob_x0[2], ob_y0[2], ob_axis[2], ob_rng[2]   the path of each block
include "lib.tl";

// ---- the numbers that define the flight ---------------------------------------
const FP = 256;            // fixed point scale: 1 pixel is 256 units
const GRAVITY = 4;         // added to vy on every frame of flight
const THRUST = 12;         // engine push per frame for an empty craft
const THRUST_LOADED = 9;   // engine push per frame for a craft that carries a crate
const TILT_UNIT = 16;      // the tilt tables below hold the push for an engine power of 16
const LAND_VY = 160;       // a landing needs vy from 0 to this value
const LAND_VX = 96;        // a landing needs vx from minus this value to this value
const MAX_TILT = 3;        // tilt goes from -3 to 3; a landing needs tilt 0
const SPEED_DIV = 16;      // the status line shows speeds in units of 16 (1/16 pixel per frame)
const LOW_FUEL = 100;      // the fuel number turns red and a beep sounds below this value

// ---- other rules ---------------------------------------------------------------
const NLEVELS = 6;
const START_LIVES = 3;
const PTS_CRATE = 100;     // points for each crate on the target pad
const FUEL_PER_POINT = 4;  // the fuel bonus is the fuel left divided by this
const PTS_CRAFT = 250;     // bonus for each craft left when the last level is clear

const CW = 9;              // craft box width in pixels
const CH = 9;              // craft box height in pixels
const TOP = 20;            // first row of the play area; the rows above hold the status lines
const COLS = 30;           // ground columns; each column is 8 pixels wide
const CRASH_FRAMES = 80;   // length of the pause after a crash
const CLEAR_FRAMES = 50;   // pause between the last delivery and the level clear box

const ST_TITLE = 0;
const ST_FLY = 1;
const ST_LANDED = 2;
const ST_CRASH = 3;
const ST_CLEAR = 4;
const ST_OVER = 5;
const ST_WON = 6;

const PAD_BASE = 0;
const PAD_CARGO = 1;
const PAD_TARGET = 2;

const WHY_GROUND = 1;      // touched the ground outside a pad
const WHY_WALL = 2;        // touched the left, right or top edge of the play area
const WHY_BLOCK = 3;       // touched a moving block
const WHY_FAST = 4;        // on a pad, but vy was above LAND_VY
const WHY_SIDE = 5;        // on a pad, but vx was outside the limit
const WHY_TILT = 6;        // on a pad, but the craft was not upright
const WHY_EDGE = 7;        // only part of the craft was over the pad
const WHY_FUEL = 8;        // the craft stands on a pad with no fuel and crates are left

const SKY = BLACK;
const ROCK = DARK_PURPLE;
const ROW_A = 1;           // y of the first status line
const ROW_B = 10;          // y of the second status line

// The direction of the engine push for each tilt, index tilt + 3, as x and y parts of 16.
// They follow the angles 0, 15, 30 and 45 degrees. There is no sine function, so this is a table.
var tilt_x[] = {-11, -8, -4, 0, 4, 8, 11};
var tilt_y[] = {-11, -14, -15, -16, -15, -14, -11};

// ---- level data ----------------------------------------------------------------
// Top row of the ground for each column, 30 values per level.
var lvl_ter[] = {
  118,124,132,132,132,132,138,142,146,146,142,140,136,136,136,136,140,146,150,148,142,134,126,126,126,126,122,116,110,104,
  100,112,140,140,140,140,134,120,104, 92, 88, 96,112,130,144,144,144,144,136,120,104, 96, 90, 90, 90, 90, 96,104,110,112,
   96,104,116,124,124,124,124,132,140,146,150,150,146,138,138,138,138,132,124,112,104,100,104,112,120,120,120,120,112,100,
  130,136,136,136,136,140,146,150,152,152,150,144,132,118,108,106,112,124,134,134,134,134,128,118,106, 98, 98, 98, 98, 90,
  110,116,122,122,122,128,138,146,150,148,140,128,118,112,112,112,112,118,130,142,150,152,150,144,136,136,136,128,116,104,
  140,146,146,146,140,128,116,110,114,126,138,146,150,142,142,142,148,152,150,140,126,112,104,100, 94, 94, 94,100,108,112
};
// For each level: first column and number of columns of the base pad, the cargo pad and the target pad.
var lvl_pad[] = {
   2, 4,  12, 4,  22, 4,
   2, 4,  22, 4,  14, 4,
  13, 4,   3, 4,  24, 4,
   1, 4,  25, 4,  18, 4,
  13, 4,  24, 3,   2, 3,
  13, 3,   1, 3,  24, 3
};
// For each level: crates, fuel, wind, frames between two wind turns (0 for a steady wind).
// The wind value is added to vx on every second frame. A positive wind blows to the right.
var lvl_set[] = {
  1,  600,  0,   0,
  1,  700,  0,   0,
  2, 1300,  1,   0,
  2, 1100,  0,   0,
  2, 1600, -2,   0,
  3, 2600,  2, 300
};
// For each level two blocks: width (0 for no block), height, x, y, axis (0 sideways, 1 up and down),
// length of the path in pixels, frames per pixel.
var lvl_ob[] = {
   0, 0,   0,  0, 0,   1, 1,    0, 0,   0,  0, 0,  1, 1,
   0, 0,   0,  0, 0,   1, 1,    0, 0,   0,  0, 0,  1, 1,
   0, 0,   0,  0, 0,   1, 1,    0, 0,   0,  0, 0,  1, 1,
  14, 8,  56, 68, 0,  70, 2,    0, 0,   0,  0, 0,  1, 1,
  12,10, 160, 56, 1,  70, 2,    0, 0,   0,  0, 0,  1, 1,
  14, 8,  42, 62, 0,  44, 2,   10,12, 158, 60, 1, 40, 3
};

// ---- state ---------------------------------------------------------------------
var state;
var level;
var score;
var lives;
var fuel;
var px;
var py;
var vx;
var vy;
var tilt;
var carrying;
var waiting;
var delivered;
var ncrates;
var landings;
var crashes;
var crash_why;
var wind;
var ltime;
var burning;
var ter[30];
var pad_c[3];
var pad_n[3];
var ob_x[2];
var ob_y[2];
var ob_w[2];
var ob_h[2];
var ob_x0[2];
var ob_y0[2];
var ob_axis[2];
var ob_rng[2];

var ob_div[2];           // frames per pixel of each block
var col_pad[30];         // pad number of each column, or -1
var fuel_max;            // fuel at the start of each try in this level
var wind_base;           // wind of this level
var wind_flip;           // frames between two wind turns, or 0
var bonus;               // fuel bonus of the level just cleared
var touch_pad;           // the pad that touch() found under the craft
var armed;               // 0 after a start or a landing, until the engine buttons are released once
var turn_wait;           // frames until a held Left or Right turns the craft again
var engine_wait;         // frames until the engine tone starts again
var timer;               // frames left in a pause
var prev_keys;
var shown_fuel;          // the numbers that are on the status line now
var shown_fall;
var shown_side;
var shown_tilt;
var tune_at;             // next note of the landing tune, or -1
var tune_end;
var tune_wait;
var tune[] = {330, 440, 554, 659, 880};
var rumble[] = {55, 91, 62, 110, 48, 83, 70, 97};   // the crash sound steps through these low tones
var why_text[] = {
  "",
  "The craft hit the ground.",
  "The craft hit the edge of the screen.",
  "The craft hit a block.",
  "The craft fell too fast.",
  "The craft moved sideways too fast.",
  "The craft was not upright.",
  "The craft was half off the pad.",
  "The fuel ran out."
};

// ---- drawing -------------------------------------------------------------------

func pad_color(i) {
    if (i == PAD_CARGO) return ORANGE;
    if (i == PAD_TARGET) return GREEN;
    return LIGHT_GRAY;
}

// Draw one pad: the colored strip and the crates below it.
// The cargo pad shows the crates that wait. The target pad shows one slot per crate.
func draw_pad(i) {
    var x = pad_c[i] * 8;
    var w = pad_n[i] * 8;
    var y = ter[pad_c[i]];
    var j;
    rect(x, y, w, 2, pad_color(i));
    rect(x, y + 2, w, 8, ROCK);
    if (i == PAD_CARGO) {
        for (j = 0; j < waiting; j++) rect(x + 1 + 8 * j, y + 3, 6, 6, ORANGE);
    }
    if (i == PAD_TARGET) {
        for (j = 0; j < ncrates; j++) {
            rect(x + 1 + 8 * j, y + 3, 6, 6, GREEN);
            if (j < delivered) rect(x + 2 + 8 * j, y + 4, 4, 4, ORANGE);
            else rect(x + 2 + 8 * j, y + 4, 4, 4, ROCK);
        }
    }
}

// Draw the craft in its box. The cabin leans to the side of the tilt.
func draw_craft() {
    var x = px >> 8;
    var y = py >> 8;
    rect(x + 3 + tilt, y, 3, 2, BLUE);
    rect(x + 2 + tilt * 2 / 3, y + 2, 5, 2, WHITE);
    rect(x + 1, y + 4, 7, 2, LIGHT_GRAY);
    if (carrying) rect(x + 3, y + 3, 3, 3, ORANGE);
    rect(x, y + 6, 1, 3, LIGHT_GRAY);
    rect(x + 8, y + 6, 1, 3, LIGHT_GRAY);
    rect(x, y + 8, 2, 1, WHITE);
    rect(x + 7, y + 8, 2, 1, WHITE);
    if (burning) {
        var fx = x + 3;
        if (tilt > 0) fx -= 1;
        if (tilt < 0) fx += 1;
        rect(fx, y + 6, 3, 2 + (ltime & 1), YELLOW);
    }
}

// Put block i on its path for the time ltime and draw it if it moved.
func ob_step(i, force) {
    var p;
    var ox = ob_x[i];
    var oy = ob_y[i];
    if (ob_w[i] == 0) return 0;
    p = (ltime / ob_div[i]) % (2 * ob_rng[i]);
    if (p > ob_rng[i]) p = 2 * ob_rng[i] - p;
    ob_x[i] = ob_x0[i];
    ob_y[i] = ob_y0[i];
    if (ob_axis[i]) ob_y[i] += p;
    else ob_x[i] += p;
    if (force == 0) {
        if (ox == ob_x[i] && oy == ob_y[i]) return 0;
        rect(ox, oy, ob_w[i], ob_h[i], SKY);
    }
    rect(ob_x[i], ob_y[i], ob_w[i], ob_h[i], RED);
    rect(ob_x[i] + 2, ob_y[i] + 2, ob_w[i] - 4, ob_h[i] - 4, YELLOW);
    return 0;
}

func hud_score() {
    rect(90, ROW_A, 36, 8, BLACK);
    num(90, ROW_A, score, WHITE);
}

func hud_lives() {
    rect(168, ROW_A, 6, 8, BLACK);
    num(168, ROW_A, lives, WHITE);
}

// Show the wind as an arrow and a number. Calm air shows 0.
func hud_wind() {
    rect(216, ROW_A, 24, 8, BLACK);
    if (wind == 0) num(216, ROW_A, 0, LIGHT_GRAY);
    if (wind < 0) { text(216, ROW_A, "<", BLUE); num(222, ROW_A, -wind, BLUE); }
    if (wind > 0) { num(216, ROW_A, wind, BLUE); text(222, ROW_A, ">", BLUE); }
}

// Draw the fuel, the two speeds and the tilt. A number is drawn again only when it changed.
// A green number allows a landing. A red number means a crash on touch-down.
func hud_gauges(force) {
    var n;
    var c;
    if (force || fuel != shown_fuel) {
        shown_fuel = fuel;
        c = WHITE;
        if (fuel < LOW_FUEL) c = RED;
        rect(30, ROW_B, 24, 8, BLACK);
        num(30, ROW_B, fuel, c);
    }
    // Round up, so that the number is above the limit exactly when the speed is.
    n = (abs(vy) + SPEED_DIV - 1) / SPEED_DIV;
    if (vy < 0) n = -n;
    if (force || n != shown_fall) {
        shown_fall = n;
        c = GREEN;
        if (n < 0) c = LIGHT_GRAY;
        if (n > LAND_VY / SPEED_DIV) c = RED;
        rect(96, ROW_B, 24, 8, BLACK);
        num(96, ROW_B, n, c);
    }
    n = (abs(vx) + SPEED_DIV - 1) / SPEED_DIV;
    if (vx < 0) n = -n;
    if (force || n != shown_side) {
        shown_side = n;
        c = GREEN;
        if (abs(n) > LAND_VX / SPEED_DIV) c = RED;
        rect(156, ROW_B, 24, 8, BLACK);
        if (n < 0) text(156, ROW_B, "<", c);
        if (n > 0) text(156, ROW_B, ">", c);
        num(162, ROW_B, abs(n), c);
    }
    if (force || tilt != shown_tilt) {
        shown_tilt = tilt;
        rect(216, ROW_B, 18, 8, BLACK);
        if (tilt == 0) num(216, ROW_B, 0, GREEN);
        if (tilt < 0) text(216, ROW_B, "L", RED);
        if (tilt > 0) text(216, ROW_B, "R", RED);
        if (tilt != 0) num(222, ROW_B, abs(tilt), RED);
    }
}

// Draw the whole level. This runs when the craft is put on the base pad.
func draw_level() {
    var c;
    cls(SKY);
    rect(0, TOP - 1, SCREEN_W, 1, DARK_GRAY);
    for (c = 0; c < COLS; c++) {
        rect(c * 8, ter[c], 8, SCREEN_H - ter[c], ROCK);
        rect(c * 8, ter[c], 8, 1, LAVENDER);
    }
    for (c = 0; c < 3; c++) draw_pad(c);
    text(0, ROW_A, "LEVEL", LIGHT_GRAY);
    num(36, ROW_A, level, WHITE);
    text(54, ROW_A, "SCORE", LIGHT_GRAY);
    text(132, ROW_A, "CRAFT", LIGHT_GRAY);
    text(186, ROW_A, "WIND", LIGHT_GRAY);
    text(0, ROW_B, "FUEL", LIGHT_GRAY);
    text(66, ROW_B, "FALL", LIGHT_GRAY);
    text(126, ROW_B, "SIDE", LIGHT_GRAY);
    text(186, ROW_B, "TILT", LIGHT_GRAY);
    hud_score();
    hud_lives();
    hud_wind();
    hud_gauges(1);
    ob_step(0, 1);
    ob_step(1, 1);
    draw_craft();
}

// A white frame with a black inside for the messages between levels.
func box(h) {
    rect(28, 40, 184, h + 4, WHITE);
    rect(30, 42, 180, h, BLACK);
}

func title() {
    state = ST_TITLE;
    cls(SKY);
    text(81, 6, "CINDER HAULER", YELLOW);
    rect(81, 16, 78, 1, ORANGE);
    text(6, 26, "Carry each crate from the orange pad", WHITE);
    text(6, 36, "to the green pad. A landing on a pad", WHITE);
    text(6, 46, "picks up or puts down the crate.", WHITE);
    text(6, 60, "Left, Right: tilt the craft.", LIGHT_GRAY);
    text(6, 70, "Z, Space or Up: fire the engine.", LIGHT_GRAY);
    text(6, 84, "Land when FALL, SIDE and TILT are", WHITE);
    text(6, 94, "green. Any other touch is a crash.", WHITE);
    text(6, 104, "You have 3 craft. A crate makes the", WHITE);
    text(6, 114, "craft heavy. Fuel left gives points.", WHITE);
    text(6, 134, "Z or Space: start", GREEN);
    text(6, 146, "X: quit", GREEN);
}

// ---- game flow -----------------------------------------------------------------

// Copy the tables of the current level into the working arrays.
func load_level() {
    var i;
    var j;
    var b = (level - 1) * COLS;
    for (i = 0; i < COLS; i++) {
        ter[i] = lvl_ter[b + i];
        col_pad[i] = -1;
    }
    b = (level - 1) * 6;
    for (i = 0; i < 3; i++) {
        pad_c[i] = lvl_pad[b + 2 * i];
        pad_n[i] = lvl_pad[b + 2 * i + 1];
        for (j = 0; j < pad_n[i]; j++) col_pad[pad_c[i] + j] = i;
    }
    b = (level - 1) * 4;
    ncrates = lvl_set[b];
    fuel_max = lvl_set[b + 1];
    wind_base = lvl_set[b + 2];
    wind_flip = lvl_set[b + 3];
    b = (level - 1) * 14;
    for (i = 0; i < 2; i++) {
        ob_w[i] = lvl_ob[b + 7 * i];
        ob_h[i] = lvl_ob[b + 7 * i + 1];
        ob_x0[i] = lvl_ob[b + 7 * i + 2];
        ob_y0[i] = lvl_ob[b + 7 * i + 3];
        ob_axis[i] = lvl_ob[b + 7 * i + 4];
        ob_rng[i] = lvl_ob[b + 7 * i + 5];
        ob_div[i] = lvl_ob[b + 7 * i + 6];
    }
}

// Put the craft on the base pad with full fuel. A crate that was on board goes back to the cargo pad.
func respawn() {
    if (carrying) { carrying = 0; waiting += 1; }
    fuel = fuel_max;
    px = (pad_c[PAD_BASE] * 8 + (pad_n[PAD_BASE] * 8 - CW) / 2) * FP;
    py = (ter[pad_c[PAD_BASE]] - CH) * FP;
    vx = 0;
    vy = 0;
    tilt = 0;
    ltime = 0;
    burning = 0;
    armed = 0;
    wind = wind_base;
    state = ST_LANDED;
    draw_level();
}

func start_level() {
    load_level();
    carrying = 0;
    delivered = 0;
    waiting = ncrates;
    respawn();
}

func new_game() {
    level = 1;
    score = 0;
    lives = START_LIVES;
    landings = 0;
    crashes = 0;
    crash_why = 0;
    start_level();
}

// The level is done. Add the fuel bonus and show the result.
func level_clear() {
    var x;
    bonus = fuel / FUEL_PER_POINT;
    score += bonus;
    if (level == NLEVELS) score += lives * PTS_CRAFT;
    hud_score();
    if (level == NLEVELS) {
        state = ST_WON;
        box(70);
        text(45, 48, "ALL CRATES ARE DELIVERED.", YELLOW);
        text(36, 62, "Fuel bonus", LIGHT_GRAY);
        num(150, 62, bonus, WHITE);
        text(36, 72, "Craft bonus", LIGHT_GRAY);
        num(150, 72, lives * PTS_CRAFT, WHITE);
        text(36, 82, "Final score", LIGHT_GRAY);
        num(150, 82, score, WHITE);
        text(36, 98, "Z or Space: title   X: quit", GREEN);
        return 0;
    }
    state = ST_CLEAR;
    box(70);
    x = text(36, 48, "LEVEL ", YELLOW);
    x = num(x, 48, level, YELLOW);
    text(x, 48, " IS CLEAR.", YELLOW);
    text(36, 62, "Crate points", LIGHT_GRAY);
    num(150, 62, ncrates * PTS_CRATE, WHITE);
    text(36, 72, "Fuel bonus", LIGHT_GRAY);
    num(150, 72, bonus, WHITE);
    text(36, 82, "Score", LIGHT_GRAY);
    num(150, 82, score, WHITE);
    text(36, 98, "Z or Space: next level", GREEN);
    return 0;
}

func game_over() {
    state = ST_OVER;
    box(70);
    text(36, 48, "NO CRAFT IS LEFT. GAME OVER.", YELLOW);
    text(36, 64, "Score", LIGHT_GRAY);
    num(150, 64, score, WHITE);
    text(36, 76, "Level", LIGHT_GRAY);
    num(150, 76, level, WHITE);
    text(36, 98, "Z or Space: title   X: quit", GREEN);
}

// The craft is lost. Show why, then pause.
func crash(why) {
    var x = px >> 8;
    var y = py >> 8;
    var s = why_text[why];
    crashes += 1;
    crash_why = why;
    lives -= 1;
    state = ST_CRASH;
    timer = CRASH_FRAMES;
    tune_at = -1;
    burning = 0;
    if (y < TOP + 1) y = TOP + 1;      // keep the burst below the status lines
    if (why != WHY_FUEL) {
        rect(x - 2, y + 2, 13, 5, RED);
        rect(x + 1, y - 1, 7, 11, ORANGE);
        rect(x + 3, y + 3, 3, 3, YELLOW);
    }
    hud_lives();
    rect(0, 24, SCREEN_W, 12, BLACK);
    text(120 - 3 * strlen(s), 26, s, PINK);
}

// One frame of the pause after a crash. The low tones change quickly, which sounds like noise.
func crash_frame() {
    timer -= 1;
    if (timer > CRASH_FRAMES - 36 && timer % 3 == 0) tone(rumble[(timer / 3) & 7], 60);
    if (timer > 0) return 0;
    if (lives > 0) respawn();
    else game_over();
    return 0;
}

// The craft stands on a pad after a good landing.
func land(pad) {
    py = (ter[pad_c[pad]] - CH) * FP;
    vx = 0;
    vy = 0;
    state = ST_LANDED;
    armed = 0;               // the player must press the engine button again to lift off
    landings += 1;
    tune_at = 0;
    tune_wait = 0;
    tune_end = 3;
    if (pad == PAD_CARGO && carrying == 0 && waiting > 0) {
        carrying = 1;
        waiting -= 1;
        tune_end = 4;
        draw_pad(PAD_CARGO);
        draw_pad(PAD_TARGET);
    } else if (pad == PAD_TARGET && carrying) {
        carrying = 0;
        delivered += 1;
        score += PTS_CRATE;
        tune_end = 5;
        hud_score();
        draw_pad(PAD_CARGO);
        draw_pad(PAD_TARGET);
        if (delivered == ncrates) timer = CLEAR_FRAMES;
    }
}

// Check what the craft touches. Returns 0 for nothing, -1 for a good landing
// (touch_pad is then the pad), or the reason of the crash.
func touch() {
    var x = px >> 8;
    var y = py >> 8;
    var c;
    var hit = 0;
    var off = 0;
    touch_pad = -1;
    if (px < 0 || x + CW > SCREEN_W || y < TOP) return WHY_WALL;
    for (c = 0; c < 2; c++) {
        if (ob_w[c] && x < ob_x[c] + ob_w[c] && x + CW > ob_x[c] && y < ob_y[c] + ob_h[c] && y + CH > ob_y[c]) return WHY_BLOCK;
    }
    for (c = x >> 3; c <= (x + CW - 1) >> 3; c++) {
        if (y + CH > ter[c]) hit = 1;
        if (col_pad[c] < 0) off = 1;
        else touch_pad = col_pad[c];
    }
    if (hit == 0) return 0;
    if (touch_pad < 0) return WHY_GROUND;
    if (off) return WHY_EDGE;
    if (tilt != 0) return WHY_TILT;
    if (vy > LAND_VY) return WHY_FAST;
    if (abs(vx) > LAND_VX) return WHY_SIDE;
    return -1;
}

// Left and Right turn the craft by one step. A held button turns again after a short wait.
func turn(k, hit) {
    var d = 0;
    if (k & KEY_LEFT) d = -1;
    if (k & KEY_RIGHT) d += 1;
    if (d == 0) return 0;
    if (hit & (KEY_LEFT | KEY_RIGHT)) turn_wait = 12;
    else {
        turn_wait -= 1;
        if (turn_wait > 0) return 0;
        turn_wait = 6;
    }
    tilt += d;
    if (tilt > MAX_TILT) tilt = MAX_TILT;
    if (tilt < -MAX_TILT) tilt = -MAX_TILT;
    return 0;
}

// One frame of play. k is the button mask. hit has the buttons that went down in this frame.
func play_frame(k, hit) {
    var old_x = px >> 8;
    var old_y = py >> 8;
    var power = THRUST;
    var goal = PAD_CARGO;
    var fire = k & (KEY_A | KEY_UP);
    var t;

    ltime += 1;
    turn(k, hit);

    // The engine. It works only with fuel, and not after the last delivery.
    burning = 0;
    if (fire == 0) armed = 1;
    if (fire && armed && fuel > 0 && delivered < ncrates) {
        burning = 1;
        fuel -= 1;
        if (carrying) power = THRUST_LOADED;
        vx += tilt_x[tilt + MAX_TILT] * power / TILT_UNIT;
        vy += tilt_y[tilt + MAX_TILT] * power / TILT_UNIT;
        state = ST_FLY;
        tune_at = -1;
        if (engine_wait <= 0) { tone(72, 100); engine_wait = 5; }
    }
    if (engine_wait > 0) engine_wait -= 1;

    // The wind turns around on some levels.
    t = wind_base;
    if (wind_flip > 0 && ((ltime / wind_flip) & 1)) t = -t;
    if (t != wind) { wind = t; hud_wind(); }

    if (state == ST_FLY) {
        vy += GRAVITY;
        if (ltime & 1) vx += wind;
        px += vx;
        py += vy;
        if (fuel < LOW_FUEL && fuel > 0 && (ltime & 31) == 0) tone(988, 40);
    }

    rect(old_x, old_y, CW, CH, SKY);
    ob_step(0, 0);
    ob_step(1, 0);

    // The pad to fly to next blinks.
    if (carrying) goal = PAD_TARGET;
    if ((ltime & 15) == 0 && delivered < ncrates) {
        t = pad_color(goal);
        if (ltime & 16) t = WHITE;
        rect(pad_c[goal] * 8, ter[pad_c[goal]], pad_n[goal] * 8, 2, t);
    }

    t = touch();
    if (t > 0) {
        hud_gauges(0);
        crash(t);
        return 0;
    }
    if (t < 0) land(touch_pad);
    draw_craft();
    hud_gauges(0);

    if (state == ST_LANDED) {
        if (delivered == ncrates) {
            timer -= 1;
            if (timer <= 0) level_clear();
        } else if (fuel == 0) {
            crash(WHY_FUEL);
        }
    }
    return 0;
}

func main() {
    var k;
    var hit;
    tune_at = -1;
    title();
    prev_keys = keys();
    while (1) {
        frame();
        while (getc()) { }               // drop typed characters; the game reads buttons
        k = keys();
        hit = k & ~prev_keys;            // buttons that went down in this frame
        prev_keys = k;
        // The landing tune, one note every 7 frames.
        if (tune_at >= 0) {
            if (tune_wait > 0) tune_wait -= 1;
            else {
                tone(tune[tune_at], 90);
                tune_at += 1;
                tune_wait = 6;
                if (tune_at >= tune_end) tune_at = -1;
            }
        }
        if (state == ST_TITLE) {
            if (hit & KEY_B) return 0;
            if (hit & (KEY_A | KEY_ENTER)) new_game();
        } else if (state == ST_FLY || state == ST_LANDED) {
            play_frame(k, hit);
        } else if (state == ST_CRASH) {
            crash_frame();
        } else if (state == ST_CLEAR) {
            if (hit & (KEY_A | KEY_ENTER)) { level += 1; start_level(); }
        } else {
            if (hit & KEY_B) return 0;
            if (hit & (KEY_A | KEY_ENTER)) title();
        }
    }
    return 0;
}
