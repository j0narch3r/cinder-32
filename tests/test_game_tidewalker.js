// Tests for games/tidewalker.tl. The game runs as machine code under the real kernel.
// The test only presses keys and reads memory.
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

const { m, symbols } = M.bootProgram('tidewalker');
const g = name => m.peek32(symbols['g_' + name]);
const KEY = { LEFT: 2, RIGHT: 3, A: 4, B: 5 };
let frames = 0, instr = 0, maxInstr = 0;

// Run n frames. The program must not fault and must not end.
function run(n) {
  for (let i = 0; i < n; i++) {
    const c = m.frame();
    frames++; instr += c; if (c > maxInstr) maxInstr = c;
    if (m.faultCount !== 0) throw new Error('CPU fault at frame ' + frames);
    if (m.halted) throw new Error('program ended at frame ' + frames);
  }
}
function release() { for (const b of [KEY.LEFT, KEY.RIGHT, KEY.A, KEY.B]) m.keyUp(b); }
function press(bit) { m.keyDown(bit); run(2); m.keyUp(bit); run(2); }

// A careful bot. It walks to the nearest shell that the current wave cannot reach
// and goes back to the basket when it carries shells or when the wave will come too close.
function botStep() {
  const px = g('player_x'), reach = g('reach'), carry = g('carry');
  let target = -1;
  for (let i = 0; i < 6; i++) {
    if (!m.peek32(symbols.g_shell_on + 4 * i)) continue;
    const sx = m.peek32(symbols.g_shell_x + 4 * i);
    if (sx + 16 < reach && (target < 0 || sx < target)) target = sx;
  }
  m.keyUp(KEY.LEFT); m.keyUp(KEY.RIGHT);
  if (carry >= 2 || target < 0 || px + 16 > reach) m.keyDown(KEY.LEFT);
  else if (px < target) m.keyDown(KEY.RIGHT);
  else m.keyDown(KEY.LEFT);
}

// Hold Right until the state or the lives change. Returns the number of frames used.
function walkIntoSea(limit) {
  const lives = g('lives');
  release(); m.keyDown(KEY.RIGHT);
  let n = 0;
  while (g('lives') === lives && g('state') === 1 && n < limit) { run(1); n++; }
  release();
  return n;
}

test('title screen waits for A', () => {
  run(60);
  eq(g('state'), 0);
  press(KEY.A);
  eq(g('state'), 1);
  eq(g('lives'), 3);
  eq(g('score'), 0);
  eq(g('water_x'), 236);
});

test('a careful bot banks shells and scores', () => {
  let sawCarry = false, scoreAtBank = -1;
  for (let f = 0; f < 4800; f++) {
    botStep(); run(1);
    if (g('carry') > 0) sawCarry = true;
    if (g('banks') === 1 && scoreAtBank < 0) scoreAtBank = g('score');
    ok(g('carry') <= 3, 'carries at most 3 shells');
    ok(g('water_x') >= 60 && g('water_x') <= 236, 'water line stays in range');
  }
  release();
  ok(sawCarry, 'the bot picked up a shell');
  ok(g('banks') > 0, 'the bot banked at least once');
  ok(scoreAtBank > 0, 'the first bank added points');
  ok(g('score') > 0, 'score is above 0');
  eq(g('state'), 1);
  ok(g('wave') > 3, 'several waves passed');
});

test('standing in the water loses a life and the carried shells', () => {
  const lives = g('lives');
  ok(lives > 0);
  const n = walkIntoSea(2000);
  ok(n < 2000, 'the player met the water');
  eq(g('lives'), lives - 1);
  eq(g('carry'), 0);
  run(60);
  if (g('state') === 1) ok(g('player_x') < 40, 'the player is back on the dune');
});

test('game over when all lives are lost, then A starts a new game', () => {
  let guard = 0;
  while (g('state') === 1 && guard++ < 5) walkIntoSea(2000);
  run(60);
  eq(g('state'), 2);
  eq(g('lives'), 0);
  ok(g('best') >= g('score') && g('best') > 0, 'best score is kept');
  const best = g('best');
  press(KEY.A);
  eq(g('state'), 1);
  eq(g('lives'), 3);
  eq(g('score'), 0);
  eq(g('banks'), 0);
  eq(g('best'), best);
});

test('B on the game over screen returns to the OS', () => {
  let guard = 0;
  while (g('state') === 1 && guard++ < 5) walkIntoSea(2000);
  run(60);
  eq(g('state'), 2);
  ok(m.tones.length >= 4, 'tones were played');
  m.keyDown(KEY.B);
  for (let i = 0; i < 10 && !m.halted; i++) m.frame();
  m.keyUp(KEY.B);
  ok(m.halted, 'the program returned to the OS');
  eq(m.faultCount, 0);
});

test('frame count and speed', () => {
  ok(frames >= 6000, 'ran ' + frames + ' frames');
  ok(instr / frames < 60000, 'average instructions per frame ' + (instr / frames | 0));
});
