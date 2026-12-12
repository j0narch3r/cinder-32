// about: Collect shells between waves.
// Tidewalker. The player collects shells on a beach while the tide comes in and goes out.
//
// Globals that the test reads:
//   score     banked points            lives     lives left
//   state     0 title, 1 playing, 2 game over
//   banks     number of times shells were banked in this game
//   player_x  x of the left edge of the player
//   water_x   x of the water line (the sea covers every x from here to the right)
//   carry     number of shells the player carries (0 to 3)
//   reach     x that the current wave will reach (the tide gauge shows it)
//   wave      number of finished waves in this game
//   best      best score of the session
//   shell_x[i], shell_on[i]   position and active flag of shell i (i from 0 to 5)
include "lib.tl";

const SKY = DARK_BLUE;
const SAND = PEACH;
const DUNE_W = 40;        // the dune is flat from x 0 to x 39
const DUNE_Y = 88;        // y of the top of the dune
const REST_X = 236;       // the water line when the sea is fully out
const MIN_REACH = 60;     // no wave comes further left than this
const MAX_SHELLS = 6;
const P_W = 6;            // player width
const P_H = 16;           // player height with the carried shell marks
const P_MIN = 22;         // the player stops here, next to the basket
const P_MAX = 230;
const BANK_X = 24;        // the player banks shells at or left of this x
const START_X = 28;
const STA_MAX = 120;

var score;
var lives;
var state;
var banks;
var player_x;
var water_x;
var best;
var carry;
var carry_pts;            // points of the carried shells, not yet banked
var reach;
var wave;
var phase;                // 0 sea rests, 1 wave comes in, 2 wave holds, 3 wave goes out
var tide_timer;
var wx16;                 // water_x times 16, for slow speeds
var spd;                  // wave speed in 1/16 pixel per frame
var drawn_lvl;            // top row of the water that is on the screen now
var stamina;
var tired;                // 1 after stamina reached 0, until it has refilled a little
var spawn_timer;
var prev_keys;
var shell_x[6];
var shell_on[6];
var tier_color[] = {WHITE, YELLOW, PINK, ORANGE, RED};

// The sand surface is at this y for column x. It falls 1 pixel every 4 pixels.
func ground_y(x) {
    if (x < DUNE_W) return DUNE_Y;
    return DUNE_Y + (x - DUNE_W) / 4;
}

// Draw the part of row y that is above the sand, from the slope to the right edge.
func water_row(y, c) {
    var x = DUNE_W + (y - 87) * 4;
    if (x < 240) rect(x, y, 240 - x, 1, c);
}

// Move the water on the screen to match water_x. Only the changed rows are drawn.
func draw_water() {
    var lvl = 87 + (water_x - DUNE_W) / 4;
    while (drawn_lvl > lvl) {
        water_row(drawn_lvl, BLUE);
        drawn_lvl--;
        water_row(drawn_lvl, WHITE);
    }
    while (drawn_lvl < lvl) {
        water_row(drawn_lvl, SKY);
        drawn_lvl++;
        water_row(drawn_lvl, WHITE);
    }
}

// The tide gauge is a strip below the top line. The blue part is the sand that the wave will cover.
func draw_gauge() {
    rect(0, 10, 240, 6, BLACK);
    rect(0, 11, 240, 4, DARK_GRAY);
    rect(reach, 11, 240 - reach, 4, BLUE);
    rect(reach, 10, 2, 6, WHITE);
    rect(220, 18, 20, 8, SKY);
    num(220, 18, wave + 1, LAVENDER);
}

// Draw the score, the carried shells and the lives.
func draw_hud() {
    var i;
    var c;
    rect(38, 1, 36, 8, BLACK);
    num(38, 1, score, WHITE);
    for (i = 0; i < 3; i++) {
        c = DARK_GRAY;
        if (i < carry) c = YELLOW;
        rect(100 + 8 * i, 2, 6, 6, c);
        c = DARK_GRAY;
        if (i < lives) c = RED;
        rect(160 + 8 * i, 2, 6, 6, c);
    }
}

func draw_stamina() {
    var c = GREEN;
    if (tired) c = RED;
    rect(212, 2, 26, 6, DARK_GRAY);
    rect(212, 2, stamina * 26 / STA_MAX, 6, c);
}

// Draw the whole playing screen.
func draw_scene() {
    var x;
    var y;
    rect(0, 0, 240, 16, BLACK);
    rect(0, 16, 240, 144, SKY);
    rect(0, DUNE_Y, DUNE_W, 160 - DUNE_Y, SAND);
    for (x = DUNE_W; x < 240; x += 4) {
        y = ground_y(x);
        rect(x, y, 4, 160 - y, SAND);
    }
    // Grass on the dune and the basket.
    rect(0, DUNE_Y - 5, 1, 5, GREEN);
    rect(2, DUNE_Y - 3, 1, 3, GREEN);
    rect(6, DUNE_Y - 8, 12, 8, BROWN);
    rect(5, DUNE_Y - 9, 14, 2, ORANGE);
    // The sea.
    drawn_lvl = 87 + (water_x - DUNE_W) / 4;
    water_row(drawn_lvl, WHITE);
    for (y = drawn_lvl + 1; y <= 136; y++) water_row(y, BLUE);
    text(2, 1, "SCORE", LIGHT_GRAY);
    text(78, 1, "BAG", LIGHT_GRAY);
    text(132, 1, "LIFE", LIGHT_GRAY);
    text(190, 1, "RUN", LIGHT_GRAY);
    text(2, 18, "TIDE GAUGE", LAVENDER);
    text(190, 18, "WAVE", LAVENDER);
    draw_gauge();
    draw_hud();
    draw_stamina();
}

// Draw the player. The feet stand on the sand at the left edge of the player.
func draw_player(body) {
    var g = ground_y(player_x);
    var i;
    for (i = 0; i < carry; i++) rect(player_x + 2 * i, g - 16, 1, 2, WHITE);
    rect(player_x, g - 13, 6, 1, YELLOW);
    rect(player_x + 1, g - 12, 4, 4, PEACH);
    rect(player_x, g - 8, 6, 5, body);
    if ((player_x >> 2) & 1) {
        rect(player_x + 1, g - 3, 1, 3, PEACH);
        rect(player_x + 4, g - 3, 1, 3, PEACH);
    } else {
        rect(player_x + 2, g - 3, 2, 3, PEACH);
    }
}

// Draw every active shell. A shell under water is drawn in a dull color.
func draw_shells() {
    var i;
    var c;
    var y;
    for (i = 0; i < MAX_SHELLS; i++) {
        if (shell_on[i]) {
            y = ground_y(shell_x[i]) - 3;
            c = LAVENDER;
            if (water_x > shell_x[i] + 5) c = tier_color[(shell_x[i] - 64) / 32];
            rect(shell_x[i] + 1, y, 3, 1, c);
            rect(shell_x[i], y + 1, 5, 2, c);
        }
    }
}

// Put a new shell on the sand if a slot is free and the place is not taken.
func spawn_shell() {
    var i;
    var slot = -1;
    var x = 64 + 4 * rand(40);
    for (i = 0; i < MAX_SHELLS; i++) {
        if (shell_on[i]) {
            if (abs(shell_x[i] - x) < 10) return 0;
        } else {
            slot = i;
        }
    }
    if (slot < 0) return 0;
    shell_x[slot] = x;
    shell_on[slot] = 1;
    return 1;
}

// Choose the reach and the speed of the next wave. Later waves are faster and reach further.
func new_wave() {
    reach = 200 - 3 * min(wave, 20) - rand(30 + 6 * min(wave, 12));
    if (reach < MIN_REACH) reach = MIN_REACH;
    spd = min(12 + wave, 32);
    tide_timer = max(20, 60 - 2 * wave);
    phase = 0;
    draw_gauge();
}

// Move the water line by one frame.
func tide_step() {
    if (phase == 0) {
        tide_timer--;
        if (tide_timer <= 0) phase = 1;
    } else if (phase == 1) {
        wx16 -= spd;
        if (wx16 <= reach * 16) {
            wx16 = reach * 16;
            phase = 2;
            tide_timer = 20;
        }
    } else if (phase == 2) {
        tide_timer--;
        if (tide_timer <= 0) phase = 3;
    } else {
        wx16 += spd;
        if (wx16 >= REST_X * 16) {
            wx16 = REST_X * 16;
            wave++;
            new_wave();
        }
    }
    water_x = wx16 >> 4;
}

func new_game() {
    var i;
    score = 0;
    lives = 3;
    banks = 0;
    carry = 0;
    carry_pts = 0;
    wave = 0;
    player_x = START_X;
    stamina = STA_MAX;
    tired = 0;
    wx16 = REST_X * 16;
    water_x = REST_X;
    for (i = 0; i < MAX_SHELLS; i++) shell_on[i] = 0;
    for (i = 0; i < 8; i++) spawn_shell();
    spawn_timer = 90;
    state = 1;
    new_wave();
    draw_scene();
    draw_shells();
    draw_player(RED);
}

func game_over() {
    if (score > best) best = score;
    state = 2;
    tone(98, 800);
    rect(38, 44, 164, 72, WHITE);
    rect(40, 46, 160, 68, BLACK);
    text(75, 52, "THE DAY IS OVER", YELLOW);
    text(84, 68, "SCORE", LIGHT_GRAY);
    num(126, 68, score, WHITE);
    text(84, 80, "BEST", LIGHT_GRAY);
    num(126, 80, best, WHITE);
    text(57, 98, "Z PLAY AGAIN   X QUIT", GREEN);
}

// The water reached the player. The player loses a life and the carried shells.
func swept() {
    lives--;
    carry = 0;
    carry_pts = 0;
    tone(140, 350);
    draw_player(WHITE);
    draw_hud();
    pause(45);
    if (lives <= 0) {
        game_over();
        return 0;
    }
    player_x = START_X;
    stamina = STA_MAX;
    tired = 0;
    draw_scene();
    return 0;
}

// One frame of play. k is the button mask.
func play_frame(k) {
    var dir = 0;
    var running = 0;
    var old_x = player_x;
    var i;

    tide_step();
    draw_water();

    // Move the player. Running is twice as fast and uses stamina.
    if (k & KEY_LEFT) dir = -1;
    if (k & KEY_RIGHT) dir += 1;
    if (dir != 0 && (k & KEY_A) != 0 && tired == 0) running = 1;
    if (running) {
        stamina -= 2;
        if (stamina <= 0) { stamina = 0; tired = 1; }
    } else {
        if (stamina < STA_MAX) stamina++;
        if (stamina >= 40) tired = 0;
    }
    player_x += dir * (1 + running);
    if (player_x < P_MIN) player_x = P_MIN;
    if (player_x > P_MAX) player_x = P_MAX;

    // Erase the player at the old place. The box is above the sand, so it is sky.
    rect(old_x, ground_y(old_x) - P_H, P_W, P_H, SKY);

    // Pick up a shell that is not under water.
    for (i = 0; i < MAX_SHELLS; i++) {
        if (shell_on[i] && carry < 3 && water_x > shell_x[i] + 5 && player_x + P_W > shell_x[i] && player_x < shell_x[i] + 5) {
            shell_on[i] = 0;
            carry++;
            carry_pts += 10 * (1 + (shell_x[i] - 64) / 32);
            rect(shell_x[i], ground_y(shell_x[i]) - 3, 5, 3, SKY);
            tone(660, 60);
            draw_hud();
        }
    }

    // Bank the carried shells at the basket.
    if (carry > 0 && player_x <= BANK_X) {
        score += carry_pts;
        banks++;
        carry = 0;
        carry_pts = 0;
        tone(988, 200);
        draw_hud();
    }

    spawn_timer--;
    if (spawn_timer <= 0) {
        spawn_shell();
        spawn_timer = 70;
    }

    draw_shells();
    draw_player(RED);
    draw_stamina();

    if (water_x <= player_x + P_W) swept();
}

func title() {
    state = 0;
    cls(SKY);
    rect(0, 146, 240, 14, SAND);
    rect(150, 140, 90, 6, BLUE);
    rect(150, 139, 90, 1, WHITE);
    text(90, 10, "TIDEWALKER", WHITE);
    rect(90, 20, 60, 1, BLUE);
    text(6, 34, "Walk with Left and Right. Z runs.", LIGHT_GRAY);
    text(6, 46, "Walk over shells. You can carry 3.", LIGHT_GRAY);
    text(6, 58, "Bring them to the basket to score.", LIGHT_GRAY);
    text(6, 70, "Shells near the sea are worth more.", LIGHT_GRAY);
    text(6, 82, "You lose a life if the sea hits you.", LIGHT_GRAY);
    text(6, 94, "The top bar shows the next wave reach.", LIGHT_GRAY);
    text(42, 116, "Press Z or Space to start.", YELLOW);
}

func main() {
    var k;
    var pressed;
    title();
    while (1) {
        k = keys();
        pressed = k & ~prev_keys;
        prev_keys = k;
        if (state == 0) {
            if (pressed & KEY_A) new_game();
        } else if (state == 1) {
            play_frame(k);
        } else {
            if (pressed & KEY_A) new_game();
            if (pressed & KEY_B) return 0;
        }
        frame();
    }
    return 0;
}
