// about: Light the sea so boats get home.
// Beacon Night. A strategy game in two phases.
// In the day the player places beacons on a sea map with rocks.
// In the night boats cross the map. A boat on a lit cell steers past rocks.
include "lib.tl";

const COLS = 14;            // map width in cells
const ROWS = 8;             // map height in cells
const CELLS = 112;          // COLS * ROWS
const MAP_X = 8;            // left edge of the map in pixels
const STATUS_Y = 128;       // top of the status area
const BOATS = 8;            // boats per night
const NEED = 5;             // boats that must arrive to win the round
const BEACONS = 5;          // beacons per day
const FLARES = 2;           // flares per night
const FLARE_LEN = 3;        // steps that one flare lasts
const STEP_FRAMES = 20;     // frames between two boat steps
const SPAWN_STEPS = 3;      // steps between two new boats
const ROCKS_START = 14;
const ROCKS_MAX = 34;

// Globals that the test reads.
var score;
var state;                  // 0 title, 1 day, 2 night, 3 round result, 4 game over
var round_no;               // 1-based
var arrived;                // boats arrived this night
var wrecked;                // boats lost this night
var beacons_left;
var flares_left;
var cur_col;                // cursor cell
var cur_row;
var rock[112];              // 1 if the cell holds a rock, index row * 14 + col
var lit[112];               // 1 if a beacon lights the cell
var beacon[112];            // 1 if the cell holds a beacon
var best;                   // best score since the program started
var flare_steps;            // steps left for the burning flare, 0 if none

// Other state.
var wreck_at[112];          // 1 if a boat was lost on this cell this night
var boat_col[8];
var boat_row[8];
var boat_on[8];             // 0 not yet started, 1 sailing, 2 finished
var boat_wait[8];           // steps the boat has waited in a row
var spawned;                // boats started this night
var step_no;                // steps done this night
var step_timer;             // frames since the last step
var prev_keys;              // buttons held in the last frame
var hold;                   // frames an arrow button has been held

// Draw one map cell without boats and without the cursor.
// In the night a dark cell hides its rock.
func draw_cell(c, r) {
    var i = r * COLS + c;
    var x = MAP_X + c * 16;
    var y = r * 16;
    var see = lit[i];
    var bg = DARK_BLUE;
    if (state == 2) {
        if (flare_steps > 0) see = 1;
        bg = BLACK;
        if (see) bg = DARK_BLUE;
    } else {
        if (see) bg = BLUE;
        see = 1;
    }
    rect(x, y, 15, 15, bg);
    if (rock[i] && see) {
        rect(x + 2, y + 5, 11, 8, DARK_GRAY);
        rect(x + 4, y + 3, 7, 4, DARK_GRAY);
        rect(x + 5, y + 5, 4, 3, LIGHT_GRAY);
    }
    if (beacon[i]) {
        rect(x + 6, y + 5, 3, 8, WHITE);
        rect(x + 6, y + 8, 3, 2, RED);
        rect(x + 4, y + 13, 7, 1, LIGHT_GRAY);
        rect(x + 5, y + 2, 5, 3, YELLOW);
    }
    if (wreck_at[i]) {
        rect(x + 3, y + 7, 9, 2, RED);
        rect(x + 7, y + 3, 2, 9, RED);
    }
}

func draw_map() {
    var c;
    var r;
    for (r = 0; r < ROWS; r++) {
        for (c = 0; c < COLS; c++) draw_cell(c, r);
    }
}

// Draw the cursor as a yellow frame around its cell.
func draw_cursor() {
    var x = MAP_X + cur_col * 16;
    var y = cur_row * 16;
    rect(x, y, 15, 1, YELLOW);
    rect(x, y + 14, 15, 1, YELLOW);
    rect(x, y, 1, 15, YELLOW);
    rect(x + 14, y, 1, 15, YELLOW);
}

func draw_boat(b) {
    var x = MAP_X + boat_col[b] * 16;
    var y = boat_row[b] * 16;
    rect(x + 2, y + 10, 11, 3, BROWN);
    rect(x + 3, y + 13, 9, 1, BROWN);
    rect(x + 6, y + 2, 1, 8, WHITE);
    rect(x + 7, y + 3, 5, 5, PEACH);
}

// Draw a label and a number in the status area. The old number is erased first.
func put_val(x, y, label, v) {
    var nx = text(x, y, label, LIGHT_GRAY) + 6;
    rect(nx, y, 30, 8, BLACK);
    num(nx, y, v, WHITE);
}

// Draw the whole status area for the current state.
func draw_status() {
    rect(0, STATUS_Y, 240, 32, BLACK);
    if (state == 4) {
        put_val(8, 131, "Score", score);
        put_val(98, 131, "Best", best);
    } else {
        put_val(8, 131, "Round", round_no);
        put_val(74, 131, "Score", score);
    }
    if (state == 1) {
        put_val(152, 131, "Beacons", beacons_left);
        text(8, 141, "Arrows move. Z places. X removes.", LAVENDER);
        text(8, 151, "Enter starts the night.", LAVENDER);
    }
    if (state == 2) {
        put_val(152, 131, "Flares", flares_left);
        put_val(8, 141, "Home", arrived);
        put_val(74, 141, "Lost", wrecked);
        text(8, 151, "Z fires a flare. 5 boats must arrive.", LAVENDER);
    }
    if (state >= 3) {
        if (state == 3) text(8, 141, "Round won.", GREEN);
        else text(8, 141, "Game over.", RED);
        text(num(74, 141, arrived, WHITE) + 6, 141, "of 8 boats arrived.", WHITE);
        if (state == 3) text(8, 151, "Press Z for the next round.", LAVENDER);
        else text(8, 151, "Z plays again. X quits.", LAVENDER);
    }
}

// Return 1 if every rock in column c has a free cell above or below it.
// Then a boat that can see is always able to steer past, and no column is blocked.
func column_ok(c) {
    var r;
    var free;
    for (r = 0; r < ROWS; r++) {
        if (rock[r * COLS + c]) {
            free = 0;
            if (r > 0 && !rock[(r - 1) * COLS + c]) free = 1;
            if (r < ROWS - 1 && !rock[(r + 1) * COLS + c]) free = 1;
            if (!free) return 0;
        }
    }
    return 1;
}

// Place n rocks at random. Column 0 and the last column stay free.
func make_rocks(n) {
    var placed = 0;
    var tries = 0;
    var c;
    var i;
    fill(rock, 0, CELLS * 4);
    while (placed < n && tries < 4000) {
        tries += 1;
        c = 1 + rand(COLS - 2);
        i = rand(ROWS) * COLS + c;
        if (rock[i]) continue;
        rock[i] = 1;
        if (column_ok(c)) placed += 1;
        else rock[i] = 0;
    }
}

// Work out lit[] again from all beacons. Then redraw the cells near (c, r),
// because only cells within 2 steps of the changed beacon can change.
func relight(c, r) {
    var i;
    var dc;
    var dr;
    var bc;
    var br;
    fill(lit, 0, CELLS * 4);
    for (i = 0; i < CELLS; i++) {
        if (beacon[i]) {
            bc = i % COLS;
            br = i / COLS;
            for (dr = -2; dr <= 2; dr++) {
                for (dc = -2; dc <= 2; dc++) {
                    if (abs(dr) + abs(dc) <= 2 && br + dr >= 0 && br + dr < ROWS && bc + dc >= 0 && bc + dc < COLS) {
                        lit[(br + dr) * COLS + bc + dc] = 1;
                    }
                }
            }
        }
    }
    for (dr = -2; dr <= 2; dr++) {
        for (dc = -2; dc <= 2; dc++) {
            if (abs(dr) + abs(dc) <= 2 && r + dr >= 0 && r + dr < ROWS && c + dc >= 0 && c + dc < COLS) {
                draw_cell(c + dc, r + dr);
            }
        }
    }
    draw_cursor();
}

// Start the day of the current round with a new map.
func start_day() {
    var n = ROCKS_START + 2 * (round_no - 1);
    if (n > ROCKS_MAX) n = ROCKS_MAX;
    make_rocks(n);
    fill(beacon, 0, CELLS * 4);
    fill(lit, 0, CELLS * 4);
    fill(wreck_at, 0, CELLS * 4);
    beacons_left = BEACONS;
    flares_left = FLARES;
    flare_steps = 0;
    arrived = 0;
    wrecked = 0;
    cur_col = 6;
    cur_row = 4;
    state = 1;
    cls(BLACK);
    draw_map();
    draw_cursor();
    draw_status();
}

func new_game() {
    score = 0;
    round_no = 1;
    start_day();
}

func start_night() {
    var b;
    for (b = 0; b < BOATS; b++) {
        boat_on[b] = 0;
        boat_wait[b] = 0;
    }
    spawned = 0;
    step_no = 0;
    step_timer = 0;
    state = 2;
    draw_map();
    draw_status();
    tone(330, 150);
}

// Handle the buttons in the day.
func day_input(press) {
    var oc = cur_col;
    var orow = cur_row;
    var i;
    if (press & KEY_UP) { if (cur_row > 0) cur_row -= 1; }
    if (press & KEY_DOWN) { if (cur_row < ROWS - 1) cur_row += 1; }
    if (press & KEY_LEFT) { if (cur_col > 0) cur_col -= 1; }
    if (press & KEY_RIGHT) { if (cur_col < COLS - 1) cur_col += 1; }
    if (oc != cur_col || orow != cur_row) {
        draw_cell(oc, orow);
        draw_cursor();
    }
    i = cur_row * COLS + cur_col;
    if (press & KEY_A) {
        if (beacons_left > 0 && !rock[i] && !beacon[i]) {
            beacon[i] = 1;
            beacons_left -= 1;
            relight(cur_col, cur_row);
            put_val(152, 131, "Beacons", beacons_left);
            tone(880, 60);
        } else {
            tone(200, 40);
        }
    }
    if (press & KEY_B) {
        if (beacon[i]) {
            beacon[i] = 0;
            beacons_left += 1;
            relight(cur_col, cur_row);
            put_val(152, 131, "Beacons", beacons_left);
            tone(440, 60);
        }
    }
    if (press & KEY_ENTER) {
        if (beacons_left < BEACONS) start_night();
        else tone(200, 40);
    }
}

// Count boat b as lost on cell (c, r) and mark the cell.
func lose_boat(b, c, r) {
    boat_on[b] = 2;
    wrecked += 1;
    wreck_at[r * COLS + c] = 1;
    draw_cell(c, r);
    put_val(74, 141, "Lost", wrecked);
    tone(110, 300);
}

// Move boat b by one step.
func move_boat(b) {
    var c = boat_col[b];
    var r = boat_row[b];
    var nr = r;
    var see = lit[r * COLS + c];
    var up = 0;
    var dn = 0;
    if (c == COLS - 1) {
        // The boat leaves the right edge.
        boat_on[b] = 2;
        arrived += 1;
        score += 10;
        put_val(8, 141, "Home", arrived);
        put_val(74, 131, "Score", score);
        tone(990, 120);
        return;
    }
    if (flare_steps > 0) see = 1;
    if (rock[r * COLS + c + 1]) {
        if (!see) {
            // In the dark the boat sails onto the rock.
            lose_boat(b, c + 1, r);
            return;
        }
        if (r > 0 && !rock[(r - 1) * COLS + c + 1]) up = 1;
        if (r < ROWS - 1 && !rock[(r + 1) * COLS + c + 1]) dn = 1;
        if (!up && !dn) {
            // Both ways are blocked, so the boat waits.
            // After 3 waits in a row it is lost, so a night always ends.
            boat_wait[b] += 1;
            if (boat_wait[b] >= 3) lose_boat(b, c, r);
            return;
        }
        nr = r - 1;
        if (!up) nr = r + 1;
        if (up && dn && lit[(r + 1) * COLS + c + 1] && !lit[(r - 1) * COLS + c + 1]) nr = r + 1;
    }
    boat_wait[b] = 0;
    boat_col[b] = c + 1;
    boat_row[b] = nr;
}

func draw_boats() {
    var b;
    for (b = 0; b < BOATS; b++) {
        if (boat_on[b] == 1) draw_boat(b);
    }
}

// End the night. Show the whole map and the result.
func end_night() {
    if (score > best) best = score;
    flare_steps = 0;
    if (arrived >= NEED) {
        state = 3;
        tone(784, 400);
    } else {
        state = 4;
        tone(165, 600);
    }
    draw_map();
    draw_status();
}

// One step of the night: erase the boats, move them, start a new boat, draw them.
func night_step() {
    var b;
    for (b = 0; b < BOATS; b++) {
        if (boat_on[b] == 1) draw_cell(boat_col[b], boat_row[b]);
    }
    for (b = 0; b < BOATS; b++) {
        if (boat_on[b] == 1) move_boat(b);
    }
    if (spawned < BOATS && step_no % SPAWN_STEPS == 0) {
        boat_col[spawned] = 0;
        boat_row[spawned] = rand(ROWS);
        boat_on[spawned] = 1;
        spawned += 1;
    }
    step_no += 1;
    if (flare_steps > 0) {
        flare_steps -= 1;
        if (flare_steps == 0) draw_map();
    }
    if (arrived + wrecked >= BOATS) {
        end_night();
        return;
    }
    draw_boats();
}

// One frame of the night.
func night_tick(press) {
    if (press & KEY_A) {
        if (flares_left > 0 && flare_steps == 0) {
            flares_left -= 1;
            flare_steps = FLARE_LEN;
            draw_map();
            draw_boats();
            put_val(152, 131, "Flares", flares_left);
            tone(1320, 200);
        }
    }
    step_timer += 1;
    if (step_timer >= STEP_FRAMES) {
        step_timer = 0;
        night_step();
    }
}

func show_title() {
    state = 0;
    cls(BLACK);
    rect(0, 0, 240, 34, DARK_BLUE);
    rect(113, 9, 3, 10, WHITE);
    rect(113, 12, 3, 3, RED);
    rect(111, 4, 7, 5, YELLOW);
    rect(20, 7, 80, 1, YELLOW);
    rect(129, 7, 80, 1, YELLOW);
    text(84, 23, "BEACON NIGHT", YELLOW);
    text(6, 44, "Day: place 5 beacons on the sea.", WHITE);
    text(6, 56, "A beacon lights cells up to 2 steps.", WHITE);
    text(6, 68, "Night: 8 boats sail from the left.", WHITE);
    text(6, 80, "A boat on a lit cell steers past rocks.", WHITE);
    text(6, 92, "In the dark it hits the rock ahead.", WHITE);
    text(6, 104, "Z fires a flare. 5 boats must arrive.", WHITE);
    text(6, 128, "Arrows move. Z places. X removes.", LIGHT_GRAY);
    text(6, 146, "Press Z to start. Press X to quit.", GREEN);
}

func main() {
    var k;
    var press;
    best = 0;
    hold = 0;
    prev_keys = keys();
    show_title();
    while (1) {
        k = keys();
        press = k & ~prev_keys;
        // An arrow button that stays down repeats after a short hold.
        if ((k & 15) != 0 && (k & 15) == (prev_keys & 15)) {
            hold += 1;
            if (hold >= 16 && (hold & 3) == 0) press = press | (k & 15);
        } else {
            hold = 0;
        }
        prev_keys = k;
        if (state == 0) {
            if (press & KEY_A) new_game();
            else if (press & KEY_B) return 0;
        } else if (state == 1) {
            day_input(press);
        } else if (state == 2) {
            night_tick(press);
        } else if (state == 3) {
            if (press & KEY_A) {
                round_no += 1;
                start_day();
            }
        } else {
            if (press & KEY_A) new_game();
            else if (press & KEY_B) return 0;
        }
        frame();
    }
    return 0;
}
