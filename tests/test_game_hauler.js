// Tests for the game Cinder Hauler (games/hauler.tl).
// The game runs as machine code under the real kernel. This file presses buttons through the
// keyboard device and reads the game's memory. It never writes memory or registers.
//
// The pilot below is a closed loop. On every frame it reads the position, the speed, the tilt
// and the level data from the game's globals and decides which buttons to hold.
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

const UP = 0, LEFT = 2, RIGHT = 3, A = 4, B = 5;
const CHARS = { 0: 17, 2: 19, 3: 20, 4: 122, 5: 120 };   // the web page also types a character for each key
const CW = 9, CH = 9, TOP = 20;                           // craft box and first row of the play area
const GRAVITY = 4, THRUST = 12, LAND_VY = 160, LAND_VX = 96;   // the same numbers as in the game
const BASE = 0, CARGO = 1, TARGET = 2;
const TITLE = 0, FLY = 1, LANDED = 2, CRASH = 3, CLEAR = 4, OVER = 5, WON = 6;
const WHY = { GROUND: 1, WALL: 2, BLOCK: 3, FAST: 4, SIDE: 5, TILT: 6, EDGE: 7, FUEL: 8 };
const LEVEL_FUEL = [600, 700, 1300, 1100, 1600, 2600];
let frames = 0, maxIns = 0;

// Boot the game and return helpers that work on this machine.
function start() {
  const { m, symbols } = M.bootProgram('hauler');
  const g = (name, i) => m.peek32(symbols['g_' + name] + 4 * (i || 0)) | 0;
  const t = { m, g, keyLog: [], trace: [] };

  // Run n frames. The CPU must not fault. Every frame is logged for the replay test.
  t.run = n => {
    for (let i = 0; i < n; i++) {
      t.keyLog.push(m.keys);
      const ins = m.frame();
      frames++;
      if (ins > maxIns) maxIns = ins;
      if (m.faultCount !== 0) throw new Error('CPU fault ' + m.lastFault.code + ' at frame ' + frames);
      t.trace.push([g('state'), g('px'), g('py'), g('vx'), g('vy'), g('fuel'), g('score')].join(','));
    }
  };
  t.release = () => { for (const b of [UP, LEFT, RIGHT, A, B]) m.keyUp(b); };
  t.press = bit => { m.keyDown(bit); m.pushChar(CHARS[bit]); t.run(2); m.keyUp(bit); t.run(2); };
  t.hold = (bit, n) => { m.keyDown(bit); t.run(n); m.keyUp(bit); };
  t.tap = (bit, times) => { for (let i = 0; i < times; i++) { t.hold(bit, 1); t.run(1); } };
  t.x = () => g('px') / 256;
  t.y = () => g('py') / 256;
  t.tonesSince = tick => m.tones.filter(s => s.tick >= tick);

  // Where the craft box stands when it rests on a pad.
  t.padGoal = pad => ({
    x: g('pad_c', pad) * 8 + (g('pad_n', pad) * 8 - CW) / 2,
    y: g('ter', g('pad_c', pad)) - CH,
    land: true,
  });

  // One control step toward a goal { x, y, land }. It sets the buttons for the next frame.
  // With land the pilot touches down at the goal. Without land it hovers there.
  t.step = (goal, st) => {
    const x = t.x(), y = t.y(), vx = g('vx'), vy = g('vy'), tilt = g('tilt'), wind = g('wind');
    const dx = goal.x - x, h = goal.y - y, ax = Math.abs(dx);
    if (st.x0 === undefined) st.x0 = x;
    // The lowest safe height for the rest of the way: above the ground and above the path of each block.
    const x0 = Math.min(x, goal.x) - 12, x1 = Math.max(x, goal.x) + CW + 12;
    let top = 160;
    for (let c = Math.max(0, Math.floor(x0 / 8)); c <= Math.min(29, Math.floor(x1 / 8)); c++) top = Math.min(top, g('ter', c));
    for (let i = 0; i < 2; i++) {
      if (!g('ob_w', i)) continue;
      const bx0 = g('ob_x0', i), bx1 = bx0 + g('ob_w', i) + (g('ob_axis', i) ? 0 : g('ob_rng', i));
      if (bx1 > x0 && bx0 < x1) top = Math.min(top, g('ob_y0', i));
    }
    const cruise = Math.min(goal.y, Math.max(TOP + 4, top - CH - 14));
    // Go down only when the craft is over the goal and almost still. Give up when it drifts away.
    if (!st.down && ax <= 3 && Math.abs(vx) <= 40) st.down = true;
    if (st.down && (ax > 6 || Math.abs(vx) > 90)) st.down = false;
    let vxWant = Math.sign(dx) * Math.min(180, ax * 8, Math.sqrt(2 * 1.2 * 256 * ax));
    let vyWant, maxTilt = 3;
    if (st.down && goal.land) {
      vyWant = h <= 0 ? 60 : Math.min(140, Math.sqrt(2 * 1.5 * 256 * h + 60 * 60));
      if (h < 5) maxTilt = 0;                        // upright for the touch-down
    } else {
      // Hold a height. On the way up, slow down early: only gravity can stop a climb.
      const d = (st.down ? goal.y : cruise) - y;
      vyWant = d >= 0 ? Math.min(140, d * 12) : -Math.min(220, -d * 12, Math.sqrt(2 * 3 * 256 * -d));
      // Climb first, then move sideways. During the climb, stay over the place of the lift-off.
      if (!st.down && y > cruise + 6) vxWant = Math.max(-60, Math.min(60, (st.x0 - x) * 8));
    }
    let want = Math.round((vxWant - vx) / 20 - wind * 0.45);
    want = Math.max(-maxTilt, Math.min(maxTilt, want));
    // The engine is the only way to change the sideways speed. When a strong sideways push is
    // needed and the craft already leans that way, fire even a little above the wanted height.
    const push = Math.abs(want) >= 2 && Math.abs(tilt) >= 2 && Math.sign(want) === Math.sign(tilt);
    if (vy > vyWant || (push && vy > vyWant - 80)) m.keyDown(A); else m.keyUp(A);
    // One tap turns the craft by one step: button down for one frame, then up for one frame.
    const wasDown = st.turning;
    m.keyUp(LEFT); m.keyUp(RIGHT); st.turning = false;
    if (!wasDown && want !== tilt) { m.keyDown(want < tilt ? LEFT : RIGHT); st.turning = true; }
  };

  // Fly to a pad and land on it. Returns true after a landing and false after a crash.
  t.flyTo = pad => {
    const st = {}, before = g('landings'), goal = t.padGoal(pad);
    for (let n = 0; n < 3000; n++) {
      t.step(goal, st);
      t.run(1);
      if (g('landings') > before) { t.release(); t.run(1); return true; }
      if (g('state') !== FLY && g('state') !== LANDED) break;
    }
    t.release();
    return false;
  };

  // Fly to a point and hover there until the craft is almost still, or until stop() is true.
  t.hoverAt = (x, y, stop) => {
    const st = {}, goal = { x, y, land: false };
    for (let n = 0; n < 4000; n++) {
      t.step(goal, st);
      t.run(1);
      if (g('state') !== FLY && g('state') !== LANDED) break;
      if (stop ? stop() : (Math.abs(t.x() - x) < 2 && Math.abs(t.y() - y) < 2 && Math.abs(g('vx')) < 12 && Math.abs(g('vy')) < 40)) { t.release(); return true; }
    }
    t.release();
    return false;
  };

  // Carry every crate of the current level. Returns true when the level clear box or the win box is up.
  t.playLevel = () => {
    while (g('delivered') < g('ncrates')) {
      if (!t.flyTo(g('carrying') ? TARGET : CARGO)) return false;
    }
    t.run(60);
    return g('state') === CLEAR || g('state') === WON;
  };

  // Let the flight go on with no button held until the craft lands or crashes.
  t.fall = () => { t.release(); for (let n = 0; n < 2000 && g('state') === FLY; n++) t.run(1); };

  t.run(30);
  return t;
}

// Start a game: the craft stands on the base pad of level 1.
function startGame() {
  const t = start();
  t.press(A);
  eq(t.g('state'), LANDED, 'the game starts with the craft on the base pad');
  return t;
}

// The craft was lost: one more crash with the given reason, and no landing was counted.
function checkCrash(t, why, landings) {
  eq(t.g('state'), CRASH, 'state is the crash pause');
  eq(t.g('crash_why'), why, 'reason of the crash');
  eq(t.g('crashes'), 1, 'one crash is counted');
  eq(t.g('landings'), landings, 'no landing is counted');
  eq(t.g('lives'), 2, 'one craft is lost');
  eq(t.g('score'), 0, 'a crash gives no points');
}

test('the title screen waits; X returns to the OS', () => {
  const t = start();
  eq(t.g('state'), TITLE);
  t.run(300);
  eq(t.g('state'), TITLE);
  t.press(B);
  t.run(5);
  ok(t.m.halted, 'the program ended');
  eq(t.m.faultCount, 0);
});

test('Z starts level 1 on the base pad with 3 craft and full fuel', () => {
  const t = startGame();
  eq(t.g('level'), 1);
  eq(t.g('lives'), 3);
  eq(t.g('score'), 0);
  eq(t.g('fuel'), LEVEL_FUEL[0]);
  eq(t.g('ncrates'), 1);
  eq(t.g('waiting'), 1);
  eq([t.g('vx'), t.g('vy'), t.g('tilt'), t.g('carrying')], [0, 0, 0, 0]);
  const base = t.padGoal(BASE);
  eq([t.x(), t.y()], [Math.floor(base.x), base.y], 'the craft stands in the middle of the base pad');
  t.run(200);
  eq(t.g('state'), LANDED, 'the craft does not move by itself');
  eq(t.g('fuel'), LEVEL_FUEL[0], 'no fuel is used on the pad');
});

test('thrust lifts the craft, burns fuel and makes a low tone; gravity pulls it back to a soft landing', () => {
  const t = startGame();
  const y0 = t.g('py'), tick = t.m.ticks;
  t.hold(A, 10);
  eq(t.g('state'), FLY);
  eq(t.g('fuel'), LEVEL_FUEL[0] - 10, 'one fuel unit per frame of thrust');
  eq(t.g('vy'), 10 * (GRAVITY - THRUST), 'ten frames of thrust 12 against gravity 4');
  ok(t.g('py') < y0, 'the craft went up');
  const engine = t.tonesSince(tick).filter(s => s.freq === 72);
  ok(engine.length >= 2 && engine.length <= 3, 'the engine tone starts again every 5 frames, not on every frame: ' + engine.length);
  const v0 = t.g('vy');
  t.run(5);
  eq(t.g('vy'), v0 + 5 * GRAVITY, 'with the engine off, vy grows by the gravity value on each frame');
  const tick2 = t.m.ticks;
  t.fall();
  eq(t.g('state'), LANDED, 'a slow upright touch on the pad is a landing');
  eq(t.g('landings'), 1);
  eq(t.g('crashes'), 0);
  eq(t.g('py'), y0, 'the craft stands on the pad again');
  eq([t.g('vx'), t.g('vy')], [0, 0]);
  t.run(30);
  const tune = t.tonesSince(tick2).map(s => s.freq);
  eq(tune, [330, 440, 554], 'a short rising tune plays after the landing');
});

test('the pilot flies level 1: two soft landings, one crate picked up and delivered, the score rises', () => {
  const t = startGame();
  ok(t.flyTo(CARGO), 'the pilot lands on the cargo pad');
  eq(t.g('landings'), 1);
  eq(t.g('carrying'), 1, 'a landing on the cargo pad picks up the crate');
  eq(t.g('waiting'), 0);
  eq(t.g('score'), 0, 'a pickup gives no points');
  const cargo = t.padGoal(CARGO);
  ok(Math.abs(t.x() - cargo.x) <= 12 && t.y() === cargo.y, 'the craft stands on the cargo pad');
  const tick = t.m.ticks;
  ok(t.flyTo(TARGET), 'the pilot lands on the target pad');
  eq(t.g('landings'), 2);
  eq(t.g('carrying'), 0);
  eq(t.g('delivered'), 1);
  eq(t.g('score'), 100, 'a delivered crate gives 100 points');
  eq(t.g('crashes'), 0);
  eq(t.g('lives'), 3);
  ok(t.tonesSince(tick).some(s => s.freq === 72), 'thrust made sound on the way');
  const fuel = t.g('fuel');
  ok(fuel > 0 && fuel < LEVEL_FUEL[0], 'the flight used fuel');
  t.run(70);
  ok(t.tonesSince(tick).some(s => s.freq === 880), 'the delivery tune played');
  eq(t.g('state'), CLEAR, 'the level clear box is up');
  eq(t.g('score'), 100 + Math.floor(fuel / 4), 'the fuel bonus is the fuel left divided by 4');
  t.run(200);
  eq(t.g('state'), CLEAR, 'the box waits for the player');
  t.press(A);
  eq(t.g('level'), 2);
  eq(t.g('state'), LANDED);
  eq(t.g('fuel'), LEVEL_FUEL[1]);
});

test('crash: a fall onto a pad that is too fast is not a landing', () => {
  const t = startGame();
  const tick = t.m.ticks;
  t.hold(A, 40);
  t.fall();
  checkCrash(t, WHY.FAST, 0);
  ok(t.g('vy') > LAND_VY, 'the fall speed was above the limit: ' + t.g('vy'));
  eq([t.g('vx'), t.g('tilt')], [0, 0], 'the craft was upright and did not move sideways');
  t.run(40);
  const low = t.tonesSince(tick).filter(s => s.freq !== 72);
  ok(low.length >= 8 && low.every(s => s.freq < 120), 'the crash makes a row of low tones');
  ok(new Set(low.map(s => s.freq)).size >= 5, 'the tones change, which sounds like noise');
  t.run(60);
  eq(t.g('state'), LANDED, 'a new craft stands on the base pad');
  eq(t.g('fuel'), LEVEL_FUEL[0], 'with full fuel');
  eq([t.g('vx'), t.g('vy'), t.g('tilt')], [0, 0, 0]);
});

test('crash: a slow touch-down with tilt is not a landing', () => {
  const t = startGame();
  t.hold(A, 10);                    // the same hop as in the soft landing test
  t.run(1);
  t.tap(RIGHT, 1);                  // one tilt step while the engine is off
  eq(t.g('tilt'), 1);
  t.fall();
  checkCrash(t, WHY.TILT, 0);
  ok(t.g('vy') > 0 && t.g('vy') <= LAND_VY, 'the fall speed was inside the limit: ' + t.g('vy'));
  eq(t.g('vx'), 0, 'no sideways speed');
});

test('crash: a slow upright touch-down that moves sideways too fast is not a landing', () => {
  const t = startGame();
  // Wait left of the cargo pad, a little above it. Then push to the right, stand upright and sink onto the pad.
  const pad = t.padGoal(CARGO), left = t.g('pad_c', CARGO) * 8;
  ok(t.hoverAt(left - 44, pad.y - 12), 'the pilot hovers next to the cargo pad');
  t.tap(RIGHT, 3);
  while (t.g('vx') < LAND_VX + 20) t.hold(A, 1);
  t.tap(LEFT, 3);
  eq(t.g('tilt'), 0);
  for (let n = 0; n < 400 && t.g('state') === FLY; n++) {
    const over = t.x() >= left + 1;
    const vyWant = over ? 110 : Math.max(-200, Math.min(120, (pad.y - 6 - t.y()) * 12));
    if (t.g('vy') > vyWant) t.m.keyDown(A); else t.m.keyUp(A);
    t.run(1);
  }
  t.release();
  checkCrash(t, WHY.SIDE, 0);
  ok(Math.abs(t.g('vx')) > LAND_VX, 'the sideways speed was above the limit: ' + t.g('vx'));
  ok(t.g('vy') > 0 && t.g('vy') <= LAND_VY, 'the fall speed was inside the limit: ' + t.g('vy'));
  eq(t.g('tilt'), 0, 'the craft was upright');
  eq(t.g('carrying'), 0, 'the crate was not picked up');
});

test('crash: free fall onto the ground between the pads', () => {
  const t = startGame();
  const gap = (t.g('pad_c', BASE) + t.g('pad_n', BASE) + t.g('pad_c', CARGO)) * 4 - 4;   // middle of the gap
  ok(t.hoverAt(gap, 70), 'the pilot hovers over the gap');
  t.fall();
  checkCrash(t, WHY.GROUND, 0);
  ok(t.g('vy') > LAND_VY, 'free fall is fast: ' + t.g('vy'));
});

test('crash: the edge of the play area is a wall', () => {
  const t = startGame();
  t.m.keyDown(A);
  for (let n = 0; n < 400 && t.g('state') !== CRASH; n++) t.run(1);
  t.release();
  checkCrash(t, WHY.WALL, 0);
  ok(t.y() < TOP, 'the craft reached the top edge');
});

test('fuel: the engine stops when the fuel is gone, thrust then has no effect, and the craft falls', () => {
  const t = startGame();
  const base = t.padGoal(BASE), tick = t.m.ticks;
  ok(t.hoverAt(base.x, base.y - 40, () => t.g('fuel') === 0), 'the pilot hovers until the fuel is gone');
  eq(t.g('state'), FLY);
  ok(t.tonesSince(tick).some(s => s.freq === 988), 'a warning beep sounds when the fuel is low');
  t.m.keyDown(A);                   // hold the engine button with an empty tank
  for (let n = 0; n < 12; n++) {
    const vy = t.g('vy'), vx = t.g('vx');
    t.run(1);
    if (t.g('state') !== FLY) break;
    eq(t.g('burning'), 0, 'the engine does not fire');
    eq(t.g('fuel'), 0);
    eq(t.g('vy'), vy + GRAVITY, 'only gravity changes vy');
    eq(t.g('vx'), vx, 'vx does not change');
  }
  for (let n = 0; n < 600 && t.g('state') === FLY; n++) t.run(1);
  t.release();
  eq(t.g('state'), CRASH, 'the craft fell and crashed');
  eq(t.g('crashes'), 1, 'one crash is counted');
  eq(t.g('landings'), 0, 'no landing is counted');
  t.run(100);
  eq(t.g('fuel'), LEVEL_FUEL[0], 'the next craft has full fuel');
});

test('fuel: a craft that stands on a pad with no fuel is lost', () => {
  const t = startGame();
  // Short hops: one frame of thrust, then the craft sinks back onto the pad.
  let hops = 0;
  while (t.g('fuel') > 0 && hops < 700) {
    t.hold(A, 1);
    for (let n = 0; n < 30 && t.g('state') === FLY; n++) t.run(1);
    hops++;
    if (t.g('state') !== LANDED) break;
    t.run(1);                       // the engine fires again only after the button was up for a frame
  }
  eq(hops, LEVEL_FUEL[0], 'one hop per fuel unit');
  eq(t.g('landings'), LEVEL_FUEL[0], 'every hop ended in a soft landing');
  eq(t.g('state'), CRASH);
  eq(t.g('crash_why'), WHY.FUEL);
  eq(t.g('lives'), 2);
});

test('three crashes end the game; Z goes back to the title and X returns to the OS', () => {
  const t = startGame();
  for (let i = 1; i <= 3; i++) {
    eq(t.g('state'), LANDED);
    t.hold(A, 40);
    t.fall();
    eq(t.g('crashes'), i, 'crashes after fall ' + i);
    eq(t.g('lives'), 3 - i, 'craft left after fall ' + i);
    t.run(100);
  }
  eq(t.g('state'), OVER, 'game over when no craft is left');
  t.run(300);
  eq(t.g('state'), OVER, 'the game over box waits');
  t.press(A);
  eq(t.g('state'), TITLE, 'Z goes back to the title');
  t.press(A);
  eq(t.g('state'), LANDED, 'a new game starts');
  eq([t.g('level'), t.g('lives'), t.g('score'), t.g('crashes')], [1, 3, 0, 0]);
  for (let i = 0; i < 3; i++) { t.hold(A, 40); t.fall(); t.run(100); }
  eq(t.g('state'), OVER);
  t.press(B);
  t.run(5);
  ok(t.m.halted, 'X on the game over box returns to the OS');
  eq(t.m.faultCount, 0);
});

// One full game by the pilot. The replay test uses its button log.
let fullGame = null;

test('the pilot wins the whole game: 6 levels, 11 crates, wind and blocks, no crash', () => {
  const t = startGame();
  const crates = [1, 1, 2, 2, 2, 3];
  let score = 0;
  for (let lv = 1; lv <= 6; lv++) {
    eq(t.g('level'), lv);
    eq(t.g('ncrates'), crates[lv - 1], 'crates in level ' + lv);
    eq(t.g('fuel'), LEVEL_FUEL[lv - 1], 'fuel in level ' + lv);
    if (lv === 1) eq([t.g('wind'), t.g('ob_w', 0)], [0, 0], 'level 1 has calm air and no block');
    if (lv === 2) eq([t.g('wind'), t.g('ob_w', 0)], [0, 0], 'level 2 has calm air and no block');
    if (lv === 3 || lv === 5 || lv === 6) ok(t.g('wind') !== 0, 'level ' + lv + ' has wind');
    if (lv >= 4) ok(t.g('ob_w', 0) > 0, 'level ' + lv + ' has a moving block');
    if (lv === 6) ok(t.g('ob_w', 1) > 0, 'level 6 has two blocks');
    const block = [t.g('ob_x', 0), t.g('ob_y', 0)];
    ok(t.playLevel(), 'level ' + lv + ' is finished');
    if (lv >= 4) ok(block[0] !== t.g('ob_x', 0) || block[1] !== t.g('ob_y', 0), 'the block moved');
    eq(t.g('delivered'), crates[lv - 1]);
    ok(t.g('score') >= score + 100 * crates[lv - 1], 'the score rises in level ' + lv);
    score = t.g('score');
    if (lv < 6) { eq(t.g('state'), CLEAR); t.press(A); }
  }
  eq(t.g('state'), WON, 'the win box is up after level 6');
  eq(t.g('crashes'), 0);
  eq(t.g('lives'), 3);
  eq(t.g('landings'), 22, 'two landings per crate');
  ok(t.g('score') >= 1100 + 750, '11 crates and 3 craft left: ' + t.g('score'));
  fullGame = { keyLog: t.keyLog.slice(), trace: t.trace.slice(), score: t.g('score') };
  t.run(300);
  eq(t.g('state'), WON, 'the win box waits');
  t.press(A);
  eq(t.g('state'), TITLE, 'Z goes back to the title');
});

test('the same buttons on the same frames give the same flight', () => {
  ok(fullGame, 'the full game test must run first');
  const t = start();
  t.keyLog.length = 0; t.trace.length = 0;          // drop the 30 frames that start() ran
  const log = fullGame.keyLog;
  // Replay with no feedback: only the logged buttons, frame by frame.
  for (let f = 30; f < log.length; f++) {
    for (let bit = 0; bit < 8; bit++) { if (log[f] & (1 << bit)) t.m.keyDown(bit); else t.m.keyUp(bit); }
    t.run(1);
  }
  eq(t.trace.length, fullGame.trace.length - 30);
  for (let i = 0; i < t.trace.length; i++) {
    if (t.trace[i] !== fullGame.trace[i + 30]) throw new Error('the flights differ at frame ' + (i + 30) + ': ' + t.trace[i] + ' and ' + fullGame.trace[i + 30]);
  }
  eq(t.g('state'), WON);
  eq(t.g('score'), fullGame.score);
});

test('wind pushes the craft sideways on level 3 and not on level 1', () => {
  const drift = t => {
    t.hold(A, 30);                  // straight up, upright
    eq(t.g('tilt'), 0);
    const vx = t.g('vx');
    t.run(40);
    eq(t.g('state'), FLY);
    return t.g('vx') - vx;
  };
  const calm = startGame();
  eq(calm.g('wind'), 0);
  eq(drift(calm), 0, 'calm air does not change vx');
  const t = startGame();
  ok(t.playLevel(), 'level 1'); t.press(A);
  ok(t.playLevel(), 'level 2'); t.press(A);
  eq(t.g('level'), 3);
  eq(t.g('wind'), 1);
  eq(drift(t), 20, 'wind 1 adds 1 to vx on every second frame');
});

test('crash: a moving block on level 4', () => {
  const t = startGame();
  for (let lv = 1; lv <= 3; lv++) { ok(t.playLevel(), 'level ' + lv); t.press(A); }
  eq(t.g('level'), 4);
  const landings = t.g('landings'), score = t.g('score');
  // Hover in the row of the block, in the middle of its path, and wait for it.
  const x = t.g('ob_x0', 0) + t.g('ob_rng', 0) / 2, y = t.g('ob_y0', 0);
  t.hoverAt(x, y, () => false);
  eq(t.g('state'), CRASH, 'the block hit the craft');
  eq(t.g('crash_why'), WHY.BLOCK);
  eq(t.g('crashes'), 1);
  eq(t.g('landings'), landings);
  eq(t.g('score'), score);
  eq(t.g('lives'), 2);
});

test('the tests ran at least 20,000 frames, and no frame needed more than 500,000 instructions', () => {
  ok(frames >= 20000, 'only ' + frames + ' frames');
  ok(maxIns < 500000, 'peak of ' + maxIns + ' instructions in one frame');
});
