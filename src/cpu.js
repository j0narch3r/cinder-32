// CINDER-32 emulator: the CPU and the hardware devices. See docs/isa.md.
// Runs in the browser (global CINDER) and under Node (module.exports).
(function (root) {
  'use strict';

  const MEM_SIZE = 0x100000;
  const ROM_START = 0x10000, ROM_END = 0x40000;
  const VRAM = 0xE0000, SCREEN_W = 240, SCREEN_H = 160;
  const IO = 0xF0000;
  const STACK_TOP = 0xE0000;
  const FZ = 1, FN = 2, FC = 4, FV = 8, FIE = 16;

  // Operand kinds: '' none, 'as' = a, S   'am' = a, [S]   's' = S   'a' = a
  const OPS = {};
  const BYNAME = {};
  function def(code, name, kind) { OPS[code] = { code, name, kind }; BYNAME[name] = OPS[code]; }
  def(0x00, 'HALT', '');
  ['MOV', 'ADD', 'SUB', 'MUL', 'DIV', 'MOD', 'AND', 'OR', 'XOR', 'SHL', 'SHR', 'SAR', 'CMP', 'NEG', 'NOT']
    .forEach((n, i) => def(0x01 + i, n, 'as'));
  ['LDW', 'LDB', 'STW', 'STB'].forEach((n, i) => def(0x10 + i, n, 'am'));
  def(0x14, 'PUSH', 's'); def(0x15, 'POP', 'a'); def(0x16, 'JMP', 's'); def(0x17, 'CALL', 's');
  def(0x18, 'RET', ''); def(0x19, 'SYS', 's'); def(0x1A, 'IRET', ''); def(0x1B, 'WAIT', '');
  def(0x1C, 'IEN', 's'); def(0x1D, 'FILL', 'as'); def(0x1E, 'COPY', 'as');
  const CONDS = ['EQ', 'NE', 'LT', 'GE', 'GT', 'LE', 'LO', 'HS'];
  CONDS.forEach((c, i) => { def(0x20 + i, 'J' + c, 's'); def(0x28 + i, 'S' + c, 'a'); });

  const REG_NAMES = ['r0', 'r1', 'r2', 'r3', 'r4', 'r5', 'r6', 'r7', 'r8', 'r9', 'r10', 'r11', 'r12', 'fp', 'sp', 'z'];

  class Machine {
    constructor() {
      this.mem = new Uint8Array(MEM_SIZE);
      this.r = new Int32Array(16);
      this.images = [];
      this.onTone = null;      // function (freq, ms)
      this.onSerial = null;    // function (byte)
      this.reset();
    }

    // Copy bytes into memory, including the read-only region. Kept for reset().
    load(addr, bytes) {
      this.images.push({ addr, bytes: Uint8Array.from(bytes) });
      this.mem.set(bytes, addr);
    }

    reset() {
      this.mem.fill(0);
      for (const im of this.images) this.mem.set(im.bytes, im.addr);
      this.r.fill(0);
      this.r[14] = STACK_TOP;
      this.flags = 0;
      this.pc = this.peek32(0);
      this.halted = false;
      this.waiting = false;
      this.irq = false;
      this.cycles = 0;
      this.faultCount = 0;
      this.lastFault = null;
      this.faultCode = 0;
      // devices
      this.keys = 0;
      this.keyQueue = [];
      this.ticks = 0;
      this.timerCtl = 0;
      this.sndFreq = 0;
      this.tones = [];
      this.serial = '';
    }

    // ---- devices -------------------------------------------------------
    tick() { this.ticks = (this.ticks + 1) | 0; if (this.timerCtl & 1) this.irq = true; }
    keyDown(bit) { this.keys |= (1 << bit); }
    keyUp(bit) { this.keys &= ~(1 << bit); }
    pushChar(code) { if (this.keyQueue.length < 64) this.keyQueue.push(code & 255); }
    type(text) { for (const ch of text) this.pushChar(ch.charCodeAt(0)); }

    ioRead(addr) {
      switch (addr & ~3) {
        case IO + 0x00: return this.keys;
        case IO + 0x04: return this.keyQueue.length ? this.keyQueue.shift() : 0;
        case IO + 0x08: return this.ticks;
        case IO + 0x0C: return this.timerCtl;
        case IO + 0x1C: return this.faultCode;
      }
      return 0;
    }
    ioWrite(addr, v) {
      switch (addr & ~3) {
        case IO + 0x0C: this.timerCtl = v & 1; if (!this.timerCtl) this.irq = false; break;
        case IO + 0x10: this.sndFreq = v; break;
        case IO + 0x14:
          this.tones.push({ freq: this.sndFreq, ms: v, tick: this.ticks });
          if (this.tones.length > 1000) this.tones.shift();
          if (this.onTone) this.onTone(this.sndFreq, v);
          break;
        case IO + 0x18:
          this.serial += String.fromCharCode(v & 255);
          if (this.onSerial) this.onSerial(v & 255);
          break;
      }
    }

    // ---- memory --------------------------------------------------------
    // peek32 has no side effects. The debugger and the tests use it.
    peek32(a) { const m = this.mem; a &= 0xFFFFF; return m[a] | (m[a + 1] << 8) | (m[a + 2] << 16) | (m[a + 3] << 24); }

    read32(a) {
      a >>>= 0;
      if (a < IO) { const m = this.mem; return m[a] | (m[a + 1] << 8) | (m[a + 2] << 16) | (m[a + 3] << 24); }
      if (a > MEM_SIZE - 4) { this.fault(3); return 0; }
      return this.ioRead(a);
    }
    read8(a) {
      a >>>= 0;
      if (a < IO) return this.mem[a];
      if (a >= MEM_SIZE) { this.fault(3); return 0; }
      return this.ioRead(a) & 255;
    }
    write32(a, v) {
      a >>>= 0;
      if (a < ROM_START || (a >= ROM_END && a < IO)) {
        const m = this.mem; m[a] = v; m[a + 1] = v >> 8; m[a + 2] = v >> 16; m[a + 3] = v >> 24;
      } else if (a < ROM_END) this.fault(4);
      else if (a > MEM_SIZE - 4) this.fault(3);
      else this.ioWrite(a, v);
    }
    write8(a, v) {
      a >>>= 0;
      if (a < ROM_START || (a >= ROM_END && a < IO)) this.mem[a] = v;
      else if (a < ROM_END) this.fault(4);
      else if (a >= MEM_SIZE) this.fault(3);
      else this.ioWrite(a, v & 255);
    }
    push(v) { this.r[14] -= 4; this.write32(this.r[14], v); }
    pop() { const v = this.read32(this.r[14]); this.r[14] += 4; return v; }

    // ---- faults and interrupts -----------------------------------------
    fault(code) {
      if (this.faulting) { this.halted = true; return; }
      this.faultCount++;
      this.faultCode = code;
      this.lastFault = { code, pc: this.ipc };
      this.pendingFault = true;
    }
    enterFault() {
      this.pendingFault = false;
      const vec = this.peek32(4);
      if (!vec) { this.halted = true; return; }
      this.faulting = true;
      this.push(this.ipc); this.push(this.flags);
      this.faulting = false;
      this.flags &= ~FIE;
      this.pc = vec;
    }
    interrupt() {
      this.irq = false;
      this.waiting = false;
      this.push(this.pc); this.push(this.flags);
      this.flags &= ~FIE;
      this.pc = this.peek32(8);
    }

    setZN(v) { this.flags = (this.flags & FIE) | (v === 0 ? FZ : 0) | (v < 0 ? FN : 0); }
    cond(c) {
      const f = this.flags, z = f & FZ, n = (f & FN) !== 0, v = (f & FV) !== 0;
      switch (c) {
        case 0: return z !== 0;
        case 1: return z === 0;
        case 2: return n !== v;
        case 3: return n === v;
        case 4: return z === 0 && n === v;
        case 5: return z !== 0 || n !== v;
        case 6: return (f & FC) !== 0;
        default: return (f & FC) === 0;
      }
    }

    // Run one instruction (or take one interrupt).
    step() {
      if (this.halted) return;
      if (this.irq && (this.flags & FIE)) { this.interrupt(); return; }
      if (this.waiting) return;
      const m = this.mem, r = this.r;
      let pc = this.pc & 0xFFFFF;
      this.ipc = pc;
      const op = m[pc], ab = m[pc + 1], a = ab >> 4;
      let s = r[ab & 15];
      if (op & 0x80) {
        s = (s + (m[pc + 2] | (m[pc + 3] << 8) | (m[pc + 4] << 16) | (m[pc + 5] << 24))) | 0;
        pc += 6;
      } else pc += 2;
      this.pc = pc;
      this.cycles++;
      let x, v;
      switch (op & 0x7F) {
        case 0x00: this.halted = true; this.pc = this.ipc; break;
        case 0x01: r[a] = s; break;
        case 0x02: x = r[a]; v = (x + s) | 0; r[a] = v;
          this.flags = (this.flags & FIE) | (v === 0 ? FZ : 0) | (v < 0 ? FN : 0) |
            ((v >>> 0) < (x >>> 0) ? FC : 0) | (((x ^ v) & (s ^ v)) < 0 ? FV : 0); break;
        case 0x03: case 0x0D: x = r[a]; v = (x - s) | 0; if ((op & 0x7F) === 0x03) r[a] = v;
          this.flags = (this.flags & FIE) | (v === 0 ? FZ : 0) | (v < 0 ? FN : 0) |
            ((x >>> 0) < (s >>> 0) ? FC : 0) | (((x ^ s) & (x ^ v)) < 0 ? FV : 0); break;
        case 0x04: v = Math.imul(r[a], s); r[a] = v; this.setZN(v); break;
        case 0x05: if (s === 0) { this.fault(2); break; } v = (r[a] / s) | 0; r[a] = v; this.setZN(v); break;
        case 0x06: if (s === 0) { this.fault(2); break; } v = (r[a] % s) | 0; r[a] = v; this.setZN(v); break;
        case 0x07: v = r[a] & s; r[a] = v; this.setZN(v); break;
        case 0x08: v = r[a] | s; r[a] = v; this.setZN(v); break;
        case 0x09: v = r[a] ^ s; r[a] = v; this.setZN(v); break;
        case 0x0A: s &= 31; x = r[a]; v = x << s; r[a] = v; this.setZN(v);
          if (s && ((x >>> (32 - s)) & 1)) this.flags |= FC; break;
        case 0x0B: s &= 31; x = r[a]; v = (x >>> s) | 0; r[a] = v; this.setZN(v);
          if (s && ((x >>> (s - 1)) & 1)) this.flags |= FC; break;
        case 0x0C: s &= 31; x = r[a]; v = x >> s; r[a] = v; this.setZN(v);
          if (s && ((x >>> (s - 1)) & 1)) this.flags |= FC; break;
        case 0x0E: v = (0 - s) | 0; r[a] = v;
          this.flags = (this.flags & FIE) | (v === 0 ? FZ : 0) | (v < 0 ? FN : 0) |
            (s !== 0 ? FC : 0) | ((s & v) < 0 ? FV : 0); break;
        case 0x0F: v = ~s; r[a] = v; this.setZN(v); break;
        case 0x10: r[a] = this.read32(s); break;
        case 0x11: r[a] = this.read8(s); break;
        case 0x12: this.write32(s, r[a]); break;
        case 0x13: this.write8(s, r[a]); break;
        case 0x14: this.push(s); break;
        case 0x15: r[a] = this.pop(); break;
        case 0x16: this.pc = s & 0xFFFFF; break;
        case 0x17: this.push(pc); this.pc = s & 0xFFFFF; break;
        case 0x18: this.pc = this.pop() & 0xFFFFF; break;
        case 0x19: this.push(pc); this.push(this.flags); r[0] = s; this.pc = this.peek32(0x0C) & 0xFFFFF; break;
        case 0x1A: this.flags = this.pop() & 31; this.pc = this.pop() & 0xFFFFF; break;
        case 0x1B: this.waiting = true; break;
        case 0x1C: this.flags = (this.flags & ~FIE) | ((s & 1) ? FIE : 0); break;
        case 0x1D: { // FILL
          const dst = r[a] >>> 0, n = r[0] >>> 0;
          if (dst + n > MEM_SIZE) { this.fault(3); break; }
          if (dst + n > IO || (dst < ROM_END && dst + n > ROM_START)) {
            if (n && dst < ROM_END) { this.fault(4); break; }
            for (let i = 0; i < n; i++) this.write8(dst + i, s);
          } else m.fill(s & 255, dst, dst + n);
          r[a] = dst + n; r[0] = 0; break;
        }
        case 0x1E: { // COPY
          const dst = r[a] >>> 0, src = s >>> 0, n = r[0] >>> 0;
          if (dst + n > MEM_SIZE || src + n > MEM_SIZE) { this.fault(3); break; }
          if (n && dst < ROM_END && dst + n > ROM_START) { this.fault(4); break; }
          if (dst + n > IO || src + n > IO) { for (let i = 0; i < n; i++) this.write8(dst + i, this.read8(src + i)); }
          else if (dst <= src || dst >= src + n) m.copyWithin(dst, src, src + n);
          else for (let i = 0; i < n; i++) m[dst + i] = m[src + i]; // overlapping, lowest address first
          r[a] = dst + n; r[0] = 0; break;
        }
        default:
          if ((op & 0x78) === 0x20) { if (this.cond(op & 7)) this.pc = s & 0xFFFFF; }
          else if ((op & 0x78) === 0x28) r[a] = this.cond(op & 7) ? 1 : 0;
          else this.fault(1);
      }
      r[15] = 0;
      if (this.pendingFault) this.enterFault();
    }

    // Run up to max instructions. Stops early when the CPU halts or waits.
    run(max) {
      let n = 0;
      while (n < max && !this.halted) {
        if (this.waiting && !(this.irq && (this.flags & FIE))) break;
        this.step(); n++;
      }
      return n;
    }

    // One video frame: one timer tick, then run until the program waits again.
    frame(budget) { this.tick(); return this.run(budget || 2000000); }
  }

  function disasm(mem, addr) {
    addr &= 0xFFFFF;
    const op = mem[addr], ab = mem[addr + 1], a = ab >> 4, b = ab & 15;
    const long = (op & 0x80) !== 0;
    const d = OPS[op & 0x7F];
    const size = long ? 6 : 2;
    if (!d) return { text: '.byte 0x' + op.toString(16), size: 1 };
    const imm = long ? (mem[addr + 2] | (mem[addr + 3] << 8) | (mem[addr + 4] << 16) | (mem[addr + 5] << 24)) : 0;
    let s;
    if (!long) s = REG_NAMES[b];
    else if (b === 15) s = (imm < 0 || imm > 9) && d.kind !== 'as' ? '0x' + (imm >>> 0).toString(16) : String(imm);
    else s = REG_NAMES[b] + (imm < 0 ? '-' + (-imm) : '+' + imm);
    if (long && b === 15 && d.kind === 'as' && (imm > 255 || imm < -255)) s = '0x' + (imm >>> 0).toString(16);
    let text = d.name;
    if (d.kind === 'as') text += ' ' + REG_NAMES[a] + ', ' + s;
    else if (d.kind === 'am') text += ' ' + REG_NAMES[a] + ', [' + s + ']';
    else if (d.kind === 's') text += ' ' + s;
    else if (d.kind === 'a') text += ' ' + REG_NAMES[a];
    return { text, size };
  }

  const PALETTE = [
    0x000000, 0x1d2b53, 0x7e2553, 0x008751, 0xab5236, 0x5f574f, 0xc2c3c7, 0xe5383b,
    0xff9f1c, 0xffec27, 0x5fd35f, 0x29adff, 0x9a8cff, 0xff77a8, 0xffccaa, 0xfff1e8,
  ];

  const api = {
    Machine, disasm, OPS, BYNAME, CONDS, REG_NAMES, PALETTE,
    MEM_SIZE, ROM_START, ROM_END, VRAM, SCREEN_W, SCREEN_H, IO, STACK_TOP,
    FLAGS: { Z: FZ, N: FN, C: FC, V: FV, IE: FIE },
  };
  root.CINDER = api;
  if (typeof module !== 'undefined' && module.exports) module.exports = api;
})(typeof globalThis !== 'undefined' ? globalThis : this);
