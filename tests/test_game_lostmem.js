// Tests for the game Lost in Memory (games/lostmem.tl).
// The test types command lines through the keyboard device and reads the replies from the
// serial device, because the kernel copies all console output there. It also reads the
// game's globals from machine memory. It never writes memory or registers.
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

const UP = 0;                       // button bit of the Up arrow
const R = { VEC: 0, KERN: 1, IRQ: 2, TABLE: 3, HDR: 4, DIR: 5, SHELF: 6, LOAD: 7, DATA: 8, FREE: 9, STACK: 10,
  VIDEO: 11, GAP: 12, DEV: 13, KEYB: 14, TIMER: 15, SOUND: 16, SERIAL: 17, FAULT: 18, EDGE: 19 };
const I = { POP: 0, STW: 1, WAIT: 2, COPY: 3, SYS: 4 };
const INV = 100;                    // item location "the player holds it"
const MOVES = 150;
const hex = n => '0x' + (n >>> 0).toString(16).toUpperCase();
let frames = 0, peak = 0;

// Boot the game and return helpers that work on this machine.
function start() {
  const { m, symbols, program } = M.bootProgram('lostmem');
  const g = (name, i) => m.peek32(symbols['g_' + name] + 4 * (i || 0));
  const run = n => { for (let i = 0; i < n; i++) { const c = m.frame(); frames++; if (c > peak) peak = c; } };
  // Run frames until the game has read all typed characters and waits for input again.
  const settle = () => {
    let n = 0;
    do { run(1); ok(++n < 900, 'the game did not come back to its input loop'); }
    while (!m.halted && (g('ready') === 0 || m.keyQueue.length > 0));
  };
  // The console text printed since mark, without the cursor marks, the echo of the typed
  // line and the next prompt. Line breaks from the word wrap become single spaces.
  const reply = mark => {
    let out = m.serial.slice(mark).replace(/_\x08/g, '');
    out = out.slice(out.indexOf('\n') + 1).replace(/\d+> _$/, '');
    return out.replace(/\s+/g, ' ').trim();
  };
  // Type one command line and return the reply. hold is a button that is down while the line is entered.
  const cmd = (text, hold) => {
    const mark = m.serial.length, before = g('turns');
    if (hold !== undefined) { m.keyDown(hold); m.pushChar(17); }
    for (let i = 0; i < text.length; i += 40) { m.type(text.slice(i, i + 40)); run(2); }   // the key queue holds 64 characters
    m.pushChar(10);
    settle();
    if (hold !== undefined) m.keyUp(hold);
    eq(g('turns'), before + 1, 'the game read one line');
    return reply(mark);
  };
  const walk = dirs => { for (const d of dirs.split(' ')) cmd(d); };
  const healthy = () => { eq(m.faultCount, 0, 'CPU faults'); ok(!m.halted, 'the program ended unexpectedly'); };
  // Leave the title screen.
  const begin = () => { m.pushChar(10); settle(); eq(g('state'), 1); };
  // The shortest way from the start to the room with the stored programs, holding SYS.
  const toSys = () => {
    walk('e e e e e e n');
    cmd('take pop', UP);
    walk('s w w w');
    cmd('pop'); cmd('pop'); cmd('wait'); cmd('u'); cmd('take copy'); cmd('d'); cmd('iret');
    walk('w w w w');
    cmd('copy sys');
    eq(g('loc', I.SYS), INV, 'holds SYS');
  };
  settle();
  return { m, g, run, settle, cmd, walk, healthy, begin, toSys, symbols, program };
}

test('the title screen states the rules and the keys, and Enter starts the game', () => {
  const t = start();
  eq(t.g('state'), 0);
  eq(t.g('ready'), 2, 'waits at the title');
  const text = t.m.serial.replace(/\s+/g, ' ');
  for (const part of ['LOST IN MEMORY', 'exit code 0', 'You have 150 moves', 'A CPU fault or a HALT also loses the game',
    'Type a command and press Enter', 'Enter starts', 'Esc returns to the shell']) ok(text.includes(part), 'title shows: ' + part);
  t.m.type('look\bq x');                         // other keys do nothing at the title
  t.run(600);
  eq(t.g('state'), 0);
  t.healthy();
  t.begin();
  eq(t.g('room'), R.LOAD);
  eq(t.g('moves'), MOVES);
  eq(t.g('ready'), 1, 'waits for a command');
  ok(/LOAD ADDRESS \(0x40000\)/.test(t.m.serial), 'the first room is shown');
  ok(/150> _$/.test(t.m.serial), 'the prompt shows the moves left and a cursor');
  t.healthy();
});

test('a typed walkthrough solves the six puzzles and reaches the ending', () => {
  const t = start();
  t.begin();
  let r;
  t.walk('e e e e e e');
  eq(t.g('room'), R.DEV);
  t.cmd('n');
  eq(t.g('room'), R.KEYB);
  // Puzzle 1: POP comes free only while bit 0 of the real KEYS register is 1.
  r = t.cmd('take pop');
  ok(/KEYS reads 0, so bit 0 is 0/.test(r), r);
  eq(t.g('loc', I.POP), R.KEYB, 'POP stays without the Up arrow');
  r = t.cmd('take pop', UP);
  ok(/KEYS reads 1\. Bit 0 is 1/.test(r), r);
  eq(t.g('loc', I.POP), INV);
  t.walk('s w w w');
  eq(t.g('room'), R.STACK);
  // Puzzle 2: the stack gives back the last word first.
  r = t.cmd('take wait');
  ok(/WAIT is not the top word.*that is STW/.test(r), r);
  eq(t.g('loc', I.WAIT), R.STACK);
  r = t.cmd('pop');
  ok(/You hold STW now/.test(r), r);
  r = t.cmd('take wait');
  ok(/You hold WAIT now/.test(r), r);
  eq(t.g('npile'), 0);
  // Puzzle 3: WAIT lets the timer interrupt carry the player into the kernel.
  r = t.cmd('wait');
  ok(/loads pc from the word at 0x08/.test(r), r);
  eq(t.g('room'), R.IRQ);
  eq(t.g('ret_room'), R.STACK);
  r = t.cmd('wait');
  ok(/WAIT would never end/.test(r), r);
  eq(t.g('room'), R.IRQ);
  t.cmd('u');
  eq(t.g('room'), R.KERN);
  r = t.cmd('take copy');
  ok(/You take COPY/.test(r), r);
  r = t.cmd('u');
  eq(t.g('room'), R.TABLE);
  ok(/0:exit, 1:putc,.* 19:blit\./.test(r), r);
  t.walk('d d');
  eq(t.g('room'), R.IRQ);
  // Puzzle 4: IRET returns to the place of the interrupt.
  r = t.cmd('iret');
  ok(/IRET pops the flags and pc/.test(r), r);
  eq(t.g('room'), R.STACK);
  t.walk('w w w w');
  eq(t.g('room'), R.SHELF);
  // Puzzle 5: the store is read-only, so SYS can be copied but not taken.
  r = t.cmd('take sys');
  ok(/read-only store/.test(r), r);
  eq(t.g('loc', I.SYS), R.SHELF);
  r = t.cmd('copy sys');
  ok(/You hold SYS now/.test(r), r);
  eq(t.g('loc', I.SYS), INV);
  // Puzzle 6: the right system call. Wrong numbers are answered by the real kernel.
  r = t.cmd('sys');
  ok(/SYS needs a call number/.test(r), r);
  r = t.cmd('sys 25');
  ok(/compares 25 with 20.*returns -1/.test(r), r);
  r = t.cmd('sys -3');
  ok(/compares -3 with 20.*returns -1/.test(r), r);
  r = t.cmd('sys 7');
  const tk = /Call 7 is ticks\. The kernel runs it and returns (\d+) in r0/.exec(r);
  ok(tk && Math.abs(+tk[1] - t.m.ticks) < 20, 'sys 7 returns the real tick count: ' + r);
  const tones = t.m.tones.length;
  r = t.cmd('sys 13');
  ok(/Call 13 is tone/.test(r), r);
  ok(t.m.tones.slice(tones).some(x => x.freq === 660 && x.ms === 150), 'sys 13 plays a real tone');
  r = t.cmd('sys 9');
  ok(/Call 9 is pset/.test(r), r);
  eq(t.g('state'), 1);
  const moves = t.g('moves');
  eq(moves, MOVES - 19, 'the walkthrough costs 19 moves');
  const mark = t.m.serial.length;
  r = t.cmd('sys 0');
  eq(t.g('state'), 2, 'won');
  eq(t.g('ready'), 3, 'waits at the end screen');
  const end = t.m.serial.slice(mark).replace(/\s+/g, ' ');
  ok(/YOU WIN\. You ended with exit code 0 and the shell is back\. You used 19 of 150 moves\./.test(end), end);
  ok(/Press Enter for the title\. Press Q to leave to the real shell\./.test(end), end);
  ok(t.m.tones.some(x => x.freq === 784), 'the win tune played');
  t.healthy();
  // Enter goes back to the title, and a new game starts from the beginning.
  t.m.pushChar(10); t.settle();
  eq(t.g('state'), 0);
  eq(t.g('ready'), 2);
  t.begin();
  eq(t.g('room'), R.LOAD);
  eq(t.g('moves'), MOVES);
  eq(t.g('loc', I.POP), R.KEYB);
  eq(t.g('loc', I.SYS), R.SHELF);
  eq(t.g('npile'), 2);
  t.healthy();
});

test('Q on the win screen leaves to the kernel without a fault', () => {
  const t = start();
  t.begin();
  t.toSys();
  t.cmd('sys 0');
  eq(t.g('state'), 2);
  t.m.type('q');
  t.run(5);
  ok(t.m.halted, 'the program ended and batch mode halted the CPU');
  eq(t.m.faultCount, 0);
});

test('nonsense and wrong commands get sensible replies and never fault', () => {
  const t = start();
  t.begin();
  const unknown = w => new RegExp('^I do not know the word "' + w.replace(/[.*+?^${}()|[\]\\]/g, '\\$&') + '"\\. Type HELP for the words I know\\.$');
  const EMPTY = /^Type a command and press Enter\. HELP lists the words\.$/;
  const WALL = /^You cannot go that way\.$/;
  const script = [
    ['', EMPTY], ['     ', EMPTY], ['the a to at', EMPTY],
    ['xyzzy', unknown('xyzzy')], ['flurb the gronk', unknown('flurb')], ['take flurb', unknown('flurb')],
    ['!!!', unknown('!!!')], ['?!', unknown('?!')], ['...', unknown('...')], ['take, pop', unknown('take,')],
    ['%d %s %x', unknown('%d')], ['"quoted"', unknown('"quoted"')], ['0x40000', unknown('0x40000')], ['12a', unknown('12a')],
    ['12345', /^A number alone does nothing/], ['-7', /^A number alone does nothing/], ['0', /^A number alone does nothing/],
    ['99999999999999999999', /^A number alone does nothing/], ['-', unknown('-')],
    ['a'.repeat(100), unknown('a'.repeat(30))],                      // the line buffer keeps 30 characters
    ['look '.repeat(20), /^LOOK shows the room\. EXAMINE describes an instruction\.$/],
    ['\b\b\b\b\b\bi', /^You hold nothing\.$/],                       // Backspace past the start of the line
    ['lookzz\b\b', /^LOAD ADDRESS \(0x40000\) The kernel copies a program/],
    ['abc\b\b\b\b\b', EMPTY],
    ['\x01\x1b\x7f\xc8\x11\x12\x13\x14', EMPTY],                     // control codes and arrow codes are not text
    ['take', /^Take what\?$/], ['get', /^Take what\?$/], ['drop', /^Drop what\?$/], ['push', /^Drop what\?$/],
    ['examine', /^Examine what\?$/], ['x', /^Examine what\?$/], ['read', /^Examine what\?$/],
    ['use', /^Use what\?$/], ['run', /^Use what\?$/], ['go', /^Go where\?/], ['walk', /^Go where\?/], ['go go go', /^Go where\?/],
    ['pop', /^You hold no POP\.$/], ['stw', /^You hold no STW\.$/], ['write', /^You hold no STW\.$/], ['wait', /^You hold no WAIT\.$/],
    ['copy', /^You hold no COPY\.$/], ['sys', /^You hold no SYS\.$/], ['sys 0', /^You hold no SYS\.$/], ['use sys 3', /^You hold no SYS\.$/],
    ['iret', /^You see no IRET here\.$/], ['use iret', /^You see no IRET here\.$/], ['x iret', /^You see no IRET here\.$/],
    ['take pop', /^You see no POP here\.$/], ['take copy', /^You see no COPY here\.$/], ['get sys', /^You see no SYS here\.$/],
    ['take iret', /^You cannot take that\.$/], ['take north', /^You cannot take that\.$/], ['take take', /^You cannot take that\.$/],
    ['take 5', /^Take what\?$/], ['drop pop', /^You do not hold POP\.$/], ['drop east', /^You cannot drop that\.$/],
    ['use north', /^You cannot use that\.$/], ['examine wait', /^You see no WAIT here\.$/], ['look at the pop', /^You see no POP here\.$/],
    ['x n', /^LOOK shows the room/],
    ['n', WALL], ['s', WALL], ['u', WALL], ['d', WALL], ['north', WALL], ['south', WALL], ['up', WALL], ['down', WALL],
    ['go n', WALL], ['walk to the south', WALL], ['GO UP', WALL],
    ['INVENTORY', /^You hold nothing\.$/], ['  InV  ', /^You hold nothing\.$/], ['I', /^You hold nothing\.$/],
    ['LOOK', /^LOAD ADDRESS \(0x40000\) The kernel copies/], ['L', /^LOAD ADDRESS/],
    ['help', /^Walk with N, S, E, W, U and D\..*Esc returns to the real shell\.$/], ['?', /^Walk with N, S, E, W, U and D\./],
    ['hint', /^POP is at the keyboard device.*hold the Up arrow down/],
    ['quit', /^This ends the game\. Type QUIT again to go back to the title\.$/], ['look', /^LOAD ADDRESS/],
    ['exit', /^This ends the game/], ['', EMPTY],
  ];
  for (const [line, want] of script) {
    const r = t.cmd(line);
    ok(r.length > 0, 'empty reply to ' + JSON.stringify(line));
    ok(want.test(r), 'reply to ' + JSON.stringify(line) + ' was: ' + r);
    eq(t.g('state'), 1, 'still playing after ' + JSON.stringify(line));
    eq(t.g('room'), R.LOAD, 'still in the first room after ' + JSON.stringify(line));
    eq(t.g('moves'), MOVES, 'no move was spent on ' + JSON.stringify(line));
    for (let i = 0; i < 5; i++) eq(t.g('loc', i), [R.KEYB, R.STACK, R.STACK, R.KERN, R.SHELF][i], 'item ' + i + ' did not move');
    t.healthy();
  }
  // The game still plays normally after all of that.
  t.toSys();
  t.cmd('sys 0');
  eq(t.g('state'), 2);
  t.healthy();
});

test('the room texts show live values from the real machine', () => {
  const t = start();
  const k = M.buildKernel().symbols;
  const size = t.program.bytes.length;
  t.begin();
  let r = t.cmd('look');
  ok(r.includes('Your first byte reads 0x96.'), r);
  ok(r.includes('It jumps to main at ' + hex(t.symbols.f_main) + '.'), r);
  r = t.cmd('e');
  ok(r.includes('starts at ' + hex(t.symbols.g_loc) + '.'), r);
  r = t.cmd('e');
  ok(r.includes('The byte at 0x80000 reads 0.'), r);
  r = t.cmd('e');
  ok(r.includes('The kernel pushed the return address ' + hex(k.k_exec_ret) + ' when it called you.'), r);
  const local = /is at (0x[0-9A-F]+)\./.exec(r);
  ok(local && parseInt(local[1], 16) < 0xE0000 && parseInt(local[1], 16) > 0xDFE00, 'a local variable lies just below the stack start: ' + r);
  ok(r.includes('On the stack, top word first: STW, WAIT.'), r);
  r = t.cmd('e');
  ok(/The first byte reads \d+\./.test(r), r);
  t.walk('e e');
  r = t.cmd('s');
  const tm = /TICKS reads (\d+) now, which is (\d+) seconds\..*TIMER_CTL reads 1\./.exec(r);
  ok(tm, r);
  ok(Math.abs(+tm[1] - t.m.ticks) < 30, 'TICKS is the real tick count');
  eq(+tm[2], Math.floor(+tm[1] / 60), 'seconds are ticks divided by 60');
  t.cmd('n');
  r = t.cmd('n');
  ok(r.includes('KEYS reads 0 now.'), r);
  t.m.keyDown(2);                                  // hold the Left arrow: bit 2, value 4
  r = t.cmd('look');
  t.m.keyUp(2);
  ok(r.includes('KEYS reads 4 now.'), r);
  t.cmd('take pop', UP);
  t.cmd('s');
  r = t.cmd('u');
  ok(r.includes('A read of SND_FREQ gives 0.'), r);
  t.cmd('d');
  r = t.cmd('e');
  ok(r.includes('It reads 0 now.'), r);
  r = t.cmd('e');
  eq(t.g('room'), R.EDGE);
  ok(r.includes('Its last byte is at 0xFFFFF and reads 0.'), r);
  t.walk('w w w w w');
  eq(t.g('room'), R.STACK);
  t.cmd('pop'); t.cmd('pop');
  r = t.cmd('wait');
  const kt = /tick count, which is (\d+) now/.exec(r);
  ok(kt && Math.abs(+kt[1] - t.m.ticks) < 30, 'the kernel tick count is live: ' + r);
  r = t.cmd('u');
  ok(r.includes('The autorun word is set'), 'the test machine runs in batch mode: ' + r);
  r = t.cmd('w');
  eq(t.g('room'), R.VEC);
  ok(r.includes('Reset at 0x00 reads ' + hex(k.k_reset) + '. Fault at 0x04 reads ' + hex(k.k_fault) +
    '. Timer interrupt at 0x08 reads ' + hex(k.k_irq) + '. System call at 0x0C reads ' + hex(k.k_sys) + '.'), r);
  t.walk('e d');
  t.cmd('iret');
  t.walk('w w w');
  r = t.cmd('w');
  eq(t.g('room'), R.SHELF);
  const self = /Your own stored copy starts at (0x[0-9A-F]+) and has (\d+) bytes\./.exec(r);
  ok(self, r);
  eq(+self[2], size, 'the size comes from the real directory');
  eq(t.m.peek32(parseInt(self[1], 16)), t.m.peek32(0x40000), 'the stored copy starts with the same bytes as the loaded program');
  r = t.cmd('w');
  ok(r.includes('lostmem: ' + size + ' bytes at ' + self[1]), r);
  r = t.cmd('w');
  ok(r.includes('Its first four bytes read HSTR.'), r);
  ok(r.includes('number of programs and reads 1.'), r);
  ok(r.includes('autorun word and reads 1.'), r);
  ok(r.includes('The word at 0xFFFC reads 0,'), r);
  t.healthy();
});

test('the stack keeps its order, and writes act on the real devices', () => {
  const t = start();
  t.begin();
  let r;
  t.walk('e e e');
  r = t.cmd('take stw');
  ok(/you hold no POP/.test(r), r);
  eq(t.g('loc', I.STW), R.STACK);
  t.walk('e e e n');
  t.cmd('take pop', UP);
  t.walk('s w w w');
  t.cmd('pop');
  eq(t.g('loc', I.STW), INV);
  r = t.cmd('push stw');
  ok(/STW is now the top word of the stack/.test(r), r);
  eq(t.g('npile'), 2);
  eq(t.g('pile', 1), I.STW);
  r = t.cmd('drop pop');
  ok(/you would have no POP to get it back/.test(r), r);
  eq(t.g('loc', I.POP), INV);
  t.cmd('pop'); t.cmd('pop');
  eq(t.g('loc', I.WAIT), INV);
  r = t.cmd('pop');
  ok(/Only the return address is left/.test(r), r);
  r = t.cmd('i');
  eq(r, 'You hold: POP, STW, WAIT.');
  r = t.cmd('x stw');
  ok(/^STW a, \[S\], opcode 0x12/.test(r), r);
  // STW in RAM changes a real byte.
  r = t.cmd('write');
  ok(/It reads 1 now/.test(r), r);
  eq(t.m.mem[0x80000], 1);
  // STW in video memory changes real pixels.
  t.cmd('e');
  r = t.cmd('write');
  ok(/last 6 bytes of video memory/.test(r), r);
  for (let a = 0xE95FA; a <= 0xE95FF; a++) eq(t.m.mem[a], 9, 'pixel byte at ' + hex(a));
  r = t.cmd('drop wait');
  eq(r, 'You put WAIT down.');
  eq(t.g('loc', I.WAIT), R.VIDEO);
  r = t.cmd('look');
  ok(/You see: WAIT\./.test(r), r);
  r = t.cmd('take wait');
  eq(r, 'You take WAIT.');
  // STW at the sound device starts a real tone, at the serial port it sends a real byte.
  t.walk('e e u');
  eq(t.g('room'), R.SOUND);
  const tones = t.m.tones.length;
  r = t.cmd('write');
  ok(/The second write starts the tone/.test(r), r);
  ok(t.m.tones.slice(tones).some(x => x.freq === 440 && x.ms === 200), 'a 440 hertz tone was started');
  t.walk('d d');
  eq(t.g('room'), R.SERIAL);
  const mark = t.m.serial.length;
  t.cmd('write');
  ok(t.m.serial.slice(mark).includes('!'), 'the byte 33 arrived at the serial device');
  r = t.cmd('drop stw');
  ok(/only in RAM/.test(r), r);
  t.walk('u s');
  r = t.cmd('write');
  ok(/You do not write/.test(r), r);
  eq(t.m.timerCtl, 1, 'the timer interrupt is still on');
  // QUIT asks once and then goes back to the title.
  r = t.cmd('quit');
  eq(t.g('state'), 1);
  t.m.type('quit\n'); t.settle();
  eq(t.g('state'), 0);
  eq(t.g('ready'), 2);
  t.healthy();
});

test('lose state: the moves run out', () => {
  const t = start();
  t.begin();
  for (let i = 0; i < MOVES - 1; i++) {
    const r = t.cmd(i % 2 ? 'w' : 'e');
    const left = MOVES - 1 - i;
    eq(t.g('moves'), left);
    eq(/Only \d+ moves are left\./.test(r), left === 20 || left === 5, 'warning at ' + left + ' moves: ' + r);
  }
  eq(t.g('state'), 1);
  eq(t.g('moves'), 1);
  ok(/1> _$/.test(t.m.serial), 'the prompt shows 1 move left');
  const mark = t.m.serial.length;
  t.cmd('w');
  eq(t.g('state'), 3, 'lost');
  eq(t.g('why'), 1);
  const end = t.m.serial.slice(mark).replace(/\s+/g, ' ');
  ok(/Your moves are used up\. The user holds Esc\./.test(end), end);
  ok(/YOU LOSE\. You did not end with exit code 0\./.test(end), end);
  ok(/Press Enter for the title\. Press Q to leave to the real shell\./.test(end), end);
  ok(t.m.tones.some(x => x.freq === 110), 'the lose tone played');
  t.m.pushChar(10); t.settle();
  eq(t.g('state'), 0);
  t.begin();
  eq(t.g('moves'), MOVES);
  t.healthy();
});

test('lose states: HALT in the zero bytes, fault 3 past the last byte, fault 4 in the store', () => {
  // West of the store header are the zero bytes at the end of the kernel area.
  let t = start();
  t.begin();
  t.walk('w w w');
  eq(t.g('room'), R.HDR);
  let r = t.cmd('w');
  ok(/opcode 0x00 is HALT.*Type the direction again/.test(r), r);
  eq(t.g('state'), 1, 'the first try only warns');
  t.cmd('look');
  r = t.cmd('w');
  ok(/Type the direction again/.test(r), 'another command in between resets the warning');
  eq(t.g('state'), 1);
  let mark = t.m.serial.length;
  t.cmd('w');
  eq(t.g('state'), 3);
  eq(t.g('why'), 4);
  ok(/Opcode 0x00 is HALT\. The CPU stops/.test(t.m.serial.slice(mark).replace(/\s+/g, ' ')));
  t.healthy();
  t.m.type('Q');
  t.run(5);
  ok(t.m.halted, 'Q on the lose screen leaves to the kernel');
  eq(t.m.faultCount, 0);

  // East of the last byte of memory.
  t = start();
  t.begin();
  t.walk('e e e e e e e e');
  eq(t.g('room'), R.EDGE);
  r = t.cmd('e');
  ok(/An access there is fault 3/.test(r), r);
  eq(t.g('state'), 1);
  mark = t.m.serial.length;
  t.cmd('east');
  eq(t.g('state'), 3);
  eq(t.g('why'), 3);
  ok(/Stopped by CPU fault 3\./.test(t.m.serial.slice(mark).replace(/\s+/g, ' ')));
  t.healthy();

  // A write to the read-only store. The game tells the story and does not do the real write.
  t = start();
  t.begin();
  t.walk('e e e e e e n');
  t.cmd('take pop', UP);
  t.walk('s w w w');
  t.cmd('pop');
  t.walk('w w w w');
  eq(t.g('room'), R.SHELF);
  r = t.cmd('drop stw');
  ok(/would be a write to the store/.test(r), r);
  eq(t.g('loc', I.STW), INV);
  r = t.cmd('write');
  ok(/A write here is fault 4/.test(r), r);
  eq(t.g('state'), 1);
  mark = t.m.serial.length;
  t.cmd('use stw');
  eq(t.g('state'), 3);
  eq(t.g('why'), 2);
  ok(/Stopped by CPU fault 4\./.test(t.m.serial.slice(mark).replace(/\s+/g, ' ')));
  eq(t.m.faultCount, 0, 'no real fault happened');
  t.healthy();
});

test('the hint follows the progress of the player', () => {
  const t = start();
  t.begin();
  ok(/POP is at the keyboard device/.test(t.cmd('hint')));
  t.walk('e e e e e e n');
  t.cmd('take pop', UP);
  ok(/POP takes the top word first/.test(t.cmd('hint')));
  t.walk('s w w w');
  t.cmd('pop'); t.cmd('pop');
  ok(/Type WAIT/.test(t.cmd('hint')));
  t.cmd('wait');
  ok(/COPY to scroll the screen/.test(t.cmd('hint')));
  t.cmd('u'); t.cmd('take copy');
  ok(/IRET at the end of the timer handler/.test(t.cmd('hint')));
  t.cmd('d'); t.cmd('iret');
  ok(/COPY only reads it/.test(t.cmd('hint')));
  t.walk('w w w w');
  t.cmd('copy');
  ok(/Type SYS 0/.test(t.cmd('hint')));
  eq(t.g('moves'), MOVES - 17, 'hints cost no moves');
  // The game waits at the prompt for a long time without trouble.
  t.run(4500);
  eq(t.g('state'), 1);
  eq(t.g('ready'), 1);
  t.healthy();
});

test('no frame costs more than 500,000 instructions, and the tests ran at least 6,000 frames', () => {
  ok(peak < 500000, 'peak frame cost was ' + peak);
  ok(frames >= 6000, 'only ' + frames + ' frames');
});
