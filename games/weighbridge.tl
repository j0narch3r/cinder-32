// about: Balance crates on a beam.
// Weighbridge. The player puts crates on a beam so that both sides balance.
// The turning force of a crate is its weight times its distance from the pivot.
include "lib.tl";

const BG = 1;            // background color (dark blue)
const PIVOT_X = 120;     // x of the pivot
const BEAM_Y = 96;       // y of the top of the beam at the pivot
const SLOT_GAP = 24;     // pixels between two slots
const MAX_CRATES = 6;

// Globals that the test reads.
var score;               // total points
var level = 1;           // level number, starts at 1
var state;               // 0 title, 1 playing, 2 level solved
var solved;              // number of levels solved
var placed;              // crates placed so far in this level
var ncrates;             // crates in this level
var cursor;              // selected slot, 0 to 7 from left to right
var crate_w[6];          // weight of each crate in queue order
var slot_w[8];           // weight on each slot, 0 if the slot is free
var sol_slot[6];         // slot of each crate in one known solution
var undos;               // crates taken back in this level
var left_total;          // sum of weight times distance on the left side
var right_total;         // the same for the right side

var put_slot[6];         // the slot the player chose for each placed crate
var slot_dx[] = {-4, -3, -2, -1, 1, 2, 3, 4};   // signed distance of each slot
var tilt;                // 0 level, 1 or 2 right side down, -1 or -2 left side down
var gained;              // points won for the level just solved
var prev_keys;           // buttons held in the frame before
var tune_at;             // next note of the solve tune, or -1 when no tune plays
var tune_wait;           // frames until the next note
var tune[] = {523, 659, 784, 1047};

// Distance of a slot from the pivot, 1 to 4.
func slot_dist(s) { return abs(slot_dx[s]); }

// Add up both sides and choose the tilt of the beam.
func weigh() {
    var s;
    left_total = 0;
    right_total = 0;
    for (s = 0; s < 4; s++) left_total += slot_w[s] * slot_dist(s);
    for (s = 4; s < 8; s++) right_total += slot_w[s] * slot_dist(s);
    var d = right_total - left_total;
    tilt = 0;
    if (d > 0) tilt = 1;
    if (d > 6) tilt = 2;
    if (d < 0) tilt = -1;
    if (d < -6) tilt = -2;
}

// Make a level that can be solved. Pick random slots and random weights
// again and again until the left total equals the right total.
func make_level() {
    var i;
    var j;
    var t;
    var order[8];
    ncrates = min(2 + level, MAX_CRATES);
    var wmin = 1;
    if (level > 6) wmin = min(5, 1 + (level - 6) / 2);
    var wmax = min(9, 4 + level / 2);
    while (1) {
        // Shuffle the slot numbers. The first ncrates of them are used,
        // so the crate order in the queue is random too.
        for (i = 0; i < 8; i++) order[i] = i;
        for (i = 7; i > 0; i--) {
            j = rand(i + 1);
            t = order[i]; order[i] = order[j]; order[j] = t;
        }
        var l = 0;
        var r = 0;
        for (i = 0; i < ncrates; i++) {
            crate_w[i] = wmin + rand(wmax - wmin + 1);
            sol_slot[i] = order[i];
            if (order[i] < 4) l += crate_w[i] * slot_dist(order[i]);
            else r += crate_w[i] * slot_dist(order[i]);
        }
        if (l == r) break;
    }
}

// Take every crate off the beam.
func clear_beam() {
    var s;
    for (s = 0; s < 8; s++) slot_w[s] = 0;
    placed = 0;
    weigh();
}

// The y of the top of the beam at pixel column x.
func beam_y(x) { return BEAM_Y + tilt * (x - PIVOT_X) / 16; }

// The x of the middle of a slot.
func slot_x(s) { return PIVOT_X + slot_dx[s] * SLOT_GAP; }

// Draw a crate with its weight. size is the side length in pixels.
func draw_crate(x, y, size, w, body, edge, ink) {
    rect(x, y, size, size, edge);
    rect(x + 1, y + 1, size - 2, size - 2, body);
    num(x + size / 2 - 2, y + size / 2 - 3, w, ink);
}

// Draw the arrow above the selected slot and the weight of the next crate.
func draw_cursor() {
    var i;
    var cx = slot_x(cursor);
    var c = YELLOW;
    rect(0, 32, SCREEN_W, 18, BG);
    if (state != 1) return;
    if (slot_w[cursor]) c = LIGHT_GRAY;
    if (placed < ncrates) num(cx - 2, 32, crate_w[placed], c);
    for (i = 0; i < 5; i++) rect(cx - 4 + i, 43 + i, 9 - 2 * i, 1, c);
}

// Draw the queue of crates. Placed crates are gray. The next crate has a yellow edge.
func draw_queue() {
    var i;
    text(8, 15, "QUEUE", LIGHT_GRAY);
    for (i = 0; i < ncrates; i++) {
        if (i < placed) draw_crate(48 + i * 18, 12, 14, crate_w[i], DARK_GRAY, DARK_GRAY, LIGHT_GRAY);
        else if (i == placed) draw_crate(48 + i * 18, 12, 14, crate_w[i], ORANGE, YELLOW, BLACK);
        else draw_crate(48 + i * 18, 12, 14, crate_w[i], ORANGE, BROWN, BLACK);
    }
}

// Draw the beam, the pivot, the crates on the beam and the distance numbers.
func draw_beam() {
    var x;
    var s;
    for (x = 12; x < 228; x += 4) rect(x, beam_y(x + 2), 4, 4, PEACH);
    for (s = 0; s < 16; s++) rect(PIVOT_X - s / 2 - 1, BEAM_Y + 4 + s, s + 2, 1, LIGHT_GRAY);
    rect(0, BEAM_Y + 20, SCREEN_W, 2, DARK_GREEN);
    for (s = 0; s < 8; s++) {
        x = slot_x(s);
        if (slot_w[s]) draw_crate(x - 9, beam_y(x) - 18, 18, slot_w[s], ORANGE, BROWN, BLACK);
        else rect(x - 1, beam_y(x) - 2, 2, 2, LIGHT_GRAY);
        num(x - 2, BEAM_Y + 24, slot_dist(s), LAVENDER);
    }
}

// Draw the whole playing screen. This runs only when something changed.
func draw_all() {
    var x;
    cls(BG);
    x = text(8, 2, "LEVEL ", WHITE);
    num(x, 2, level, YELLOW);
    x = text(84, 2, "SCORE ", WHITE);
    num(x, 2, score, YELLOW);
    x = text(174, 2, "UNDO ", WHITE);
    num(x, 2, undos, YELLOW);
    draw_queue();
    draw_cursor();
    draw_beam();
    x = text(8, 130, "LEFT ", WHITE);
    num(x, 130, left_total, YELLOW);
    x = text(180, 130, "RIGHT ", WHITE);
    num(x, 130, right_total, YELLOW);
    if (left_total > right_total) text(117, 130, ">", WHITE);
    else if (left_total < right_total) text(117, 130, "<", WHITE);
    else text(117, 130, "=", GREEN);
    if (state == 2) {
        x = text(8, 141, "The beam balances. You get ", GREEN);
        x = num(x, 141, gained, YELLOW);
        text(x, 141, " points.", GREEN);
        text(8, 151, "Z next level   X quit", WHITE);
    } else if (placed == ncrates) {
        text(8, 141, "The beam does not balance.", PINK);
        text(8, 151, "X takes a crate back.", WHITE);
    } else {
        text(8, 141, "Weight x distance must match.", LIGHT_GRAY);
        text(8, 151, "Z place  X take back  Enter restart", LIGHT_GRAY);
    }
}

// Draw the title screen with the rules.
func draw_title() {
    var s;
    cls(BG);
    text(87, 10, "WEIGHBRIDGE", YELLOW);
    rect(60, 30, 120, 3, PEACH);
    for (s = 0; s < 8; s++) rect(PIVOT_X - s / 2 - 1, 33 + s, s + 2, 1, LIGHT_GRAY);
    draw_crate(66, 18, 12, 2, ORANGE, BROWN, BLACK);
    draw_crate(138, 18, 12, 6, ORANGE, BROWN, BLACK);
    text(6, 50, "Put each crate on a free slot.", WHITE);
    text(6, 61, "Crates come in the queue order.", WHITE);
    text(6, 72, "Force is weight times distance.", WHITE);
    text(6, 83, "Make the left and right totals equal.", WHITE);
    text(6, 94, "Arrows move. Z places. X takes back.", WHITE);
    text(6, 105, "Enter restarts the level.", WHITE);
    text(6, 130, "Press Z or Space to start.", GREEN);
    text(6, 141, "Press X to quit.", GREEN);
}

// Start a level: new crates, empty beam.
func start_level() {
    make_level();
    undos = 0;
    cursor = 3;
    clear_beam();
    state = 1;
    draw_all();
}

// Put the next crate on the selected slot if the slot is free.
func place_crate() {
    if (placed >= ncrates) return;
    if (slot_w[cursor]) { tone(180, 60); return; }
    slot_w[cursor] = crate_w[placed];
    put_slot[placed] = cursor;
    placed += 1;
    weigh();
    if (placed == ncrates) {
        if (left_total == right_total) {
            gained = max(1, 10 * level - undos);
            score += gained;
            solved += 1;
            state = 2;
            tune_at = 0;
            tune_wait = 0;
        } else {
            tone(110, 400);
        }
    } else {
        tone(440, 30);
    }
    draw_all();
}

// Take the last placed crate off the beam.
func take_back() {
    if (placed == 0) return;
    placed -= 1;
    slot_w[put_slot[placed]] = 0;
    undos += 1;
    weigh();
    tone(330, 30);
    draw_all();
}

// Play the solve tune, one note every 7 frames.
func play_tune() {
    if (tune_at < 0) return;
    if (tune_wait > 0) { tune_wait -= 1; return; }
    tone(tune[tune_at], 110);
    tune_at += 1;
    tune_wait = 7;
    if (tune_at >= 4) tune_at = -1;
}

func main() {
    tune_at = -1;
    draw_title();
    prev_keys = keys();
    while (1) {
        frame();
        while (getc()) { }              // drop typed characters; the game reads buttons
        var k = keys();
        var hit = k & ~prev_keys;        // buttons that went down in this frame
        prev_keys = k;
        play_tune();
        if (state == 0) {
            if (hit & KEY_B) return 0;
            if (hit & KEY_A) {
                // Mix the start time into the random seed so each game differs.
                srand(rand(32768) * 32768 + ticks());
                level = 1; score = 0; solved = 0;
                start_level();
            }
        } else if (state == 1) {
            if (hit & KEY_LEFT) { cursor = (cursor + 7) % 8; draw_cursor(); }
            if (hit & KEY_RIGHT) { cursor = (cursor + 1) % 8; draw_cursor(); }
            if (hit & KEY_A) place_crate();
            else if (hit & KEY_B) take_back();
            else if (hit & KEY_ENTER) {
                // A restart takes every crate back, so each one counts as an undo.
                if (placed > 0) { undos += placed; clear_beam(); draw_all(); }
            }
        } else {
            if (hit & KEY_B) return 0;
            if (hit & KEY_A) { level += 1; start_level(); }
        }
    }
}
