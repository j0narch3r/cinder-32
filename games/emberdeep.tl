// about: Seeded dungeon. Go down 8 floors.
// Emberdeep. A turn-based dungeon crawler. The player carries an ember down
// eight floors of cold cellars and lights the hearth on the last floor.
// Every floor is built from the seed and the floor number only, so a seed replays exactly.
include "lib.tl";

const MW = 30;           // map width in cells
const MH = 17;           // map height in cells
const CELLS = 510;       // MW * MH
const MAP_Y = 8;         // y of the top of the map on the screen
const LAST = 8;          // number of floors
const MAX_HP = 12;
const MAX_CR = 12;       // most creatures on one floor
const SIGHT = 6;         // the player sees this many cells far
const SIGHT2 = 40;       // limit for dx*dx + dy*dy
const HEARTH_GOLD = 20;  // gold in the hearth on the last floor

const T_WALL = 0;        // values in map[]
const T_FLOOR = 1;
const T_STAIRS = 2;      // the stairs down; on the last floor it is the hearth

const I_GOLD = 1;        // values in item[]
const I_BREAD = 2;
const I_FLARE = 3;
const I_BELL = 4;

const K_MOTH = 0;        // values in cr_kind[]
const K_RAT = 1;
const K_SLUG = 2;
const K_HUSK = 3;

const TOP_HUSK_AWAKE = 9;   // picture numbers above the 4 items and 4 creatures
const TOP_PLAYER = 10;

// Globals that the test reads.
var state;               // 0 title, 1 playing, 2 dead, 3 won
var seed = 1;            // chosen on the title screen, 0 to 999
var depth;               // floor number, 1 to LAST
var hp;                  // hit points of the player
var gold;                // treasure
var bells;               // bells carried
var score;               // depth + gold
var turn;                // turns used in this game
var stun;                // turns that the creatures still miss
var px;                  // player cell
var py;
var stx;                 // stairs cell
var sty;
var ncr;                 // creatures made on this floor (dead ones keep their slot)
var cr_kind[12];
var cr_x[12];
var cr_y[12];
var cr_hp[12];           // 0 or less when the creature is destroyed
var cr_awake[12];        // 1 when a husk has woken up
// The next arrays hold one byte per cell, row by row. Read them with peek.
var map[128];            // T_WALL, T_FLOOR or T_STAIRS
var item[128];           // 0 or an item number
var occ[128];            // 0, or 1 + the index of the creature on the cell
var seen[128];           // 1 when the player has seen the cell on this floor
var vis[128];            // 1 when the player sees the cell now

var shown[128];          // the picture that is on the screen for each cell, 0 for none
var rng;                 // state of the random generator
var room_x[6];
var room_y[6];
var room_w[6];
var room_h[6];
var chain[] = {0, 1, 2, 5, 4, 3};      // the order in which corridors join the rooms
var dir_x[] = {0, 0, -1, 1};
var dir_y[] = {-1, 1, 0, 0};
var near[] = {-31, -30, -29, -1, 1, 29, 30, 31};   // the 8 cells around a cell
var kind_hp[] = {2, 4, 6, 4};
var kind_dmg[] = {1, 2, 3, 2};
var kind_name[] = {"moth.", "rat.", "slug.", "husk."};
var msg_a;               // first part of the message of this turn
var msg_b;               // second part, or 0
var msg_n;               // a number after the text, or 0 for none
var said;                // 1 when this turn made a message
var msg_on;              // 1 when a message is on the screen
var prev_keys;           // buttons held in the frame before
var held;                // frames that the same arrow has been held

// ---- random numbers ----------------------------------------------------------
// A linear congruential generator. It does not use the kernel, so the same seed
// and the same key presses always give the same game.
func rnd(n) {
    rng = rng * 1103515245 + 12345;
    return ((rng >> 16) & 0x7FFF) % n;
}

// ---- floor generator -----------------------------------------------------------

// Cut a corridor from the middle of room a to the middle of room b.
// It runs along one axis first and then along the other.
func tunnel(a, b) {
    var x = room_x[a] + room_w[a] / 2;
    var y = room_y[a] + room_h[a] / 2;
    var tx = room_x[b] + room_w[b] / 2;
    var ty = room_y[b] + room_h[b] / 2;
    var first = rnd(2);
    var leg;
    for (leg = 0; leg < 2; leg++) {
        if (leg == first) {
            while (x != tx) {
                if (x < tx) x++; else x--;
                poke(map + y * MW + x, T_FLOOR);
            }
        } else {
            while (y != ty) {
                if (y < ty) y++; else y--;
                poke(map + y * MW + x, T_FLOOR);
            }
        }
    }
}

// Pick a random floor cell that holds no item and no creature and is at least
// far steps from the player. Returns -1 when 300 picks all fail.
func free_cell(far) {
    var t;
    var c;
    for (t = 0; t < 300; t++) {
        c = rnd(CELLS);
        if (peek(map + c) != T_FLOOR) continue;
        if (peek(item + c) || peek(occ + c)) continue;
        if (abs(c % MW - px) + abs(c / MW - py) < far) continue;
        return c;
    }
    return -1;
}

func put_item(kind) {
    var c = free_cell(1);
    if (c >= 0) poke(item + c, kind);
}

// Build floor d of seed s: map[], item[], the creatures, the player cell and the stairs cell.
// The result depends only on s and d.
// The map is split into 3 by 2 sectors with one room in each. Corridors join the six
// rooms in the order of chain[], so every room can be reached from every other room.
// The player and the stairs are put in two different rooms. This is why the stairs
// can always be reached. Items and creatures stand only on plain floor cells.
func gen_floor(s, d) {
    var i;
    var j;
    var x;
    var y;
    var w;
    var h;
    var a;
    var b;
    var n;
    rng = (s + 1) * 0x9E3779B1 ^ d * 0x85EBCA6B;
    rnd(2); rnd(2); rnd(2);
    fill(map, T_WALL, CELLS);
    fill(item, 0, CELLS);
    fill(occ, 0, CELLS);
    ncr = 0;
    a = rnd(6);                    // room of the player
    b = (a + 2 + rnd(3)) % 6;      // room of the stairs, never room a
    for (i = 0; i < 6; i++) {
        // One room in five is a single cell. The player room and the stairs room are never that small.
        if (i != a && i != b && rnd(5) == 0) { w = 1; h = 1; }
        else { w = 3 + rnd(5); h = 3 + rnd(3); }
        x = (i % 3) * 10 + 1 + rnd(9 - w);
        y = (i / 3) * 8 + 1 + rnd(7 - h + i / 3);
        room_x[i] = x; room_y[i] = y; room_w[i] = w; room_h[i] = h;
        for (j = 0; j < h; j++) fill(map + (y + j) * MW + x, T_FLOOR, w);
    }
    for (i = 0; i < 5; i++) tunnel(chain[i], chain[i + 1]);
    if (rnd(2)) tunnel(0, 3);      // extra corridors make loops
    if (rnd(2)) tunnel(1, 4);
    px = room_x[a] + rnd(room_w[a]);
    py = room_y[a] + rnd(room_h[a]);
    // The stairs are never on the edge of their room, so they do not block a doorway.
    stx = room_x[b] + 1 + rnd(room_w[b] - 2);
    sty = room_y[b] + 1 + rnd(room_h[b] - 2);
    poke(map + sty * MW + stx, T_STAIRS);
    n = 3 + rnd(3);
    for (i = 0; i < n; i++) put_item(I_GOLD);
    put_item(I_BREAD);
    if (rnd(2)) put_item(I_BREAD);
    if (rnd(3) == 0) put_item(I_FLARE);
    if (rnd(2)) put_item(I_BELL);
    n = min(2 + d, MAX_CR);
    for (i = 0; i < n; i++) {
        j = free_cell(6);
        if (j < 0) continue;
        a = rnd(4);
        cr_kind[ncr] = a;
        cr_x[ncr] = j % MW;
        cr_y[ncr] = j / MW;
        cr_hp[ncr] = kind_hp[a];
        cr_awake[ncr] = 0;
        ncr += 1;
        poke(occ + j, ncr);
    }
}

// ---- view ----------------------------------------------------------------------

// Returns 1 when no wall stands between the player and cell (tx, ty).
// It walks a straight line of cells from the player to the target.
func los(tx, ty) {
    var x = px;
    var y = py;
    var dx = abs(tx - x);
    var dy = abs(ty - y);
    var sx = 1;
    var sy = 1;
    var err = dx - dy;
    var e2;
    if (tx < x) sx = -1;
    if (ty < y) sy = -1;
    while (1) {
        e2 = 2 * err;
        if (e2 > -dy) { err -= dy; x += sx; }
        if (e2 < dx) { err += dx; y += sy; }
        if (x == tx && y == ty) return 1;
        if (peek(map + y * MW + x) == T_WALL) return 0;
    }
}

// Work out vis[] for the player cell and mark the cells in view as seen.
// A floor cell is in view when it is near enough and no wall blocks the line to it.
// A wall is in view when it touches a floor cell that is in view.
func look() {
    var x;
    var y;
    var c;
    var i;
    var x0 = max(1, px - SIGHT);
    var x1 = min(MW - 2, px + SIGHT);
    var y0 = max(1, py - SIGHT);
    var y1 = min(MH - 2, py + SIGHT);
    fill(vis, 0, CELLS);
    for (y = y0; y <= y1; y++) {
        for (x = x0; x <= x1; x++) {
            c = y * MW + x;
            if (peek(map + c) == T_WALL) continue;
            if ((x - px) * (x - px) + (y - py) * (y - py) > SIGHT2) continue;
            if (los(x, y) == 0) continue;
            poke(vis + c, 1);
            poke(seen + c, 1);
            for (i = 0; i < 8; i++) {
                if (peek(map + c + near[i]) == T_WALL) {
                    poke(vis + c + near[i], 1);
                    poke(seen + c + near[i], 1);
                }
            }
        }
    }
}

// ---- drawing -------------------------------------------------------------------

// Draw an item, a creature or the player in the 8 x 8 cell at pixel (x, y).
func draw_top(x, y, top) {
    if (top == I_GOLD) {
        rect(x + 2, y + 4, 4, 3, YELLOW);
        rect(x + 3, y + 3, 2, 1, YELLOW);
        rect(x + 3, y + 5, 1, 1, ORANGE);
    } else if (top == I_BREAD) {
        rect(x + 1, y + 3, 6, 3, PEACH);
        rect(x + 2, y + 2, 4, 1, PEACH);
        rect(x + 1, y + 5, 6, 1, BROWN);
    } else if (top == I_FLARE) {
        rect(x + 3, y + 3, 2, 4, WHITE);
        rect(x + 3, y + 1, 2, 2, RED);
    } else if (top == I_BELL) {
        rect(x + 2, y + 2, 4, 3, BLUE);
        rect(x + 1, y + 5, 6, 1, BLUE);
        rect(x + 3, y + 6, 2, 1, WHITE);
    } else if (top == 5 + K_MOTH) {
        rect(x + 1, y + 2, 2, 4, LAVENDER);
        rect(x + 5, y + 2, 2, 4, LAVENDER);
        rect(x + 3, y + 3, 2, 2, WHITE);
    } else if (top == 5 + K_RAT) {
        rect(x + 1, y + 4, 5, 3, PINK);
        rect(x + 5, y + 3, 2, 2, PINK);
        rect(x, y + 6, 1, 1, PINK);
        rect(x + 6, y + 3, 1, 1, BLACK);
    } else if (top == 5 + K_SLUG) {
        rect(x + 1, y + 5, 6, 2, GREEN);
        rect(x + 5, y + 3, 2, 2, GREEN);
        rect(x + 6, y + 2, 1, 1, GREEN);
    } else if (top == 5 + K_HUSK || top == TOP_HUSK_AWAKE) {
        rect(x + 1, y + 2, 6, 5, DARK_PURPLE);
        rect(x + 2, y + 1, 4, 1, DARK_PURPLE);
        if (top == TOP_HUSK_AWAKE) {
            rect(x + 2, y + 3, 1, 1, YELLOW);
            rect(x + 5, y + 3, 1, 1, YELLOW);
        }
    } else if (top == TOP_PLAYER) {
        rect(x + 2, y + 3, 4, 5, WHITE);
        rect(x + 3, y + 1, 2, 2, PEACH);
        rect(x + 6, y + 2, 1, 1, YELLOW);
        rect(x + 6, y + 3, 1, 2, ORANGE);
    }
}

// Draw the stairs (or the hearth on the last floor) in the cell at pixel (x, y).
func draw_stairs(x, y, lit) {
    var c = DARK_GREEN;
    if (depth == LAST) {
        c = LIGHT_GRAY;
        if (lit) c = YELLOW;
        rect(x + 1, y + 1, 6, 7, c);
        rect(x + 2, y + 3, 4, 5, BLACK);
        return;
    }
    if (lit) c = GREEN;
    rect(x + 1, y + 1, 6, 2, c);
    rect(x + 3, y + 3, 4, 2, c);
    rect(x + 5, y + 5, 2, 2, c);
}

// The picture number of cell c. 0 means that nothing is drawn.
// Bits 0 and 1 hold the tile, bits 2 to 5 the thing on it, bit 6 is set for a cell in view.
func cell_code(c) {
    var v;
    var top;
    var o;
    if (peek(seen + c) == 0) return 0;
    v = peek(vis + c);
    top = peek(item + c);
    o = peek(occ + c);
    if (c == py * MW + px) top = TOP_PLAYER;
    else if (v && o) {
        top = 5 + cr_kind[o - 1];
        if (cr_awake[o - 1]) top = TOP_HUSK_AWAKE;
    }
    return 128 + v * 64 + top * 4 + peek(map + c);
}

// Draw cell c with picture number k. A cell in view is bright. A cell seen before is dim.
func draw_cell(c, k) {
    var x = (c % MW) * 8;
    var y = MAP_Y + (c / MW) * 8;
    var t = k & 3;
    var lit = k & 64;
    if (t == T_WALL) {
        if (lit) { rect(x, y, 8, 8, LIGHT_GRAY); rect(x, y + 7, 8, 1, DARK_GRAY); }
        else rect(x, y, 8, 8, DARK_GRAY);
    } else {
        if (lit) rect(x, y, 8, 8, BROWN);
        else rect(x, y, 8, 8, DARK_BLUE);
        if (t == T_STAIRS) draw_stairs(x, y, lit);
    }
    draw_top(x, y, (k >> 2) & 15);
}

// Redraw every cell whose picture changed.
func refresh() {
    var c;
    var k;
    for (c = 0; c < CELLS; c++) {
        k = cell_code(c);
        if (k != peek(shown + c)) {
            poke(shown + c, k);
            draw_cell(c, k);
        }
    }
}

// Draw the numbers that change during a floor.
func hud() {
    var c = WHITE;
    var x;
    score = depth + gold;
    if (hp <= 4) c = RED;
    rect(150, 0, 90, 8, BLACK);
    x = num(150, 0, hp, c);
    text(x, 0, "/12", LIGHT_GRAY);
    if (stun > 0) { x = text(198, 0, "STUN ", BLUE); num(x, 0, stun, BLUE); }
    rect(30, 144, 30, 8, BLACK);
    num(30, 144, gold, YELLOW);
    rect(102, 144, 24, 8, BLACK);
    num(102, 144, bells, BLUE);
    rect(168, 144, 72, 8, BLACK);
    num(168, 144, score, WHITE);
}

// Draw the message of this turn in the bottom row.
func draw_msg() {
    var x;
    rect(0, 152, SCREEN_W, 8, BLACK);
    x = text(0, 152, msg_a, WHITE);
    if (msg_b) x = text(x, 152, msg_b, WHITE);
    if (msg_n) num(x, 152, msg_n, YELLOW);
    msg_on = 1;
}

// Draw the key help in the bottom row.
func draw_hint() {
    rect(0, 152, SCREEN_W, 8, BLACK);
    text(0, 152, "Arrows move  X waits  Z/Space bell", DARK_GRAY);
    msg_on = 0;
}

func say(a, b, n) {
    msg_a = a;
    msg_b = b;
    msg_n = n;
    said = 1;
}

// Draw a new floor from nothing.
func show_floor() {
    var x;
    fill(seen, 0, CELLS);
    fill(shown, 0, CELLS);
    cls(BLACK);
    x = text(0, 0, "SEED ", LIGHT_GRAY);
    num(x, 0, seed, WHITE);
    x = text(60, 0, "FLOOR ", LIGHT_GRAY);
    x = num(x, 0, depth, WHITE);
    text(x, 0, "/8", LIGHT_GRAY);
    text(132, 0, "HP", LIGHT_GRAY);
    text(0, 144, "GOLD", LIGHT_GRAY);
    text(66, 144, "BELLS", LIGHT_GRAY);
    text(132, 144, "SCORE", LIGHT_GRAY);
    look();
    hud();
    refresh();
}

// Draw the lose screen (state 2) or the win screen (state 3) over the map.
func end_screen() {
    var x;
    hud();
    rect(0, 152, SCREEN_W, 8, BLACK);
    msg_on = 0;
    rect(18, 38, 204, 84, LIGHT_GRAY);
    rect(20, 40, 200, 80, DARK_BLUE);
    if (state == 3) {
        text(51, 46, "YOU LIT THE DEEP HEARTH", YELLOW);
        text(48, 60, "The hearth held 20 gold.", WHITE);
        tone(1047, 500);
    } else {
        text(63, 46, "YOUR EMBER WENT OUT", RED);
        text(42, 60, "A creature took your last HP.", WHITE);
        tone(80, 600);
    }
    x = text(30, 76, "Floor ", WHITE);
    x = num(x, 76, depth, YELLOW);
    x = text(x, 76, "  Gold ", WHITE);
    x = num(x, 76, gold, YELLOW);
    x = text(x, 76, "  Score ", WHITE);
    num(x, 76, score, YELLOW);
    x = text(30, 88, "Seed ", WHITE);
    num(x, 88, seed, YELLOW);
    text(24, 106, "Z or Space returns to the title.", GREEN);
}

func draw_seed() {
    var x;
    rect(0, 108, 60, 8, BLACK);
    x = text(6, 108, "SEED ", YELLOW);
    num(x, 108, seed, WHITE);
}

// Draw the title screen with the rules.
func draw_title() {
    var i;
    cls(BLACK);
    text(93, 2, "EMBERDEEP", ORANGE);
    text(6, 14, "Carry your ember down 8 cold floors.", WHITE);
    text(6, 23, "Light the hearth on floor 8 to win.", WHITE);
    text(6, 32, "Each step is one turn for everything.", WHITE);
    text(6, 41, "Walk into a creature to strike it.", WHITE);
    text(6, 50, "Score is floor plus gold. One life.", WHITE);
    // The creatures and the items with their pictures.
    for (i = 0; i < 4; i++) {
        rect(6 + i * 58, 61, 8, 8, BROWN);
        draw_top(6 + i * 58, 61, 5 + i);
        rect(6 + i * 58, 81, 8, 8, BROWN);
        draw_top(6 + i * 58, 81, 1 + i);
    }
    text(18, 61, "Moth", LAVENDER);
    text(76, 61, "Rat", PINK);
    text(134, 61, "Slug", GREEN);
    text(192, 61, "Husk", DARK_PURPLE);
    text(6, 71, "random   hunts    slow     sleeps", LIGHT_GRAY);
    text(18, 81, "Gold", YELLOW);
    text(76, 81, "Bread", PEACH);
    text(134, 81, "Flare", WHITE);
    text(192, 81, "Bell", BLUE);
    text(6, 91, "score    heals    shows    stuns", LIGHT_GRAY);
    draw_seed();
    text(66, 108, "Left/Right 1   Up/Down 10", LIGHT_GRAY);
    text(6, 118, "Enter picks a seed from the clock.", LIGHT_GRAY);
    text(6, 130, "Arrows move. X waits one turn.", WHITE);
    text(6, 139, "Z or Space rings a bell.", WHITE);
    text(6, 151, "Z or Space starts.  X quits.", GREEN);
}

// ---- rules ---------------------------------------------------------------------

// Take the item on cell c, if there is one.
func pickup(c) {
    var it = peek(item + c);
    if (it == 0) return;
    if (it == I_BREAD && hp >= MAX_HP) {
        say("You are not hurt. The bread stays.", 0, 0);
        return;
    }
    poke(item + c, 0);
    tone(880, 40);
    if (it == I_GOLD) {
        gold += depth;
        say("You take gold. GOLD +", 0, depth);
    } else if (it == I_BREAD) {
        hp = min(MAX_HP, hp + 4);
        say("You eat bread. HP is now ", 0, hp);
    } else if (it == I_FLARE) {
        fill(seen, 1, CELLS);
        say("The flare shows the whole floor.", 0, 0);
    } else {
        bells += 1;
        say("You take a bell. Z/Space rings it.", 0, 0);
    }
}

// The player strikes creature i.
func strike(i) {
    cr_hp[i] -= 2;
    cr_awake[i] = cr_kind[i] == K_HUSK;
    if (cr_hp[i] <= 0) {
        poke(occ + cr_y[i] * MW + cr_x[i], 0);
        say("You destroy the ", kind_name[cr_kind[i]], 0);
        tone(330, 60);
    } else {
        say("You strike the ", kind_name[cr_kind[i]], 0);
        tone(220, 40);
    }
}

// The player tries to move by (dx, dy). Returns 1 when this used a turn.
func step(dx, dy) {
    var c = (py + dy) * MW + px + dx;
    var o;
    if (peek(map + c) == T_WALL) return 0;
    o = peek(occ + c);
    if (o) { strike(o - 1); return 1; }
    px += dx;
    py += dy;
    pickup(c);
    if (peek(map + c) == T_STAIRS) {
        if (depth == LAST) {
            gold += HEARTH_GOLD;
            state = 3;
        } else {
            depth += 1;
            gen_floor(seed, depth);
            held = 0;              // a held arrow pauses before it repeats on the new floor
            say("You go down to floor ", 0, depth);
            if (depth == LAST) say("Last floor. Find the yellow hearth.", 0, 0);
            tone(660, 100);
        }
    }
    return 1;
}

// The player rings a bell. Returns 1 when this used a turn.
func ring() {
    if (bells == 0) { say("You have no bell.", 0, 0); return 0; }
    bells -= 1;
    stun = 5;
    say("The bell rings. Creatures stop 5 turns.", 0, 0);
    tone(1320, 300);
    return 1;
}

// Creature i acts on cell (nx, ny). It attacks when the player stands there.
// It moves there when the cell is free floor. Returns 1 when it did one of the two.
func cr_go(i, nx, ny) {
    var c = ny * MW + nx;
    if (nx == px && ny == py) {
        hp -= kind_dmg[cr_kind[i]];
        say("You lose HP to the ", kind_name[cr_kind[i]], 0);
        tone(110, 80);
        return 1;
    }
    if (peek(map + c) != T_FLOOR || peek(occ + c)) return 0;
    poke(occ + cr_y[i] * MW + cr_x[i], 0);
    cr_x[i] = nx;
    cr_y[i] = ny;
    poke(occ + c, i + 1);
    return 1;
}

// Creature i takes one step toward the player, or attacks when the player is next to it.
// It tries the axis with the larger distance first.
func chase(i) {
    var x = cr_x[i];
    var y = cr_y[i];
    var dx = 0;
    var dy = 0;
    if (px > x) dx = 1;
    if (px < x) dx = -1;
    if (py > y) dy = 1;
    if (py < y) dy = -1;
    if (abs(px - x) >= abs(py - y)) {
        if (cr_go(i, x + dx, y) == 0 && dy != 0) cr_go(i, x, y + dy);
    } else {
        if (cr_go(i, x, y + dy) == 0 && dx != 0) cr_go(i, x + dx, y);
    }
}

// Every creature takes its turn. Each kind has its own rule.
func creatures() {
    var i;
    var k;
    var d;
    if (stun > 0) { stun -= 1; return; }
    for (i = 0; i < ncr; i++) {
        if (cr_hp[i] <= 0) continue;
        k = cr_kind[i];
        if (k == K_MOTH) {
            // A moth picks one of the four directions at random.
            d = rnd(4);
            cr_go(i, cr_x[i] + dir_x[d], cr_y[i] + dir_y[d]);
            continue;
        }
        if (k == K_RAT) {
            // A rat acts only when the player can see its cell.
            if (peek(vis + cr_y[i] * MW + cr_x[i]) == 0) continue;
        } else if (k == K_SLUG) {
            // A slug acts only on even turns. It does not need to see the player.
            if (turn & 1) continue;
        } else if (cr_awake[i] == 0) {
            // A husk sleeps until the player stands on one of the 8 cells around it.
            if (abs(cr_x[i] - px) <= 1 && abs(cr_y[i] - py) <= 1) {
                cr_awake[i] = 1;
                say("A husk wakes up.", 0, 0);
            }
            continue;
        }
        chase(i);
    }
}

func new_game() {
    depth = 1;
    hp = MAX_HP;
    gold = 0;
    bells = 0;
    turn = 0;
    stun = 0;
    state = 1;
    gen_floor(seed, depth);
    show_floor();
    say("Find the green stairs down.", 0, 0);
    draw_msg();
}

// Handle the buttons on the title screen. Returns 1 when the player quits.
func title_keys(hit) {
    var s = seed;
    if (hit & KEY_B) return 1;
    if (hit & KEY_RIGHT) s += 1;
    if (hit & KEY_LEFT) s -= 1;
    if (hit & KEY_UP) s += 10;
    if (hit & KEY_DOWN) s -= 10;
    if (hit & KEY_ENTER) s = ticks() * 37 + seed;
    s = (s % 1000 + 1000) % 1000;
    if (s != seed) { seed = s; draw_seed(); }
    if (hit & KEY_A) new_game();
    return 0;
}

// Handle the buttons during play. One button press is at most one turn.
func play_keys(hit) {
    var used = 0;
    var d = depth;
    said = 0;
    if (hit & KEY_UP) used = step(0, -1);
    else if (hit & KEY_DOWN) used = step(0, 1);
    else if (hit & KEY_LEFT) used = step(-1, 0);
    else if (hit & KEY_RIGHT) used = step(1, 0);
    else if (hit & KEY_B) used = 1;
    else if (hit & KEY_A) used = ring();
    if (used) {
        turn += 1;
        if (state == 3) { end_screen(); return; }
        if (depth != d) show_floor();
        else {
            look();
            creatures();
            refresh();
            if (hp > 0) hud();
            if (hp <= 0) { hp = 0; state = 2; end_screen(); return; }
        }
    }
    if (said) draw_msg();
    else if (used && msg_on) draw_hint();
}

func main() {
    draw_title();
    prev_keys = keys();
    while (1) {
        frame();
        while (getc()) { }              // drop typed characters; the game reads buttons
        var k = keys();
        var hit = k & ~prev_keys;        // buttons that went down in this frame
        // An arrow that is held repeats after 16 frames, then every 4 frames.
        if (k == prev_keys && (k & 15) != 0) {
            held += 1;
            if (held >= 16 && (held & 3) == 0) hit = k & 15;
        } else held = 0;
        prev_keys = k;
        if (state == 0) {
            if (title_keys(hit)) return 0;
        } else if (state == 1) {
            if (hit) play_keys(hit);
        } else if (hit & KEY_A) {
            state = 0;
            draw_title();
        }
    }
}
