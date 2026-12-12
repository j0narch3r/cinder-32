// about: Program a robot with a short list.
// Tin Courier. The player writes a short list of commands for a robot.
// The robot must reach the flag or pick up every parcel. See docs/games/courier.md.
include "lib.tl";

const GW = 9;            // grid columns
const GH = 8;            // grid rows
const CELL = 14;         // pixels per cell
const GX = 4;            // left edge of the grid
const GY = 12;           // top edge of the grid
const LX = 138;          // left edge of the command list
const LY = 22;           // top edge of the command list
const ROW_H = 9;         // pixels per list row
const MSG_Y = 133;       // first of the three text lines under the grid
const BG = 1;            // background color (dark blue)
const MAX_STEPS = 300;   // the battery: a run ends after this many executed lines

// Command kinds. Left and Right walk through them in this order.
const K_FWD = 0;
const K_LEFT = 1;
const K_RIGHT = 2;
const K_REP2 = 3;        // REPEAT 2. Kinds 3 to 6 are REPEAT 2 to REPEAT 5.
const K_REP5 = 6;
const K_IF = 7;
const K_END = 8;
const NKINDS = 9;

// Cell contents.
const C_FLOOR = 0;
const C_WALL = 1;
const C_FLAG = 2;
const C_PARCEL = 3;

// Level data. Each level has 8 rows of 9 characters.
// # wall, . floor, F flag, p parcel, ^ > v < the robot and its heading.
var nlevels = 14;
var maps[] = {
    // 1 Go forward
    "#########",
    "#########",
    "#########",
    "##>..F###",
    "#########",
    "#########",
    "#########",
    "#########",
    // 2 Turn right
    "#########",
    "#########",
    "##>..####",
    "####.####",
    "####F####",
    "#########",
    "#########",
    "#########",
    // 3 Left and right
    "#########",
    "#########",
    "####.F###",
    "####.####",
    "##>..####",
    "#########",
    "#########",
    "#########",
    // 4 Repeat
    "#########",
    "#########",
    "#########",
    "#>....F##",
    "#########",
    "#########",
    "#########",
    "#########",
    // 5 Long road
    "#########",
    "#########",
    "#########",
    ">.......F",
    "#########",
    "#########",
    "#########",
    "#########",
    // 6 Stairs
    "#########",
    "######.F#",
    "#####..##",
    "####..###",
    "###..####",
    "##>.#####",
    "#########",
    "#########",
    // 7 Parcels
    "#########",
    "#########",
    "#########",
    "###p.p###",
    "###.#.###",
    "###>.p###",
    "#########",
    "#########",
    // 8 Round the block
    "#########",
    "#########",
    "##p...p##",
    "##.###.##",
    "##.###.##",
    "##.###.##",
    "##>...p##",
    "#########",
    // 9 If wall
    "#########",
    "#########",
    "##F.#####",
    "###.#####",
    "###.#####",
    "##>.#####",
    "#########",
    "#########",
    // 10 Uneven stairs
    "#########",
    "#########",
    "#########",
    "####.F###",
    "###..####",
    "#...#####",
    ">.#######",
    "#########",
    // 11 Spiral
    "#########",
    "#......##",
    "#.####.##",
    "#.#.F#.##",
    "#.#.##.##",
    "#.#....##",
    "#^#######",
    "#########",
    // 12 Ring road
    "#########",
    "#########",
    "#p....p##",
    "#.####.##",
    "#.####p##",
    "#>...pp##",
    "#########",
    "#########",
    // 13 Double step
    "#########",
    "#########",
    "#########",
    "#########",
    "#F....###",
    "#####.###",
    "#>....###",
    "#########",
    // 14 The long way
    ".........",
    ".#######.",
    ".#.....#.",
    ".#.###.#.",
    ".#.#F..#.",
    ".#.#####.",
    ".#.......",
    "^########"
};
var lv_limit[] = {5, 7, 9, 4, 6, 8, 7, 8, 6, 10, 10, 9, 8, 10};
var lv_best[] = {3, 5, 7, 3, 4, 6, 5, 6, 6, 8, 8, 8, 7, 9};
var lv_name[] = {
    "Go forward",
    "Turn right",
    "Left and right",
    "Repeat",
    "Long road",
    "Stairs",
    "Parcels",
    "Round the block",
    "If wall",
    "Uneven stairs",
    "Spiral",
    "Ring road",
    "Double step",
    "The long way"
};
var lv_hint[] = {
    "Reach the flag. FORWARD moves one cell.",
    "RIGHT turns the robot on its cell.",
    "LEFT turns the other way.",
    "REPEAT 5, FORWARD, END moves 5 cells.",
    "A REPEAT can hold two commands.",
    "Put the turns inside the REPEAT.",
    "Pick up every parcel.",
    "A REPEAT can hold another REPEAT.",
    "Repeat IF WALL, LEFT, END, FORWARD.",
    "An IF WALL can hold three commands.",
    "Put a REPEAT 5 inside a REPEAT 4.",
    "The sides have different lengths.",
    "Check for a wall every second cell.",
    "The first side has an odd length."
};

var kind_name[] = {"FORWARD", "LEFT", "RIGHT", "REPEAT 2", "REPEAT 3", "REPEAT 4", "REPEAT 5", "IF WALL", "END"};
var dir_dx[] = {0, 1, 0, -1};    // heading 0 up, 1 right, 2 down, 3 left
var dir_dy[] = {-1, 0, 1, 0};

// Globals that the test reads.
var state;               // 0 title, 1 editor, 2 run, 3 run failed, 4 level solved, 5 end screen
var level = 1;           // level number, starts at 1
var prog[10];            // the command list, one kind per line
var nprog;               // lines in the list
var cursor;              // list row: 0 START, 1 to nprog a line, nprog + 1 TITLE SCREEN
var msg;                 // editor message: 0 none, 1 list full, 2 END missing or extra, 3 list empty
var grid[72];            // cell contents during play, row by row
var rx;                  // robot column
var ry;                  // robot row
var rdir;                // robot heading
var parcels_left;        // parcels still on the grid
var pc;                  // index of the next line to run
var steps;               // lines executed in this run
var stepmode;            // 1 single-step, 0 the run goes on by itself
var fail;                // why the last run failed: 1 wall, 2 list ended, 3 battery empty
var last_stars;          // stars for the latest solved level
var stars[14];           // best stars for each level in this session
var solved_count;        // number of solved runs
var total_stars;         // sum of stars[], set for the end screen

var nparcels;            // parcels in the level at its start
var match[10];           // for a REPEAT, IF WALL or END line: the line of its partner
var count[10];           // for a REPEAT line: rounds still to run
var indent[10];          // nesting depth of each line, for drawing
var hl = -1;             // highlighted line during and after a run, or -1
var hl_color;
var wait_frames;         // frames until the next step in run mode
var prev_keys;           // buttons held in the frame before
var tune_at = -1;        // next note of the solve tune, or -1 when no tune plays
var tune_wait;
var tune[] = {523, 659, 784, 1047};

// ---- level and rules ---------------------------------------------------------

// Read the map of the current level into grid[] and put the robot on its start cell.
func load_level() {
    var x;
    var y;
    var c;
    var i;
    var row;
    parcels_left = 0;
    for (y = 0; y < GH; y++) {
        row = maps[(level - 1) * GH + y];
        for (x = 0; x < GW; x++) {
            c = peek(row + x);
            i = y * GW + x;
            grid[i] = C_FLOOR;
            if (c == '#') grid[i] = C_WALL;
            else if (c == 'F') grid[i] = C_FLAG;
            else if (c == 'p') { grid[i] = C_PARCEL; parcels_left += 1; }
            else if (c == '^') { rx = x; ry = y; rdir = 0; }
            else if (c == '>') { rx = x; ry = y; rdir = 1; }
            else if (c == 'v') { rx = x; ry = y; rdir = 2; }
            else if (c == '<') { rx = x; ry = y; rdir = 3; }
        }
    }
    nparcels = parcels_left;
}

// 1 if the cell ahead of the robot is a wall or lies outside the grid.
func wall_ahead() {
    var x = rx + dir_dx[rdir];
    var y = ry + dir_dy[rdir];
    if (x < 0 || x >= GW || y < 0 || y >= GH) return 1;
    return grid[y * GW + x] == C_WALL;
}

// A level with parcels is solved when none is left. Any other level is solved on the flag.
func goal_met() {
    if (nparcels > 0) return parcels_left == 0;
    return grid[ry * GW + rx] == C_FLAG;
}

// Pair every REPEAT and IF WALL with its END. Returns 1 if all lines pair up.
func check_blocks() {
    var open[10];
    var top = 0;
    var i;
    var o;
    for (i = 0; i < nprog; i++) {
        match[i] = -1;
        if (prog[i] >= K_REP2 && prog[i] <= K_IF) { open[top] = i; top += 1; }
        else if (prog[i] == K_END) {
            if (top == 0) return 0;
            top -= 1;
            o = open[top];
            match[o] = i;
            match[i] = o;
        }
    }
    return top == 0;
}

// Work out the nesting depth of each line for drawing.
func set_indent() {
    var i;
    var d = 0;
    for (i = 0; i < nprog; i++) {
        if (prog[i] == K_END && d > 0) d -= 1;
        indent[i] = min(d, 5);
        if (prog[i] >= K_REP2 && prog[i] <= K_IF) d += 1;
    }
}

// ---- drawing -------------------------------------------------------------------

func draw_star(x, y, c) {
    rect(x + 3, y, 1, 7, c);
    rect(x, y + 3, 7, 1, c);
    rect(x + 2, y + 1, 3, 5, c);
    rect(x + 1, y + 2, 5, 3, c);
}

// Draw n yellow stars and 3 - n gray stars. Returns the x after them.
func draw_stars(x, y, n) {
    var i;
    for (i = 0; i < 3; i++) {
        if (i < n) draw_star(x + i * 9, y, YELLOW);
        else draw_star(x + i * 9, y, DARK_GRAY);
    }
    return x + 27;
}

func draw_robot() {
    var px = GX + rx * CELL;
    var py = GY + ry * CELL;
    rect(px + 3, py + 3, 9, 9, LIGHT_GRAY);
    rect(px + 4, py + 4, 7, 7, WHITE);
    rect(px + 5, py + 6, 2, 2, DARK_BLUE);
    rect(px + 8, py + 6, 2, 2, DARK_BLUE);
    if (rdir == 0) rect(px + 5, py + 1, 5, 2, YELLOW);
    else if (rdir == 1) rect(px + 12, py + 5, 2, 5, YELLOW);
    else if (rdir == 2) rect(px + 5, py + 12, 5, 2, YELLOW);
    else rect(px + 1, py + 5, 2, 5, YELLOW);
}

// Draw one cell and the robot if it stands there.
func draw_cell(x, y) {
    var px = GX + x * CELL;
    var py = GY + y * CELL;
    var c = grid[y * GW + x];
    rect(px, py, CELL, CELL, BLACK);
    if (c == C_WALL) {
        rect(px + 1, py + 1, CELL - 1, CELL - 1, BROWN);
        rect(px + 1, py + 7, CELL - 1, 1, BLACK);
    } else {
        rect(px + 1, py + 1, CELL - 1, CELL - 1, DARK_GRAY);
        if (c == C_FLAG) {
            rect(px + 4, py + 3, 1, 10, WHITE);
            rect(px + 5, py + 3, 7, 5, RED);
        } else if (c == C_PARCEL) {
            rect(px + 4, py + 5, 7, 7, ORANGE);
            rect(px + 7, py + 5, 1, 7, PEACH);
            rect(px + 4, py + 8, 7, 1, PEACH);
        }
    }
    if (x == rx && y == ry) draw_robot();
}

func draw_grid() {
    var x;
    var y;
    for (y = 0; y < GH; y++) {
        for (x = 0; x < GW; x++) draw_cell(x, y);
    }
    rect(GX, GY + GH * CELL, GW * CELL + 1, 1, BLACK);
    rect(GX + GW * CELL, GY, 1, GH * CELL + 1, BLACK);
}

// Draw one row of the list. Row 0 is START, rows 1 to nprog are lines, the last row is TITLE SCREEN.
func draw_row(r) {
    var y = LY + r * ROW_H;
    var i = r - 1;
    var c = WHITE;
    rect(LX, y, 100, ROW_H, BG);
    if (r == 0) text(LX + 8, y + 1, "START", LAVENDER);
    else if (r == nprog + 1) text(LX + 8, y + 1, "TITLE SCREEN", LAVENDER);
    else {
        if (prog[i] >= K_REP2) c = PEACH;
        if (i == hl) { rect(LX + 6, y, 94, ROW_H, hl_color); c = BLACK; }
        text(LX + 8 + indent[i] * 6, y + 1, kind_name[prog[i]], c);
    }
    if (state == 1 && r == cursor) text(LX, y + 1, ">", YELLOW);
}

// Draw the line count and the whole list.
func draw_list() {
    var r;
    var x;
    set_indent();
    rect(LX, 12, 100, 12 * ROW_H + 10, BG);
    x = text(LX, 12, "LINES ", LIGHT_GRAY);
    x = num(x, 12, nprog, YELLOW);
    x = text(x, 12, "/", LIGHT_GRAY);
    num(x, 12, lv_limit[level - 1], YELLOW);
    for (r = 0; r <= nprog + 1; r++) draw_row(r);
}

// Draw the first text line under the grid: a message, the battery, the result or the level hint.
func draw_line_a() {
    var x;
    rect(0, MSG_Y - 1, SCREEN_W, 9, BG);
    if (state == 1) {
        if (msg == 1) text(4, MSG_Y, "The list is full. X deletes a line.", PINK);
        else if (msg == 2) text(4, MSG_Y, "Each REPEAT and IF WALL needs one END.", PINK);
        else if (msg == 3) text(4, MSG_Y, "The list is empty. Z/Space adds a line.", PINK);
        else text(4, MSG_Y, lv_hint[level - 1], WHITE);
    } else if (state == 2) {
        x = text(4, MSG_Y, "Battery ", WHITE);
        num(x, MSG_Y, MAX_STEPS - steps, YELLOW);
    } else if (state == 3) {
        if (fail == 1) text(4, MSG_Y, "The robot hit a wall. The run failed.", PINK);
        else if (fail == 2) text(4, MSG_Y, "The list ended before the goal.", PINK);
        else text(4, MSG_Y, "The battery is empty. The run failed.", PINK);
    } else if (state == 4) {
        x = text(4, MSG_Y, "Solved with ", GREEN);
        x = num(x, MSG_Y, nprog, YELLOW);
        x = text(x, MSG_Y, " lines.", GREEN);
        draw_stars(x + 8, MSG_Y, last_stars);
    }
}

// Draw the two help lines under the grid.
func draw_help() {
    rect(0, MSG_Y + 8, SCREEN_W, 19, BG);
    if (state == 1) {
        if (cursor == nprog + 1) {
            text(4, MSG_Y + 9, "Z/Space goes back to the title screen.", LIGHT_GRAY);
            text(4, MSG_Y + 18, "Up moves back to the list.", LIGHT_GRAY);
        } else {
            text(4, MSG_Y + 9, "Up/Down move  Left/Right change a line", LIGHT_GRAY);
            text(4, MSG_Y + 18, "Z/Space add  X delete  Enter start", LIGHT_GRAY);
        }
    } else if (state == 2) {
        text(4, MSG_Y + 9, "Enter run  Z/Space one step  X stop", LIGHT_GRAY);
        text(4, MSG_Y + 18, "The run stops at the goal.", LIGHT_GRAY);
    } else if (state == 3) {
        text(4, MSG_Y + 9, "Z/Space or X goes back to the list.", LIGHT_GRAY);
        text(4, MSG_Y + 18, "Enter goes to the title screen.", LIGHT_GRAY);
    } else if (state == 4) {
        text(4, MSG_Y + 9, "Z/Space next level  X edit again", LIGHT_GRAY);
        text(4, MSG_Y + 18, "Enter goes to the title screen.", LIGHT_GRAY);
    }
}

// Draw the whole level screen.
func draw_level() {
    var x;
    cls(BG);
    x = text(4, 2, "LEVEL ", WHITE);
    x = num(x, 2, level, YELLOW);
    text(x + 12, 2, lv_name[level - 1], WHITE);
    x = text(196, 2, "BEST ", LIGHT_GRAY);
    num(x, 2, lv_best[level - 1], YELLOW);
    draw_grid();
    draw_list();
    draw_line_a();
    draw_help();
}

func draw_title_level() {
    rect(198, 110, 18, 8, BG);
    num(198, 110, level, YELLOW);
}

func draw_title() {
    cls(BG);
    text(87, 4, "TIN COURIER", YELLOW);
    text(3, 17, "Write a list of commands for the robot.", WHITE);
    text(3, 26, "FORWARD moves one cell. LEFT and RIGHT", WHITE);
    text(3, 35, "turn. REPEAT n runs the lines up to its", WHITE);
    text(3, 44, "END n times. IF WALL runs the lines up", WHITE);
    text(3, 53, "to its END when a wall is ahead.", WHITE);
    text(3, 62, "Reach the flag or pick up every parcel.", WHITE);
    text(3, 71, "FORWARD into a wall ends the run.", WHITE);
    text(3, 80, "A level has a line limit. END counts.", WHITE);
    text(3, 89, "A list as short as BEST earns 3 stars.", WHITE);
    text(3, 110, "Left/Right pick the start level", GREEN);
    text(3, 122, "Z/Space or Enter starts the game.", GREEN);
    text(3, 134, "X quits to the shell.", GREEN);
    draw_title_level();
}

func draw_end() {
    var i;
    var x;
    var y;
    cls(BG);
    text(69, 6, "LAST LEVEL SOLVED", YELLOW);
    for (i = 0; i < nlevels; i++) {
        x = 24 + (i / 7) * 108;
        y = 24 + (i % 7) * 11;
        x = text(x, y, "Level ", WHITE);
        num(x, y, i + 1, WHITE);
        draw_stars(x + 18, y, stars[i]);
    }
    x = text(24, 108, "Total rating ", WHITE);
    x = num(x, 108, total_stars, YELLOW);
    x = text(x, 108, " of ", WHITE);
    x = num(x, 108, nlevels * 3, YELLOW);
    text(x, 108, " stars", WHITE);
    if (total_stars == nlevels * 3) text(24, 122, "Every level has 3 stars.", GREEN);
    else text(24, 122, "A shorter list earns more stars.", LIGHT_GRAY);
    text(24, 142, "Z/Space or Enter goes to the title.", GREEN);
}

// ---- states --------------------------------------------------------------------

func go_title() {
    state = 0;
    hl = -1;
    draw_title();
}

// Go to the editor of the current level. The list is kept.
func go_editor() {
    load_level();
    state = 1;
    hl = -1;
    msg = 0;
    draw_level();
}

// Start the current level with an empty list.
func start_level() {
    nprog = 0;
    cursor = 0;
    go_editor();
}

// Show an editor message with a low tone.
func refuse(m) {
    msg = m;
    tone(180, 60);
    draw_line_a();
}

// Move the highlight to a line (or to none with -1) and redraw the rows that changed.
func set_hl(line, color) {
    var old = hl;
    hl = line;
    hl_color = color;
    if (old >= 0 && old < nprog) draw_row(old + 1);
    if (line >= 0 && line < nprog && line != old) draw_row(line + 1);
}

// Enter was pressed in the editor. Check the list and get ready to run it.
func start_run() {
    if (nprog == 0) { refuse(3); return; }
    if (!check_blocks()) { refuse(2); return; }
    state = 2;
    pc = 0;
    steps = 0;
    fail = 0;
    stepmode = 1;
    wait_frames = 0;
    hl = 0;
    hl_color = YELLOW;
    draw_row(cursor);
    if (cursor != 1) draw_row(1);
    draw_line_a();
    draw_help();
}

func run_failed(why) {
    fail = why;
    state = 3;
    if (why == 1) tone(110, 400);
    else tone(150, 300);
    if (pc < nprog) set_hl(pc, RED);
    else set_hl(-1, RED);
    draw_line_a();
    draw_help();
}

func level_solved() {
    var s = 1;
    if (nprog <= lv_best[level - 1] + 1) s = 2;
    if (nprog <= lv_best[level - 1]) s = 3;
    last_stars = s;
    if (s > stars[level - 1]) stars[level - 1] = s;
    solved_count += 1;
    state = 4;
    set_hl(-1, YELLOW);
    tune_at = 0;
    tune_wait = 0;
    draw_line_a();
    draw_help();
}

// Run the line at pc. Each call is one step of the battery.
func do_step() {
    var op = prog[pc];
    var o;
    var ox = rx;
    var oy = ry;
    steps += 1;
    wait_frames = 5;
    if (op == K_FWD) {
        if (wall_ahead()) { run_failed(1); return; }
        rx += dir_dx[rdir];
        ry += dir_dy[rdir];
        if (grid[ry * GW + rx] == C_PARCEL) {
            grid[ry * GW + rx] = C_FLOOR;
            parcels_left -= 1;
            tone(880, 40);
        } else tone(660, 25);
        draw_cell(ox, oy);
        draw_cell(rx, ry);
        pc += 1;
        wait_frames = 12;
    } else if (op == K_LEFT || op == K_RIGHT) {
        if (op == K_LEFT) rdir = (rdir + 3) % 4;
        else rdir = (rdir + 1) % 4;
        tone(520, 25);
        draw_cell(rx, ry);
        pc += 1;
        wait_frames = 12;
    } else if (op <= K_REP5) {
        count[pc] = op - 1;
        tone(330, 15);
        pc += 1;
    } else if (op == K_IF) {
        tone(330, 15);
        if (wall_ahead()) pc += 1;
        else pc = match[pc] + 1;
    } else {
        o = match[pc];
        tone(330, 15);
        pc += 1;
        if (prog[o] != K_IF) {
            count[o] -= 1;
            if (count[o] > 0) pc = o + 1;
        }
    }
    if (goal_met()) { level_solved(); return; }
    if (pc >= nprog) { run_failed(2); return; }
    if (steps >= MAX_STEPS) { run_failed(3); return; }
    set_hl(pc, YELLOW);
    rect(52, MSG_Y, 24, 8, BG);
    num(52, MSG_Y, MAX_STEPS - steps, YELLOW);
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

// ---- input ---------------------------------------------------------------------

// Move the cursor and redraw the two rows. The help lines change on the TITLE SCREEN row.
func move_cursor(to) {
    var old = cursor;
    if (to < 0 || to > nprog + 1) return;
    cursor = to;
    draw_row(old);
    draw_row(to);
    if (old == nprog + 1 || to == nprog + 1) draw_help();
}

func edit_keys(hit) {
    var i;
    if (hit == 0) return;
    if (msg) { msg = 0; draw_line_a(); }
    if (hit & KEY_UP) move_cursor(cursor - 1);
    else if (hit & KEY_DOWN) move_cursor(cursor + 1);
    else if (hit & KEY_A) {
        if (cursor == nprog + 1) { go_title(); return; }
        if (nprog >= lv_limit[level - 1]) { refuse(1); return; }
        // Add a FORWARD line below the cursor row and move the cursor to it.
        for (i = nprog; i > cursor; i--) prog[i] = prog[i - 1];
        prog[cursor] = K_FWD;
        nprog += 1;
        cursor += 1;
        tone(440, 20);
        draw_list();
    } else if (hit & KEY_B) {
        if (cursor < 1 || cursor > nprog) return;
        for (i = cursor - 1; i < nprog - 1; i++) prog[i] = prog[i + 1];
        nprog -= 1;
        if (cursor > nprog) cursor = nprog;
        tone(300, 20);
        draw_list();
    } else if (hit & (KEY_LEFT | KEY_RIGHT)) {
        if (cursor < 1 || cursor > nprog) return;
        if (hit & KEY_LEFT) prog[cursor - 1] = (prog[cursor - 1] + NKINDS - 1) % NKINDS;
        else prog[cursor - 1] = (prog[cursor - 1] + 1) % NKINDS;
        draw_list();
    } else if (hit & KEY_ENTER) start_run();
}

func run_keys(hit) {
    if (hit & KEY_B) { go_editor(); return; }
    if (hit & KEY_ENTER) { stepmode = 0; wait_frames = 0; }
    if (hit & KEY_A) { stepmode = 1; do_step(); return; }
    if (stepmode == 0) {
        if (wait_frames > 0) wait_frames -= 1;
        else do_step();
    }
}

func main() {
    var k;
    var hit;
    var i;
    draw_title();
    prev_keys = keys();
    while (1) {
        frame();
        while (getc()) { }              // drop typed characters; the game reads buttons
        k = keys();
        hit = k & ~prev_keys;            // buttons that went down in this frame
        prev_keys = k;
        play_tune();
        if (state == 0) {
            if (hit & KEY_B) return 0;
            if (hit & KEY_LEFT) { level = (level + nlevels - 2) % nlevels + 1; draw_title_level(); }
            if (hit & KEY_RIGHT) { level = level % nlevels + 1; draw_title_level(); }
            if (hit & (KEY_A | KEY_ENTER)) start_level();
        } else if (state == 1) {
            edit_keys(hit);
        } else if (state == 2) {
            run_keys(hit);
        } else if (state == 3) {
            if (hit & KEY_ENTER) go_title();
            else if (hit & (KEY_A | KEY_B)) go_editor();
        } else if (state == 4) {
            if (hit & KEY_ENTER) go_title();
            else if (hit & KEY_B) go_editor();
            else if (hit & KEY_A) {
                if (level < nlevels) { level += 1; start_level(); }
                else {
                    total_stars = 0;
                    for (i = 0; i < nlevels; i++) total_stars += stars[i];
                    state = 5;
                    draw_end();
                }
            }
        } else {
            if (hit & (KEY_A | KEY_ENTER)) go_title();
        }
    }
}
