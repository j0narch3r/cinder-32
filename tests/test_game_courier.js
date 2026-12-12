// Tests for the game Tin Courier (games/courier.tl).
// The test presses buttons and reads the game's memory. It never writes memory or registers.
// It holds its own JavaScript model of the command rules. A search with that model proves that
// every level can be solved within its line limit. The level data is read from machine memory.
// The solutions are then entered through the real controls to show that the model matches the game.
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

const UP = 0, DOWN = 1, LEFT = 2, RIGHT = 3, A = 4, B = 5, ENTER = 6;
const CHARS = { 0: 17, 1: 18, 2: 19, 3: 20, 4: 122, 5: 120, 6: 10 };   // the web page also types a character for each key
let frames = 0;
let peak = 0;      // most instructions in one frame while a level is on screen

// ---- the model: the command rules written again in JavaScript ---------------------------------
// Command kinds, as stored in prog[]: 0 FORWARD, 1 LEFT, 2 RIGHT, 3 to 6 REPEAT 2 to 5, 7 IF WALL, 8 END.
const GW = 9, GH = 8, MAX_STEPS = 300;
const DX = [0, 1, 0, -1], DY = [-1, 0, 1, 0];      // heading 0 up, 1 right, 2 down, 3 left
const NAMES = ['FORWARD', 'LEFT', 'RIGHT', 'REPEAT 2', 'REPEAT 3', 'REPEAT 4', 'REPEAT 5', 'IF WALL', 'END'];
const show = p => p.map(k => NAMES[k]).join(', ');
const isOpen = k => k >= 3 && k <= 7;

// Turn the 8 map rows of a level into a level object.
function parseLevel(rows) {
  const lv = { wall: new Uint8Array(GW * GH), flag: -1, parcels: [], parcelAt: new Int8Array(GW * GH).fill(-1), robots: 0 };
  for (let y = 0; y < GH; y++) for (let x = 0; x < GW; x++) {
    const c = rows[y][x], i = y * GW + x;
    if (c === '#') lv.wall[i] = 1;
    else if (c === 'F') lv.flag = i;
    else if (c === 'p') { lv.parcelAt[i] = lv.parcels.length; lv.parcels.push(i); }
    else if ('^>v<'.includes(c)) { lv.sx = x; lv.sy = y; lv.sd = '^>v<'.indexOf(c); lv.robots++; }
    else if (c !== '.') throw new Error('unknown map character ' + JSON.stringify(c));
  }
  lv.all = (1 << lv.parcels.length) - 1;
  return lv;
}
const startState = lv => ({ x: lv.sx, y: lv.sy, d: lv.sd, got: 0, steps: 0 });
function wallAhead(lv, s) {
  const x = s.x + DX[s.d], y = s.y + DY[s.d];
  return x < 0 || x >= GW || y < 0 || y >= GH || lv.wall[y * GW + x] === 1;
}
// A level with parcels is solved when all are picked up. Any other level is solved on the flag.
const goalMet = (lv, s) => (lv.parcels.length ? s.got === lv.all : s.y * GW + s.x === lv.flag);
// Pair each REPEAT and IF WALL with its END. Returns null when the lines do not pair up.
function pairs(p) {
  const m = new Array(p.length).fill(-1), open = [];
  for (let i = 0; i < p.length; i++) {
    if (isOpen(p[i])) open.push(i);
    else if (p[i] === 8) { if (!open.length) return null; const o = open.pop(); m[o] = i; m[i] = o; }
  }
  return open.length ? null : m;
}
// Run the lines p from state s, which is changed in place.
// Returns 'solved', 'wall' (FORWARD into a wall), 'end' (no line left) or 'battery' (MAX_STEPS lines were run).
function exec(lv, p, m, s) {
  const count = new Array(p.length).fill(0);
  let pc = 0;
  while (pc < p.length) {
    const op = p[pc];
    s.steps++;
    if (op === 0) {
      if (wallAhead(lv, s)) return 'wall';
      s.x += DX[s.d]; s.y += DY[s.d];
      const k = lv.parcelAt[s.y * GW + s.x];
      if (k >= 0) s.got |= 1 << k;
      pc++;
    } else if (op === 1) { s.d = (s.d + 3) % 4; pc++; }
    else if (op === 2) { s.d = (s.d + 1) % 4; pc++; }
    else if (op <= 6) { count[pc] = op - 1; pc++; }
    else if (op === 7) pc = wallAhead(lv, s) ? pc + 1 : m[pc] + 1;
    else {
      const o = m[pc];
      if (p[o] !== 7 && --count[o] > 0) pc = o + 1; else pc++;
    }
    if (goalMet(lv, s)) return 'solved';
    if (pc >= p.length) return 'end';
    if (s.steps >= MAX_STEPS) return 'battery';
  }
  return 'end';
}
// Run a whole list from the start of the level. Returns { result, s }.
function runModel(lv, p) {
  const m = pairs(p);
  if (!m || !p.length) return { result: 'refused' };
  const s = startState(lv);
  return { result: exec(lv, p, m, s), s };
}

// ---- the search ---------------------------------------------------------------------------------
// All lists of exactly k lines in which every block is closed and no block is empty.
function bodies(k, openers, cache) {
  if (cache[k]) return cache[k];
  const out = [];
  if (k === 0) out.push([]);
  else {
    for (const rest of bodies(k - 1, openers, cache)) for (let a = 0; a < 3; a++) out.push([a, ...rest]);
    for (let b = 1; b <= k - 2; b++)
      for (const body of bodies(b, openers, cache)) for (const rest of bodies(k - 2 - b, openers, cache))
        for (const o of openers) out.push([o, ...body, 8, ...rest]);
  }
  return (cache[k] = out);
}
// The pieces a list is made of at its top level: one plain command, or one whole block. Grouped by line count.
const pieceCache = {};
function pieces(maxLen, openers) {
  const key = openers.join(',');
  if (pieceCache[key] && pieceCache[key].length > maxLen) return pieceCache[key];
  const cache = {}, byLen = [[], [[0], [1], [2]]];
  for (let t = 2; t <= maxLen; t++) {
    byLen[t] = [];
    if (t >= 3) for (const body of bodies(t - 2, openers, cache)) for (const o of openers) byLen[t].push([o, ...body, 8]);
  }
  return (pieceCache[key] = byLen.map(list => list.map(p => ({ p, m: pairs(p) }))));
}
// Find a shortest list of at most maxLen lines that solves the level, or null if there is none.
// openers says which block kinds may be used. The search tries every list length from 1 up.
// For each length it adds one top-level piece at a time and runs it at once. A piece that hits a wall
// ends that branch, because every longer list with the same start fails in the same way. A robot state
// that was reached before with the same number of lines left and no more steps used is not tried again.
// An empty block changes nothing, so lists with empty blocks are left out.
function solve(lv, maxLen, openers) {
  openers = openers || [3, 4, 5, 6, 7];
  const all = pieces(maxLen, openers);
  for (let len = 1; len <= maxLen; len++) {
    const seen = new Map();
    const dfs = (s, left, prefix) => {
      for (let t = 1; t <= left; t++) for (const piece of all[t]) {
        const n = { x: s.x, y: s.y, d: s.d, got: s.got, steps: s.steps };
        const r = exec(lv, piece.p, piece.m, n);
        if (r === 'solved') return prefix.concat(piece.p);
        if (r !== 'end' || left === t || n.steps >= MAX_STEPS) continue;
        const key = ((((n.y * GW + n.x) * 4 + n.d) * 4096 + n.got) * 16) + (left - t);
        const old = seen.get(key);
        if (old !== undefined && old <= n.steps) continue;
        seen.set(key, n.steps);
        const found = dfs(n, left - t, prefix.concat(piece.p));
        if (found) return found;
      }
      return null;
    };
    const found = dfs(startState(lv), len, []);
    if (found) return found;
  }
  return null;
}

// ---- driving the game -----------------------------------------------------------------------------
// Boot the game and return helpers that work on this machine.
function start() {
  const { m, symbols } = M.bootProgram('courier');
  const g = (name, i) => m.peek32(symbols['g_' + name] + 4 * (i || 0));
  const run = n => {
    for (let i = 0; i < n; i++) { const c = m.frame(); frames++; if (g('state') !== 0 && g('state') !== 5 && c > peak) peak = c; }
  };
  const press = bit => { m.keyDown(bit); m.pushChar(CHARS[bit]); run(2); m.keyUp(bit); run(1); };
  const healthy = () => { eq(m.faultCount, 0, 'CPU faults'); ok(!m.halted, 'program ended unexpectedly'); };
  const list = () => { const p = []; for (let i = 0; i < g('nprog'); i++) p.push(g('prog', i)); return p; };
  // Read one level from machine memory: the 8 map rows, the line limit and the stored best count.
  const readLevel = n => {
    const rows = [];
    for (let y = 0; y < GH; y++) {
      const at = g('maps', (n - 1) * GH + y);
      let s = '';
      for (let x = 0; x < GW; x++) s += String.fromCharCode(m.mem[at + x]);
      eq(m.mem[at + GW], 0, 'level ' + n + ' row ' + y + ' must have ' + GW + ' characters');
      rows.push(s);
    }
    return { n, rows, lv: parseLevel(rows), limit: g('lv_limit', n - 1), best: g('lv_best', n - 1) };
  };
  // From the title screen, pick a level with Left and Right and start it with Z.
  const startLevel = n => {
    eq(g('state'), 0, 'must be on the title screen');
    let guard = 0;
    while (g('level') !== n) { press(g('level') < n ? RIGHT : LEFT); ok(++guard < 40, 'level ' + n + ' not reached'); }
    press(A);
    eq(g('state'), 1); eq(g('level'), n); eq(g('nprog'), 0); eq(g('cursor'), 0);
  };
  const cursorTo = row => {
    let guard = 0;
    while (g('cursor') !== row) { press(g('cursor') < row ? DOWN : UP); ok(++guard < 40, 'cursor did not reach row ' + row); }
  };
  // Add one line below the cursor row and set its kind with the shorter way round.
  const addLine = kind => {
    const n = g('nprog');
    press(A);
    eq(g('nprog'), n + 1, 'the line was added');
    if (kind <= 4) for (let i = 0; i < kind; i++) press(RIGHT);
    else for (let i = 0; i < 9 - kind; i++) press(LEFT);
    eq(g('prog', g('cursor') - 1), kind, 'kind of the new line');
  };
  // Type a whole list into an empty editor, with key presses only.
  const type = p => {
    eq(g('state'), 1); eq(g('nprog'), 0, 'the list must be empty');
    cursorTo(0);
    for (const k of p) addLine(k);
    eq(list(), p, 'the list in memory');
  };
  // Delete every line with X.
  const clear = () => {
    eq(g('state'), 1);
    if (g('nprog') > 0) cursorTo(1);
    let guard = 0;
    while (g('nprog') > 0) { press(B); ok(++guard < 20, 'the list did not get empty'); }
    eq(g('cursor'), 0);
  };
  // Enter twice starts the run and lets it go on by itself. Wait until it ends.
  const runToEnd = () => {
    press(ENTER);
    eq(g('state'), 2, 'the run is ready');
    press(ENTER);
    let guard = 0;
    while (g('state') === 2) { run(1); ok(++guard < 6000, 'the run did not end'); }
  };
  // Compare the game after a run with the model after the same list.
  const sameAsModel = (L, p) => {
    const want = runModel(L.lv, p);
    const what = 'level ' + L.n + ' [' + show(p) + '] ';
    if (want.result === 'solved') eq(g('state'), 4, what + 'should be solved');
    else { eq(g('state'), 3, what + 'should fail'); eq(g('fail'), { wall: 1, end: 2, battery: 3 }[want.result], what + 'fail reason'); }
    eq([g('rx'), g('ry'), g('rdir')], [want.s.x, want.s.y, want.s.d], what + 'robot');
    eq(g('steps'), want.s.steps, what + 'steps');
    let left = 0;
    for (let i = 0; i < L.lv.parcels.length; i++) if (!(want.s.got & (1 << i))) left++;
    eq(g('parcels_left'), left, what + 'parcels left');
    return want;
  };
  run(30);
  return { m, g, run, press, healthy, list, readLevel, startLevel, cursorTo, addLine, type, clear, runToEnd, sameAsModel };
}

// Read every level once. The search results are kept for the later tests.
let levels = null;
function allLevels() {
  if (levels) return levels;
  const t = start();
  levels = [];
  for (let n = 1; n <= t.g('nlevels'); n++) levels.push(t.readLevel(n));
  for (const L of levels) L.solution = solve(L.lv, L.limit);
  return levels;
}

// ---- tests ------------------------------------------------------------------------------------------

test('title screen waits, Left and Right pick a level, Z starts it', () => {
  const t = start();
  eq(t.g('state'), 0);
  t.run(600);
  eq(t.g('state'), 0);
  eq(t.g('level'), 1);
  t.press(LEFT);
  eq(t.g('level'), t.g('nlevels'), 'Left from level 1 goes to the last level');
  t.press(RIGHT);
  eq(t.g('level'), 1);
  t.press(RIGHT); t.press(RIGHT);
  eq(t.g('level'), 3);
  t.press(A);
  eq(t.g('state'), 1);
  eq(t.g('level'), 3);
  eq(t.g('nprog'), 0);
  t.healthy();
});

test('X on the title screen returns to the OS', () => {
  const t = start();
  t.press(B);
  t.run(5);
  ok(t.m.halted, 'program should have ended');
  eq(t.m.faultCount, 0);
});

test('the shell lists the game, "run courier" starts it, and Esc returns to the shell', () => {
  const p = M.findProgram('courier');
  ok(p.about.length > 0 && p.about.length <= 36, 'about line: ' + JSON.stringify(p.about));
  ok(p.bytes.length < 30000, 'binary size ' + p.bytes.length);
  const m = M.boot([p], 0);
  const run = n => { for (let i = 0; i < n; i++) { m.frame(); frames++; } };
  run(30);
  m.type('list\n');
  run(30);
  ok(m.serial.includes('courier') && m.serial.includes(p.about), 'list shows the name and the about line');
  m.type('run courier\n');
  run(60);
  eq(m.peek32(p.symbols.g_state), 0, 'the title screen is up');
  ok(m.peek32(p.symbols.g_nlevels) >= 12, 'the level count is in memory');
  ok(!m.serial.includes('Unknown'), 'the shell knows the command');
  m.keyDown(7);                                 // Esc is handled by the kernel
  run(5);
  m.keyUp(7);
  run(30);
  ok(m.serial.includes('Stopped with Esc.'), 'Esc returns to the shell');
  eq(m.faultCount, 0);
});

test('the level table in memory is well formed: at least 12 levels, one robot, a flag or parcels', () => {
  const ls = allLevels();
  ok(ls.length >= 12, 'only ' + ls.length + ' levels');
  for (const L of ls) {
    eq(L.lv.robots, 1, 'level ' + L.n + ' robots');
    ok((L.lv.flag >= 0) !== (L.lv.parcels.length > 0), 'level ' + L.n + ' needs a flag or parcels, and only one of them');
    ok(L.limit >= 3 && L.limit <= 10, 'level ' + L.n + ' limit ' + L.limit);
    ok(L.best >= 1 && L.best <= L.limit, 'level ' + L.n + ' best ' + L.best);
  }
});

test('search: every level can be solved within its line limit', () => {
  for (const L of allLevels()) {
    ok(L.solution, 'level ' + L.n + ' has no solution of at most ' + L.limit + ' lines');
    ok(L.solution.length <= L.limit, 'level ' + L.n);
    eq(runModel(L.lv, L.solution).result, 'solved', 'level ' + L.n + ' [' + show(L.solution) + ']');
  }
});

test('search: the stored best count of every level is the smallest possible', () => {
  // solve() tries the lengths from 1 up, so its result is a shortest list.
  for (const L of allLevels()) eq(L.solution.length, L.best, 'level ' + L.n + ' [' + show(L.solution) + ']');
});

test('search: from level 4 on a plain list is too long, and the last 5 levels need IF WALL', () => {
  const ls = allLevels();
  for (const L of ls) {
    const plain = solve(L.lv, L.limit, []);
    if (L.n >= 4) eq(plain, null, 'level ' + L.n + ' has a plain list within the limit');
    else ok(plain, 'level ' + L.n + ' should be solvable with a plain list');
    if (L.n > ls.length - 5) eq(solve(L.lv, L.limit, [3, 4, 5, 6]), null, 'level ' + L.n + ' can be solved without IF WALL');
  }
});

test('the solutions from the search, typed with the real controls, clear every level', () => {
  const ls = allLevels();
  const t = start();
  t.startLevel(1);
  for (const L of ls) {
    eq(t.g('level'), L.n);
    t.type(L.solution);
    t.runToEnd();
    const want = t.sameAsModel(L, L.solution);
    eq(want.result, 'solved');
    eq(t.g('state'), 4, 'level ' + L.n + ' solved');
    eq(t.g('solved_count'), L.n);
    eq(t.g('last_stars'), 3, 'a shortest list earns 3 stars');
    eq(t.g('stars', L.n - 1), 3);
    t.run(200);                                  // wait on the solved screen
    eq(t.g('state'), 4);
    t.healthy();
    t.press(A);
  }
  eq(t.g('state'), 5, 'the end screen follows the last level');
  eq(t.g('total_stars'), 3 * ls.length);
  ok(t.m.tones.some(x => x.freq === 1047), 'solve tune played');
  t.run(300);
  eq(t.g('state'), 5);
  t.press(ENTER);
  eq(t.g('state'), 0, 'Enter on the end screen goes to the title');
  t.healthy();
});

test('a wrong list fails, the level is not solved, and the list is kept', () => {
  const ls = allLevels();
  const t = start();
  t.startLevel(1);
  // Turn away from the corridor and drive into the wall.
  t.type([1, 0]);
  const tones = t.m.tones.length;
  t.runToEnd();
  eq(t.sameAsModel(ls[0], [1, 0]).result, 'wall');
  eq(t.g('state'), 3);
  eq(t.g('fail'), 1);
  eq(t.g('pc'), 1, 'the run stops on the FORWARD line');
  eq(t.g('solved_count'), 0);
  eq(t.g('stars', 0), 0);
  ok(t.m.tones.slice(tones).some(x => x.freq === 110), 'low tone for the crash');
  t.run(300);
  eq(t.g('state'), 3, 'the failed screen waits');
  t.press(A);
  eq(t.g('state'), 1, 'Z goes back to the editor');
  eq(t.list(), [1, 0], 'the list is kept');
  eq([t.g('rx'), t.g('ry'), t.g('rdir')], [ls[0].lv.sx, ls[0].lv.sy, ls[0].lv.sd], 'the robot is back on its start cell');
  // One FORWARD is not enough: the list ends before the flag.
  t.clear();
  t.type([0]);
  t.runToEnd();
  eq(t.sameAsModel(ls[0], [0]).result, 'end');
  eq(t.g('fail'), 2);
  eq(t.g('solved_count'), 0);
  t.press(B);
  eq(t.g('state'), 1, 'X goes back to the editor too');
  eq(t.list(), [0]);
  // Enter on the failed screen goes to the title.
  t.runToEnd();
  eq(t.g('state'), 3);
  t.press(ENTER);
  eq(t.g('state'), 0);
  t.healthy();
});

test('a list that turns 625 times empties the battery after 300 steps', () => {
  const ls = allLevels();
  const L = ls.find(x => x.limit >= 9);
  const p = [6, 6, 6, 6, 1, 8, 8, 8, 8];
  const t = start();
  t.startLevel(L.n);
  t.type(p);
  t.runToEnd();
  eq(t.sameAsModel(L, p).result, 'battery');
  eq(t.g('fail'), 3);
  eq(t.g('steps'), MAX_STEPS);
  t.healthy();
});

test('the editor refuses a line above the limit, and refuses to run a list with a missing or extra END', () => {
  const ls = allLevels();
  const L = ls.reduce((a, b) => (b.limit < a.limit ? b : a));       // the level with the smallest limit
  const t = start();
  t.startLevel(L.n);
  t.press(ENTER);
  eq(t.g('state'), 1, 'an empty list does not run');
  eq(t.g('msg'), 3);
  for (let i = 0; i < L.limit; i++) t.addLine(0);
  eq(t.g('nprog'), L.limit);
  eq(t.g('msg'), 0);
  const tones = t.m.tones.length;
  t.press(A);
  eq(t.g('nprog'), L.limit, 'one more line is refused');
  eq(t.g('msg'), 1);
  eq(t.g('cursor'), L.limit);
  ok(t.m.tones.slice(tones).some(x => x.freq === 180), 'low tone when the list is full');
  t.press(UP);
  eq(t.g('msg'), 0, 'the next key clears the message');
  t.clear();
  t.type([3, 0]);                               // REPEAT 2, FORWARD without END
  t.press(ENTER);
  eq(t.g('state'), 1);
  eq(t.g('msg'), 2);
  t.clear();
  t.type([0, 8]);                               // an END with no block
  t.press(ENTER);
  eq(t.g('state'), 1);
  eq(t.g('msg'), 2);
  eq(t.g('solved_count'), 0);
  t.healthy();
});

test('insert in the middle, change a line both ways, delete, and the TITLE SCREEN row', () => {
  const t = start();
  t.startLevel(3);
  t.type([0, 2, 0]);
  t.press(B);                                   // cursor on line 3: delete it
  eq(t.list(), [0, 2]);
  eq(t.g('cursor'), 2);
  t.cursorTo(1);
  t.addLine(1);                                 // a new line goes below line 1
  eq(t.list(), [0, 1, 2]);
  eq(t.g('cursor'), 2);
  t.press(LEFT);                                // LEFT (1) back to FORWARD (0)
  eq(t.list(), [0, 0, 2]);
  t.press(LEFT);                                // FORWARD wraps to END
  eq(t.list(), [0, 8, 2]);
  t.press(RIGHT); t.press(RIGHT);
  eq(t.list(), [0, 1, 2]);
  t.cursorTo(0);
  t.press(B);                                   // X on the START row deletes nothing
  t.press(LEFT);
  eq(t.list(), [0, 1, 2]);
  t.press(UP);
  eq(t.g('cursor'), 0, 'the cursor stops at the START row');
  t.addLine(7);                                 // a line below START becomes line 1
  eq(t.list(), [7, 0, 1, 2]);
  t.cursorTo(1);
  t.press(B);
  eq(t.list(), [0, 1, 2]);
  eq(t.g('cursor'), 1);
  t.cursorTo(4);                                // the TITLE SCREEN row
  t.press(DOWN);
  eq(t.g('cursor'), 4, 'the cursor stops at the last row');
  t.press(B);
  eq(t.list(), [0, 1, 2], 'X on the TITLE SCREEN row deletes nothing');
  t.press(A);
  eq(t.g('state'), 0, 'Z on the TITLE SCREEN row goes to the title');
  t.healthy();
});

test('single-step mode runs one line per press, Enter lets the run go on, X stops it', () => {
  const ls = allLevels();
  const L = ls.find(x => x.solution.length === 3 && x.solution[0] >= 3);    // REPEAT n, FORWARD, END
  ok(L, 'a level with a three-line repeat solution');
  const t = start();
  t.startLevel(L.n);
  t.type(L.solution);
  t.press(ENTER);
  eq(t.g('state'), 2);
  eq(t.g('stepmode'), 1);
  t.run(120);
  eq([t.g('steps'), t.g('pc')], [0, 0], 'nothing runs before a key is pressed');
  const x0 = t.g('rx');
  const expectPc = [1, 2, 1, 2, 1];             // REPEAT, FORWARD, END, FORWARD, END
  for (let i = 0; i < expectPc.length; i++) {
    const tones = t.m.tones.length;
    t.press(A);
    eq(t.g('steps'), i + 1, 'one step per press');
    eq(t.g('pc'), expectPc[i], 'next line after step ' + (i + 1));
    eq(t.m.tones.length, tones + 1, 'one tone per step');
    t.run(60);
    eq(t.g('steps'), i + 1, 'the run waits for the next press');
  }
  eq(t.g('rx'), x0 + 2, 'two FORWARD lines ran');
  eq(t.g('state'), 2);
  t.press(B);                                   // X stops the run
  eq(t.g('state'), 1);
  eq(t.g('rx'), x0, 'the robot is back on its start cell');
  eq(t.list(), L.solution, 'the list is kept');
  eq(t.g('solved_count'), 0);
  // Start again, take one step, then let it run. A FORWARD takes 10 to 15 frames in run mode.
  t.press(ENTER);
  t.press(A);
  eq(t.g('steps'), 1);
  t.press(ENTER);
  eq(t.g('stepmode'), 0);
  const moves = [];
  let last = t.g('rx'), guard = 0, n = 0;
  while (t.g('state') === 2) {
    t.run(1); n++;
    if (t.g('rx') !== last) { moves.push(n); last = t.g('rx'); }
    ok(++guard < 3000, 'the run did not end');
  }
  eq(t.g('state'), 4, 'the run solves the level by itself');
  ok(moves.length >= 4, 'several moves were timed');
  for (let i = 1; i < moves.length; i++) {
    const gap = moves[i] - moves[i - 1];
    ok(gap >= 10 && gap <= 25, 'frames between two moves: ' + gap);
  }
  t.healthy();
});

test('rating: a shortest list earns 3 stars, one more line 2 stars, a longer list 1 star', () => {
  const ls = allLevels();
  const L = ls.find(x => x.limit >= x.best + 2);
  ok(L, 'a level with room for two extra lines');
  const t = start();
  t.startLevel(L.n);
  // LEFT then RIGHT in front of the solution changes nothing but the length.
  const long = [1, 2, ...L.solution];
  eq(runModel(L.lv, long).result, 'solved');
  // Find a solution that is exactly one line longer: put one plain command somewhere into the shortest list.
  let plus1 = null;
  for (let k = 0; k < 3 && !plus1; k++) {
    for (let at = 0; at <= L.solution.length && !plus1; at++) {
      const p = L.solution.slice(0, at).concat([k], L.solution.slice(at));
      if (runModel(L.lv, p).result === 'solved') plus1 = p;
    }
  }
  ok(plus1, 'a solution with one extra line');
  t.type(long);
  t.runToEnd();
  eq(t.g('state'), 4);
  eq(t.g('last_stars'), 1);
  eq(t.g('stars', L.n - 1), 1);
  t.press(B);                                   // X on the solved screen edits again
  eq(t.g('state'), 1);
  eq(t.list(), long);
  t.clear();
  t.type(plus1);
  t.runToEnd();
  eq(t.g('last_stars'), 2);
  eq(t.g('stars', L.n - 1), 2);
  t.press(B);
  t.clear();
  t.type(L.solution);
  t.runToEnd();
  eq(t.g('last_stars'), 3);
  eq(t.g('stars', L.n - 1), 3);
  t.press(B);
  t.clear();
  t.type(long);
  t.runToEnd();
  eq(t.g('last_stars'), 1, 'the longer list earns fewer stars than the shortest one');
  eq(t.g('stars', L.n - 1), 3, 'the best rating of the level is kept');
  eq(t.g('solved_count'), 4);
  t.press(ENTER);
  eq(t.g('state'), 0, 'Enter on the solved screen goes to the title');
  t.healthy();
});

test('the game and the model agree on 120 changed and random lists', () => {
  const ls = allLevels();
  const t = start();
  let seed = 20261211;
  const rnd = n => { seed = (Math.imul(seed, 1103515245) + 12345) >>> 0; return (seed >>> 16) % n; };
  // A random list with closed blocks.
  const randomList = max => {
    const p = [];
    let open = 0;
    const len = 2 + rnd(max - 1);
    while (p.length + open < len) {
      const r = rnd(10);
      if (r < 5) p.push(0);
      else if (r < 7) p.push(1 + rnd(2));
      else if (r < 9 && p.length + open + 2 < len) { p.push(3 + rnd(5)); open++; }
      else if (open > 0 && !isOpen(p[p.length - 1])) { p.push(8); open--; }
    }
    while (open > 0) { if (isOpen(p[p.length - 1])) p.push(0); p.push(8); open--; }
    return p.slice(0, max);
  };
  // The solution with one or two lines changed to another kind of the same sort.
  const changed = sol => {
    const p = sol.slice();
    for (let c = 0; c <= rnd(2); c++) {
      const i = rnd(p.length);
      if (p[i] < 3) p[i] = rnd(3);
      else if (p[i] < 8) p[i] = 3 + rnd(5);
    }
    return p;
  };
  const results = {};
  let done = 0, at = 0;
  for (let round = 0; done < 120; round++) {
    const L = ls[(round * 5 + 3) % ls.length];
    const p = round % 2 ? randomList(L.limit) : changed(L.solution);
    if (!pairs(p) || p.length > L.limit) continue;
    if (at !== L.n) {
      if (at) { t.cursorTo(t.g('nprog') + 1); t.press(A); }     // back to the title through the TITLE SCREEN row
      t.startLevel(L.n);
      at = L.n;
    }
    t.type(p);
    t.runToEnd();
    const want = t.sameAsModel(L, p);
    results[want.result] = (results[want.result] || 0) + 1;
    t.press(B);
    eq(t.g('state'), 1);
    t.clear();
    done++;
  }
  ok(results.solved >= 3 && results.wall >= 3 && results.end >= 3, 'the lists should end in different ways: ' + JSON.stringify(results));
  t.healthy();
});

test('a frame during a level stays far below the 500,000 instructions of the page', () => {
  ok(peak > 0 && peak < 400000, 'peak ' + peak);
});

test('the tests ran at least 20,000 frames', () => {
  ok(frames >= 20000, 'only ' + frames + ' frames');
});
