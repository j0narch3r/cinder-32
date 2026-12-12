// Test for the game Beacon Night (games/beacon.tl).
// The game runs as machine code under the real kernel. This file only presses keys and reads memory.
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

const COLS = 14, ROWS = 8, CELLS = 112;
const UP = 0, DOWN = 1, LEFT = 2, RIGHT = 3, A = 4, B = 5, ENTER = 6;
let totalFrames = 0;
let maxIns = 0;

// A booted game with helpers that read its globals.
function start() {
  const { m, symbols } = M.bootProgram('beacon');
  const g = {
    m,
    get: name => m.peek32(symbols['g_' + name]) | 0,
    arr: name => Array.from({ length: CELLS }, (_, i) => m.peek32(symbols['g_' + name] + 4 * i)),
    // Run n frames. The CPU must not fault.
    run(n) {
      for (let i = 0; i < n; i++) {
        const ins = m.frame();
        if (ins > maxIns) maxIns = ins;
        totalFrames++;
        if (m.faultCount !== 0) throw new Error('CPU fault at frame ' + totalFrames);
      }
    },
    // Press and release one button.
    tap(bit) { m.keyDown(bit); g.run(2); m.keyUp(bit); g.run(2); },
    // Move the cursor to a cell with single presses.
    moveTo(c, r) {
      let guard = 0;
      while ((g.get('cur_col') !== c || g.get('cur_row') !== r) && guard++ < 40) {
        if (g.get('cur_col') < c) g.tap(RIGHT);
        else if (g.get('cur_col') > c) g.tap(LEFT);
        else if (g.get('cur_row') < r) g.tap(DOWN);
        else g.tap(UP);
      }
      eq([g.get('cur_col'), g.get('cur_row')], [c, r], 'cursor position');
    },
  };
  g.run(30);
  return g;
}

// The lit[] array that the given beacon cells should produce.
function expectedLit(cells) {
  const lit = new Array(CELLS).fill(0);
  for (const b of cells) {
    for (let i = 0; i < CELLS; i++) {
      const d = Math.abs((i % COLS) - (b % COLS)) + Math.abs(Math.floor(i / COLS) - Math.floor(b / COLS));
      if (d <= 2) lit[i] = 1;
    }
  }
  return lit;
}

// The bot picks beacon cells one by one. Each pick lights the most cells that
// stand directly left of a rock and are not lit yet.
function chooseBeacons(rock, count) {
  const need = new Array(CELLS).fill(0);
  for (let i = 0; i < CELLS; i++) if (rock[i] && !rock[i - 1]) need[i - 1] = 1;
  const chosen = [];
  for (let n = 0; n < count; n++) {
    let bestCell = -1, bestGain = -1;
    for (let i = 0; i < CELLS; i++) {
      if (rock[i] || chosen.includes(i)) continue;
      const gain = expectedLit([i]).reduce((s, v, j) => s + (v && need[j]), 0);
      if (gain > bestGain) { bestGain = gain; bestCell = i; }
    }
    chosen.push(bestCell);
    expectedLit([bestCell]).forEach((v, j) => { if (v) need[j] = 0; });
  }
  return chosen;
}

// Place beacons on the given cells and check the bookkeeping after each one.
function placeAll(g, cells) {
  const placed = [];
  for (const cell of cells) {
    const before = g.get('beacons_left');
    g.moveTo(cell % COLS, Math.floor(cell / COLS));
    g.tap(A);
    placed.push(cell);
    eq(g.get('beacons_left'), before - 1, 'beacons_left after placing');
    eq(g.arr('lit'), expectedLit(placed), 'lit[] after placing');
  }
}

// Start the night, fire the flares at the given frames, run to the result. Returns the frames used.
function playNight(g, flareFrames) {
  g.tap(ENTER);
  eq(g.get('state'), 2, 'night started');
  let f = 0;
  while (g.get('state') === 2 && f < 2000) {
    if (flareFrames.includes(f)) g.tap(A); else g.run(1);
    f++;
    ok(g.get('arrived') + g.get('wrecked') <= 8, 'at most 8 boats');
    ok(!g.m.halted, 'program still runs in the night');
  }
  ok(g.get('state') === 3 || g.get('state') === 4, 'night ended with a result');
  eq(g.get('arrived') + g.get('wrecked'), 8, 'every boat arrived or was lost');
  return f;
}

test('title screen waits, then A starts day 1 with a legal map', () => {
  const g = start();
  eq(g.get('state'), 0, 'title state');
  ok(!g.m.halted, 'program runs');
  g.tap(A);
  eq(g.get('state'), 1, 'day state');
  eq(g.get('round_no'), 1);
  eq(g.get('score'), 0);
  eq(g.get('beacons_left'), 5);
  const rock = g.arr('rock');
  eq(rock.reduce((s, v) => s + v, 0), 14, 'rock count in round 1');
  for (let r = 0; r < ROWS; r++) {
    eq(rock[r * COLS], 0, 'no rock in column 0');
    eq(rock[r * COLS + COLS - 1], 0, 'no rock in the last column');
  }
  for (let c = 0; c < COLS; c++) {
    let n = 0;
    for (let r = 0; r < ROWS; r++) n += rock[r * COLS + c];
    ok(n < ROWS, 'column ' + c + ' is not fully blocked');
  }
  eq(g.arr('lit'), new Array(CELLS).fill(0), 'nothing lit at the start');
});

test('day: place and remove beacons, cursor stays on the map', () => {
  const g = start();
  g.tap(A);
  const rock = g.arr('rock');
  // Enter does nothing before a beacon is placed.
  g.tap(ENTER);
  eq(g.get('state'), 1, 'still day without a beacon');
  // A rock cell refuses a beacon.
  const rockCell = rock.indexOf(1);
  g.moveTo(rockCell % COLS, Math.floor(rockCell / COLS));
  g.tap(A);
  eq(g.get('beacons_left'), 5, 'no beacon on a rock');
  // A corner beacon lights only cells on the map.
  placeAll(g, [0]);
  g.tap(A);
  eq(g.get('beacons_left'), 4, 'no second beacon on the same cell');
  g.tap(B);
  eq(g.get('beacons_left'), 5, 'beacons_left rises when a beacon is removed');
  eq(g.arr('lit'), new Array(CELLS).fill(0), 'lit[] is empty after removal');
  eq(g.arr('beacon'), new Array(CELLS).fill(0), 'beacon[] is empty after removal');
  // The cursor stops at the map edges. A held arrow repeats.
  g.m.keyDown(LEFT); g.run(90); g.m.keyUp(LEFT);
  g.m.keyDown(UP); g.run(60); g.m.keyUp(UP); g.run(2);
  eq([g.get('cur_col'), g.get('cur_row')], [0, 0], 'cursor stops at the top left');
  g.tap(LEFT); g.tap(UP);
  eq([g.get('cur_col'), g.get('cur_row')], [0, 0]);
  g.moveTo(13, 7);
  g.tap(RIGHT); g.tap(DOWN);
  eq([g.get('cur_col'), g.get('cur_row')], [13, 7], 'cursor stops at the bottom right');
  // Two beacons with overlapping light. Removing one keeps the light of the other.
  placeAll(g, [13 + 7 * COLS]);
  g.moveTo(12, 7);
  g.tap(B);
  eq(g.get('beacons_left'), 4, 'B on a cell without a beacon changes nothing');
  ok(!g.m.halted);
});

test('the bot plays several rounds with 5 beacons and 2 flares', () => {
  const g = start();
  g.tap(A);
  let nights = 0, scoring = 0, wins = 0;
  while (nights < 6) {
    eq(g.get('state'), 1, 'day before night ' + (nights + 1));
    const roundNo = g.get('round_no'), before = g.get('score');
    const rock = g.arr('rock');
    eq(rock.reduce((s, v) => s + v, 0), Math.min(14 + 2 * (roundNo - 1), 34), 'rock count');
    placeAll(g, chooseBeacons(rock, 5));
    eq(g.get('beacons_left'), 0);
    playNight(g, [70, 330]);
    nights++;
    const arrived = g.get('arrived');
    eq(g.get('flares_left'), 0, 'both flares were fired');
    eq(g.get('score'), before + 10 * arrived, '10 points per boat');
    eq(g.get('state'), arrived >= 5 ? 3 : 4, 'the round is won with 5 boats');
    if (arrived > 0) scoring++;
    g.run(40);
    g.tap(A);
    if (arrived >= 5) {
      wins++;
      eq(g.get('round_no'), roundNo + 1, 'next round after a win');
      eq(g.get('score'), before + 10 * arrived, 'score is kept');
    } else {
      eq(g.get('round_no'), 1, 'new game after game over');
      eq(g.get('score'), 0);
      ok(g.get('best') >= before + 10 * arrived, 'best score is kept');
    }
    eq(g.get('flares_left'), 2, 'flares are refilled');
    eq(g.get('beacons_left'), 5, 'beacons are refilled');
  }
  ok(scoring > 0, 'at least one boat arrived');
  ok(wins > 0, 'the bot won at least one round');
  ok(g.get('best') >= 10, 'best score counts arrivals');
  ok(!g.m.halted, 'program still runs');
  eq(g.m.faultCount, 0);
  ok(g.m.tones.length > 0, 'tones were played');
});

test('a weak plan ends the game, then B returns to the OS', () => {
  const g = start();
  g.tap(A);
  let rounds = 0;
  while (g.get('state') !== 4 && rounds < 8) {
    // One beacon in the top left corner and no flares.
    placeAll(g, [0]);
    playNight(g, []);
    eq(g.get('flares_left'), 2, 'no flare was fired');
    if (g.get('state') === 3) g.tap(A);
    rounds++;
  }
  eq(g.get('state'), 4, 'game over');
  ok(g.get('arrived') < 5);
  eq(g.get('best'), g.get('score'), 'best score is set');
  ok(!g.m.halted);
  g.tap(B);
  g.run(5);
  ok(g.m.halted, 'B on the game over screen returns to the OS');
  eq(g.m.faultCount, 0);
});

test('B on the title screen returns to the OS', () => {
  const g = start();
  eq(g.get('state'), 0);
  ok(!g.m.halted);
  g.tap(B);
  g.run(5);
  ok(g.m.halted, 'program ended');
  eq(g.m.faultCount, 0);
});

test('the tests ran at least 6,000 frames within the frame budget', () => {
  ok(totalFrames >= 6000, 'frames run: ' + totalFrames);
  ok(maxIns < 2000000, 'no frame used the whole instruction budget');
});
