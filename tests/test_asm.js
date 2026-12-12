// Tests for the CINDER-32 assembler (src/asm.js), checked against docs/isa.md.
// Expected bytes are worked out by hand from the encoding rules:
//   byte 0 = opcode, plus 0x80 for the long form
//   byte 1 = (register a << 4) | register b
//   bytes 2 to 5 (long form) = 32-bit immediate, least significant byte first
// The assembler uses z (15) as register b for a plain number. It also puts z in
// register b when an instruction has no source operand (HALT is 00 0F, POP r3 is
// 15 3F). docs/isa.md does not define that case, so these tests follow the assembler.
const { test, eq, ok } = require('./harness.js');
const { assemble, disassemble } = require('../src/asm.js');

const bytes = (src, opts) => Array.from(assemble(src, opts).bytes);
function throws(fn, pattern, msg) {
  let err = null;
  try { fn(); } catch (e) { err = e; }
  ok(err, (msg || 'call') + ' should throw');
  if (pattern) ok(pattern.test(err.message), (msg || 'call') + ': unexpected message "' + err.message + '"');
}

// Operand kind of every mnemonic in the ISA table, with its opcode.
const ISA = {
  HALT: [0x00, ''], MOV: [0x01, 'as'], ADD: [0x02, 'as'], SUB: [0x03, 'as'], MUL: [0x04, 'as'], DIV: [0x05, 'as'],
  MOD: [0x06, 'as'], AND: [0x07, 'as'], OR: [0x08, 'as'], XOR: [0x09, 'as'], SHL: [0x0A, 'as'], SHR: [0x0B, 'as'],
  SAR: [0x0C, 'as'], CMP: [0x0D, 'as'], NEG: [0x0E, 'as'], NOT: [0x0F, 'as'],
  LDW: [0x10, 'am'], LDB: [0x11, 'am'], STW: [0x12, 'am'], STB: [0x13, 'am'],
  PUSH: [0x14, 's'], POP: [0x15, 'a'], JMP: [0x16, 's'], CALL: [0x17, 's'], RET: [0x18, ''], SYS: [0x19, 's'],
  IRET: [0x1A, ''], WAIT: [0x1B, ''], IEN: [0x1C, 's'], FILL: [0x1D, 'as'], COPY: [0x1E, 'as'],
  JEQ: [0x20, 's'], JNE: [0x21, 's'], JLT: [0x22, 's'], JGE: [0x23, 's'], JGT: [0x24, 's'], JLE: [0x25, 's'],
  JLO: [0x26, 's'], JHS: [0x27, 's'],
  SEQ: [0x28, 'a'], SNE: [0x29, 'a'], SLT: [0x2A, 'a'], SGE: [0x2B, 'a'], SGT: [0x2C, 'a'], SLE: [0x2D, 'a'],
  SLO: [0x2E, 'a'], SHS: [0x2F, 'a'],
};

test('short form: opcode, then register byte', () => {
  eq(bytes('MOV r1, r2'), [0x01, 0x12]);
  eq(bytes('ADD r10, r11'), [0x02, 0xAB]);
  eq(bytes('CMP r0, r12'), [0x0D, 0x0C]);
  eq(bytes('PUSH r1'), [0x14, 0x01]);
  eq(bytes('JMP r3'), [0x16, 0x03]);
  eq(bytes('LDW r2, [r3]'), [0x10, 0x23]);
  eq(bytes('STB r4, [sp]'), [0x13, 0x4E]);
  eq(bytes('MOV r1, z'), [0x01, 0x1F]);
});

test('long form: bit 7 set, 32-bit little-endian immediate, z for a plain number', () => {
  eq(bytes('MOV r0, 5'), [0x81, 0x0F, 5, 0, 0, 0]);
  eq(bytes('MOV r1, 0x12345678'), [0x81, 0x1F, 0x78, 0x56, 0x34, 0x12]);
  eq(bytes('ADD r1, r2+8'), [0x82, 0x12, 8, 0, 0, 0]);
  eq(bytes('LDW r2, [fp-4]'), [0x90, 0x2D, 0xFC, 0xFF, 0xFF, 0xFF]);
  eq(bytes('STW r2, [0x40000]'), [0x92, 0x2F, 0, 0, 4, 0]);
  eq(bytes('PUSH 7'), [0x94, 0x0F, 7, 0, 0, 0]);
  eq(bytes('JMP 0x100'), [0x96, 0x0F, 0, 1, 0, 0]);
  eq(bytes('CALL r5+2'), [0x97, 0x05, 2, 0, 0, 0]);
  eq(bytes('SYS 3'), [0x99, 0x0F, 3, 0, 0, 0]);
  eq(bytes('IEN 1'), [0x9C, 0x0F, 1, 0, 0, 0]);
  eq(bytes('FILL r1, 0xAB'), [0x9D, 0x1F, 0xAB, 0, 0, 0]);
  eq(bytes('COPY r1, r2'), [0x1E, 0x12]);
});

test('instructions without a source operand', () => {
  eq(bytes('HALT'), [0x00, 0x0F]);
  eq(bytes('RET'), [0x18, 0x0F]);
  eq(bytes('IRET'), [0x1A, 0x0F]);
  eq(bytes('WAIT'), [0x1B, 0x0F]);
  eq(bytes('POP r3'), [0x15, 0x3F]);
  eq(bytes('SEQ r2'), [0x28, 0x2F]);
  eq(bytes('SHS r9'), [0x2F, 0x9F]);
});

test('every mnemonic assembles to its opcode from the ISA table', () => {
  for (const name of Object.keys(ISA)) {
    const [code, kind] = ISA[name];
    const operands = { '': '', as: ' r1, r2', am: ' r1, [r2]', s: ' r2', a: ' r1' }[kind];
    const want = { '': 0x0F, as: 0x12, am: 0x12, s: 0x02, a: 0x1F }[kind];
    eq(bytes(name + operands), [code, want], name);
    if (kind === 'as' || kind === 'am' || kind === 's') {
      const long = { as: ' r1, r2+1', am: ' r1, [r2+1]', s: ' r2+1' }[kind];
      eq(bytes(name + long), [code | 0x80, kind === 's' ? 0x02 : 0x12, 1, 0, 0, 0], name + ' long');
    }
  }
});

test('register names: r0-r12, fp, sp, z, r13, r14, any letter case', () => {
  eq(bytes('MOV fp, sp'), [0x01, 0xDE]);
  eq(bytes('MOV r13, r14'), [0x01, 0xDE]);
  eq(bytes('MOV z, r12'), [0x01, 0xFC]);
  eq(bytes('mov R1, R2'), [0x01, 0x12]);
  eq(bytes('Ldw r1, [SP+4]'), [0x90, 0x1E, 4, 0, 0, 0]);
});

test('the example program from docs/isa.md', () => {
  const out = assemble(`
start:                  ; a label
    MOV  r0, 5          ; number
    MOV  r1, r0+3       ; register plus number
    LDW  r2, [fp-4]     ; memory operand
    STW  r2, [counter]
    CMP  r2, 10
    JLT  start
    HALT
counter: .word 0
`);
  eq(out.origin, 0);
  eq(Array.from(out.bytes), [
    0x81, 0x0F, 5, 0, 0, 0,                   // 0x00 MOV r0, 5
    0x81, 0x10, 3, 0, 0, 0,                   // 0x06 MOV r1, r0+3
    0x90, 0x2D, 0xFC, 0xFF, 0xFF, 0xFF,       // 0x0C LDW r2, [fp-4]
    0x92, 0x2F, 0x26, 0, 0, 0,                // 0x12 STW r2, [counter]
    0x8D, 0x2F, 10, 0, 0, 0,                  // 0x18 CMP r2, 10
    0xA2, 0x0F, 0, 0, 0, 0,                   // 0x1E JLT start
    0x00, 0x0F,                               // 0x24 HALT
    0, 0, 0, 0,                               // 0x26 counter
  ]);
  eq(out.symbols.start, 0);
  eq(out.symbols.counter, 0x26);
});

test('labels: forward and backward references, own line, same line, two at one address', () => {
  const out = assemble(`.org 0x100
top:
    JMP end
mid: other: ADD r1, r2
    JNE top
    CALL mid
end:
    HALT`);
  eq(out.origin, 0x100);
  eq(out.symbols.top, 0x100); eq(out.symbols.mid, 0x106); eq(out.symbols.other, 0x106); eq(out.symbols.end, 0x114);
  eq(Array.from(out.bytes), [
    0x96, 0x0F, 0x14, 1, 0, 0,
    0x02, 0x12,
    0xA1, 0x0F, 0x00, 1, 0, 0,
    0x97, 0x0F, 0x06, 1, 0, 0,
    0x00, 0x0F,
  ]);
});

test('listing gives the address and size of each statement', () => {
  const out = assemble('.org 0x40\nMOV r1, 5\nRET\n.word 1, 2');
  eq(out.lines.map(l => [l.addr, l.size]), [[0x40, 6], [0x46, 2], [0x48, 8]]);
});

test('.org sets the address and the origin of the output', () => {
  const a = assemble('.org 0x10\n.byte 1');
  eq(a.origin, 0x10); eq(Array.from(a.bytes), [1]);
  const b = assemble('.byte 1\n.org 4\n.byte 2\nx:');
  eq(b.origin, 0); eq(Array.from(b.bytes), [1, 0, 0, 0, 2]); eq(b.symbols.x, 5);
  const c = assemble('.org 0x40000\nstart: JMP start');
  eq(c.origin, 0x40000); eq(Array.from(c.bytes), [0x96, 0x0F, 0, 0, 4, 0]);
});

test('.word emits 32-bit little-endian words', () => {
  eq(bytes('.word 0x11223344'), [0x44, 0x33, 0x22, 0x11]);
  eq(bytes('.word 1, -1, 0x100'), [1, 0, 0, 0, 0xFF, 0xFF, 0xFF, 0xFF, 0, 1, 0, 0]);
  eq(bytes('.org 8\na: .word b, a\nb: .word b-a'), [0x10, 0, 0, 0, 8, 0, 0, 0, 8, 0, 0, 0]);
});

test('.byte emits bytes', () => {
  eq(bytes(".byte 1, 0xFF, 'A', -1, 2+3"), [1, 0xFF, 0x41, 0xFF, 5]);
});

test('.ascii and .asciz', () => {
  eq(bytes('.ascii "Hi"'), [0x48, 0x69]);
  eq(bytes('.asciz "Hi"'), [0x48, 0x69, 0]);
  eq(bytes('.ascii "a;b, c" ; comment'), [0x61, 0x3B, 0x62, 0x2C, 0x20, 0x63]);
  eq(bytes('.asciz "a\\nb"'), [0x61, 10, 0x62, 0]);
  eq(assemble('.asciz "abc"\nend:').symbols.end, 4);
});

test('.zero emits N zero bytes', () => {
  const out = assemble('.byte 7\n.zero 3\nx: .byte 8');
  eq(Array.from(out.bytes), [7, 0, 0, 0, 8]);
  eq(out.symbols.x, 4);
});

test('.align pads with zeros to a multiple of N', () => {
  const out = assemble('.byte 1\n.align 4\na: .byte 2\n.align 4\n.align 4\nb: .byte 3\n.align 8\nc:');
  eq(Array.from(out.bytes), [1, 0, 0, 0, 2, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0, 0]);
  eq([out.symbols.a, out.symbols.b, out.symbols.c], [4, 8, 16]);
  eq(assemble('.org 0x102\n.align 4\nx: HALT').symbols.x, 0x104);
});

test('.equ defines a symbol', () => {
  const out = assemble('.equ SERIAL, 0xF0018\n.equ NEXT, SERIAL+4\nSTW r1, [SERIAL]\nMOV r2, NEXT-1\n.byte NEXT-SERIAL');
  eq(out.symbols.SERIAL, 0xF0018); eq(out.symbols.NEXT, 0xF001C);
  eq(Array.from(out.bytes), [0x92, 0x1F, 0x18, 0, 0x0F, 0, 0x81, 0x2F, 0x1B, 0, 0x0F, 0, 4]);
});

test('.include inserts another source through opts.include', () => {
  const files = { 'lib.s': 'double: ADD r1, r1\nRET\n', 'defs.s': '.equ FIVE, 5\n.include "inner.s"', 'inner.s': '.equ SIX, 6' };
  const asked = [];
  const out = assemble('.include "defs.s"\nMOV r1, FIVE\nCALL double\nHALT\n.include "lib.s"\ntail: .byte SIX',
    { include: name => { asked.push(name); return files[name]; } });
  eq(asked, ['defs.s', 'inner.s', 'lib.s']);
  eq(out.symbols.double, 14); eq(out.symbols.tail, 18);
  eq(Array.from(out.bytes), [
    0x81, 0x1F, 5, 0, 0, 0,
    0x97, 0x0F, 14, 0, 0, 0,
    0x00, 0x0F,
    0x02, 0x11,
    0x18, 0x0F,
    6,
  ]);
  throws(() => assemble('.include "lib.s"'), null, '.include without a resolver');
  throws(() => assemble('.include "nope.s"', { include: () => null }), /nope\.s/, '.include of a missing file');
});

test('expression operands: label+4, character, hex, negative, sums', () => {
  const at = (src) => bytes('.org 0x200\nlbl: ' + src).slice(2);
  eq(at('MOV r1, lbl+4'), [0x04, 2, 0, 0]);
  eq(at('MOV r1, lbl-2'), [0xFE, 1, 0, 0]);
  eq(at('MOV r1, 4+lbl'), [0x04, 2, 0, 0]);
  eq(at("MOV r1, 'c'"), [0x63, 0, 0, 0]);
  eq(at("MOV r1, 'a'+1"), [0x62, 0, 0, 0]);
  eq(at('MOV r1, 0xFF'), [0xFF, 0, 0, 0]);
  eq(at('MOV r1, 0XaBcD'), [0xCD, 0xAB, 0, 0]);
  eq(at('MOV r1, -1'), [0xFF, 0xFF, 0xFF, 0xFF]);
  eq(at('MOV r1, -0x10'), [0xF0, 0xFF, 0xFF, 0xFF]);
  eq(at('MOV r1, 10 - 3 + 1'), [8, 0, 0, 0]);
  eq(at('MOV r1, 0xFFFFFFFF'), [0xFF, 0xFF, 0xFF, 0xFF]);
  eq(at('MOV r1, 2147483648'), [0, 0, 0, 0x80]);
  eq(bytes('MOV r1, r2-1'), [0x81, 0x12, 0xFF, 0xFF, 0xFF, 0xFF]);
  eq(bytes('.org 0x200\nlbl: LDW r1, [r2+lbl+4]'), [0x90, 0x12, 0x04, 2, 0, 0]);
  eq(bytes('JMP end+2\nend:'), [0x96, 0x0F, 8, 0, 0, 0], 'forward reference in an expression');
});

test("character operands that look like syntax: ';' ',' '-' '+' ' '", () => {
  eq(bytes("MOV r1, ';'"), [0x81, 0x1F, 0x3B, 0, 0, 0]);
  eq(bytes("MOV r1, ','"), [0x81, 0x1F, 0x2C, 0, 0, 0]);
  eq(bytes("MOV r1, '-'"), [0x81, 0x1F, 0x2D, 0, 0, 0]);
  eq(bytes("MOV r1, '+'"), [0x81, 0x1F, 0x2B, 0, 0, 0]);
  eq(bytes("MOV r1, ' '"), [0x81, 0x1F, 0x20, 0, 0, 0]);
  eq(bytes(".byte ' ', 'x'"), [0x20, 0x78]);
});

test('comments and blank lines emit nothing', () => {
  eq(bytes('; only a comment\n\n   \nHALT ; stop\n'), [0x00, 0x0F]);
  eq(Array.from(assemble('').bytes), []);
});

test('errors: unknown instruction', () => {
  throws(() => assemble('FOO r1, r2'), /FOO/);
  throws(() => assemble('MOV r1, 1\nJXX 5'), /JXX/);
  throws(() => assemble('.bogus 1'), /bogus/);
});

test('errors: unknown symbol', () => {
  throws(() => assemble('MOV r1, nope'), /nope/);
  throws(() => assemble('.word missing'), /missing/);
  throws(() => assemble('JMP there+4'), /there/);
  throws(() => assemble('LDW r1, [r2+gone]'), /gone/);
});

test('errors: duplicate label', () => {
  throws(() => assemble('a: HALT\na: HALT'), /a/);
  throws(() => assemble('x:\ny:\nx:'), /duplicate/i);
});

test('errors: wrong operand count', () => {
  for (const src of ['MOV r1', 'MOV', 'ADD r1, r2, r3', 'HALT r1', 'RET 1', 'PUSH', 'PUSH r1, r2', 'POP', 'POP r1, r2',
    'JMP', 'LDW r1', 'STW r1, [r2], r3', 'SEQ', 'IEN', 'WAIT r1']) {
    throws(() => assemble(src), null, src);
  }
});

test('errors: bad register and bad memory operand', () => {
  throws(() => assemble('MOV 5, r1'), null, 'number as register a');
  throws(() => assemble('MOV r16, 1'), null, 'r16');
  throws(() => assemble('POP 4'), null, 'POP 4');
  throws(() => assemble('LDW r1, r2'), null, 'LDW without brackets');
  throws(() => assemble('STW r1, 0x40000'), null, 'STW without brackets');
});

test('error messages name the file and line', () => {
  throws(() => assemble('HALT\nHALT\nBAD', { file: 'prog.s' }), /prog\.s:3/);
});

// One line per operand form, for every mnemonic in the ISA table.
function everyMnemonic() {
  const forms = {
    '': [''],
    as: [' r1, r2', ' r3, 100', ' r4, -7', ' r5, 0x12345', ' r6, sp+12', ' r7, fp-8', ' r8, 0x80000000', ' z, r0', ' r9, 0', ' r10, r11+0'],
    am: [' r1, [r2]', ' r3, [0x40000]', ' r4, [fp-4]', ' r5, [r6+16]', ' r7, [4]', ' r8, [0xF0018]', ' r9, [-4]'],
    s: [' r1', ' 0x200', ' r2+4', ' r2-4', ' 7', ' -1', ' z', ' sp+0x10000'],
    a: [' r9', ' r0', ' sp', ' z'],
  };
  const lines = [];
  for (const name of Object.keys(ISA)) for (const f of forms[ISA[name][1]]) lines.push(name + f);
  return lines;
}

test('round trip: assemble, disassemble, reassemble gives identical bytes', () => {
  const src = everyMnemonic();
  for (const name of Object.keys(ISA)) ok(src.some(l => l.split(' ')[0] === name), name + ' is in the program');
  const first = assemble(src.join('\n'));
  const text = disassemble(first.bytes, first.origin);
  eq(text.length, src.length, 'one disassembly line per instruction');
  text.forEach((line, i) => eq(line.split(' ')[0], src[i].split(' ')[0], 'mnemonic of line ' + i));
  const second = assemble(text.join('\n'));
  eq(Array.from(second.bytes), Array.from(first.bytes));
  ok(first.bytes.length > 400);
});

test('round trip of a real program with labels and jumps', () => {
  const first = assemble(`start: MOV r1, 0
    MOV r2, 1
loop: ADD r1, r2
    ADD r2, 1
    CMP r2, 10
    JLE loop
    CALL out
    HALT
out: STW r1, [0xF0018]
    RET`);
  const text = disassemble(first.bytes, first.origin);
  eq(Array.from(assemble(text.join('\n')).bytes), Array.from(first.bytes));
  eq(text[2], 'ADD r1, r2');
  eq(text[text.length - 1], 'RET');
});
