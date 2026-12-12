// Tally compiler. Tally is the small high-level language of this machine. See docs/language.md.
// compile(source, { file, include(name) -> text, origin, header }) -> { asm }
// The output is CINDER-32 assembly text for src/asm.js.
(function (root) {
  'use strict';

  const KEYWORDS = new Set(['func', 'var', 'const', 'if', 'else', 'while', 'for', 'break', 'continue', 'return', 'include', 'extern']);
  const OPS = ['<<=', '>>=', '==', '!=', '<=', '>=', '<<', '>>', '&&', '||', '+=', '-=', '*=', '/=', '%=', '&=', '|=', '^=', '++', '--',
    '+', '-', '*', '/', '%', '&', '|', '^', '~', '!', '<', '>', '=', '(', ')', '[', ']', '{', '}', ',', ';'];
  const ESC = { n: 10, t: 9, 0: 0, '\\': 92, "'": 39, '"': 34 };

  function tokenize(src, file) {
    const toks = []; let i = 0, line = 1;
    const fail = msg => { throw new Error(file + ':' + line + ': ' + msg); };
    const reNum = /0[xX][0-9a-fA-F]+|[0-9]+/y, reId = /[A-Za-z_]\w*/y;
    while (i < src.length) {
      const ch = src[i];
      if (ch === '\n') { line++; i++; continue; }
      if (ch === ' ' || ch === '\t' || ch === '\r') { i++; continue; }
      if (src.startsWith('//', i)) { while (i < src.length && src[i] !== '\n') i++; continue; }
      if (src.startsWith('/*', i)) {
        const e = src.indexOf('*/', i + 2); if (e < 0) fail('comment is not closed');
        for (let k = i; k < e; k++) if (src[k] === '\n') line++;
        i = e + 2; continue;
      }
      reNum.lastIndex = i; let m = reNum.exec(src);
      if (m) { toks.push({ t: 'num', v: (/^0[xX]/.test(m[0]) ? parseInt(m[0], 16) : parseInt(m[0], 10)) | 0, line, file }); i += m[0].length; continue; }
      reId.lastIndex = i; m = reId.exec(src);
      if (m) { toks.push({ t: KEYWORDS.has(m[0]) ? 'kw' : 'id', v: m[0], line, file }); i += m[0].length; continue; }
      if (ch === "'") {
        let c = src[i + 1], n = 3;
        if (c === '\\') { c = ESC[src[i + 2]]; if (c === undefined) fail('bad escape'); n = 4; } else c = c.charCodeAt(0);
        if (src[i + n - 1] !== "'") fail('bad character literal');
        toks.push({ t: 'num', v: c, line, file }); i += n; continue;
      }
      if (ch === '"') {
        const bytes = []; i++;
        while (i < src.length && src[i] !== '"') {
          if (src[i] === '\n') fail('string is not closed');
          if (src[i] === '\\') { const c = ESC[src[i + 1]]; if (c === undefined) fail('bad escape'); bytes.push(c); i += 2; }
          else { bytes.push(src.charCodeAt(i) & 255); i++; }
        }
        if (i >= src.length) fail('string is not closed');
        i++; toks.push({ t: 'str', v: bytes, line, file }); continue;
      }
      const op = OPS.find(o => src.startsWith(o, i));
      if (!op) fail('unexpected character "' + ch + '"');
      toks.push({ t: 'op', v: op, line, file }); i += op.length;
    }
    toks.push({ t: 'eof', v: '<end of file>', line, file });
    return toks;
  }

  function foldBin(op, a, b, fail) {
    switch (op) {
      case '+': return (a + b) | 0; case '-': return (a - b) | 0; case '*': return Math.imul(a, b);
      case '/': if (b === 0) fail('division by zero in a constant'); return (a / b) | 0;
      case '%': if (b === 0) fail('division by zero in a constant'); return (a % b) | 0;
      case '&': return a & b; case '|': return a | b; case '^': return a ^ b;
      case '<<': return a << (b & 31); case '>>': return a >> (b & 31);
      case '==': return a === b ? 1 : 0; case '!=': return a !== b ? 1 : 0;
      case '<': return a < b ? 1 : 0; case '<=': return a <= b ? 1 : 0;
      case '>': return a > b ? 1 : 0; case '>=': return a >= b ? 1 : 0;
      case '&&': return (a && b) ? 1 : 0; case '||': return (a || b) ? 1 : 0;
    }
  }

  const LEVELS = [['||'], ['&&'], ['|'], ['^'], ['&'], ['==', '!='], ['<', '<=', '>', '>='], ['<<', '>>'], ['+', '-'], ['*', '/', '%']];
  const ARITH = { '+': 'ADD', '-': 'SUB', '*': 'MUL', '/': 'DIV', '%': 'MOD', '&': 'AND', '|': 'OR', '^': 'XOR', '<<': 'SHL', '>>': 'SAR' };
  const CMPS = { '==': 'EQ', '!=': 'NE', '<': 'LT', '>=': 'GE', '>': 'GT', '<=': 'LE' };
  const INV = { EQ: 'NE', NE: 'EQ', LT: 'GE', GE: 'LT', GT: 'LE', LE: 'GT' };
  const BUILTINS = { peek: 1, peekw: 1, poke: 2, pokew: 2, fill: 3, copy: 3, sys: -1, wait: 0, halt: 0, ien: 1 };

  function compile(source, opts) {
    opts = opts || {};
    const consts = new Map(), globals = new Map(), funcs = new Map();
    const globalList = [], funcList = [], strings = [];
    const included = new Set();
    let toks, pos;

    const fail = (msg, tok) => { tok = tok || toks[pos]; throw new Error(tok.file + ':' + tok.line + ': ' + msg); };
    const peek = () => toks[pos];
    const next = () => toks[pos++];
    const is = v => { const t = toks[pos]; return (t.t === 'op' || t.t === 'kw') && t.v === v; };
    const accept = v => { if (is(v)) { pos++; return true; } return false; };
    const expect = v => { if (!accept(v)) fail('expected "' + v + '" but found "' + (peek().t === 'str' ? 'string' : peek().v) + '"'); };
    const ident = () => { const t = next(); if (t.t !== 'id') fail('expected a name but found "' + t.v + '"', t); return t.v; };
    const declared = name => consts.has(name) || globals.has(name) || funcs.has(name) || Object.prototype.hasOwnProperty.call(BUILTINS, name);
    const strLabel = bytes => { strings.push(bytes); return 'S' + (strings.length - 1); };

    // ---- expressions ---------------------------------------------------
    function expr(level) {
      level = level || 0;
      if (level >= LEVELS.length) return unary();
      let l = expr(level + 1);
      for (;;) {
        const t = peek();
        if (t.t !== 'op' || !LEVELS[level].includes(t.v)) return l;
        pos++;
        const r = expr(level + 1);
        if (l.t === 'num' && r.t === 'num') l = { t: 'num', v: foldBin(t.v, l.v, r.v, m => fail(m, t)) };
        else l = { t: 'bin', op: t.v, l, r, tok: t };
      }
    }
    function unary() {
      const t = peek();
      if (t.t === 'op' && (t.v === '-' || t.v === '!' || t.v === '~')) {
        pos++;
        const e = unary();
        if (e.t === 'num') return { t: 'num', v: t.v === '-' ? (-e.v) | 0 : t.v === '~' ? ~e.v : (e.v ? 0 : 1) };
        return { t: 'un', op: t.v, e };
      }
      return postfix();
    }
    function postfix() {
      let e = primary();
      while (is('[')) {
        const tok = next();
        const index = expr(); expect(']');
        e = { t: 'idx', base: e, index, tok };
      }
      return e;
    }
    function primary() {
      const t = next();
      if (t.t === 'num') return { t: 'num', v: t.v };
      if (t.t === 'str') return { t: 'str', label: strLabel(t.v) };
      if (t.t === 'op' && t.v === '(') { const e = expr(); expect(')'); return e; }
      if (t.t === 'id') {
        if (is('(')) {
          pos++;
          const args = [];
          if (!is(')')) do args.push(expr()); while (accept(','));
          expect(')');
          return { t: 'call', name: t.v, args, tok: t };
        }
        if (consts.has(t.v)) return { t: 'num', v: consts.get(t.v) };
        return { t: 'var', name: t.v, tok: t };
      }
      fail('unexpected "' + (t.t === 'str' ? 'string' : t.v) + '" in an expression', t);
    }
    function constExpr() {
      const tok = peek(); const e = expr();
      if (e.t !== 'num') fail('expected a constant value', tok);
      return e.v;
    }

    // ---- statements ----------------------------------------------------
    function simple() {
      const tok = peek();
      const e = expr();
      const t = peek();
      if (t.t === 'op' && (t.v === '=' || /^(\+|-|\*|\/|%|&|\||\^|<<|>>)=$/.test(t.v) || t.v === '++' || t.v === '--')) {
        if (e.t !== 'var' && e.t !== 'idx') fail('cannot assign to this expression', tok);
        pos++;
        if (t.v === '=') return { t: 'assign', target: e, e: expr(), tok };
        if (t.v === '++' || t.v === '--') return { t: 'assign', target: e, e: { t: 'bin', op: t.v[0], l: e, r: { t: 'num', v: 1 }, tok: t }, tok };
        return { t: 'assign', target: e, e: { t: 'bin', op: t.v.slice(0, -1), l: e, r: expr(), tok: t }, tok };
      }
      return { t: 'expr', e, tok };
    }
    function block() {
      expect('{');
      const body = [];
      while (!is('}')) { if (peek().t === 'eof') fail('missing "}"'); body.push(statement()); }
      pos++;
      return { t: 'block', body };
    }
    function statement() {
      const tok = peek();
      if (is('{')) return block();
      if (accept('var')) {
        const name = ident(); let size = null, init = null;
        if (accept('[')) { size = constExpr(); expect(']'); if (size < 1) fail('array size must be at least 1', tok); }
        else if (accept('=')) init = expr();
        expect(';');
        return { t: 'local', name, size, init, tok };
      }
      if (accept('if')) {
        expect('('); const c = expr(); expect(')');
        const a = statement(); const b = accept('else') ? statement() : null;
        return { t: 'if', c, a, b };
      }
      if (accept('while')) { expect('('); const c = expr(); expect(')'); return { t: 'while', c, body: statement() }; }
      if (accept('for')) {
        expect('(');
        const init = is(';') ? null : simple(); expect(';');
        const c = is(';') ? null : expr(); expect(';');
        const step = is(')') ? null : simple(); expect(')');
        return { t: 'for', init, c, step, body: statement() };
      }
      if (accept('break')) { expect(';'); return { t: 'break', tok }; }
      if (accept('continue')) { expect(';'); return { t: 'continue', tok }; }
      if (accept('return')) { const e = is(';') ? null : expr(); expect(';'); return { t: 'return', e }; }
      const s = simple(); expect(';');
      return s;
    }

    // ---- top level -----------------------------------------------------
    function initValue() {
      const tok = peek(); const e = expr();
      if (e.t === 'num') return String(e.v);
      if (e.t === 'str') return e.label;
      fail('a global initializer must be a constant or a string', tok);
    }
    function parseFile(text, file) {
      const saved = [toks, pos];
      toks = tokenize(text, file); pos = 0;
      while (peek().t !== 'eof') {
        const tok = peek();
        if (accept('include')) {
          const t = next(); if (t.t !== 'str') fail('expected a file name string', t);
          expect(';');
          const name = String.fromCharCode.apply(null, t.v);
          if (included.has(name)) continue;
          included.add(name);
          const inc = opts.include ? opts.include(name) : null;
          if (inc == null) fail('cannot include "' + name + '"', t);
          parseFile(inc, name);
        } else if (accept('const')) {
          const name = ident(); if (declared(name)) fail('"' + name + '" is already defined', tok);
          expect('='); consts.set(name, constExpr()); expect(';');
        } else if (accept('var')) {
          const name = ident(); if (declared(name)) fail('"' + name + '" is already defined', tok);
          const g = { name, label: 'g_' + name, array: false, size: 1, init: null };
          if (accept('[')) {
            g.array = true; g.size = is(']') ? 0 : constExpr(); expect(']');
            if (accept('=')) {
              expect('{'); g.init = [];
              if (!is('}')) do g.init.push(initValue()); while (accept(',') && !is('}'));
              expect('}');
              if (g.size === 0) g.size = g.init.length;
              if (g.init.length > g.size) fail('too many initializers for "' + name + '"', tok);
            }
            if (g.size < 1) fail('array "' + name + '" needs a size', tok);
          } else if (accept('=')) g.init = [initValue()];
          expect(';');
          globals.set(name, g); globalList.push(g);
        } else if (is('func') || is('extern')) {
          const ext = accept('extern'); expect('func');
          const name = ident(); if (declared(name)) fail('"' + name + '" is already defined', tok);
          expect('(');
          const params = [];
          if (!is(')')) do params.push(ident()); while (accept(','));
          expect(')');
          const f = { name, label: 'f_' + name, params, ext, tok };
          funcs.set(name, f);
          if (ext) expect(';'); else { f.body = block(); funcList.push(f); }
        } else fail('expected "func", "var", "const" or "include" but found "' + tok.v + '"', tok);
      }
      [toks, pos] = saved;
    }

    parseFile(source, opts.file || 'input');

    // ---- code generation -------------------------------------------------
    const out = [];
    let labelN = 0;
    const newLabel = () => 'L' + (labelN++);
    const emit = s => out.push('    ' + s);
    const label = l => out.push(l + ':');
    const plus = (base, k) => k === 0 ? base : k < 0 ? base + '-' + (-k) : base + '+' + k;
    let scopes, frame, loops, retLabel, fn;
    const cfail = (msg, tok) => { throw new Error((tok ? tok.file + ':' + tok.line : (fn ? fn.tok.file + ': in ' + fn.name : '?')) + ': ' + msg); };

    function resolve(name, tok) {
      for (let i = scopes.length - 1; i >= 0; i--) if (scopes[i].has(name)) return scopes[i].get(name);
      if (globals.has(name)) { const g = globals.get(name); return { kind: g.array ? 'garray' : 'gvar', label: g.label }; }
      if (funcs.has(name)) return { kind: 'func', label: funcs.get(name).label };
      cfail('unknown name "' + name + '"', tok);
    }
    const isLeaf = e => e.t === 'num' || e.t === 'str' || e.t === 'var';
    function loadLeaf(e, reg) {
      if (e.t === 'num') return emit(e.v === 0 ? 'MOV ' + reg + ', z' : 'MOV ' + reg + ', ' + e.v);
      if (e.t === 'str') return emit('MOV ' + reg + ', ' + e.label);
      const s = resolve(e.name, e.tok);
      if (s.kind === 'local') emit('LDW ' + reg + ', [' + plus('fp', s.off) + ']');
      else if (s.kind === 'larray') emit('MOV ' + reg + ', ' + plus('fp', s.off));
      else if (s.kind === 'gvar') emit('LDW ' + reg + ', [' + s.label + ']');
      else emit('MOV ' + reg + ', ' + s.label);
    }
    // Leave l in r0. Return an operand string for r (a number or r1).
    function operands(l, r) {
      if (r.t === 'num') { gen(l); return String(r.v); }
      if (isLeaf(r)) { gen(l); loadLeaf(r, 'r1'); return 'r1'; }
      gen(l); emit('PUSH r0'); gen(r); emit('MOV r1, r0'); emit('POP r0'); return 'r1';
    }
    // Compute the address of base[index]. Uses r0 and r1. Returns an operand string.
    function elemAddr(e) {
      const sym = e.base.t === 'var' ? resolve(e.base.name, e.base.tok) : null;
      const arr = sym && (sym.kind === 'garray' || sym.kind === 'larray') ? sym : null;
      if (e.index.t === 'num') {
        const k = 4 * e.index.v;
        if (arr && arr.kind === 'garray') return plus(arr.label, k);
        if (arr) return plus('fp', arr.off + k);
        gen(e.base); return plus('r0', k);
      }
      if (arr || isLeaf(e.base)) {
        gen(e.index); emit('SHL r0, 2');
        if (arr && arr.kind === 'garray') return 'r0+' + arr.label;
        if (arr) { emit('ADD r0, fp'); return plus('r0', arr.off); }
        loadLeaf(e.base, 'r1'); emit('ADD r0, r1'); return 'r0';
      }
      gen(e.base); emit('PUSH r0'); gen(e.index); emit('SHL r0, 2'); emit('POP r1'); emit('ADD r0, r1');
      return 'r0';
    }
    function genCall(e) {
      const n = e.args.length, a = e.args;
      if (Object.prototype.hasOwnProperty.call(BUILTINS, e.name) && !funcs.has(e.name)) {
        const want = BUILTINS[e.name];
        if (want >= 0 && n !== want) cfail(e.name + ' takes ' + want + ' argument(s)', e.tok);
        switch (e.name) {
          case 'peek': gen(a[0]); emit('LDB r0, [r0]'); return;
          case 'peekw': gen(a[0]); emit('LDW r0, [r0]'); return;
          case 'poke': case 'pokew': {
            let r = operands(a[0], a[1]);
            if (r !== 'r1') { emit('MOV r1, ' + r); }
            emit((e.name === 'poke' ? 'STB' : 'STW') + ' r1, [r0]'); return;
          }
          case 'fill': case 'copy':
            gen(a[0]); emit('PUSH r0'); gen(a[1]); emit('PUSH r0'); gen(a[2]); emit('POP r2'); emit('POP r1');
            emit((e.name === 'fill' ? 'FILL' : 'COPY') + ' r1, r2'); return;
          case 'wait': emit('WAIT'); return;
          case 'halt': emit('HALT'); return;
          case 'ien': gen(a[0]); emit('IEN r0'); return;
          case 'sys': {
            if (n < 1 || n > 6 || a[0].t !== 'num') cfail('sys needs a constant call number and at most 5 arguments', e.tok);
            const rest = a.slice(1);
            if (rest.every(isLeaf)) rest.forEach((x, i) => loadLeaf(x, 'r' + (i + 1)));
            else {
              rest.forEach(x => { gen(x); emit('PUSH r0'); });
              for (let i = rest.length; i >= 1; i--) emit('POP r' + i);
            }
            emit('SYS ' + a[0].v); return;
          }
        }
      }
      let target, sym = null;
      if (funcs.has(e.name) && !scopes.some(s => s.has(e.name))) {
        const f = funcs.get(e.name);
        if (f.params.length !== n) cfail('"' + e.name + '" takes ' + f.params.length + ' argument(s), but ' + n + ' were given', e.tok);
        target = f.label;
      } else {
        sym = resolve(e.name, e.tok);
        if (sym.kind !== 'local' && sym.kind !== 'gvar') cfail('"' + e.name + '" is not a function', e.tok);
      }
      for (const x of a) { if (x.t === 'num') emit('PUSH ' + x.v); else { gen(x); emit('PUSH r0'); } }
      if (sym) { loadLeaf({ t: 'var', name: e.name, tok: e.tok }, 'r0'); target = 'r0'; }
      emit('CALL ' + target);
      if (n) emit('ADD sp, ' + 4 * n);
    }
    function gen(e) {
      switch (e.t) {
        case 'num': case 'str': case 'var': loadLeaf(e, 'r0'); return;
        case 'idx': emit('LDW r0, [' + elemAddr(e) + ']'); return;
        case 'call': genCall(e); return;
        case 'un':
          gen(e.e);
          if (e.op === '-') emit('NEG r0, r0'); else if (e.op === '~') emit('NOT r0, r0');
          else { emit('CMP r0, 0'); emit('SEQ r0'); }
          return;
        case 'bin': {
          if (e.op === '&&' || e.op === '||') {
            const end = newLabel(), other = newLabel();
            if (e.op === '&&') { jump(e, other, false); emit('MOV r0, 1'); emit('JMP ' + end); label(other); emit('MOV r0, z'); }
            else { jump(e, other, true); emit('MOV r0, z'); emit('JMP ' + end); label(other); emit('MOV r0, 1'); }
            label(end); return;
          }
          const r = operands(e.l, e.r);
          if (CMPS[e.op]) { emit('CMP r0, ' + r); emit('S' + CMPS[e.op] + ' r0'); }
          else emit(ARITH[e.op] + ' r0, ' + r);
          return;
        }
      }
      cfail('internal error: cannot generate ' + e.t);
    }
    // Jump to target when e is true (when = true) or false (when = false).
    function jump(e, target, when) {
      if (e.t === 'num') { if (!!e.v === when) emit('JMP ' + target); return; }
      if (e.t === 'un' && e.op === '!') return jump(e.e, target, !when);
      if (e.t === 'bin' && CMPS[e.op]) {
        const r = operands(e.l, e.r);
        emit('CMP r0, ' + r);
        emit('J' + (when ? CMPS[e.op] : INV[CMPS[e.op]]) + ' ' + target);
        return;
      }
      if (e.t === 'bin' && (e.op === '&&' || e.op === '||')) {
        const both = (e.op === '&&') !== when;   // every part can decide alone
        if (both) { jump(e.l, target, when); jump(e.r, target, when); }
        else { const skip = newLabel(); jump(e.l, skip, !when); jump(e.r, target, when); label(skip); }
        return;
      }
      gen(e); emit('CMP r0, 0'); emit((when ? 'JNE ' : 'JEQ ') + target);
    }
    function alloc(name, words, kind, tok) {
      const scope = scopes[scopes.length - 1];
      if (scope.has(name)) cfail('"' + name + '" is already defined in this block', tok);
      if (consts.has(name)) cfail('"' + name + '" is already a constant', tok);
      frame += 4 * words;
      const s = { kind, off: -frame };
      scope.set(name, s);
      return s;
    }
    function genStmt(s) {
      switch (s.t) {
        case 'block':
          scopes.push(new Map()); s.body.forEach(genStmt); scopes.pop(); return;
        case 'local':
          if (s.size !== null) { alloc(s.name, s.size, 'larray', s.tok); return; }
          if (s.init) { gen(s.init); emit('STW r0, [' + plus('fp', alloc(s.name, 1, 'local', s.tok).off) + ']'); }
          else emit('STW z, [' + plus('fp', alloc(s.name, 1, 'local', s.tok).off) + ']');
          return;
        case 'assign': {
          const t = s.target;
          if (t.t === 'var') {
            const sym = resolve(t.name, t.tok);
            if (sym.kind !== 'local' && sym.kind !== 'gvar') cfail('cannot assign to "' + t.name + '"', s.tok);
            gen(s.e);
            emit('STW r0, [' + (sym.kind === 'local' ? plus('fp', sym.off) : sym.label) + ']');
            return;
          }
          if (isLeaf(s.e)) { const addr = elemAddr(t); loadLeaf(s.e, 'r2'); emit('STW r2, [' + addr + ']'); return; }
          gen(s.e); emit('PUSH r0');
          const addr = elemAddr(t);
          emit('POP r2'); emit('STW r2, [' + addr + ']');
          return;
        }
        case 'expr': gen(s.e); return;
        case 'if': {
          const elseL = newLabel();
          jump(s.c, elseL, false);
          genStmt(s.a);
          if (s.b) { const end = newLabel(); emit('JMP ' + end); label(elseL); genStmt(s.b); label(end); }
          else label(elseL);
          return;
        }
        case 'while': {
          const top = newLabel(), end = newLabel();
          label(top); jump(s.c, end, false);
          loops.push({ brk: end, cont: top }); genStmt(s.body); loops.pop();
          emit('JMP ' + top); label(end);
          return;
        }
        case 'for': {
          const top = newLabel(), cont = newLabel(), end = newLabel();
          scopes.push(new Map());
          if (s.init) genStmt(s.init);
          label(top); if (s.c) jump(s.c, end, false);
          loops.push({ brk: end, cont }); genStmt(s.body); loops.pop();
          label(cont); if (s.step) genStmt(s.step);
          emit('JMP ' + top); label(end);
          scopes.pop();
          return;
        }
        case 'break': case 'continue':
          if (!loops.length) cfail(s.t + ' outside a loop', s.tok);
          emit('JMP ' + (s.t === 'break' ? loops[loops.length - 1].brk : loops[loops.length - 1].cont));
          return;
        case 'return':
          if (s.e) gen(s.e); else emit('MOV r0, z');
          emit('JMP ' + retLabel);
          return;
      }
    }

    if (opts.header !== false) {
      if (!funcs.has('main') || funcs.get('main').ext) throw new Error((opts.file || 'input') + ': a program needs a function named main');
      if (funcs.get('main').params.length) throw new Error((opts.file || 'input') + ': main takes no parameters');
      out.push('.org ' + (opts.origin === undefined ? 0x40000 : opts.origin));
      emit('JMP f_main');
    }
    for (const f of funcList) {
      fn = f; scopes = [new Map()]; frame = 0; loops = []; retLabel = newLabel();
      const n = f.params.length;
      f.params.forEach((p, i) => {
        if (scopes[0].has(p)) cfail('duplicate parameter "' + p + '"', f.tok);
        scopes[0].set(p, { kind: 'local', off: 8 + 4 * (n - 1 - i) });
      });
      label(f.label);
      emit('PUSH fp'); emit('MOV fp, sp');
      const at = out.length; out.push('');
      f.body.body.forEach(genStmt);
      emit('MOV r0, z');
      label(retLabel);
      emit('MOV sp, fp'); emit('POP fp'); emit('RET');
      out[at] = frame ? '    SUB sp, ' + frame : '; no locals';
    }
    fn = null;
    out.push('.align 4');
    for (const g of globalList) {
      const init = g.init || [];
      label(g.label);
      for (let i = 0; i < init.length; i += 16) emit('.word ' + init.slice(i, i + 16).join(', '));
      if (g.size > init.length) emit('.zero ' + 4 * (g.size - init.length));
    }
    strings.forEach((bytes, i) => { label('S' + i); emit('.byte ' + bytes.concat([0]).join(', ')); });
    return { asm: out.join('\n') + '\n' };
  }

  const api = { compile, tokenize };
  root.TALLY = api;
  if (typeof module !== 'undefined' && module.exports) module.exports = api;
})(typeof globalThis !== 'undefined' ? globalThis : this);
