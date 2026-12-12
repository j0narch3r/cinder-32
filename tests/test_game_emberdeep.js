// Tests for the game Emberdeep (games/emberdeep.tl), a turn-based dungeon crawler.
// The game runs as machine code under the real kernel. This file presses keys through the
// keyboard device and reads machine memory. It never writes memory or registers.
//
// The floor generator is checked in two ways.
// 1. A second program is built from the game's own source. Only the function main is replaced
//    by a small loop that calls the real gen_floor(seed, depth) and waits one tick per floor.
//    The test reads each map from memory and searches it with its own flood fill.
// 2. A bot plays the real game. On every floor it enters, the map, the items, the creatures,
//    the start cell and the stairs cell must equal the floor that program 1 made for the
//    same seed and depth.
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

const MW = 30, MH = 17, CELLS = MW * MH;
const UP = 0, DOWN = 1, LEFT = 2, RIGHT = 3, A = 4, B = 5, ENTER = 6;
const CHARS = { 0: 17, 1: 18, 2: 19, 3: 20, 4: 122, 5: 120, 6: 10 };   // the page also types a character for each key
const WALL = 0, FLOOR = 1, STAIRS = 2;
const GOLD = 1, BREAD = 2, FLARE = 3, BELL = 4;
const MOTH = 0, RAT = 1, SLUG = 2, HUSK = 3;
const DMG = [1, 2, 3, 2];
const BLACK = 0, DARK_BLUE = 1, BROWN = 4, DARK_GRAY = 5, LIGHT_GRAY = 6;
const VRAM = M.C.VRAM, SW = M.C.SCREEN_W;
const SEEDS = 400;             // seeds 0 to 399, floors 1 to 5
let frames = 0;
let peak = 0;                  // most instructions in one frame
let peakPlay = 0;              // the same for frames that start during play (state 1)
// How often each rule was seen at work in the bot games.
const seenRule = { mothMoves: 0, mothAway: 0, mothDirs: new Set(), ratMoves: 0, ratStill: 0, slugMoves: 0, slugRests: 0,
  huskSleeps: 0, huskWakes: 0, huskMoves: 0, goldTaken: 0, breadEaten: 0, hits: 0, kills: 0 };

// ---- the generator program ---------------------------------------------------------

const source = M.findProgram('emberdeep').source;
const mainAt = source.indexOf('\nfunc main() {');

// Run gen_floor for every seed from s0 to s1 and every depth from d0 to d1 (both ends included,
// in that order) and return a Map from "seed:depth" to the floor read from memory.
function generate(s0, s1, d0, d1) {
  ok(mainAt > 0, 'the game source has a function main at the end');
  const ss = s1 >= s0 ? 1 : -1, ds = d1 >= d0 ? 1 : -1;
  const prog = source.slice(0, mainAt) + `
var h_count;
func main() {
    var s;
    var d;
    for (s = ${s0}; s != ${s1 + ss}; s += ${ss}) {
        for (d = ${d0}; d != ${d1 + ds}; d += ${ds}) {
            gen_floor(s, d);
            h_count += 1;
            frame();
        }
    }
    while (1) frame();
}
`;
  const p = M.buildProgram(prog, 'emberdeep_generator.tl');
  const m = M.boot([{ name: 'generator', bytes: p.bytes, about: '' }], 1);
  const out = new Map();
  let n = 0;
  for (let s = s0; s !== s1 + ss; s += ss) {
    for (let d = d0; d !== d1 + ds; d += ds) {
      m.frame(); frames++;
      n++;
      eq(m.peek32(p.symbols.g_h_count), n, 'the generator program made one floor per tick');
      out.set(s + ':' + d, readFloor(m, p.symbols));
    }
  }
  eq(m.faultCount, 0, 'CPU faults in the generator program');
  ok(!m.halted, 'the generator program is still running');
  return out;
}

const word = (m, sym, name, i) => m.peek32(sym['g_' + name] + 4 * (i || 0));
const bytes = (m, sym, name) => Array.from(m.mem.subarray(sym['g_' + name], sym['g_' + name] + CELLS));

// The parts of the machine state that gen_floor makes.
function readFloor(m, sym) {
  const f = { map: bytes(m, sym, 'map'), item: bytes(m, sym, 'item'), occ: bytes(m, sym, 'occ'), cr: [] };
  for (const n of ['px', 'py', 'stx', 'sty', 'ncr']) f[n] = word(m, sym, n);
  for (let i = 0; i < f.ncr; i++) {
    f.cr.push({ kind: word(m, sym, 'cr_kind', i), x: word(m, sym, 'cr_x', i), y: word(m, sym, 'cr_y', i), hp: word(m, sym, 'cr_hp', i), awake: word(m, sym, 'cr_awake', i) });
  }
  return f;
}

let floorCache = null;
function floors() {
  if (!floorCache) floorCache = generate(0, SEEDS - 1, 1, 5);
  return floorCache;
}

// Breadth-first search over the map from cell a. Walls and blocked cells are not entered.
function bfs(map, a, blocked) {
  const dist = new Array(CELLS).fill(-1), par = new Array(CELLS).fill(-1);
  dist[a] = 0;
  const q = [a];
  for (let h = 0; h < q.length; h++) {
    const c = q[h];
    for (const d of [-MW, MW, -1, 1]) {
      const n = c + d;
      if (n < 0 || n >= CELLS || dist[n] >= 0 || map[n] === WALL || (blocked && blocked(n))) continue;
      dist[n] = dist[c] + 1; par[n] = c; q.push(n);
    }
  }
  return { dist, par };
}

// ---- the real game -------------------------------------------------------------------

function start() {
  const { m, symbols } = M.bootProgram('emberdeep');
  const g = (name, i) => word(m, symbols, name, i);
  const run = n => {
    for (let i = 0; i < n; i++) {
      const playing = g('state') === 1;
      const ins = m.frame();
      frames++;
      if (ins > peak) peak = ins;
      if (playing && ins > peakPlay) peakPlay = ins;
      if (m.faultCount) throw new Error('CPU fault ' + JSON.stringify(m.lastFault));
    }
  };
  const press = (bit, down, up) => { m.keyDown(bit); m.pushChar(CHARS[bit]); run(down || 2); m.keyUp(bit); run(up || 2); };
  const snap = () => {
    const s = readFloor(m, symbols);
    s.seen = bytes(m, symbols, 'seen'); s.vis = bytes(m, symbols, 'vis');
    for (const n of ['state', 'seed', 'depth', 'hp', 'gold', 'bells', 'score', 'turn', 'stun']) s[n] = g(n);
    return s;
  };
  // Choose a seed on the title screen with the arrow keys.
  const setSeed = want => {
    let guard = 0;
    while (g('seed') !== want) {
      const d = want - g('seed');
      press(d >= 10 ? UP : d <= -10 ? DOWN : d > 0 ? RIGHT : LEFT);
      ok(++guard < 300, 'the seed did not reach ' + want);
    }
  };
  const healthy = () => { eq(m.faultCount, 0, 'CPU faults'); ok(!m.halted, 'program ended unexpectedly'); };
  const pixel = (x, y) => m.mem[VRAM + y * SW + x];
  run(30);
  const t = { m, g, run, press, snap, setSeed, healthy, pixel };
  t.begin = seed => { setSeed(seed); press(A); eq(g('state'), 1, 'playing'); return t; };
  return t;
}

const cellOf = c => c.y * MW + c.x;
const keyFor = (from, to) => (to - from === -MW ? UP : to - from === MW ? DOWN : to - from === -1 ? LEFT : RIGHT);
function firstStep(par, from, goal) {
  let c = goal;
  while (par[c] !== from) c = par[c];
  return c;
}

// The careful bot. It reads the state s and returns the key for one turn.
// It strikes creatures next to it, steps away from a slug on the turns when the slug acts,
// lets hunters come to it, eats bread when it is hurt, and else walks to the goal (the stairs).
function botKey(s, goal, noWait) {
  const me = s.py * MW + s.px, st = s.sty * MW + s.stx;
  const man = c => Math.abs(c.x - s.px) + Math.abs(c.y - s.py);
  const live = s.cr.filter(c => c.hp > 0);
  const active = c => c.kind === MOTH || (c.kind === RAT && s.vis[cellOf(c)]) || c.kind === SLUG || (c.kind === HUSK && c.awake);
  const occ = new Set(live.map(cellOf));
  const adj = live.filter(c => man(c) === 1 && active(c));
  if (s.stun === 0 && s.bells > 0 && s.hp <= 4 && adj.some(c => c.kind !== MOTH)) return A;
  if (adj.length) {
    const slug = adj.find(c => c.kind === SLUG);
    if (slug && s.stun === 0 && s.turn % 2 === 1 && slug.hp > 2) {
      for (const d of [-MW, MW, -1, 1]) {
        const n = me + d, x = n % MW, y = Math.floor(n / MW);
        const safe = !live.some(c => active(c) && c.kind !== MOTH && Math.abs(c.x - x) + Math.abs(c.y - y) <= 1);
        if (s.map[n] === FLOOR && !occ.has(n) && safe) return keyFor(me, n);
      }
    }
    return keyFor(me, cellOf(adj.slice().sort((a, b) => a.hp - b.hp)[0]));
  }
  if (!noWait && s.stun === 0) {
    if (live.some(c => (c.kind === RAT || c.kind === HUSK) && active(c) && man(c) === 2)) return B;
    if (s.turn % 2 === 0 && live.some(c => c.kind === SLUG && man(c) === 2)) return B;
  }
  if (goal === undefined) {
    goal = st;
    if (s.hp <= 8) {
      const r = bfs(s.map, me, c => c === st);
      let best = -1;
      for (let c = 0; c < CELLS; c++) if (s.item[c] === BREAD && r.dist[c] > 0 && (best < 0 || r.dist[c] < r.dist[best])) best = c;
      if (best >= 0) goal = best;
    }
  }
  const husk = new Set();
  for (const c of live) {
    if (c.kind === HUSK && !c.awake) for (let dy = -1; dy <= 1; dy++) for (let dx = -1; dx <= 1; dx++) husk.add((c.y + dy) * MW + c.x + dx);
  }
  const notStairs = c => c === st && goal !== st;
  for (const blocked of [c => husk.has(c) || notStairs(c), notStairs]) {
    const r = bfs(s.map, me, blocked);
    if (r.dist[goal] > 0) return keyFor(me, firstStep(r.par, me, goal));
  }
  return B;
}

// Check one turn against the rules. a is the state before the key, b the state after it.
function checkTurn(a, b, key) {
  ok(b.turn === a.turn || b.turn === a.turn + 1, 'one key press is at most one turn');
  eq(b.score, b.depth + b.gold, 'score is depth plus gold');
  if (b.depth !== a.depth || b.state === 3) return;
  const me = b.py * MW + b.px, was = a.py * MW + a.px;
  ok(Math.abs(b.px - a.px) + Math.abs(b.py - a.py) <= 1, 'the player moves at most one cell');
  ok(b.map[me] !== WALL, 'the player is not inside a wall');
  eq(b.map, a.map, 'the map does not change during a floor');
  if (b.turn === a.turn) {
    eq([b.cr, b.hp, b.px, b.py, b.gold], [a.cr, a.hp, a.px, a.py, a.gold], 'nothing changes without a turn');
    return;
  }
  // Items.
  let heal = 0;
  if (me !== was && a.item[me] === GOLD) { eq(b.gold, a.gold + a.depth, 'gold is worth the floor number'); seenRule.goldTaken++; }
  else eq(b.gold, a.gold, 'gold changes only on a gold cell');
  if (me !== was && a.item[me] === BREAD) {
    if (a.hp < 12) { heal = Math.min(12, a.hp + 4) - a.hp; eq(b.item[me], 0, 'eaten bread is gone'); seenRule.breadEaten++; }
    else eq(b.item[me], BREAD, 'bread stays when the player is not hurt');
  }
  if (me !== was && a.item[me] === FLARE) ok(b.seen.every(v => v === 1), 'a flare shows every cell');
  // Fog of war.
  ok(b.vis[me] === 1 && b.seen[me] === 1, 'the player sees the own cell');
  for (let c = 0; c < CELLS; c++) {
    if (b.vis[c]) {
      ok(b.seen[c], 'a cell in view is marked as seen');
      const dx = c % MW - b.px, dy = Math.floor(c / MW) - b.py;
      if (b.map[c] !== WALL) ok(dx * dx + dy * dy <= 40, 'a floor cell in view is within the sight radius');
      else ok(Math.abs(dx) <= 7 && Math.abs(dy) <= 7, 'a wall in view is near the player');
    }
    if (a.seen[c]) ok(b.seen[c], 'a seen cell stays seen');
  }
  // Creatures.
  let maxLoss = 0;
  const cells = new Set();
  b.cr.forEach((c, i) => {
    const o = a.cr[i];
    eq(c.kind, o.kind, 'a creature keeps its kind');
    if (c.hp <= 0) { if (o.hp > 0) seenRule.kills++; eq([c.x, c.y], [o.x, o.y], 'a destroyed creature does not move'); return; }
    const cell = cellOf(c), from = cellOf(o);
    ok(!cells.has(cell) && cell !== me, 'one creature or the player per cell');
    cells.add(cell);
    eq(b.map[cell], FLOOR, 'a creature stands on plain floor');
    eq(b.occ[cell], i + 1, 'occ[] holds the creature');
    const step = Math.abs(c.x - o.x) + Math.abs(c.y - o.y);
    ok(step <= 1, 'a creature moves at most one cell per turn');
    const dNew = Math.abs(c.x - b.px) + Math.abs(c.y - b.py), dOld = Math.abs(o.x - b.px) + Math.abs(o.y - b.py);
    if (c.hp < o.hp) { eq(o.hp - c.hp, 2, 'a strike takes 2 HP'); eq(key, keyFor(was, from), 'a strike needs a step into the creature'); seenRule.hits++; }
    if (a.stun > 0) { eq(step, 0, 'a stunned creature does not move'); return; }
    if (dNew === 1 && step === 0) maxLoss += DMG[c.kind];
    if (c.kind === MOTH) {
      if (step) { seenRule.mothMoves++; seenRule.mothDirs.add(cell - from); if (dNew > dOld) seenRule.mothAway++; }
    } else if (c.kind === RAT) {
      if (!b.vis[from]) { eq(step, 0, 'a rat out of view stands still'); seenRule.ratStill++; }
      else if (step) { eq(dNew, dOld - 1, 'a rat in view steps toward the player'); seenRule.ratMoves++; }
    } else if (c.kind === SLUG) {
      if (b.turn % 2 === 1) { eq(step, 0, 'a slug stands still on odd turns'); seenRule.slugRests++; }
      else if (step) { eq(dNew, dOld - 1, 'a slug steps toward the player'); seenRule.slugMoves++; }
    } else if (!o.awake) {
      eq(step, 0, 'a sleeping husk does not move');
      const near = Math.abs(o.x - b.px) <= 1 && Math.abs(o.y - b.py) <= 1;
      eq(c.awake, near || c.hp < o.hp ? 1 : 0, 'a husk wakes exactly when the player is next to it or strikes it');
      if (c.awake) seenRule.huskWakes++; else seenRule.huskSleeps++;
    } else if (step) { eq(dNew, dOld - 1, 'a woken husk steps toward the player'); seenRule.huskMoves++; }
  });
  ok(b.hp <= a.hp + heal && b.hp >= a.hp + heal - maxLoss, 'HP changes only by bread and by creatures next to the player');
  if (a.stun > 0) { eq(b.stun, a.stun - 1, 'stun counts down'); eq(b.hp, a.hp + heal, 'stunned creatures do not attack'); }
}

// Compare the screen with the fog arrays. Each map cell is 8 x 8 pixels below the top text row.
function checkScreen(t, s) {
  let dim = 0, dark = 0;
  for (let c = 0; c < CELLS; c++) {
    const x = (c % MW) * 8, y = 8 + Math.floor(c / MW) * 8;
    const base = t.pixel(x, y);          // no picture covers the top left pixel of a cell
    let plain = true;
    for (let j = 0; j < 8; j++) for (let i = 0; i < 8; i++) if (t.pixel(x + i, y + j) !== base) plain = false;
    const live = s.occ[c] && s.cr[s.occ[c] - 1].hp > 0;
    if (!s.seen[c]) { ok(base === BLACK && plain, 'a cell that was never seen is black'); dark++; continue; }
    if (s.vis[c]) {
      eq(base, s.map[c] === WALL ? LIGHT_GRAY : BROWN, 'a cell in view is bright');
      if (live || s.item[c] || c === s.py * MW + s.px) ok(!plain, 'a thing in view is drawn');
    } else {
      eq(base, s.map[c] === WALL ? DARK_GRAY : DARK_BLUE, 'a seen cell out of view is dim');
      if (s.map[c] === FLOOR && !s.item[c]) ok(plain, 'a creature out of view is not drawn');
      dim++;
    }
  }
  return { dim, dark };
}

// Play one game with the bot until stop(s) is true or the game ends. Checks every turn.
// Returns the last state and the keys that were pressed.
function botGame(t, opts) {
  opts = opts || {};
  let s = t.snap(), waits = 0, floorsChecked = 0;
  const keys = [];
  // On the first state of a floor, compare the floor with the generator program.
  const checkFloor = s => {
    if (s.state !== 1 || s.depth === t.depthChecked) return;
    t.depthChecked = s.depth;
    const f = floors().get(s.seed + ':' + s.depth);
    if (!f) return;
    for (const k of Object.keys(f)) eq(s[k], f[k], 'floor ' + s.depth + ' of seed ' + s.seed + ' equals the generator program: ' + k);
    floorsChecked++;
  };
  checkFloor(s);
  for (let n = 0; n < 4000 && s.state === 1 && !(opts.stop && opts.stop(s)); n++) {
    const key = botKey(s, opts.goal ? opts.goal(s) : undefined, waits >= 2);
    waits = key === B ? waits + 1 : 0;
    t.press(key);
    keys.push(key);
    const b = t.snap();
    checkTurn(s, b, key);
    checkFloor(b);
    if (opts.screen && b.state === 1) checkScreen(t, b);
    s = b;
  }
  t.healthy();
  return { s, keys, floorsChecked };
}

// ---- tests ---------------------------------------------------------------------------

test('title screen waits; the arrow keys choose the seed; Z starts floor 1', () => {
  const t = start();
  eq(t.g('state'), 0);
  eq(t.g('seed'), 1);
  t.run(300);
  eq(t.g('state'), 0);
  t.press(RIGHT); eq(t.g('seed'), 2);
  t.press(UP); eq(t.g('seed'), 12);
  t.press(LEFT); eq(t.g('seed'), 11);
  t.press(DOWN); eq(t.g('seed'), 1);
  t.press(LEFT); t.press(LEFT); eq(t.g('seed'), 999, 'the seed wraps around below 0');
  t.press(RIGHT); eq(t.g('seed'), 0);
  t.press(RIGHT, 60, 2);
  ok(t.g('seed') >= 8, 'a held arrow repeats');
  t.setSeed(17);
  t.press(A);
  const s = t.snap();
  eq([s.state, s.seed, s.depth, s.hp, s.gold, s.bells, s.score, s.turn], [1, 17, 1, 12, 0, 0, 1, 0]);
  eq(s.map[s.py * MW + s.px], FLOOR, 'the player starts on a floor cell');
  // The seed number is drawn in the top row, right of the word SEED.
  const seedPixels = u => { let p = ''; for (let y = 0; y < 8; y++) for (let x = 30; x < 48; x++) p += u.pixel(x, y) ? '#' : '.'; return p; };
  ok(seedPixels(t).split('#').length > 15, 'the seed is written in the top row during play');
  eq(seedPixels(start().begin(17)), seedPixels(t), 'the same seed is drawn the same way');
  ok(seedPixels(start().begin(18)) !== seedPixels(t), 'another seed is drawn differently');
  t.healthy();
});

test('X on the title screen returns to the OS', () => {
  const t = start();
  t.press(B);
  t.run(5);
  ok(t.m.halted, 'program should have ended');
  eq(t.m.faultCount, 0);
});

test('over 400 seeds the stairs can be reached on floors 1 to 5 (flood fill of the map in memory)', () => {
  const all = floors();
  eq(all.size, SEEDS * 5);
  const kinds = [0, 0, 0, 0], items = [0, 0, 0, 0, 0];
  const distinct = new Set();
  for (const [key, f] of all) {
    const depth = +key.split(':')[1];
    const start = f.py * MW + f.px, stairs = f.sty * MW + f.stx;
    for (let c = 0; c < CELLS; c++) {
      ok(f.map[c] <= STAIRS, key + ': map values');
      const x = c % MW, y = Math.floor(c / MW);
      if (x === 0 || y === 0 || x === MW - 1 || y === MH - 1) eq(f.map[c], WALL, key + ': the border is wall');
      eq(f.map[c] === STAIRS, c === stairs, key + ': exactly one stairs cell, at (stx, sty)');
    }
    eq(f.map[start], FLOOR, key + ': the player starts on floor');
    // The search may not walk over the stairs, so this also shows that the stairs block no other cell.
    const r = bfs(f.map, start, c => c === stairs);
    ok([-MW, MW, -1, 1].some(d => r.dist[stairs + d] >= 0), key + ': the stairs can be reached from the start');
    for (let c = 0; c < CELLS; c++) {
      if (f.map[c] === FLOOR) ok(r.dist[c] >= 0, key + ': every floor cell can be reached from the start');
      if (f.item[c]) { eq(f.map[c], FLOOR, key + ': items lie on plain floor'); ok(c !== start, key + ': no item on the start cell'); items[f.item[c]]++; }
    }
    eq(f.ncr, 2 + depth, key + ': number of creatures');
    f.cr.forEach((c, i) => {
      ok(c.kind >= 0 && c.kind <= 3, key + ': creature kind');
      eq(f.map[cellOf(c)], FLOOR, key + ': creatures stand on plain floor');
      eq(f.occ[cellOf(c)], i + 1, key + ': occ[] matches the creature list');
      ok(Math.abs(c.x - f.px) + Math.abs(c.y - f.py) >= 6, key + ': no creature starts near the player');
      kinds[c.kind]++;
    });
    distinct.add(f.map.join(''));
  }
  ok(kinds.every(n => n > 200), 'all four kinds of creature appear: ' + kinds);
  ok(items.slice(1).every(n => n > 200), 'all four kinds of item appear: ' + items);
  ok(distinct.size > SEEDS * 5 - 5, 'the floors differ: ' + distinct.size + ' different maps');
});

test('a floor depends only on the seed and the floor number, not on the floors made before', () => {
  const other = generate(29, 20, 5, 1);      // the same floors in the opposite order
  eq(other.size, 50);
  for (const [key, f] of other) eq(f, floors().get(key), 'floor ' + key);
});

test('nothing moves until the player acts; a bump into a wall and Z without a bell use no turn', () => {
  // Pick a seed whose floor 1 has a moth and a wall next to the start cell.
  let seed = -1, wallKey = -1;
  for (let s = 0; s < SEEDS && seed < 0; s++) {
    const f = floors().get(s + ':1'), c = f.py * MW + f.px;
    const d = [-MW, MW, -1, 1].find(d => f.map[c + d] === WALL);
    if (d !== undefined && f.cr.some(c => c.kind === MOTH)) { seed = s; wallKey = keyFor(c, c + d); }
  }
  ok(seed >= 0, 'found a seed');
  const t = start().begin(seed);
  const s0 = t.snap();
  t.run(600);
  eq(t.snap(), s0, 'no change in 600 idle frames');
  t.press(wallKey);
  eq(t.snap(), s0, 'a step into a wall changes nothing');
  t.press(A);
  eq(t.snap(), s0, 'Z without a bell changes nothing');
  t.press(ENTER);
  eq(t.snap(), s0, 'Enter changes nothing');
  let s = s0, moves = 0;
  for (let i = 1; i <= 12; i++) {
    t.press(B);
    const b = t.snap();
    eq(b.turn, i, 'X waits one turn');
    eq([b.px, b.py], [s0.px, s0.py], 'the player stays');
    checkTurn(s, b, B);
    if (JSON.stringify(b.cr) !== JSON.stringify(s.cr)) moves++;
    s = b;
  }
  ok(moves >= 3, 'creatures moved while the player waited: ' + moves + ' of 12 turns');
  t.run(300);
  eq(t.snap(), s, 'again no change without a key');
  t.healthy();
});

test('fog of war: unseen cells are black, cells in view are bright, cells seen before are dim', () => {
  const t = start().begin(4);
  const s0 = t.snap();
  const first = checkScreen(t, s0);
  ok(first.dark > 250, 'most of the floor is hidden at the start');
  eq(s0.seen, s0.vis, 'at the start the player has seen only what is in view');
  // Walk toward the stairs and stop next to them. The screen is checked after every turn.
  const r = botGame(t, { screen: true, stop: s => Math.abs(s.px - s.stx) + Math.abs(s.py - s.sty) <= 1 });
  eq(r.s.depth, 1);
  const last = checkScreen(t, r.s);
  ok(last.dim > 20, 'cells seen before and now out of view are drawn dim: ' + last.dim);
  ok(last.dark > 50 && last.dark < first.dark, 'unseen cells are still hidden: ' + last.dark);
});

test('items: gold scores the floor number, a flare shows the floor, bread waits for a hurt player, a bell stuns for 5 turns', () => {
  // Pick a seed whose floor 1 has a flare and a bell.
  let seed = -1;
  for (let s = 0; s < SEEDS && seed < 0; s++) {
    const f = floors().get(s + ':1');
    if (f.item.includes(FLARE) && f.item.includes(BELL)) seed = s;
  }
  ok(seed >= 0, 'found a seed');
  const t = start().begin(seed);
  const walkTo = kind => {
    const cell = t.snap().item.indexOf(kind);
    ok(cell >= 0, 'item ' + kind + ' is on the floor');
    const r = botGame(t, { goal: () => cell, stop: s => s.py * MW + s.px === cell });
    eq(r.s.py * MW + r.s.px, cell, 'the bot reached item ' + kind);
    return r.s;
  };
  let s = walkTo(GOLD);
  eq([s.gold, s.score], [1, 2], 'gold on floor 1 is worth 1');
  s = walkTo(FLARE);
  ok(s.seen.every(v => v === 1), 'the flare marks every cell as seen');
  eq(checkScreen(t, s).dark, 0, 'the whole map is drawn');
  if (s.hp === 12) {
    s = walkTo(BREAD);
    if (s.hp === 12) eq(s.item[s.py * MW + s.px], BREAD, 'bread stays when HP is full');
  }
  s = walkTo(BELL);
  eq(s.bells, 1);
  eq(s.item[s.py * MW + s.px], 0, 'the bell was taken');
  const tones = t.m.tones.length;
  t.press(A);
  let b = t.snap();
  eq([b.bells, b.turn, b.stun], [0, s.turn + 1, 4], 'the ring uses the bell and one turn; 4 more stunned turns follow');
  ok(t.m.tones.slice(tones).some(x => x.freq === 1320), 'the bell sounds');
  eq(b.cr, s.cr, 'no creature acts in the turn of the ring');
  for (let i = 3; i >= 0; i--) {
    t.press(B);
    const c = t.snap();
    checkTurn(b, c, B);
    eq(c.stun, i);
    eq([c.cr, c.hp], [s.cr, s.hp], 'creatures stand still and do not attack while stunned');
    b = c;
  }
  t.healthy();
});

test('the same seed and the same keys give the same game at any key speed; another seed differs', () => {
  const t1 = start().begin(11);
  const r = botGame(t1, { stop: s => s.turn >= 220 });
  ok(r.keys.length >= 150, 'the recorded game is long enough');
  const replay = (seed, down, up, idle) => {
    const t = start().begin(seed);
    t.run(idle);
    for (const k of r.keys) t.press(k, down, up);
    t.healthy();
    return t.snap();
  };
  const s2 = replay(11, 2, 2, 0);
  const s3 = replay(11, 3, 9, 137);          // slower presses and a late start
  eq(s2, r.s, 'replay 1: map, creatures, items, HP, gold and score are equal');
  eq(s3, r.s, 'replay 2 with other timing is equal');
  ok(r.s.depth >= 2 && r.s.turn >= 150, 'the replay covered more than one floor');
  const s4 = replay(12, 2, 2, 0);
  ok(JSON.stringify(s4.map) !== JSON.stringify(r.s.map) || s4.depth !== r.s.depth, 'seed 12 gives another game');
});

test('the bot descends at least 3 floors on seeds 5, 6 and 10, and every floor equals the generator program', () => {
  for (const seed of [5, 6, 10]) {
    const t = start().begin(seed);
    const r = botGame(t, { stop: s => s.depth >= 4 });
    eq(r.s.state, 1, 'seed ' + seed + ': the player is alive');
    eq(r.s.depth, 4, 'seed ' + seed + ': the bot went down 3 floors');
    eq(r.floorsChecked, 4, 'seed ' + seed + ': floors 1 to 4 were compared');
    ok(r.s.score >= 4, 'score counts the depth');
  }
});

test('win: the bot goes down all 8 floors of seed 4 and lights the hearth; Z returns to the title', () => {
  const t = start().begin(4);
  let before = null;
  const r = botGame(t, { stop: s => { before = s; return false; } });
  eq(r.s.state, 3, 'won (depth ' + r.s.depth + ', HP ' + r.s.hp + ')');
  eq(r.s.depth, 8);
  eq(r.floorsChecked, 5, 'floors 1 to 5 were compared with the generator program');
  eq([r.s.px, r.s.py], [r.s.stx, r.s.sty], 'the player stands on the hearth');
  eq(r.s.gold, before.gold + 20, 'the hearth gives 20 gold');
  eq(r.s.score, 8 + r.s.gold, 'score is depth plus gold');
  ok(r.s.hp > 0, 'alive');
  ok(t.m.tones.some(x => x.freq === 1047), 'win tone played');
  eq([t.pixel(18, 38), t.pixel(21, 41)], [LIGHT_GRAY, DARK_BLUE], 'the result panel is drawn');
  for (const k of [UP, LEFT, B, ENTER]) t.press(k);
  t.run(200);
  eq(t.snap(), r.s, 'the win screen waits');
  t.press(A);
  eq(t.g('state'), 0, 'Z goes back to the title');
  eq(t.g('seed'), 4, 'the seed is kept');
  t.healthy();
});

test('one life: at 0 HP the game is over, the result is shown, and Z returns to the title', () => {
  // A reckless player: walk to the nearest creature that hunts and wait next to it.
  const t = start().begin(3);
  let s = t.snap();
  for (let n = 0; n < 1500 && s.state === 1; n++) {
    const me = s.py * MW + s.px, st = s.sty * MW + s.stx;
    const r = bfs(s.map, me, c => c === st);
    const foes = s.cr.filter(c => c.hp > 0 && c.kind !== MOTH && r.dist[cellOf(c)] > 0).sort((a, b) => r.dist[cellOf(a)] - r.dist[cellOf(b)]);
    const key = foes.length && r.dist[cellOf(foes[0])] > 1 ? keyFor(me, firstStep(r.par, me, cellOf(foes[0]))) : B;
    t.press(key);
    const b = t.snap();
    checkTurn(s, b, key);
    s = b;
  }
  eq(s.state, 2, 'the game is over');
  eq(s.hp, 0);
  eq(s.score, s.depth + s.gold);
  ok(t.m.tones.some(x => x.freq === 80), 'lose tone played');
  eq([t.pixel(18, 38), t.pixel(21, 41)], [LIGHT_GRAY, DARK_BLUE], 'the result panel is drawn');
  for (const k of [UP, DOWN, LEFT, RIGHT, B, ENTER]) t.press(k);
  t.run(300);
  eq(t.snap(), s, 'no second life: the keys of the game do nothing now');
  t.press(A);
  eq(t.g('state'), 0, 'Z goes back to the title');
  t.press(A);
  const n = t.snap();
  eq([n.state, n.seed, n.depth, n.hp, n.gold, n.bells, n.turn, n.stun], [1, 3, 1, 12, 0, 0, 0, 0], 'a new game starts fresh');
  const f = floors().get('3:1');
  eq([n.map, n.item, n.cr], [f.map, f.item, f.cr], 'the same seed gives the same first floor again');
  t.healthy();
});

test('a husk sleeps until the player is next to it, then it follows the player', () => {
  // Pick a seed whose floor 1 has a husk far from the start.
  let seed = -1;
  for (let s = 0; s < SEEDS && seed < 0; s++) {
    const f = floors().get(s + ':1');
    const r = bfs(f.map, f.py * MW + f.px, c => c === f.sty * MW + f.stx);
    if (f.cr.filter(c => c.kind === HUSK).length === 1 && f.cr.every(c => c.kind === HUSK || c.kind === MOTH) && f.cr.some(c => c.kind === HUSK && r.dist[cellOf(c)] >= 12)) seed = s;
  }
  ok(seed >= 0, 'found a seed');
  const t = start().begin(seed);
  const s0 = t.snap();
  const home = s0.py * MW + s0.px;
  const i = s0.cr.findIndex(c => c.kind === HUSK);
  const lair = cellOf(s0.cr[i]);
  const r = botGame(t, { goal: () => lair, stop: s => s.cr[i].awake === 1 });
  eq(r.s.cr[i].awake, 1, 'the husk woke up');
  eq(cellOf(r.s.cr[i]), lair, 'the husk did not move before it woke');
  ok(Math.abs(r.s.px - r.s.cr[i].x) <= 1 && Math.abs(r.s.py - r.s.cr[i].y) <= 1, 'the player is next to the husk');
  // Walk back to the start cell. The husk must follow.
  const movesBefore = seenRule.huskMoves;
  let s = r.s;
  for (let n = 0; n < 40 && s.state === 1 && s.py * MW + s.px !== home; n++) {
    const me = s.py * MW + s.px;
    const path = bfs(s.map, me, c => c === s.sty * MW + s.stx || (s.occ[c] && s.cr[s.occ[c] - 1].hp > 0));
    if (path.dist[home] < 0) break;
    const key = keyFor(me, firstStep(path.par, me, home));
    t.press(key);
    const b = t.snap();
    checkTurn(s, b, key);
    s = b;
  }
  ok(seenRule.huskMoves - movesBefore >= 8, 'the husk followed the player: ' + (seenRule.huskMoves - movesBefore) + ' steps');
  ok(Math.abs(s.cr[i].x - s.px) + Math.abs(s.cr[i].y - s.py) <= 3, 'the husk is still close to the player');
  t.healthy();
});

test('each creature rule and each item rule was seen at work in the bot games', () => {
  const r = seenRule;
  if (process.env.EMBERDEEP_STATS) console.log(JSON.stringify(r, (k, v) => (v instanceof Set ? [...v] : v)), frames, peak, peakPlay);
  ok(r.mothMoves >= 50 && r.mothDirs.size === 4 && r.mothAway >= 10, 'moths moved in all 4 directions, also away from the player');
  ok(r.ratStill >= 50 && r.ratMoves >= 10, 'rats stood still out of view and hunted in view: ' + r.ratStill + ', ' + r.ratMoves);
  ok(r.slugRests >= 50 && r.slugMoves >= 20, 'slugs rested on odd turns and moved on even turns: ' + r.slugRests + ', ' + r.slugMoves);
  ok(r.huskSleeps >= 50 && r.huskWakes >= 3 && r.huskMoves >= 8, 'husks slept, woke and hunted: ' + r.huskSleeps + ', ' + r.huskWakes + ', ' + r.huskMoves);
  ok(r.goldTaken >= 5 && r.breadEaten >= 2, 'gold and bread were used: ' + r.goldTaken + ', ' + r.breadEaten);
  ok(r.hits >= 20 && r.kills >= 10, 'the player struck and destroyed creatures: ' + r.hits + ', ' + r.kills);
});

test('no frame used more than 500,000 instructions and the tests ran at least 6,000 frames', () => {
  ok(peak > 0 && peak < 500000, 'peak instructions in one frame: ' + peak);
  ok(peakPlay > 0 && peakPlay < 300000, 'peak instructions in one frame during play: ' + peakPlay);
  ok(frames >= 6000, 'only ' + frames + ' frames');
});
