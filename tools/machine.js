// Build helpers shared by build.js and the tests.
// They compile and assemble the real sources and boot the real kernel on the emulator.
const fs = require('fs');
const path = require('path');
const C = require('../src/cpu.js');
const A = require('../src/asm.js');
const T = require('../src/compiler.js');

const ROOT = path.join(__dirname, '..');
const read = f => fs.readFileSync(path.join(ROOT, f), 'utf8');
const LOAD = 0x40000, STORE = 0x10000, ENTRY = 32;

// Tally include resolver: files come from lib/.
function include(name) {
  const p = path.join(ROOT, 'lib', path.basename(name));
  return fs.existsSync(p) ? fs.readFileSync(p, 'utf8') : null;
}

let kernelCache = null;
function buildKernel() {
  if (kernelCache) return kernelCache;
  const ktl = T.compile(read('os/kernel.tl'), { file: 'os/kernel.tl', header: false }).asm;
  const out = A.assemble(read('os/boot.asm'), { file: 'os/boot.asm', include: n => (n === 'kernel.tl.asm' ? ktl : null) });
  if (out.origin !== 0) throw new Error('kernel must start at address 0');
  if (out.bytes.length > STORE) throw new Error('kernel is too large');
  kernelCache = { origin: 0, bytes: out.bytes, symbols: out.symbols, asm: ktl, lines: out.lines };
  return kernelCache;
}

// Compile a Tally program for the load address. Returns { bytes, symbols, asm }.
function buildProgram(source, file) {
  const asm = T.compile(source, { file: file || 'program.tl', include, origin: LOAD }).asm;
  const out = A.assemble(asm, { file: (file || 'program') + '.asm' });
  if (out.origin !== LOAD) throw new Error('program must start at the load address');
  return { bytes: out.bytes, symbols: out.symbols, asm, lines: out.lines };
}

// Pack programs [{ name, bytes, about }] into a program store image.
function makeStore(programs, autorun) {
  const abouts = programs.map(p => Buffer.from((p.about || '') + '\0', 'latin1'));
  let at = 16 + ENTRY * programs.length;
  const layout = programs.map((p, i) => {
    const about = at; at += abouts[i].length;
    at = (at + 3) & ~3;
    const addr = at; at += p.bytes.length;
    at = (at + 3) & ~3;
    return { about, addr };
  });
  if (STORE + at > 0x40000) throw new Error('program store is full');
  const img = Buffer.alloc(at);
  img.write('HSTR', 0, 'latin1');
  img.writeUInt32LE(programs.length, 4);
  img.writeUInt32LE(autorun || 0, 8);
  programs.forEach((p, i) => {
    const e = 16 + ENTRY * i;
    if (p.name.length > 15) throw new Error('program name too long: ' + p.name);
    img.write(p.name, e, 'latin1');
    img.writeUInt32LE(STORE + layout[i].addr, e + 16);
    img.writeUInt32LE(p.bytes.length, e + 20);
    img.writeUInt32LE(STORE + layout[i].about, e + 24);
    abouts[i].copy(img, layout[i].about);
    Buffer.from(p.bytes).copy(img, layout[i].addr);
  });
  return new Uint8Array(img);
}

// The programs that ship in the store: programs/*.tl first, then games/*.tl.
function shippedPrograms() {
  const list = [];
  for (const dir of ['programs', 'games']) {
    for (const f of fs.readdirSync(path.join(ROOT, dir)).sort()) {
      if (!f.endsWith('.tl')) continue;
      const file = dir + '/' + f;
      const source = read(file);
      const m = /^\/\/ about: (.*)$/m.exec(source);
      const built = buildProgram(source, file);
      list.push({ name: f.replace(/\.tl$/, ''), file, source, about: m ? m[1].trim() : '', bytes: built.bytes, symbols: built.symbols, asm: built.asm });
    }
  }
  return list;
}

// Boot a machine with the kernel and a store. Returns the Machine.
function boot(programs, autorun) {
  const k = buildKernel();
  const m = new C.Machine();
  m.load(0, k.bytes);
  m.load(STORE, makeStore(programs, autorun));
  m.reset();
  return m;
}

// Compile one Tally source, run it in batch mode under the real kernel, return what it printed.
// Result: { output, machine, symbols, exited }.
function runSource(source, opts) {
  opts = opts || {};
  const p = buildProgram(source, opts.file || 'test.tl');
  const m = boot([{ name: 'test', bytes: p.bytes, about: '' }], 1);
  if (opts.input) m.type(opts.input);
  let frames = 0;
  const maxFrames = opts.maxFrames || 2000;
  while (!m.halted && frames < maxFrames) { m.frame(opts.budget || 5000000); frames++; }
  return { output: m.serial, machine: m, symbols: p.symbols, exited: m.halted, frames };
}

// Find one shipped program by name and compile only that program.
function findProgram(name) {
  for (const dir of ['programs', 'games']) {
    const file = dir + '/' + name + '.tl';
    if (!fs.existsSync(path.join(ROOT, file))) continue;
    const source = read(file);
    const m = /^\/\/ about: (.*)$/m.exec(source);
    const built = buildProgram(source, file);
    return { name, file, source, about: m ? m[1].trim() : '', bytes: built.bytes, symbols: built.symbols, asm: built.asm };
  }
  throw new Error('no program named ' + name);
}

// Boot the real kernel with one shipped program started in batch mode. For game tests.
// The CPU halts when the program ends. Returns { m, symbols, program }.
// symbols has g_NAME for each global variable of the program.
function bootProgram(name) {
  const p = findProgram(name);
  const m = boot([p], 1);
  return { m, symbols: p.symbols, program: p };
}

// Save the screen as a PNG file (for looking at a game while developing it).
function savePNG(m, file, scale) {
  const zlib = require('zlib');
  scale = scale || 2;
  const w = C.SCREEN_W * scale, h = C.SCREEN_H * scale;
  const raw = Buffer.alloc((w * 3 + 1) * h);
  for (let y = 0; y < h; y++) {
    const row = y * (w * 3 + 1);
    for (let x = 0; x < w; x++) {
      const rgb = C.PALETTE[m.mem[C.VRAM + ((y / scale) | 0) * C.SCREEN_W + ((x / scale) | 0)] & 15];
      raw[row + 1 + x * 3] = rgb >> 16; raw[row + 2 + x * 3] = (rgb >> 8) & 255; raw[row + 3 + x * 3] = rgb & 255;
    }
  }
  const chunk = (type, data) => {
    const len = Buffer.alloc(4); len.writeUInt32BE(data.length);
    const td = Buffer.concat([Buffer.from(type, 'latin1'), data]);
    const crc = Buffer.alloc(4); crc.writeUInt32BE(zlib.crc32(td) >>> 0);
    return Buffer.concat([len, td, crc]);
  };
  const ihdr = Buffer.alloc(13); ihdr.writeUInt32BE(w, 0); ihdr.writeUInt32BE(h, 4); ihdr[8] = 8; ihdr[9] = 2;
  fs.writeFileSync(file, Buffer.concat([Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]), chunk('IHDR', ihdr), chunk('IDAT', zlib.deflateSync(raw)), chunk('IEND', Buffer.alloc(0))]));
}

// Boot the shipped store into the shell.
function bootShell() { return boot(shippedPrograms(), 0); }

// Render the screen as text for debugging: one character per 2x2 pixel block... kept simple: '#' where a pixel is not color 0.
function screenText(m, x0, y0, w, h) {
  const rows = [];
  for (let y = y0 || 0; y < (y0 || 0) + (h || C.SCREEN_H); y++) {
    let s = '';
    for (let x = x0 || 0; x < (x0 || 0) + (w || C.SCREEN_W); x++) s += m.mem[C.VRAM + y * C.SCREEN_W + x] ? '#' : '.';
    rows.push(s);
  }
  return rows.join('\n');
}

module.exports = { C, A, T, ROOT, LOAD, STORE, include, buildKernel, buildProgram, makeStore, shippedPrograms, boot, runSource, bootProgram, findProgram, bootShell, screenText, savePNG };
