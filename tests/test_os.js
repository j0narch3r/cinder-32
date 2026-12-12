// Operating system tests. The real kernel boots on the emulator and is driven with keystrokes.
const fs = require('fs');
const path = require('path');
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

const frames = (m, n) => { for (let i = 0; i < n; i++) m.frame(); };
const typeLine = (m, s, n) => { m.type(s + '\n'); frames(m, n || 40); };
// Console text printed since the mark.
const since = (m, mark) => m.serial.slice(mark);
const healthy = m => { eq(m.faultCount, 0, 'CPU faults'); ok(!m.halted, 'CPU halted'); };

// Boot a store that holds small test programs given as Tally source.
function bootWith(sources) {
  const programs = Object.keys(sources).map(name => ({ name, about: 'test', bytes: M.buildProgram('include "lib.tl";\n' + sources[name], name + '.tl').bytes }));
  const m = M.boot(programs, 0);
  frames(m, 20);
  return m;
}

test('boots to the shell prompt', () => {
  const m = M.bootShell();
  frames(m, 30);
  healthy(m);
  ok(m.serial.startsWith('HEARTH 1.0 on CINDER-32\n'), 'banner: ' + JSON.stringify(m.serial));
  ok(m.serial.endsWith('> '), 'prompt');
  ok(m.waiting, 'the shell waits for the timer when idle');
});

test('the kernel draws the banner into video memory', () => {
  const m = M.bootShell();
  frames(m, 30);
  // First text row: 'H' is 5 pixels wide with full left and right columns and a bar in row 3.
  const px = (x, y) => m.mem[M.C.VRAM + y * 240 + x];
  for (let y = 0; y < 7; y++) { ok(px(0, y) !== 0, 'left column of H'); ok(px(4, y) !== 0, 'right column of H'); }
  ok(px(2, 3) !== 0 && px(2, 0) === 0, 'bar of H');
});

test('list shows every program in the store', () => {
  const m = M.bootShell();
  frames(m, 30);
  const mark = m.serial.length;
  typeLine(m, 'list', 60);
  const out = since(m, mark);
  const names = M.shippedPrograms().map(p => p.name);
  ok(names.includes('hello'), 'hello is shipped');
  for (const n of names) ok(out.includes('  ' + n), 'list shows ' + n + ': ' + JSON.stringify(out));
  ok(out.endsWith('> '), 'prompt after list');
  healthy(m);
});

test('list keeps a space between each name and its size, also for an 11 character name', () => {
  const m = bootWith({ ab: 'func main() { return 0; }', abcdefghijk: 'func main() { return 0; }' });
  const mark = m.serial.length;
  typeLine(m, 'list', 60);
  const out = since(m, mark);
  ok(/\n  ab {10}\d+ bytes\n/.test(out), 'short name is padded to column 14: ' + JSON.stringify(out));
  ok(/\n  abcdefghijk \d+ bytes\n/.test(out), 'long name is followed by one space: ' + JSON.stringify(out));
  // The last letter of the long name is still on the screen (the size used to be drawn over it).
  const row = out.slice(0, out.indexOf('abcdefghijk')).split('\n').length - 1 + m.serial.slice(0, mark).split('\n').length - 1;
  let lit = 0;
  for (let y = 0; y < 8; y++) for (let x = 0; x < 6; x++) if (m.mem[M.C.VRAM + (row * 8 + y) * M.C.SCREEN_W + 12 * 6 + x]) lit++;
  ok(lit > 0, 'the cell of the last name letter holds pixels');
  for (let y = 0; y < 8; y++) for (let x = 0; x < 6; x++) eq(m.mem[M.C.VRAM + (row * 8 + y) * M.C.SCREEN_W + 13 * 6 + x], 0, 'the cell after the name is empty');
  healthy(m);
});

test('run hello prints its output and returns to the shell', () => {
  const m = M.bootShell();
  frames(m, 30);
  const mark = m.serial.length;
  typeLine(m, 'run hello', 60);
  eq(since(m, mark), 'run hello\nHello from Tally on CINDER-32.\n1 squared is 1\n2 squared is 4\n3 squared is 9\n4 squared is 16\n5 squared is 25\n> ');
  ok(m.tones.some(t => t.freq === 660), 'hello played a tone through the sound device');
  healthy(m);
});

test('a program name alone also runs it, and the shell keeps working', () => {
  const m = M.bootShell();
  frames(m, 30);
  typeLine(m, 'hello', 60);
  typeLine(m, 'hello', 60);
  eq(m.serial.split('5 squared is 25').length - 1, 2);
  healthy(m);
});

test('help, about, time, cls and an unknown command', () => {
  const m = M.bootShell();
  frames(m, 30);
  let mark = m.serial.length;
  typeLine(m, 'help', 80);
  ok(since(m, mark).includes('run NAME'), 'help text');
  mark = m.serial.length;
  typeLine(m, 'frobnicate');
  ok(since(m, mark).includes('Unknown: frobnicate'), 'unknown command');
  mark = m.serial.length;
  frames(m, 120);
  typeLine(m, 'time');
  ok(/\n[0-9]+ seconds\n/.test(since(m, mark)), 'time prints seconds');
  typeLine(m, 'about', 80);
  typeLine(m, 'cls');
  // After cls only the prompt is on the screen: row 2 and below are empty.
  let lit = 0;
  for (let i = 240 * 8; i < 240 * 160; i++) if (m.mem[M.C.VRAM + i]) lit++;
  eq(lit, 0, 'pixels below the first text row after cls');
  healthy(m);
});

test('backspace edits the command line', () => {
  const m = M.bootShell();
  frames(m, 30);
  const mark = m.serial.length;
  m.type('hellp'); m.pushChar(8); m.type('o\n');
  frames(m, 60);
  ok(since(m, mark).includes('5 squared is 25'), 'corrected command ran');
});

test('the down key picks a program and Enter runs it', () => {
  const m = M.bootShell();
  frames(m, 30);
  const mark = m.serial.length;
  m.pushChar(18); frames(m, 5);
  ok(since(m, mark).endsWith('run ' + M.shippedPrograms()[0].name), 'command line shows run NAME');
  m.pushChar(10); frames(m, 300);
  ok(since(m, mark).length > 20, 'program started');
  eq(m.faultCount, 0);
});

test('the console scrolls when the screen is full', () => {
  const m = bootWith({ many: 'func main() { var i; for (i = 0; i < 50; i++) { putn(i); putc(10); } }' });
  typeLine(m, 'many', 60);
  ok(m.serial.includes('\n49\n> '), 'all lines printed');
  healthy(m);
});

test('exit(code) ends a program from a nested call', () => {
  const m = bootWith({ ex: 'func deep(n) { if (n == 0) exit(3); deep(n - 1); puts("no"); } func main() { puts("a\\n"); deep(5); puts("no"); }' });
  const sp = m.r[14];
  typeLine(m, 'ex');
  ok(m.serial.endsWith('ex\na\n> '), JSON.stringify(m.serial));
  eq(m.r[14], sp, 'kernel stack pointer is restored');
  healthy(m);
});

test('holding Esc stops a running program', () => {
  const m = bootWith({ spin: 'func main() { cls(3); while (1) { frame(); } }' });
  m.type('spin\n'); frames(m, 30);
  eq(m.peek32(M.buildKernel().symbols.g_cur_prog), 1, 'cur_prog while running');
  ok(!m.serial.endsWith('> '), 'still running');
  m.keyDown(7); frames(m, 3); m.keyUp(7); frames(m, 30);
  ok(m.serial.endsWith('Stopped with Esc.\n> '), JSON.stringify(m.serial));
  eq(m.peek32(M.buildKernel().symbols.g_cur_prog), 0, 'cur_prog in the shell');
  healthy(m);
});

test('Esc also stops a program that never waits', () => {
  const m = bootWith({ busy: 'func main() { while (1) { } }' });
  m.type('busy\n'); frames(m, 5);
  m.keyDown(7); for (let i = 0; i < 5; i++) { m.tick(); m.run(20000); } m.keyUp(7); frames(m, 30);
  ok(m.serial.endsWith('Stopped with Esc.\n> '), JSON.stringify(m.serial));
});

test('a CPU fault in a program returns to the shell', () => {
  const m = bootWith({
    div: 'func main() { var d = 0; puts("x\\n"); putn(1 / d); puts("no"); }',
    rom: 'func main() { poke(0x10000, 1); puts("no"); }',
    ok: 'func main() { puts("fine\\n"); }',
  });
  typeLine(m, 'div');
  ok(m.serial.endsWith('Stopped by CPU fault 2.\n> '), JSON.stringify(m.serial));
  typeLine(m, 'rom');
  ok(m.serial.endsWith('Stopped by CPU fault 4.\n> '), 'write to the program store faults: ' + JSON.stringify(m.serial));
  typeLine(m, 'ok');
  ok(m.serial.endsWith('fine\n> '), 'the shell still works after faults');
  eq(m.faultCount, 2);
  ok(!m.halted);
});

test('graphics, input, timer, sound and random system calls', () => {
  const m = bootWith({
    g: `func main() {
      var a; var i; var bad = 0;
      cls(1);
      rect(10, 10, 4, 3, 7);
      pset(100, 50, 9);
      putn(pget(10, 10)); putc(32); putn(pget(13, 12)); putc(32); putn(pget(14, 12)); putc(32); putn(pget(100, 50)); putc(10);
      rect(-5, -5, 10, 10, 4); rect(235, 155, 50, 50, 5); pset(-1, 0, 9); pset(240, 0, 9); pset(0, 160, 9);
      putn(pget(0, 0)); putc(32); putn(pget(239, 159)); putc(32); putn(pget(5, 5)); putc(10);
      putn(text(20, 100, "AB", 15)); putc(32); putn(num(20, 110, -42, 15)); putc(10);
      for (i = 0; i < 200; i++) { a = rand(6); if (a < 0 || a > 5) bad = 1; }
      putn(bad); putc(10);
      a = frame(); i = frame(); putn(i - a); putc(10);
      tone(440, 50);
      while (getc() == 0) frame();
      putn(keys()); putc(10);
    }`,
  });
  m.type('g\n'); frames(m, 30);
  m.keyDown(4); m.keyDown(0); m.pushChar(122); frames(m, 30);
  const out = m.serial.slice(m.serial.lastIndexOf('> g\n') + 4);
  eq(out, '7 7 1 9\n4 5 1\n32 38\n0\n1\n17\n> ');
  ok(m.tones.some(t => t.freq === 440 && t.ms === 50), 'tone reached the sound device');
  eq(m.faultCount, 0);
});

test('every shipped program starts from the shell, and Esc or its own end returns to the prompt', () => {
  const list = M.shippedPrograms();
  const m = M.bootShell();
  frames(m, 30);
  list.forEach((p, i) => {
    m.type('run ' + p.name + '\n');
    frames(m, 5);
    const started = m.serial.endsWith('> ') || m.peek32(M.buildKernel().symbols.g_cur_prog) === i + 1;
    ok(started, p.name + ' did not start');
    frames(m, 300);
    m.keyDown(7); frames(m, 3); m.keyUp(7); frames(m, 30);
    ok(m.serial.endsWith('> '), p.name + ' did not return to the prompt: ' + JSON.stringify(m.serial.slice(-60)));
    eq(m.peek32(M.buildKernel().symbols.g_cur_prog), 0, 'cur_prog after ' + p.name);
    eq(m.faultCount, 0, 'CPU faults in ' + p.name);
    ok(!m.halted, 'CPU halted in ' + p.name);
  });
});

test('batch mode runs one program and halts', () => {
  const r = M.runSource('include "lib.tl"; func main() { puts("batch\\n"); return 7; }');
  eq(r.output, 'batch\n');
  ok(r.exited, 'halted after the program');
});

test('the shipped binaries match a fresh build from source', () => {
  const dist = path.join(M.ROOT, 'dist');
  const same = (a, b) => Buffer.compare(Buffer.from(a), Buffer.from(b)) === 0;
  ok(same(fs.readFileSync(path.join(dist, 'kernel.bin')), M.buildKernel().bytes), 'dist/kernel.bin is stale, run node build.js');
  ok(same(fs.readFileSync(path.join(dist, 'store.bin')), M.makeStore(M.shippedPrograms(), 0)), 'dist/store.bin is stale, run node build.js');
  const image = fs.readFileSync(path.join(dist, 'image.js'), 'utf8');
  ok(image.includes(Buffer.from(M.buildKernel().bytes).toString('base64')), 'dist/image.js holds the same kernel');
  ok(image.includes(Buffer.from(M.makeStore(M.shippedPrograms(), 0)).toString('base64')), 'dist/image.js holds the same store');
});

test('the build refuses a set of programs that does not fit in the program store', () => {
  const big = { name: 'big', about: '', bytes: new Uint8Array(0x30000 - 16 - 32 - 4) };   // header, one entry, about text
  eq(M.makeStore([big], 0).length, 0x30000, 'a store that fills the region exactly is accepted');
  let msg = '';
  try { M.makeStore([big, { name: 'one', about: '', bytes: new Uint8Array(4) }], 0); } catch (e) { msg = e.message; }
  eq(msg, 'program store is full');
  ok(M.makeStore(M.shippedPrograms(), 0).length <= 0x30000, 'the shipped programs fit');
});

test('the emulator source holds no operating system or game logic', () => {
  const cpu = fs.readFileSync(path.join(M.ROOT, 'src/cpu.js'), 'utf8');
  for (const word of ['HEARTH', 'shell', 'font', 'glyph', 'score']) ok(!cpu.includes(word), 'src/cpu.js mentions ' + word);
});
