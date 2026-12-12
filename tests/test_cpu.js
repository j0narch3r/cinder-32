// Tests for the CINDER-32 emulator (src/cpu.js), checked against docs/isa.md.
// Every program is built with the real assembler and run on a Machine.
const { test, eq, ok } = require('./harness.js');
const { Machine, BYNAME } = require('../src/cpu.js');
const { assemble } = require('../src/asm.js');

const SP0 = 0xE0000, RAM = 0x40000;
const KEYS = 0xF0000, KEYCH = 0xF0004, TICKS = 0xF0008, TIMER_CTL = 0xF000C;
const SND_FREQ = 0xF0010, SND_DUR = 0xF0014, SERIAL = 0xF0018, FAULT = 0xF001C;

const u = x => x >>> 0;
// Flags as a string of the set bits, in the order Z N C V I(E). '' means none.
const fl = m => ['Z', 'N', 'C', 'V', 'I'].filter((_, i) => m.flags & (1 << i)).join('');
// Leaves Z, C and V set (0x80000000 + 0x80000000 = 0 with carry and overflow).
const SETCV = 'MOV r12, 0x80000000\nADD r12, r12\n';

// Assemble src at 0x100 behind a reset vector, load it and reset the machine.
function boot(src) {
  const out = assemble('.org 0\n.word start\n.org 0x100\nstart:\n' + src);
  const m = new Machine();
  m.load(out.origin, out.bytes);
  m.reset();
  m.sym = out.symbols;
  return m;
}
function run(src, setup) { const m = boot(src); if (setup) setup(m); m.run(100000); return m; }

// Run "NAME r1, S" with a in r1 in all three operand forms (register, number,
// register plus number). The three must agree. Returns [r1, flags].
// C and V are set beforehand, so an instruction that must clear them is checked.
function alu(name, a, s) {
  const short = run(`MOV r1, ${a}\nMOV r2, ${s}\n${SETCV}${name} r1, r2\nHALT`);
  const long = run(`MOV r1, ${a}\n${SETCV}${name} r1, ${s}\nHALT`);
  const mixed = run(`MOV r1, ${a}\nMOV r2, ${s}\nMOV r3, r2-3\n${SETCV}${name} r1, r3+3\nHALT`);
  const res = [u(short.r[1]), fl(short)];
  eq([u(long.r[1]), fl(long)], res, name + ' immediate form differs from register form');
  eq([u(mixed.r[1]), fl(mixed)], res, name + ' register+immediate form differs from register form');
  ok(short.halted && short.faultCount === 0, name + ' faulted');
  return res;
}

test('opcode numbers match the ISA table', () => {
  const doc = {
    HALT: 0x00, MOV: 0x01, ADD: 0x02, SUB: 0x03, MUL: 0x04, DIV: 0x05, MOD: 0x06, AND: 0x07, OR: 0x08, XOR: 0x09,
    SHL: 0x0A, SHR: 0x0B, SAR: 0x0C, CMP: 0x0D, NEG: 0x0E, NOT: 0x0F, LDW: 0x10, LDB: 0x11, STW: 0x12, STB: 0x13,
    PUSH: 0x14, POP: 0x15, JMP: 0x16, CALL: 0x17, RET: 0x18, SYS: 0x19, IRET: 0x1A, WAIT: 0x1B, IEN: 0x1C,
    FILL: 0x1D, COPY: 0x1E,
    JEQ: 0x20, JNE: 0x21, JLT: 0x22, JGE: 0x23, JGT: 0x24, JLE: 0x25, JLO: 0x26, JHS: 0x27,
    SEQ: 0x28, SNE: 0x29, SLT: 0x2A, SGE: 0x2B, SGT: 0x2C, SLE: 0x2D, SLO: 0x2E, SHS: 0x2F,
  };
  for (const n of Object.keys(doc)) { ok(BYNAME[n], 'missing ' + n); eq(BYNAME[n].code, doc[n], n); }
  eq(Object.keys(BYNAME).length, Object.keys(doc).length, 'number of instructions');
});

test('reset: registers 0, sp = 0xE0000, flags 0, pc from the reset vector', () => {
  const m = boot('HALT');
  eq(m.pc, 0x100);
  eq(m.flags, 0);
  for (let i = 0; i < 16; i++) eq(u(m.r[i]), i === 14 ? SP0 : 0, 'register ' + i);
});

test('HALT stops the CPU', () => {
  const m = run('MOV r1, 1\nHALT\nMOV r1, 2');
  ok(m.halted);
  eq(m.r[1], 1);
  eq(m.run(100), 0, 'a halted CPU runs nothing');
});

test('MOV: register, number, register plus number', () => {
  const m = run('MOV r2, 0x12345678\nMOV r1, r2\nMOV r3, r2+8\nMOV r4, -1\nMOV r5, r2-0x78\nMOV fp, 7\nMOV r6, r13\nHALT');
  eq(u(m.r[2]), 0x12345678);
  eq(u(m.r[1]), 0x12345678);
  eq(u(m.r[3]), 0x12345680);
  eq(u(m.r[4]), 0xFFFFFFFF);
  eq(u(m.r[5]), 0x12345600);
  eq(m.r[6], 7, 'r13 is fp');
});

test('z register reads 0 and ignores writes', () => {
  const m = run('MOV z, 5\nMOV r1, z\nADD z, 7\nMOV r2, z+3\nMOV r3, 9\nADD r3, z\nPUSH 4\nPOP z\nMOV r4, z\nSNE z\nMOV r5, z\nHALT');
  eq(m.r[1], 0); eq(m.r[2], 3); eq(m.r[3], 9); eq(m.r[4], 0); eq(m.r[5], 0);
  eq(m.r[15], 0);
  eq(u(m.r[14]), SP0);
});

test('ADD: result, carry and signed overflow', () => {
  eq(alu('ADD', 2, 3), [5, '']);
  eq(alu('ADD', 5, -5), [0, 'ZC']);
  eq(alu('ADD', '0xFFFFFFFF', 1), [0, 'ZC'], 'carry out');
  eq(alu('ADD', '0x7FFFFFFF', 1), [0x80000000, 'NV'], 'signed overflow');
  eq(alu('ADD', '0x80000000', '0x80000000'), [0, 'ZCV']);
  eq(alu('ADD', -1, -1), [0xFFFFFFFE, 'NC']);
  eq(alu('ADD', 7, 0), [7, ''], 'adding 0 gives no carry');
});

test('SUB: result, borrow and signed overflow', () => {
  eq(alu('SUB', 5, 3), [2, '']);
  eq(alu('SUB', 5, 5), [0, 'Z']);
  eq(alu('SUB', 3, 5), [0xFFFFFFFE, 'NC'], 'borrow');
  eq(alu('SUB', '0x80000000', 1), [0x7FFFFFFF, 'V'], 'signed overflow');
  eq(alu('SUB', '0x7FFFFFFF', -1), [0x80000000, 'NCV']);
  eq(alu('SUB', 0, 1), [0xFFFFFFFF, 'NC']);
});

test('MUL: low 32 bits, sets Z N, clears C V', () => {
  eq(alu('MUL', 6, 7), [42, '']);
  eq(alu('MUL', -3, 5), [u(-15), 'N']);
  eq(alu('MUL', -3, -5), [15, '']);
  eq(alu('MUL', '0x10000', '0x10000'), [0, 'Z']);
  eq(alu('MUL', '0x12345678', 16), [0x23456780, '']);
  eq(alu('MUL', '0xFFFFFFFF', '0xFFFFFFFF'), [1, '']);
});

test('DIV: signed, rounds toward zero', () => {
  eq(alu('DIV', 7, 2), [3, '']);
  eq(alu('DIV', -7, 2), [u(-3), 'N']);
  eq(alu('DIV', 7, -2), [u(-3), 'N']);
  eq(alu('DIV', -7, -2), [3, '']);
  eq(alu('DIV', 1, 2), [0, 'Z']);
  eq(alu('DIV', -1, 2), [0, 'Z']);
  eq(alu('DIV', 100, 10), [10, '']);
});

test('MOD: remainder sign follows the dividend', () => {
  eq(alu('MOD', 7, 3), [1, '']);
  eq(alu('MOD', -7, 3), [u(-1), 'N']);
  eq(alu('MOD', 7, -3), [1, '']);
  eq(alu('MOD', -7, -3), [u(-1), 'N']);
  eq(alu('MOD', 6, 3), [0, 'Z']);
  eq(alu('MOD', -6, 3), [0, 'Z']);
});

test('DIV and MOD by zero raise fault 2', () => {
  for (const name of ['DIV', 'MOD']) {
    for (const s of ['z', '0', 'r2']) {
      const m = run(`MOV r1, 7\nbad: ${name} r1, ${s}\nMOV r3, 1\nHALT`);
      ok(m.halted, name + ' ' + s + ' halts when the fault vector is 0');
      eq(m.faultCode, 2, name + ' ' + s);
      eq(m.lastFault, { code: 2, pc: m.sym.bad });
      eq(m.r[3], 0, 'the next instruction does not run');
    }
  }
});

test('AND, OR, XOR: result, Z N, clear C V', () => {
  eq(alu('AND', '0xF0F0', '0xFF00'), [0xF000, '']);
  eq(alu('AND', '0xF0', '0x0F'), [0, 'Z']);
  eq(alu('AND', -1, '0x80000000'), [0x80000000, 'N']);
  eq(alu('OR', '0xF0', '0x0F'), [0xFF, '']);
  eq(alu('OR', 0, 0), [0, 'Z']);
  eq(alu('OR', 1, '0x80000000'), [0x80000001, 'N']);
  eq(alu('XOR', '0xFF', '0x0F'), [0xF0, '']);
  eq(alu('XOR', 1234, 1234), [0, 'Z']);
  eq(alu('XOR', 0, -1), [0xFFFFFFFF, 'N']);
});

test('SHL: count is S AND 31, C is the last bit shifted out, V cleared', () => {
  eq(alu('SHL', 1, 4), [16, '']);
  eq(alu('SHL', '0x80000001', 1), [2, 'C']);
  eq(alu('SHL', '0xC0000000', 1), [0x80000000, 'NC']);
  eq(alu('SHL', '0x80000000', 1), [0, 'ZC']);
  eq(alu('SHL', 1, 31), [0x80000000, 'N']);
  eq(alu('SHL', 3, 32), [3, ''], 'count 32 is count 0, C is 0');
  eq(alu('SHL', 3, 33), [6, ''], 'count 33 is count 1');
  eq(alu('SHL', 0, 0), [0, 'Z']);
});

test('SHR: fills with zeros', () => {
  eq(alu('SHR', '0x80000000', 31), [1, '']);
  eq(alu('SHR', -1, 28), [15, 'C']);
  eq(alu('SHR', 3, 1), [1, 'C']);
  eq(alu('SHR', 1, 1), [0, 'ZC']);
  eq(alu('SHR', 2, 1), [1, '']);
  eq(alu('SHR', '0x80000000', 0), [0x80000000, 'N'], 'count 0');
  eq(alu('SHR', 16, 36), [1, ''], 'count 36 is count 4');
});

test('SAR: fills with the sign bit', () => {
  eq(alu('SAR', -8, 1), [u(-4), 'N']);
  eq(alu('SAR', -1, 1), [0xFFFFFFFF, 'NC']);
  eq(alu('SAR', '0x80000000', 31), [0xFFFFFFFF, 'N']);
  eq(alu('SAR', 5, 1), [2, 'C']);
  eq(alu('SAR', 1, 1), [0, 'ZC']);
  eq(alu('SAR', -8, 0), [u(-8), 'N']);
  eq(alu('SAR', -8, 35), [0xFFFFFFFF, 'N'], 'count 35 is count 3');
});

test('CMP: flags as for a - S, a unchanged', () => {
  eq(alu('CMP', 5, 5), [5, 'Z']);
  eq(alu('CMP', 3, 5), [3, 'NC']);
  eq(alu('CMP', 7, 5), [7, '']);
  eq(alu('CMP', '0x80000000', 1), [0x80000000, 'V']);
  eq(alu('CMP', -1, 1), [0xFFFFFFFF, 'N']);
  eq(alu('CMP', 1, -1), [1, 'C']);
});

test('NEG: a = 0 - S with SUB flags', () => {
  eq(alu('NEG', 99, 5), [u(-5), 'NC']);
  eq(alu('NEG', 99, -5), [5, 'C']);
  eq(alu('NEG', 99, 0), [0, 'Z']);
  eq(alu('NEG', 99, '0x80000000'), [0x80000000, 'NCV']);
});

test('NOT: bitwise complement, Z N, clear C V', () => {
  eq(alu('NOT', 99, 0), [0xFFFFFFFF, 'N']);
  eq(alu('NOT', 99, -1), [0, 'Z']);
  eq(alu('NOT', 99, '0xFFFF0000'), [0x0000FFFF, '']);
});

test('STW and LDW: 32-bit little-endian, all address forms', () => {
  const m = run(`MOV r1, 0x11223344
STW r1, [0x40000]
LDW r2, [0x40000]
MOV r3, 0x40000
MOV r4, 0x55667788
STW r4, [r3+4]
LDW r5, [r3+4]
MOV fp, 0x4000C
STW r1, [fp-4]
LDW r6, [fp-4]
LDW r7, [r3]
MOV r8, 0x40010
STW r4, [r8]
HALT`);
  eq(u(m.r[2]), 0x11223344); eq(u(m.r[5]), 0x55667788); eq(u(m.r[6]), 0x11223344); eq(u(m.r[7]), 0x11223344);
  eq(Array.from(m.mem.slice(RAM, RAM + 12)), [0x44, 0x33, 0x22, 0x11, 0x88, 0x77, 0x66, 0x55, 0x44, 0x33, 0x22, 0x11]);
  eq(u(m.peek32(0x40010)), 0x55667788);
  eq(m.faultCount, 0);
});

test('STB and LDB: one byte, LDB zero-extends', () => {
  const m = run(`MOV r1, 0x123456FF
MOV r2, 0x40000
STB r1, [r2]
STB r1, [r2+2]
STB r1, [0x40005]
LDB r3, [r2]
LDW r4, [0x40000]
LDB r5, [0x40001]
LDB r6, [r2+5]
HALT`);
  eq(Array.from(m.mem.slice(RAM, RAM + 6)), [0xFF, 0, 0xFF, 0, 0, 0xFF]);
  eq(m.r[3], 255, 'zero-extended');
  eq(u(m.r[4]), 0x00FF00FF);
  eq(m.r[5], 0);
  eq(m.r[6], 255);
});

test('PUSH and POP: stack grows down, last in first out', () => {
  const m = run('MOV r1, 10\nPUSH 5\nPUSH r1\nPUSH r1+2\nMOV r6, sp\nLDW r7, [sp]\nPOP r2\nPOP r3\nPOP r4\nHALT');
  eq(u(m.r[6]), SP0 - 12);
  eq(m.r[7], 12);
  eq([m.r[2], m.r[3], m.r[4]], [12, 10, 5]);
  eq(u(m.r[14]), SP0);
  eq(m.peek32(SP0 - 4), 5); eq(m.peek32(SP0 - 8), 10); eq(m.peek32(SP0 - 12), 12);
});

test('JMP: number, register, register plus number', () => {
  const m = run(`JMP a
MOV r1, 1
a: MOV r5, b
JMP r5
MOV r2, 1
b: MOV r6, c
SUB r6, 6
JMP r6+6
MOV r3, 1
c: MOV r4, 1
HALT`);
  eq([m.r[1], m.r[2], m.r[3], m.r[4]], [0, 0, 0, 1]);
});

test('CALL pushes the next address, RET pops it', () => {
  const m = run(`CALL f
back: MOV r2, r1+1
MOV r5, g
CALL r5
HALT
f: LDW r3, [sp]
MOV r4, sp
MOV r1, 41
RET
g: MOV r6, 7
RET`);
  eq(m.r[1], 41); eq(m.r[2], 42); eq(m.r[6], 7);
  eq(u(m.r[3]), m.sym.back, 'return address on the stack');
  eq(u(m.r[4]), SP0 - 4);
  eq(u(m.r[14]), SP0);
});

// Reference meaning of each condition after CMP x, y.
const HOLDS = {
  EQ: (x, y) => u(x) === u(y), NE: (x, y) => u(x) !== u(y),
  LT: (x, y) => (x | 0) < (y | 0), GE: (x, y) => (x | 0) >= (y | 0),
  GT: (x, y) => (x | 0) > (y | 0), LE: (x, y) => (x | 0) <= (y | 0),
  LO: (x, y) => u(x) < u(y), HS: (x, y) => u(x) >= u(y),
};
const PAIRS = [[5, 5], [3, 5], [5, 3], [-1, 1], [1, -1], [0x80000000, 1], [1, 0x80000000], [0x7FFFFFFF, -1], [-1, 0x7FFFFFFF], [0, 0], [-2, -1]];

for (const c of Object.keys(HOLDS)) {
  test('J' + c + ' jumps exactly when the condition holds', () => {
    for (const [x, y] of PAIRS) {
      const m = run(`MOV r1, ${x}\nMOV r2, ${y}\nCMP r1, r2\nJ${c} taken\nMOV r3, 1\nHALT\ntaken: MOV r3, 2\nHALT`);
      eq(m.r[3], HOLDS[c](x, y) ? 2 : 1, `CMP ${x}, ${y}`);
      const viaReg = run(`MOV r1, ${x}\nMOV r4, taken\nSUB r4, 4\nCMP r1, ${y}\nJ${c} r4+4\nMOV r3, 1\nHALT\ntaken: MOV r3, 2\nHALT`);
      eq(viaReg.r[3], HOLDS[c](x, y) ? 2 : 1, `register target, CMP ${x}, ${y}`);
    }
  });
  test('S' + c + ' sets a to 1 or 0', () => {
    for (const [x, y] of PAIRS) {
      const m = run(`MOV r1, ${x}\nMOV r3, 77\nCMP r1, ${y}\nS${c} r3\nHALT`);
      eq(m.r[3], HOLDS[c](x, y) ? 1 : 0, `CMP ${x}, ${y}`);
      const before = run(`MOV r1, ${x}\nCMP r1, ${y}\nHALT`);
      eq(fl(m), fl(before), 'S' + c + ' must not change the flags');
    }
  });
}

test('instructions outside the flag groups leave Z N C V alone', () => {
  const m = run(`${SETCV}MOV r1, 5
STW r1, [0x40000]
LDW r2, [0x40000]
STB r1, [0x40004]
LDB r3, [0x40004]
PUSH r1
POP r4
JMP n
n: CALL f
SEQ r5
JEQ k
k: IEN 0
MOV r0, 2
MOV r6, 0x40010
FILL r6, 1
MOV r0, 2
MOV r7, 0x40020
COPY r7, 0x40010
HALT
f: RET`);
  eq(fl(m), 'ZCV');
  eq(m.r[5], 1);
  eq(m.faultCount, 0);
});

test('IEN sets IE to bit 0 of S and keeps the other flags', () => {
  eq(fl(run('IEN 1\nHALT')), 'I');
  eq(fl(run('IEN 1\nIEN 0\nHALT')), '');
  eq(fl(run('MOV r1, 3\nIEN r1\nHALT')), 'I');
  eq(fl(run('IEN 1\nMOV r1, 2\nIEN r1\nHALT')), '', 'only bit 0 counts');
  eq(fl(run('MOV r1, 2\nIEN r1+1\nHALT')), 'I');
  eq(fl(run(SETCV + 'IEN 1\nHALT')), 'ZCVI');
  eq(fl(run('IEN 1\nMOV r1, 1\nADD r1, 1\nHALT')), 'I', 'arithmetic keeps IE');
});

test('SYS pushes pc and flags, sets r0, jumps through vector 0x0C; IRET returns', () => {
  const m = run(`IEN 1
MOV r1, 5
SUB r1, 5
SYS 42
after: MOV r7, r0
HALT
handler: MOV r6, r0
LDW r4, [sp]
LDW r5, [sp+4]
MOV r8, sp
ADD r9, 1
IRET
.org 0x0C
.word handler`);
  ok(m.halted && m.faultCount === 0);
  eq(m.r[6], 42, 'r0 = call number in the handler');
  eq(m.r[4], 1 | 16, 'pushed flags (Z and IE)');
  eq(u(m.r[5]), m.sym.after, 'pushed address of the next instruction');
  eq(u(m.r[8]), SP0 - 8);
  eq(m.r[7], 42);
  eq(u(m.r[14]), SP0);
  eq(fl(m), 'ZI', 'IRET restores the flags the handler changed');
  const m2 = run('MOV r1, 4\nSYS r1+3\nHALT\nh: MOV r6, r0\nHALT\n.org 0x0C\n.word h');
  eq(m2.r[6], 7, 'SYS with register plus number');
  eq(m2.r[0], 7);
});

test('IRET pops the flags, then pc', () => {
  const m = run('PUSH target\nPUSH 0x1F\nIRET\nMOV r1, 1\nHALT\ntarget: MOV r2, 1\nHALT');
  eq([m.r[1], m.r[2]], [0, 1]);
  eq(fl(m), 'ZNCVI');
  eq(u(m.r[14]), SP0);
  eq(fl(run('IEN 1\nPUSH t\nPUSH 0\nIRET\nt: HALT')), '', 'IRET can clear IE too');
});

test('WAIT stops the CPU until an interrupt', () => {
  const m = run('WAIT\nMOV r1, 1\nHALT');
  ok(m.waiting && !m.halted);
  eq(m.r[1], 0);
  m.tick();
  eq(m.run(100), 0, 'no interrupt: timer disabled and IE = 0');
  eq(m.r[1], 0);
});

test('WAIT wakes on the timer interrupt and continues after the handler returns', () => {
  const m = run(`MOV r1, 1
STW r1, [0xF000C]
IEN 1
WAIT
MOV r2, 99
WAIT
MOV r2, 100
HALT
handler: ADD r3, 1
IRET
.org 8
.word handler`);
  ok(m.waiting && !m.halted, 'waiting before the first tick');
  eq([m.r[2], m.r[3]], [0, 0]);
  m.tick(); m.run(1000);
  eq([m.r[2], m.r[3]], [99, 1]);
  ok(m.waiting && !m.halted, 'waiting again');
  m.tick(); m.run(1000);
  eq([m.r[2], m.r[3]], [100, 2]);
  ok(m.halted);
  eq(u(m.r[14]), SP0);
  ok(m.flags & 16, 'IRET restored IE');
});

test('timer interrupt: pending while IE = 0, taken before the next instruction when IE = 1', () => {
  const m = boot(`MOV r1, 1
STW r1, [0xF000C]
MOV r2, 1
IEN 1
next: MOV r2, 2
HALT
handler: MOV r3, r2
LDW r4, [sp]
LDW r5, [sp+4]
IRET
.org 8
.word handler`);
  m.step(); m.step();
  m.tick();
  m.step();                       // MOV r2, 1 runs: IE is 0, so the request stays pending
  eq(m.r[2], 1); eq(m.pc, m.sym.next - 6);
  m.step();                       // IEN 1
  eq(m.pc, m.sym.next);
  m.step();                       // the interrupt is taken here
  eq(m.pc, m.sym.handler, 'pc loaded from vector 0x08');
  eq(fl(m), '', 'IE cleared on entry');
  eq(u(m.r[14]), SP0 - 8);
  eq(m.peek32(SP0 - 4), m.sym.next, 'pushed pc');
  eq(m.peek32(SP0 - 8), 16, 'pushed flags');
  m.run(1000);
  ok(m.halted);
  eq(m.r[3], 1, 'handler ran before MOV r2, 2');
  eq(m.r[4], 16); eq(u(m.r[5]), m.sym.next);
  eq(m.r[2], 2);
  eq(fl(m), 'I');
  eq(u(m.r[14]), SP0);
});

test('timer interrupt is not requested when TIMER_CTL bit 0 is 0', () => {
  const m = boot('IEN 1\nMOV r1, 1\nMOV r1, 2\nHALT\nhandler: MOV r3, 1\nIRET\n.org 8\n.word handler');
  m.step(); m.tick(); m.run(100);
  ok(m.halted);
  eq(m.r[3], 0);
  const on = run('MOV r1, 3\nSTW r1, [0xF000C]\nLDW r2, [0xF000C]\nHALT');
  eq(on.r[2] & 1, 1, 'TIMER_CTL reads back');
});

test('KEYS shows the buttons held down', () => {
  const src = 'LDW r1, [0xF0000]\nHALT';
  eq(run(src).r[1], 0);
  eq(run(src, m => { m.keyDown(0); m.keyDown(4); }).r[1], 0x11);
  eq(run(src, m => { m.keyDown(7); m.keyDown(1); m.keyUp(7); }).r[1], 0x02);
  eq(KEYS, 0xF0000);
});

test('KEYCH reads and removes queued characters, 0 when empty', () => {
  const m = run('MOV r5, 0xF0004\nLDW r1, [r5]\nLDW r2, [r5]\nLDW r3, [r5]\nHALT', mm => { mm.pushChar(65); mm.pushChar(10); });
  eq([m.r[1], m.r[2], m.r[3]], [65, 10, 0]);
  eq(KEYCH, 0xF0004);
});

test('TICKS counts timer ticks since reset', () => {
  const m = run('LDW r1, [0xF0008]\nHALT', mm => { mm.tick(); mm.tick(); mm.tick(); });
  eq(m.r[1], 3);
  m.reset(); m.run(10);
  eq(m.r[1], 0);
  eq(TICKS, 0xF0008);
});

test('SERIAL output is collected in machine.serial', () => {
  const m = run(`MOV r5, 0xF0018
MOV r1, 'H'
STW r1, [r5]
MOV r1, 'i'
STW r1, [0xF0018]
MOV r1, 10
STW r1, [r5]
HALT`);
  eq(m.serial, 'Hi\n');
  eq(m.faultCount, 0);
  eq(SERIAL, 0xF0018);
});

test('SND_FREQ and SND_DUR are recorded in machine.tones', () => {
  const m = run(`MOV r1, 440
STW r1, [0xF0010]
MOV r1, 250
STW r1, [0xF0014]
MOV r1, 880
STW r1, [0xF0010]
STW z, [0xF0014]
HALT`);
  eq(m.tones.map(t => [t.freq, t.ms]), [[440, 250], [880, 0]]);
  eq([SND_FREQ, SND_DUR], [0xF0010, 0xF0014]);
});

test('unknown opcode raises fault 1 and halts when the fault vector is 0', () => {
  for (const op of [0x1F, 0x30, 0x7F, 0x9F]) {
    const m = run(`MOV r1, 1\nbad: .byte ${op}, 0, 0, 0, 0, 0\nMOV r1, 2\nHALT`);
    ok(m.halted, 'opcode ' + op);
    eq(m.faultCode, 1, 'opcode ' + op);
    eq(m.lastFault, { code: 1, pc: m.sym.bad });
    eq(m.r[1], 1);
    eq(u(m.r[14]), SP0, 'nothing pushed when the vector is 0');
  }
});

test('address outside 0x00000 to 0xFFFFF raises fault 3', () => {
  for (const ins of ['LDW r1, [0x100000]', 'STW r1, [0x100000]', 'LDB r1, [0x100000]', 'STB r1, [0x100000]',
    'LDW r1, [-4]', 'STB r1, [0x7FFFFFFF]', 'LDB r1, [r2+0x200000]', 'MOV sp, 0x100004\nPUSH 1', 'MOV sp, 0x100000\nPOP r1']) {
    const m = run(ins + '\nMOV r3, 1\nHALT');
    eq(m.faultCode, 3, ins);
    ok(m.halted, ins);
    eq(m.r[3], 0, ins);
  }
  const fine = run('LDB r1, [0xFFFFF]\nSTW r1, [0xDFFFC]\nMOV r3, 1\nHALT');
  eq(fine.faultCount, 0);
  eq(fine.r[3], 1);
});

test('write to the program store 0x10000-0x3FFFF raises fault 4; reads work', () => {
  for (const ins of ['STW r1, [0x10000]', 'STB r1, [0x10000]', 'STW r1, [0x3FFFC]', 'STB r1, [0x3FFFF]', 'STW r1, [0x20000]',
    'MOV sp, 0x20000\nPUSH 1']) {
    const m = run('MOV r1, 0x55\n' + ins + '\nMOV r3, 1\nHALT');
    eq(m.faultCode, 4, ins);
    ok(m.halted, ins);
    eq(m.r[3], 0, ins);
    eq(m.mem[0x10000] | m.mem[0x3FFFF] | m.mem[0x3FFFC] | m.mem[0x20000] | m.mem[0x1FFFC], 0, ins + ' changed the store');
  }
  const m = run('MOV r1, 0x55\nSTW r1, [0xFFFC]\nSTB r1, [0xFFFF]\nSTW r1, [0x40000]\nLDW r2, [0x10000]\nLDB r4, [0x10001]\nMOV r3, 1\nHALT',
    mm => mm.load(0x10000, [1, 2, 3, 4]));
  eq(m.faultCount, 0);
  eq(u(m.r[2]), 0x04030201);
  eq(m.r[4], 2);
  eq(m.r[3], 1);
  eq(m.peek32(RAM), 0x55);
});

test('fault vector at 0x04: push faulting address and flags, clear IE, jump; FAULT holds the code', () => {
  const m = run(`IEN 1
MOV r1, 7
bad: DIV r1, z
MOV r2, 1
HALT
fh: LDW r3, [0xF001C]
LDW r4, [sp]
LDW r5, [sp+4]
MOV r6, sp
HALT
.org 4
.word fh`);
  ok(m.halted);
  eq(m.r[2], 0, 'the handler ran, not the instruction after the fault');
  eq(m.r[3], 2, 'FAULT register');
  eq(m.r[4], 16, 'pushed flags (IE was set)');
  eq(u(m.r[5]), m.sym.bad, 'pushed address of the faulting instruction');
  eq(u(m.r[6]), SP0 - 8);
  eq(fl(m), '', 'IE cleared');
  eq(FAULT, 0xF001C);
});

test('fault vector is used for every fault code', () => {
  const cases = { 1: '.byte 0x1F, 0', 2: 'MOD r1, 0', 3: 'LDW r1, [0x100000]', 4: 'STW r1, [0x10000]' };
  for (const code of Object.keys(cases)) {
    const m = run(`MOV r1, 9\nbad: ${cases[code]}\nHALT\nfh: LDW r3, [0xF001C]\nLDW r5, [sp+4]\nMOV r7, 1\nHALT\n.org 4\n.word fh`);
    eq(m.r[7], 1, 'handler ran for fault ' + code);
    eq(m.r[3], Number(code));
    eq(u(m.r[5]), m.sym.bad);
  }
});

test('FILL stores the low byte of S into r0 bytes at a', () => {
  const m = run(`MOV r0, 4
MOV r1, 0x40001
FILL r1, 0x1AB
MOV r0, 3
MOV r2, 0x40010
MOV r3, 0x7F
FILL r2, r3
MOV r4, r0
MOV r0, 2
MOV r5, 0xE0000
FILL r5, r3+1
MOV r0, 0
MOV r6, 0x40020
FILL r6, 9
HALT`);
  eq(Array.from(m.mem.slice(RAM, RAM + 6)), [0, 0xAB, 0xAB, 0xAB, 0xAB, 0]);
  eq(u(m.r[1]), 0x40005, 'a points past the block');
  eq(Array.from(m.mem.slice(0x40010, 0x40014)), [0x7F, 0x7F, 0x7F, 0]);
  eq(u(m.r[2]), 0x40013);
  eq(m.r[4], 0, 'r0 is 0 afterward');
  eq(Array.from(m.mem.slice(0xE0000, 0xE0003)), [0x80, 0x80, 0], 'video memory');
  eq(u(m.r[5]), 0xE0002);
  eq(u(m.r[6]), 0x40020, 'count 0 stores nothing');
  eq(m.mem[0x40020], 0);
  eq(m.faultCount, 0);
});

test('COPY copies r0 bytes from S to a, lowest address first', () => {
  const m = run(`MOV r0, 5
MOV r1, 0x40000
COPY r1, text
MOV r4, r0
MOV r0, 3
MOV r2, 0x40010
MOV r3, 0x40000
COPY r2, r3
MOV r0, 2
MOV r5, 0x40020
COPY r5, r3+3
MOV r0, 4
MOV r6, 0x40030
COPY r6, 0x10000
HALT
text: .ascii "hello"`, mm => mm.load(0x10000, [9, 8, 7, 6]));
  eq(Buffer.from(m.mem.slice(RAM, RAM + 6)).toString('latin1'), 'hello\0');
  eq(u(m.r[1]), 0x40005, 'a points past the block');
  eq(m.r[4], 0, 'r0 is 0 afterward');
  eq(Buffer.from(m.mem.slice(0x40010, 0x40014)).toString('latin1'), 'hel\0');
  eq(u(m.r[2]), 0x40013);
  eq(u(m.r[3]), 0x40000, 'a source register is not changed');
  eq(Buffer.from(m.mem.slice(0x40020, 0x40023)).toString('latin1'), 'lo\0');
  eq(Array.from(m.mem.slice(0x40030, 0x40034)), [9, 8, 7, 6], 'copy out of the program store');
  eq(m.faultCount, 0);
});

test('COPY with overlapping blocks goes lowest address first', () => {
  const up = run('MOV r0, 3\nMOV r1, 0x40001\nCOPY r1, 0x40000\nHALT', m => m.mem.set([1, 2, 3, 4], RAM));
  eq(Array.from(up.mem.slice(RAM, RAM + 4)), [1, 1, 1, 1], 'destination above source smears the first byte');
  const down = run('MOV r0, 3\nMOV r1, 0x40000\nCOPY r1, 0x40001\nHALT', m => m.mem.set([1, 2, 3, 4], RAM));
  eq(Array.from(down.mem.slice(RAM, RAM + 4)), [2, 3, 4, 4]);
});

test('FILL and COPY into the program store raise fault 4', () => {
  const f = run('MOV r0, 4\nMOV r1, 0x10000\nFILL r1, 1\nMOV r3, 1\nHALT');
  eq(f.faultCode, 4); ok(f.halted); eq(f.r[3], 0);
  eq(f.peek32(0x10000), 0);
  const c = run('MOV r0, 4\nMOV r1, 0x3FFFC\nCOPY r1, 0x100\nMOV r3, 1\nHALT');
  eq(c.faultCode, 4); ok(c.halted); eq(c.r[3], 0);
  eq(c.peek32(0x3FFFC), 0);
});

test('FILL and COPY past the end of memory raise fault 3', () => {
  const f = run('MOV r0, 8\nMOV r1, 0xFFFFC\nFILL r1, 1\nMOV r3, 1\nHALT');
  eq(f.faultCode, 3); eq(f.r[3], 0);
  const c = run('MOV r0, 8\nMOV r1, 0x40000\nCOPY r1, 0xFFFFC\nMOV r3, 1\nHALT');
  eq(c.faultCode, 3); eq(c.r[3], 0);
});

test('a small loop: sum 1 to 10', () => {
  const m = run('MOV r1, 0\nMOV r2, 1\nloop: ADD r1, r2\nADD r2, 1\nCMP r2, 10\nJLE loop\nHALT');
  eq(m.r[1], 55);
});
