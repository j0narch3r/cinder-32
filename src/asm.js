// CINDER-32 assembler. See "Assembler syntax" in docs/isa.md.
// assemble(source, { include(name) -> text, file }) -> { origin, bytes, symbols, lines }
(function (root) {
  'use strict';
  const C = (typeof module !== 'undefined' && module.exports) ? require('./cpu.js') : root.CINDER;

  const REGS = {};
  C.REG_NAMES.forEach((n, i) => { REGS[n] = i; });
  REGS.r13 = 13; REGS.r14 = 14;

  function stripComment(line) {
    let q = null;
    for (let i = 0; i < line.length; i++) {
      const ch = line[i];
      if (q) { if (ch === '\\') i++; else if (ch === q) q = null; }
      else if (ch === '"' || ch === "'") q = ch;
      else if (ch === ';') return line.slice(0, i);
    }
    return line;
  }

  function splitArgs(text) {
    const out = []; let cur = '', q = null;
    for (let i = 0; i < text.length; i++) {
      const ch = text[i];
      if (q) { cur += ch; if (ch === '\\') cur += text[++i]; else if (ch === q) q = null; }
      else if (ch === '"' || ch === "'") { q = ch; cur += ch; }
      else if (ch === ',') { out.push(cur.trim()); cur = ''; }
      else cur += ch;
    }
    if (cur.trim() !== '' || out.length) out.push(cur.trim());
    return out;
  }

  function parseString(tok, where) {
    if (tok.length < 2 || tok[0] !== '"' || tok[tok.length - 1] !== '"') throw new Error(where + 'expected a string');
    const out = [];
    for (let i = 1; i < tok.length - 1; i++) {
      let ch = tok[i];
      if (ch === '\\') {
        const e = tok[++i];
        ch = e === 'n' ? '\n' : e === '0' ? '\0' : e === 't' ? '\t' : e;
      }
      out.push(ch.charCodeAt(0) & 255);
    }
    return out;
  }

  // Split "a + b - c" into signed terms.
  function terms(expr, where) {
    const out = []; let sign = 1, cur = '', i = 0;
    const flush = () => { if (cur.trim() === '') throw new Error(where + 'bad expression "' + expr + '"'); out.push({ sign, text: cur.trim() }); cur = ''; };
    expr = expr.trim();
    if (expr[0] === '-') { sign = -1; i = 1; } else if (expr[0] === '+') i = 1;
    for (; i < expr.length; i++) {
      const ch = expr[i];
      if (ch === "'") { cur += expr.slice(i, i + 3); i += 2; }
      else if (ch === '+' || ch === '-') { flush(); sign = ch === '+' ? 1 : -1; }
      else cur += ch;
    }
    flush();
    return out;
  }

  function evalTerms(ts, symbols, where) {
    let v = 0;
    for (const t of ts) {
      let x;
      if (/^0x[0-9a-f]+$/i.test(t.text)) x = parseInt(t.text, 16) | 0;
      else if (/^[0-9]+$/.test(t.text)) x = parseInt(t.text, 10) | 0;
      else if (/^'.'$/.test(t.text)) x = t.text.charCodeAt(1);
      else if (Object.prototype.hasOwnProperty.call(symbols, t.text)) x = symbols[t.text];
      else throw new Error(where + 'unknown symbol "' + t.text + '"');
      v = (v + t.sign * x) | 0;
    }
    return v;
  }

  // Parse a source operand. Returns { reg, ts } where ts is null for the short form.
  function parseSource(text, where) {
    const ts = terms(text, where);
    const first = ts[0];
    if (first.sign === 1 && Object.prototype.hasOwnProperty.call(REGS, first.text.toLowerCase())) {
      const reg = REGS[first.text.toLowerCase()];
      return { reg, ts: ts.length > 1 ? ts.slice(1) : null };
    }
    return { reg: 15, ts };
  }

  function assemble(source, opts) {
    opts = opts || {};
    const items = [];      // { addr, kind, ... }
    const symbols = {};
    const lines = [];      // listing: { addr, size, text, file, line }
    let addr = 0, depth = 0;

    function pass1(text, file) {
      if (++depth > 16) throw new Error('includes nested too deeply');
      const src = text.split('\n');
      for (let ln = 0; ln < src.length; ln++) {
        const where = file + ':' + (ln + 1) + ': ';
        let line = stripComment(src[ln]).trim();
        let m;
        while ((m = /^([A-Za-z_.$][\w.$]*):/.exec(line))) {
          if (Object.prototype.hasOwnProperty.call(symbols, m[1])) throw new Error(where + 'duplicate label "' + m[1] + '"');
          symbols[m[1]] = addr;
          line = line.slice(m[0].length).trim();
        }
        if (line === '') continue;
        const sp = line.search(/\s/);
        const word = (sp < 0 ? line : line.slice(0, sp));
        const rest = sp < 0 ? '' : line.slice(sp + 1).trim();
        const args = splitArgs(rest);
        const start = addr;
        const item = { addr, where, text: src[ln], file, line: ln + 1 };
        if (word[0] === '.') {
          const d = word.toLowerCase();
          if (d === '.org') { addr = evalTerms(terms(rest, where), symbols, where) >>> 0; continue; }
          if (d === '.equ') { symbols[args[0]] = evalTerms(terms(args[1], where), symbols, where); continue; }
          if (d === '.include') {
            const name = parseString(rest, where).map(c => String.fromCharCode(c)).join('');
            if (!opts.include) throw new Error(where + 'no include resolver');
            const inc = opts.include(name);
            if (inc == null) throw new Error(where + 'cannot include "' + name + '"');
            pass1(inc, name);
            continue;
          }
          if (d === '.word') { item.kind = 'word'; item.exprs = args.map(a => terms(a, where)); addr += 4 * args.length; }
          else if (d === '.byte') { item.kind = 'byte'; item.exprs = args.map(a => terms(a, where)); addr += args.length; }
          else if (d === '.ascii' || d === '.asciz') {
            item.kind = 'raw'; item.bytes = parseString(rest, where);
            if (d === '.asciz') item.bytes.push(0);
            addr += item.bytes.length;
          } else if (d === '.zero') { item.kind = 'raw'; item.bytes = new Array(evalTerms(terms(rest, where), symbols, where)).fill(0); addr += item.bytes.length; }
          else if (d === '.align') {
            const n = evalTerms(terms(rest, where), symbols, where);
            item.kind = 'raw'; item.bytes = new Array((n - (addr % n)) % n).fill(0); addr += item.bytes.length;
          } else throw new Error(where + 'unknown directive ' + word);
        } else {
          const op = C.BYNAME[word.toUpperCase()];
          if (!op) throw new Error(where + 'unknown instruction "' + word + '"');
          item.kind = 'ins'; item.op = op; item.a = 0; item.src = { reg: 15, ts: null };
          const need = { '': 0, as: 2, am: 2, s: 1, a: 1 }[op.kind];
          if (args.length !== need) throw new Error(where + op.name + ' takes ' + need + ' operand(s)');
          const reg = t => {
            const k = t.toLowerCase();
            if (!Object.prototype.hasOwnProperty.call(REGS, k)) throw new Error(where + 'expected a register, got "' + t + '"');
            return REGS[k];
          };
          if (op.kind === 'as') { item.a = reg(args[0]); item.src = parseSource(args[1], where); }
          else if (op.kind === 'am') {
            item.a = reg(args[0]);
            const mm = /^\[(.*)\]$/.exec(args[1]);
            if (!mm) throw new Error(where + 'expected a memory operand like [r1+4]');
            item.src = parseSource(mm[1], where);
          } else if (op.kind === 's') item.src = parseSource(args[0], where);
          else if (op.kind === 'a') item.a = reg(args[0]);
          addr += item.src.ts ? 6 : 2;
        }
        item.size = addr - start;
        items.push(item);
      }
      depth--;
    }

    pass1(source, opts.file || 'input');

    // Pass 2: all symbols are known. Emit bytes.
    const mem = new Map();
    let lo = Infinity, hi = 0;
    const put = (a, b) => { mem.set(a, b & 255); if (a < lo) lo = a; if (a + 1 > hi) hi = a + 1; };
    for (const it of items) {
      let a = it.addr;
      if (it.kind === 'raw') for (const b of it.bytes) put(a++, b);
      else if (it.kind === 'byte') for (const e of it.exprs) put(a++, evalTerms(e, symbols, it.where));
      else if (it.kind === 'word') for (const e of it.exprs) { const v = evalTerms(e, symbols, it.where); put(a++, v); put(a++, v >> 8); put(a++, v >> 16); put(a++, v >> 24); }
      else {
        const long = it.src.ts !== null;
        put(a++, it.op.code | (long ? 0x80 : 0));
        put(a++, (it.a << 4) | it.src.reg);
        if (long) { const v = evalTerms(it.src.ts, symbols, it.where); put(a++, v); put(a++, v >> 8); put(a++, v >> 16); put(a++, v >> 24); }
      }
      lines.push({ addr: it.addr, size: it.size, text: it.text, file: it.file, line: it.line });
    }
    if (lo === Infinity) { lo = 0; hi = 0; }
    const bytes = new Uint8Array(hi - lo);
    for (const [a, b] of mem) bytes[a - lo] = b;
    return { origin: lo, bytes, symbols, lines };
  }

  // Disassemble a byte range into text lines.
  function disassemble(bytes, origin) {
    const out = []; let a = 0;
    while (a < bytes.length) { const d = C.disasm(bytes, a); out.push(d.text); a += d.size; }
    return out;
  }

  const api = { assemble, disassemble };
  root.CINDER_ASM = api;
  if (typeof module !== 'undefined' && module.exports) module.exports = api;
})(typeof globalThis !== 'undefined' ? globalThis : this);
