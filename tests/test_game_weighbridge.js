// Tests for the game Weighbridge (games/weighbridge.tl).
// The test presses buttons and reads the game's memory. It never writes memory or registers.
// The game reads buttons with keys() and acts when a button goes from up to down.
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

const LEFT = 2, RIGHT = 3, A = 4, B = 5, ENTER = 6;
const CHARS = { 2: 19, 3: 20, 4: 122, 5: 120, 6: 10 };   // the web page also types a character for each key
let frames = 0;

// Boot the game and return helpers that work on this machine.
function start() {
  const { m, symbols } = M.bootProgram('weighbridge');
  const g = (name, i) => m.peek32(symbols['g_' + name] + 4 * (i || 0));
  const run = n => { for (let i = 0; i < n; i++) { m.frame(); frames++; } };
  const press = bit => { m.keyDown(bit); m.pushChar(CHARS[bit]); run(2); m.keyUp(bit); run(2); };
  const moveTo = slot => {
    let guard = 0;
    while (g('cursor') !== slot) { press(g('cursor') < slot ? RIGHT : LEFT); ok(++guard < 20, 'cursor did not reach slot ' + slot); }
  };
  const healthy = () => { eq(m.faultCount, 0, 'CPU faults'); ok(!m.halted, 'program ended unexpectedly'); };
  // The bot: put each remaining crate on the slot given by sol_slot[].
  const solve = () => {
    for (let i = g('placed'); i < g('ncrates'); i++) { moveTo(g('sol_slot', i)); press(A); run(20); }
  };
  run(30);
  return { m, g, run, press, moveTo, healthy, solve };
}

test('title screen waits, A starts level 1 with 3 crates', () => {
  const t = start();
  eq(t.g('state'), 0);
  t.run(600);
  eq(t.g('state'), 0);
  t.healthy();
  t.press(A);
  eq(t.g('state'), 1);
  eq(t.g('level'), 1);
  eq(t.g('ncrates'), 3);
  eq(t.g('placed'), 0);
  for (let i = 0; i < 3; i++) ok(t.g('crate_w', i) >= 1 && t.g('crate_w', i) <= 9, 'weight in range');
  t.healthy();
});

test('B on the title screen returns to the OS', () => {
  const t = start();
  t.press(B);
  t.run(5);
  ok(t.m.halted, 'program should have ended');
  eq(t.m.faultCount, 0);
});

test('the known solution in sol_slot[] balances for every generated level', () => {
  const t = start();
  t.press(A);
  for (let lv = 1; lv <= 3; lv++) {
    const dist = [4, 3, 2, 1, 1, 2, 3, 4];
    let l = 0, r = 0;
    const used = new Set();
    for (let i = 0; i < t.g('ncrates'); i++) {
      const s = t.g('sol_slot', i), w = t.g('crate_w', i);
      ok(s >= 0 && s <= 7 && !used.has(s), 'solution slots are distinct');
      used.add(s);
      if (s < 4) l += w * dist[s]; else r += w * dist[s];
    }
    eq(l, r, 'level ' + lv + ' solution totals');
    t.solve();
    eq(t.g('state'), 2);
    t.press(A);
  }
  t.healthy();
});

test('a full beam that does not balance is not solved, and B takes crates back', () => {
  const t = start();
  t.press(A);
  t.press(B);                                   // B on an empty beam does nothing
  eq(t.g('placed'), 0);
  eq(t.g('undos'), 0);
  const tonesBefore = t.m.tones.length;
  for (let i = 0; i < 3; i++) { t.moveTo(i); t.press(A); }   // all crates on the left side
  eq(t.g('placed'), 3);
  eq(t.g('right_total'), 0);
  ok(t.g('left_total') > 0, 'left side carries all the force');
  eq(t.g('state'), 1, 'not solved');
  eq(t.g('solved'), 0);
  eq(t.g('score'), 0);
  ok(t.m.tones.slice(tonesBefore).some(x => x.freq === 110), 'low tone on a full beam that does not balance');
  t.press(A);                                   // no crate is left to place
  eq(t.g('placed'), 3);
  ok(t.g('slot_w', 2) > 0, 'slot 2 holds a crate');
  t.press(B);
  eq(t.g('placed'), 2);
  eq(t.g('slot_w', 2), 0, 'undo frees the slot');
  eq(t.g('undos'), 1);
  t.moveTo(1);
  t.press(A);                                   // slot 1 is taken, so nothing is placed
  eq(t.g('placed'), 2);
  t.press(B); t.press(B);
  eq(t.g('placed'), 0);
  for (let s = 0; s < 8; s++) eq(t.g('slot_w', s), 0, 'slot ' + s + ' is free');
  eq(t.g('undos'), 3);
  t.solve();                                    // the level can still be solved after the undos
  eq(t.g('state'), 2);
  eq(t.g('solved'), 1);
  eq(t.g('score'), 7, '10 points for level 1 minus 3 undos');
  t.healthy();
});

test('Enter restarts the level and the cursor wraps around', () => {
  const t = start();
  t.press(A);
  const w0 = t.g('crate_w', 0);
  t.moveTo(0);
  t.press(LEFT);
  eq(t.g('cursor'), 7, 'left from slot 0 goes to slot 7');
  t.press(RIGHT);
  eq(t.g('cursor'), 0);
  t.press(A);
  eq(t.g('slot_w', 0), w0);
  t.press(ENTER);
  eq(t.g('placed'), 0);
  eq(t.g('slot_w', 0), 0);
  eq(t.g('crate_w', 0), w0, 'the same crates stay in the queue');
  eq(t.g('state'), 1);
  t.healthy();
});

test('the bot solves 8 levels in a row and B quits from the solved screen', () => {
  const t = start();
  t.press(A);
  let score = 0;
  for (let lv = 1; lv <= 8; lv++) {
    eq(t.g('level'), lv);
    eq(t.g('ncrates'), Math.min(2 + lv, 6), 'crates in level ' + lv);
    t.solve();
    eq(t.g('state'), 2, 'level ' + lv + ' solved');
    eq(t.g('left_total'), t.g('right_total'));
    eq(t.g('solved'), lv);
    ok(t.g('score') > score, 'score rises');
    score += 10 * lv;
    eq(t.g('score'), score);
    t.run(450);                                 // wait on the solved screen
    eq(t.g('state'), 2);
    t.healthy();
    if (lv < 8) t.press(A);
  }
  ok(t.m.tones.some(x => x.freq === 1047), 'solve tune played');
  t.press(B);
  t.run(5);
  ok(t.m.halted, 'B on the solved screen returns to the OS');
  eq(t.m.faultCount, 0);
});

test('games started at different times get different levels, and all can be solved', () => {
  const seen = new Set();
  for (const wait of [1, 8, 40]) {
    const t = start();
    t.run(wait);                                // the start time goes into the random seed
    t.press(A);
    let sig = '';
    for (let lv = 1; lv <= 6; lv++) {
      for (let i = 0; i < t.g('ncrates'); i++) sig += t.g('crate_w', i) + ':' + t.g('sol_slot', i) + ' ';
      t.solve();
      eq(t.g('state'), 2, 'level ' + lv + ' solved');
      t.press(A);
    }
    eq(t.g('level'), 7);
    eq(t.g('score'), 210);
    seen.add(sig);
    t.healthy();
  }
  eq(seen.size, 3, 'three different games');
});

test('the tests ran at least 6,000 frames', () => {
  ok(frames >= 6000, 'only ' + frames + ' frames');
});
