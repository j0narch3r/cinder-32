// Compiler tests: each small Tally program is compiled, assembled and run under the real kernel.
// Expected outputs come from docs/language.md, not from what the compiler prints.
const { test, eq, ok } = require('./harness.js');
const M = require('../tools/machine.js');

// Every program gets the library and p(n), which prints a number and a space.
const PRE = 'include "lib.tl";\nfunc p(n) { putn(n); putc(32); }\n';
const wrap32 = n => String(BigInt.asIntN(32, n));

function prog(name, src, expected) {
  test(name, () => {
    const r = M.runSource(PRE + src);
    eq(r.output, expected);
    ok(r.exited, 'the program did not end');
    eq(r.machine.lastFault, null, 'lastFault');
  });
}
// good must compile, bad must be rejected. The good twin shows that bad fails for the stated reason.
function bad(name, good, badSrc) {
  test('compile error: ' + name, () => {
    if (good !== null) M.buildProgram(PRE + good);
    let threw = false;
    try { M.buildProgram(PRE + badSrc); } catch (e) { threw = true; }
    ok(threw, 'the compiler accepted: ' + badSrc);
  });
}

// ---------- expressions ----------
prog('arithmetic and precedence (constants)', String.raw`
func main() {
    p(2 + 3 * 4); p((2 + 3) * 4); p(10 - 4 - 3); p(100 / 10 / 5); p(17 % 5 * 2);
    p(-3 * -3); p(2 * 3 + 4 * 5); p(1 + 2 << 3); p(1 << 2 + 1); p(7 & 3 == 3);
    p(1 | 2 ^ 3 & 4); p(5 > 3 == 1); p(1 < 2 < 3); p(3 > 2 > 1); p(-2 + 5);
    p(!0 + 1); p(~0); p(- -5); p(!5); p(!!7);
}`, '14 20 3 2 4 9 26 24 8 1 3 1 1 0 3 2 -1 5 0 1 ');

prog('arithmetic and precedence (variables)', String.raw`
func main() {
    var a = 2; var b = 3; var c = 4; var d = 5; var e = 17;
    p(a + b * c); p((a + b) * c); p(e - c - b); p(100 / d / a); p(e % d * a);
    p(-b * -b); p(a * b + c * d); p(1 + a << b); p(1 << a + 1); p(7 & b == 3);
    p(1 | a ^ b & c); p(d > b == 1); p(1 < a < b); p(b > a > 1); p(-a + d);
    p(!0 + 1); p(~a); p(- -d); p(!d); p(!!e); p(a - -b); p(!-a); p(~-1);
    p((a + b) * (c + d) - (d + 6) * (7 + 8));
    p(1 - (a - (b - (c - d))));
}`, '14 20 10 10 4 9 26 24 8 1 3 1 1 0 3 2 -3 5 0 1 5 0 0 -120 3 ');

prog('32-bit overflow wraps (variables)', String.raw`
func main() {
    var a = 2147483647; var b = 65536; var c = 100000; var m = a + 1;
    p(a + 1); p(b * b); p(c * c); p(a * 2); p(-a - 2); p(m - 1); p(a * a);
    var x = 123456789; var y = 987654321;
    p(x * y); p(m + m); p(-m);
}`, '-2147483648 0 1410065408 -2 2147483647 2147483647 1 ' + wrap32(123456789n * 987654321n) + ' 0 -2147483648 ');

prog('32-bit overflow wraps (constant folding)', String.raw`
const BIG = 0x7FFFFFFF * 0x7FFFFFFF;
const PROD = 123456789 * 987654321;
func main() {
    p(2147483647 + 1); p(65536 * 65536); p(46341 * 46341); p(100000 * 100000);
    p(BIG); p(PROD); p(-2147483647 - 2); p(1 << 31);
}`, '-2147483648 0 -2147479015 1410065408 1 ' + wrap32(123456789n * 987654321n) + ' 2147483647 -2147483648 ');

prog('negative division and remainder (variables)', String.raw`
func main() {
    var a = 7; var b = 2; var na = -7; var nb = -2;
    p(na / b); p(na % b); p(a / nb); p(a % nb); p(na / nb); p(na % nb); p(a / b); p(a % b);
    var z = 0; var m1 = -1;
    p(z / a); p(m1 / b); p(m1 % b); p(-9 / 3 + z); p(na % a); p(a / 8); p(na / 8);
}`, '-3 -1 -3 1 3 -1 3 1 0 0 -1 -3 0 0 0 ');

prog('negative division and remainder (constants)', String.raw`
const Q = -7 / 2;
const R = -7 % 2;
func main() {
    p(-7 / 2); p(-7 % 2); p(7 / -2); p(7 % -2); p(-7 / -2); p(-7 % -2); p(7 / 2); p(7 % 2);
    p(Q); p(R); p(-1 / 2); p(-1 % 2);
}`, '-3 -1 -3 1 3 -1 3 1 -3 -1 0 -1 ');

test('division by zero at run time is CPU fault 2', () => {
  const r = M.runSource(PRE + String.raw`
func main() {
    var z = 0;
    puts("before ");
    p(10 / z);
    puts("after");
}`);
  eq(r.output, 'before Stopped by CPU fault 2.\n');
  ok(r.exited, 'the program did not end');
  ok(r.machine.lastFault, 'lastFault is not set');
  eq(r.machine.lastFault.code, 2);
});

test('remainder by zero at run time is CPU fault 2', () => {
  const r = M.runSource(PRE + String.raw`
func mod(a, b) { return a % b; }
func main() {
    p(mod(7, 3));
    p(mod(7, 0));
    puts("after");
}`);
  eq(r.output, '1 Stopped by CPU fault 2.\n');
  ok(r.machine.lastFault, 'lastFault is not set');
  eq(r.machine.lastFault.code, 2);
});

prog('shifts (variables)', String.raw`
func main() {
    var n = -16; var one = 1; var s = 33;
    p(n >> 2); p(-one >> 31); p(one << 31); p(one << s); p(256 >> s);
    s = 32; p(5 << s); p(n >> s);
    s = -1; p(one << s);
    p(-7 >> one); p(one << 4); p(2147483647 >> 30); p(n << 1); p((one << 31) >> 31);
}`, '-4 -1 -2147483648 2 128 5 -16 -2147483648 -4 16 1 -32 -1 ');

prog('shifts (constants)', String.raw`
const S = 1 << 33;
func main() {
    p(-16 >> 2); p(-1 >> 31); p(1 << 33); p(256 >> 33); p(5 << 32); p(-7 >> 1); p(S); p(1 << 4 >> 2);
}`, '-4 -1 2 128 5 -4 2 4 ');

prog('bitwise operators', String.raw`
func main() {
    var a = 0xF0; var b = 0x3C; var m = -1;
    p(a & b); p(a | 0x0F); p(0xFF ^ 0x0F); p(~5); p(m & 0xFF); p(a ^ a); p(~a & 0xFF);
    p(0xF0 & 0x3C); p(0xF0 | 0x3C); p(0xF0 ^ 0x3C); p(m ^ 0x7FFFFFFF); p(6 & 3 | 8);
}`, '48 255 240 -6 255 0 15 48 252 204 -2147483648 10 ');

prog('comparisons give 1 or 0 and are signed', String.raw`
func main() {
    var a = 3; var b = 5; var lo = -2147483647 - 1; var hi = 2147483647;
    p(a < b); p(a > b); p(a <= 3); p(a >= 4); p(a == 3); p(a != 3); p(-1 < 1); p(b >= 5);
    p(lo < hi); p(hi < lo); p(lo <= hi); p(hi >= lo); p(hi > lo); p(lo > hi); p(lo == hi); p(lo != hi);
    p((a < b) + (b > a) + (a == a));
}`, '1 0 1 0 1 0 1 1 1 0 1 1 1 0 0 1 3 ');

prog('short-circuit && and || skip the right side', String.raw`
var count;
func hit(v) { count++; return v; }
func main() {
    var t = 1; var f = 0;
    p(f && hit(1)); p(count);
    p(t || hit(1)); p(count);
    p(t && hit(5)); p(count);
    p(f || hit(0)); p(count);
    p(0 && hit(1)); p(1 || hit(1)); p(count);
    p(2 && 3); p(f || 7); p(t || f && f); p(f && t || t);
    if (f && hit(1)) puts("X");
    if (t || hit(1)) puts("Y");
    p(count);
}`, '0 0 1 0 1 1 0 2 0 1 2 1 1 1 1 Y2 ');

// ---------- control flow ----------
prog('if / else chains', String.raw`
func grade(n) {
    if (n >= 90) return 'A';
    else if (n >= 80) return 'B';
    else if (n >= 70) { return 'C'; }
    else return 'F';
}
func main() {
    putc(grade(95)); putc(grade(90)); putc(grade(85)); putc(grade(70)); putc(grade(-5));
    var x = 4;
    if (x == 4) puts("yes"); else puts("no");
    if (x != 4) { puts("no"); } else { puts("yes"); }
    if (0) puts("never");
    if (x) { if (x > 10) puts("big"); else puts("small"); }
}`, 'AABCFyesyessmall');

prog('while, for, break and continue', String.raw`
func main() {
    var i = 0; var s = 0;
    while (1) { i++; if (i > 10) break; if (i % 2 == 0) continue; s += i; }
    p(s); p(i);
    for (i = 0; i < 10; i++) { if (i == 3) continue; if (i == 6) break; putn(i); }
    putc(' '); p(i);
    s = 0;
    for (i = 10; i > 0; i -= 3) s += i;
    p(s); p(i);
    i = 5;
    while (i) i--;
    p(i);
    while (0) puts("never");
    for (i = 0; i < 0; i++) puts("never");
    p(i);
}`, '25 11 01245 6 22 -2 0 0 ');

prog('nested loops; break leaves only the inner loop', String.raw`
func main() {
    var i; var j;
    for (i = 1; i <= 3; i++) { for (j = 1; j <= 3; j++) p(i * j); putc('\n'); }
    for (i = 0; i < 3; i++) { for (j = 0; j < 6; j++) { if (j > i) break; putc('*'); } putc('\n'); }
    var n = 0;
    i = 0;
    while (i < 4) { j = 0; while (j < 4) { j++; if (j == 2) continue; n++; } i++; }
    p(n);
}`, '1 2 3 \n2 4 6 \n3 6 9 \n*\n**\n***\n12 ');

// ---------- functions ----------
prog('recursion: factorial and fibonacci', String.raw`
func fact(n) { if (n <= 1) return 1; return n * fact(n - 1); }
func fib(n) { if (n < 2) return n; return fib(n - 1) + fib(n - 2); }
func main() { p(fact(0)); p(fact(5)); p(fact(10)); p(fact(12)); p(fact(13)); p(fib(1)); p(fib(10)); p(fib(20)); }
`, '1 120 3628800 479001600 1932053504 1 55 6765 ');

prog('mutual recursion with forward references', String.raw`
func main() { p(is_even(10)); p(is_odd(7)); p(is_even(7)); p(is_odd(0)); p(total); }
func is_even(n) { total++; if (n == 0) return 1; return is_odd(n - 1); }
func is_odd(n) { total++; if (n == 0) return 0; return is_even(n - 1); }
var total;
`, '1 1 0 0 28 ');

prog('deep recursion (depth 2000)', String.raw`
func depth(n) { if (n == 0) return 0; return 1 + depth(n - 1); }
func sum(n) { if (n == 0) return 0; return n + sum(n - 1); }
func main() { p(depth(2000)); p(sum(2000)); }
`, '2000 2001000 ');

prog('many parameters and argument order', String.raw`
var g;
func digits(a, b, c, d, e, f, g2, h) { return a + b * 10 + c * 100 + d * 1000 + e * 10000 + f * 100000 + g2 * 1000000 + h * 10000000; }
func nxt() { g++; return g; }
func show(a, b, c) { p(a); p(b); p(c); }
func add(a, b) { return a + b; }
func sub(a, b) { return a - b; }
func main() {
    p(digits(1, 2, 3, 4, 5, 6, 7, 8));
    show(nxt(), nxt(), nxt());
    p(add(add(1, 2), add(3, add(4, 5))));
    p(sub(10, 3) - sub(5, 1) * 2);
    p(sub(2, 9)); p(sub(sub(20, 5), sub(3, 8)));
}`, '87654321 1 2 3 15 -1 -7 20 ');

prog('a function that reaches its end, or uses "return;", returns 0', String.raw`
func noret(x) { x = x + 5; }
func ret0(x) { x = x * 3; return; }
func early(x) { if (x > 0) return 7; x = 99; }
func main() { p(noret(4)); p(ret0(4)); p(early(1)); p(early(-1)); }
`, '0 0 7 0 ');

prog('function pointers', String.raw`
var gf;
func add(a, b) { return a + b; }
func mul(a, b) { return a * b; }
func sub(a, b) { return a - b; }
func apply(fn, a, b) { return fn(a, b); }
func main() {
    var f = add;
    p(f(1, 2));
    f = mul; p(f(3, 4));
    p(apply(sub, 9, 4)); p(apply(f, 5, 6));
    gf = sub; p(gf(1, 10));
    var ops[3]; ops[0] = add; ops[1] = sub; ops[2] = mul;
    var i;
    for (i = 0; i < 3; i++) { var h = ops[i]; p(h(8, 2)); }
    p(f == mul); p(f == add);
}`, '3 12 5 30 -9 10 6 16 1 0 ');

// ---------- variables ----------
prog('global variables and initializers', String.raw`
const K = 7;
var g1;
var g2 = 3;
var g3 = -5;
var g4 = 0x10;
var gs = "hey";
var g5 = K * 2 + 1;
var gc = 'A';
func bump() { g1 += 1; later = later + 2; }
func main() {
    p(g1); p(g2); p(g3); p(g4); puts(gs); putc(' '); p(g5); p(gc); p(later);
    g1 = 9; bump(); bump(); p(g1); p(later);
    g2 *= g2; p(g2); g3--; p(g3);
}
var later = 40;
`, '0 3 -5 16 hey 15 65 40 11 44 9 -6 ');

prog('local variables start at 0', String.raw`
func dirty() { var a = 111; var b = 222; var c = 333; return a + b + c; }
func clean() { var x; var y; var z; return x + y + z; }
func main() {
    var first;
    p(first);
    p(dirty()); p(clean());
    var y = first + 1;
    p(y);
}`, '0 666 0 1 ');

prog('a "var x;" inside a loop body starts at 0 on every round', String.raw`
func main() {
    var i;
    for (i = 0; i < 3; i++) { var t; p(t); t = i + 5; }
}`, '0 0 0 ');

prog('block scoping: the same name in two sibling blocks', String.raw`
func main() {
    var x = 1;
    { var y = 2; p(x + y); }
    { var y = 30; p(x + y); }
    if (x) { var t = 5; p(t); } else { var t = 6; p(t); }
    var i;
    for (i = 0; i < 2; i++) { var sq = i * i; p(sq); }
    while (x < 3) { var sq = x + 100; p(sq); x++; }
    p(x);
}`, '3 31 5 0 1 101 102 3 ');

prog('an inner block or a local can reuse an outer name', String.raw`
var g = 50;
func par(g) { g += 1; return g; }
func main() {
    var x = 1;
    { var x = 2; p(x); x = 3; p(x); }
    p(x);
    p(par(7)); p(g);
    { var g = 8; p(g); }
    p(g);
}`, '2 3 1 8 50 8 50 ');

// ---------- arrays and memory ----------
prog('global arrays with initializers', String.raw`
const K = 7;
var primes[] = {2, 3, 5, 7};
var table[8] = {1, 2};
var grid[4];
var mix[] = {-1, 0x10, K, 'A', 3 * 4};
var names[] = {"ab", "cd"};
func main() {
    var i;
    for (i = 0; i < 4; i++) p(primes[i]);
    p(table[0]); p(table[1]); p(table[2]); p(table[7]); p(grid[0]); p(grid[3]);
    grid[2] = 9; p(grid[2]); p(grid[1]);
    for (i = 0; i < 5; i++) p(mix[i]);
    puts(names[1]); puts(names[0]);
    p(peekw(primes + 8)); p(primes[primes[0]]);
}`, '2 3 5 7 1 2 0 0 0 0 9 0 -1 16 7 65 12 cdab5 5 ');

prog('local arrays, arrays as arguments, element compound assignment', String.raw`
var ga[3] = {10, 20, 30};
func sum(a, n) { var s = 0; var i; for (i = 0; i < n; i++) s += a[i]; return s; }
func fillsq(a, n) { var i; for (i = 0; i < n; i++) a[i] = i * i; }
func bumpall(a, n) { var i; for (i = 0; i < n; i++) a[i]++; }
func main() {
    var before = 77; var a[5]; var after = 88;
    fillsq(a, 5); p(sum(a, 5));
    a[2] += 10; p(a[2]); a[2]++; p(a[2]); a[2]--; a[2]--; p(a[2]);
    a[1] -= 5; p(a[1]); a[3] *= 3; p(a[3]); a[3] /= 2; p(a[3]); a[3] %= 5; p(a[3]);
    a[4] <<= 2; p(a[4]); a[4] >>= 3; p(a[4]); a[4] |= 3; p(a[4]); a[4] &= 6; p(a[4]); a[4] ^= 7; p(a[4]);
    var i = 1;
    a[i + 1] += a[i - 1] + 100; p(a[2]);
    p(before); p(after);
    bumpall(ga, 3); ga[1] += ga[0]; ga[2]--; p(ga[0]); p(ga[1]); p(ga[2]); p(sum(ga, 3));
    p(sum(a + 8, 2));
}`, '30 14 15 13 -4 27 13 3 64 8 11 2 5 113 77 88 11 32 30 73 116 ');

prog('scalar compound assignment, ++ and --', String.raw`
func main() {
    var x = 10;
    x += 5; p(x); x -= 3; p(x); x *= 2; p(x); x /= 5; p(x); x %= 3; p(x);
    x <<= 4; p(x); x >>= 2; p(x); x |= 3; p(x); x &= 5; p(x); x ^= 1; p(x);
    x++; p(x); x--; x--; p(x);
    x -= 10; p(x); x /= 2; p(x); x >>= 1; p(x);
}`, '15 12 24 4 1 16 4 7 5 4 5 3 -7 -3 -2 ');

prog('strings: peek, escapes, strlen, strcmp', String.raw`
var gs = "global";
func main() {
    var s = "hi\tx\\\"q\n";
    var i;
    for (i = 0; i <= 8; i++) p(peek(s + i));
    p(strlen("hello")); p(strlen("")); p(strlen("ab\0cd")); p(strlen(gs)); p(strlen(s));
    p(strcmp("abc", "abc")); p(strcmp("abc", "abd")); p(strcmp("b", "a")); p(strcmp("ab", "abc")); p(strcmp("", ""));
    puts("a\"b\\c\n"); puts("x\0yz"); puts("it's"); puts(gs);
}`, '104 105 9 120 92 34 113 10 0 5 0 2 6 8 0 -1 1 -99 0 a"b\\c\nxit\'sglobal');

prog('character literals', String.raw`
func main() {
    p('A'); p('\n'); p('\t'); p('\0'); p('\\'); p('\''); p('\"'); p(' '); p('z' - 'a'); p('0' + 9);
    putc('O'); putc('k'); putc('\n');
}`, '65 10 9 0 92 39 34 32 25 57 Ok\n');

prog('poke and peek on a local array used as a byte buffer', String.raw`
func main() {
    var buf[4];
    poke(buf, 'O'); poke(buf + 1, 'K'); poke(buf + 2, 0);
    puts(buf); putc(' ');
    poke(buf, 0x1FF); p(peek(buf));
    poke(buf, -1); p(peek(buf));
    poke(buf + 15, 200); p(peek(buf + 15));
    buf[1] = 0x01020304;
    p(peek(buf + 4)); p(peek(buf + 5)); p(peek(buf + 6)); p(peek(buf + 7));
    var i;
    for (i = 0; i < 16; i++) poke(buf + i, i);
    p(buf[0] == 0x03020100); p(buf[3] == 0x0F0E0D0C);
}`, 'OK 255 255 200 4 3 2 1 1 1 ');

prog('peekw and pokew', String.raw`
var gw[2];
func main() {
    var a[3];
    pokew(a + 4, 12345); p(a[1]);
    a[2] = -7; p(peekw(a + 8));
    pokew(a, 2147483647); p(peekw(a) + 1);
    pokew(gw + 4, -99); p(gw[1]); p(gw[0]);
    pokew(a + 1, -1); p(peek(a + 1)); p(peek(a + 4)); p(peek(a + 5)); p(a[1]);
}`, '12345 -7 -2147483648 -99 0 255 255 48 12543 ');

prog('fill and copy built-ins', String.raw`
func main() {
    var b[4]; var c[4];
    fill(b, 'z', 5); poke(b + 5, 0); puts(b); putc(' ');
    copy(c, "hello", 6); puts(c); putc(' ');
    fill(b, 0, 16); p(b[0]); p(b[3]);
    fill(b, 1, 4); p(b[0]); p(b[1]);
    fill(b + 4, 0x1FF, 2); p(b[1]);
    fill(c, '#', 0); puts(c); putc(' ');
    copy(c + 1, "EY", 2); puts(c); putc(' ');
    b[0] = 111; b[1] = 222; copy(c, b, 8); p(c[0]); p(c[1]);
}`, 'zzzzz hello 0 0 16843009 0 65535 hello hEYlo 111 222 ');

// ---------- constants and comments ----------
prog('const declarations and constant folding', String.raw`
const A = 10 * 4;
const B = A + 2;
const H = 0xFF;
const N = -5;
const M = -N * 2;
const S = 1 << 4;
const C = (A - 2) / 4;
const CH = 'a' + 1;
const X = ~0;
const L = 3 > 2;
const AND = 0xF0 & 0x3C;
const HN = -0x10;
const NOT = !A;
const LOG = A && 0 || N;
var arr[S];
func main() {
    p(A); p(B); p(H); p(N); p(M); p(S); p(C); p(CH); p(X); p(L); p(AND); p(HN); p(NOT); p(LOG);
    p(A * B - H); p(0x10 + 0xa);
    arr[S - 1] = N; p(arr[15]);
}`, '40 42 255 -5 10 16 9 98 -1 1 48 -16 0 1 1425 26 -5 ');

prog('comments of both kinds', String.raw`
// a line comment before a declaration
/* a block comment
   over two lines with // inside and a * star */
var g = 3; // trailing comment
func main() {
    p(1 /* inside an expression */ + 2);
    // p(99);
    /* p(98); */
    p(8 / /* divisor */ 2);
    puts("a//b"); puts("/*x*/");
    p(g); /**/ p(4); /***/
}
// last line comment without a newline at the end`, '3 4 a//b/*x*/3 4 ');

prog('printing INT_MIN and other extremes', String.raw`
func main() {
    putn(-2147483648); putc('\n');
    putn(-2147483647 - 1); putc('\n');
    var a = 2147483647; putn(a); putc('\n');
    putn(a + 1); putc('\n');
    putn(0); putc('\n'); putn(-1); putc('\n'); putn(1000000000); putc('\n');
}`, '-2147483648\n-2147483648\n2147483647\n-2147483648\n0\n-1\n1000000000\n');

// ---------- whole programs ----------
prog('sieve of primes', String.raw`
const N = 50;
var comp[N + 1];
func main() {
    var i; var j;
    for (i = 2; i * i <= N; i++) {
        if (comp[i]) continue;
        for (j = i * i; j <= N; j += i) comp[j] = 1;
    }
    for (i = 2; i <= N; i++) if (!comp[i]) p(i);
}`, '2 3 5 7 11 13 17 19 23 29 31 37 41 43 47 ');

prog('bubble sort', String.raw`
var data[] = {5, -3, 9, 0, 2, 9, -8, 1};
func sort(a, n) {
    var i; var j; var swaps = 0;
    for (i = 0; i < n - 1; i++) {
        for (j = 0; j < n - 1 - i; j++) {
            if (a[j] > a[j + 1]) { var t = a[j]; a[j] = a[j + 1]; a[j + 1] = t; swaps++; }
        }
    }
    return swaps;
}
func main() {
    var i;
    var local[4]; local[0] = 3; local[1] = 2; local[2] = 1; local[3] = 0;
    sort(data, 8);
    for (i = 0; i < 8; i++) p(data[i]);
    p(sort(local, 4));
    for (i = 0; i < 4; i++) p(local[i]);
}`, '-8 -3 0 1 2 5 9 9 6 0 1 2 3 ');

prog('gcd, recursive and with a loop', String.raw`
func gcd(a, b) { if (b == 0) return a; return gcd(b, a % b); }
func gcd2(a, b) { while (b != 0) { var t = a % b; a = b; b = t; } return a; }
func main() {
    p(gcd(48, 18)); p(gcd(17, 5)); p(gcd(100, 75)); p(gcd(0, 9)); p(gcd(1071, 462));
    p(gcd2(48, 18)); p(gcd2(17, 5)); p(gcd2(100, 75)); p(gcd2(9, 0)); p(gcd2(1071, 462));
}`, '6 1 25 9 21 6 1 25 9 21 ');

prog('collatz', String.raw`
var peak;
func steps(n) {
    var c = 0;
    peak = n;
    while (n != 1) {
        if (n % 2 == 0) n /= 2; else n = 3 * n + 1;
        if (n > peak) peak = n;
        c++;
    }
    return c;
}
func main() { p(steps(1)); p(steps(6)); p(steps(7)); p(steps(27)); p(peak); p(steps(97)); }
`, '0 8 16 111 9232 118 ');

prog('string reverse', String.raw`
func reverse(s) {
    var i = 0; var j = strlen(s) - 1;
    while (i < j) { var t = peek(s + i); poke(s + i, peek(s + j)); poke(s + j, t); i++; j--; }
}
func show(text) {
    var buf[8];
    copy(buf, text, strlen(text) + 1);
    reverse(buf);
    puts(buf); putc('|');
}
func main() { show("hello"); show("abcd"); show("x"); show(""); show("Tally is small"); }
`, 'olleh|dcba|x||llams si yllaT|');

prog('iterative fibonacci up to the overflow', String.raw`
func fib(n) { var a = 0; var b = 1; var i; for (i = 0; i < n; i++) { var t = a + b; a = b; b = t; } return a; }
func main() { p(fib(0)); p(fib(1)); p(fib(2)); p(fib(30)); p(fib(46)); p(fib(47)); }
`, '0 1 1 832040 1836311903 -1323752223 ');

prog('exit(code) from a nested call ends the program', String.raw`
func inner(n) { puts("in"); if (n > 1) exit(3); puts("X"); }
func outer(n) { var i; for (i = 0; i < 5; i++) { inner(i + n); puts("Y"); } }
func main() { puts("a"); outer(2); puts("Z"); return 0; }
`, 'ain');

prog('main returns and the program ends', String.raw`
func main() { puts("one"); if (1) return 5; puts("two"); }
`, 'one');

// ---------- compile errors ----------
const mainOf = body => 'func main() { ' + body + ' }';
bad('unknown variable', mainOf('var x; p(x);'), mainOf('var x; p(y);'));
bad('unknown variable in an assignment', mainOf('var x; x = 1;'), mainOf('var x; y = 1;'));
bad('unknown function', mainOf('p(abs(1));'), mainOf('p(nosuch(1));'));
bad('local used outside its block', mainOf('{ var y = 1; p(y); }'), mainOf('{ var y = 1; } p(y);'));
bad('local used before its declaration', mainOf('var y = 1; p(y);'), mainOf('p(y); var y = 1;'));
bad('constant used before its declaration', 'const K = 1; ' + mainOf('p(K);'), mainOf('p(K);') + ' const K = 1;');
bad('too few arguments', 'func add(a, b) { return a + b; } ' + mainOf('p(add(1, 2));'), 'func add(a, b) { return a + b; } ' + mainOf('p(add(1));'));
bad('too many arguments', 'func add(a, b) { return a + b; } ' + mainOf('p(add(1, 2));'), 'func add(a, b) { return a + b; } ' + mainOf('p(add(1, 2, 3));'));
bad('arguments for a function without parameters', 'func z() { return 0; } ' + mainOf('z();'), 'func z() { return 0; } ' + mainOf('z(1);'));
bad('wrong argument count for a built-in', mainOf('p(peek(0x40000));'), mainOf('p(peek());'));
bad('missing semicolon after a statement', mainOf('var x; x = 1; p(x);'), mainOf('var x; x = 1 p(x);'));
bad('missing semicolon after a declaration', mainOf('var x = 1; p(x);'), mainOf('var x = 1 p(x);'));
bad('missing semicolon after a global', 'var g = 1; ' + mainOf('p(g);'), 'var g = 1 ' + mainOf('p(g);'));
bad('missing closing brace', mainOf('p(1);'), 'func main() { p(1);');
bad('missing closing parenthesis', mainOf('p((1 + 2) * 3);'), mainOf('p((1 + 2 * 3);'));
bad('assignment to a constant', 'var K = 1; ' + mainOf('K = 2;'), 'const K = 1; ' + mainOf('K = 2;'));
bad('compound assignment to a constant', 'var K = 1; ' + mainOf('K += 2;'), 'const K = 1; ' + mainOf('K += 2;'));
bad('increment of a constant', 'var K = 1; ' + mainOf('K++;'), 'const K = 1; ' + mainOf('K++;'));
bad('assignment to a number', mainOf('var x; x = 3;'), mainOf('var x; 3 = x;'));
bad('assignment to a call result', mainOf('var x; x = abs(1);'), mainOf('var x; abs(1) = x;'));
bad('assignment to a sum', mainOf('var x; var y; x = y + 1;'), mainOf('var x; var y; x + y = 1;'));
bad('assignment inside an expression', mainOf('var x; x = 1; p(x);'), mainOf('var x; p(x = 1);'));
bad('break outside a loop', mainOf('while (1) { break; }'), mainOf('break;'));
bad('continue outside a loop', mainOf('var i; for (i = 0; i < 1; i++) { continue; }'), mainOf('continue;'));
bad('break in a function called from a loop', 'func f() { return 0; } ' + mainOf('while (1) { f(); break; }'), 'func f() { break; } ' + mainOf('while (1) { f(); }'));
bad('missing main', 'func start() { return 0; } func main() { return start(); }', 'func start() { return 0; }');
bad('main with parameters', 'func main() { return 0; }', 'func main(a) { return a; }');
bad('duplicate function', 'func f() { return 1; } func g() { return 2; } ' + mainOf('f(); g();'), 'func f() { return 1; } func f() { return 2; } ' + mainOf('f();'));
bad('duplicate global variable', 'var a; var b; ' + mainOf('p(a + b);'), 'var a; var a; ' + mainOf('p(a);'));
bad('duplicate constant', 'const A = 1; const B = 2; ' + mainOf('p(A + B);'), 'const A = 1; const A = 2; ' + mainOf('p(A);'));
bad('global and function with the same name', 'var a; func b() { return 0; } ' + mainOf('p(a + b());'), 'var a; func a() { return 0; } ' + mainOf('p(a);'));
bad('duplicate local in the same block', mainOf('var x; var y; p(x + y);'), mainOf('var x; var x; p(x);'));
bad('duplicate parameter', 'func f(a, b) { return a + b; } ' + mainOf('f(1, 2);'), 'func f(a, a) { return a; } ' + mainOf('f(1, 2);'));
bad('constant division by zero in a const', 'const Z = 1 / 1; ' + mainOf('p(Z);'), 'const Z = 1 / 0; ' + mainOf('p(Z);'));
bad('constant remainder by zero in a const', 'const Z = 1 % 1; ' + mainOf('p(Z);'), 'const Z = 1 % 0; ' + mainOf('p(Z);'));
bad('constant division by zero in an expression', mainOf('p(10 / 2);'), mainOf('p(10 / 0);'));
bad('constant division by a zero constant', 'const Z = 1; ' + mainOf('p(10 / Z);'), 'const Z = 0; ' + mainOf('p(10 / Z);'));
bad('constant division by zero in a global initializer', 'var g = 4 / 2; ' + mainOf('p(g);'), 'var g = 4 / (2 - 2); ' + mainOf('p(g);'));
bad('global start value that is not a constant', 'var a = 1; var b = 2; ' + mainOf('p(a + b);'), 'var a = 1; var b = a + 1; ' + mainOf('p(b);'));
bad('unterminated string', mainOf('puts("ok");'), mainOf('puts("ok);'));
bad('unterminated block comment', '/* c */ ' + mainOf('p(1);'), mainOf('p(1);') + ' /* c');
bad('missing include file', mainOf('p(1);'), 'include "nosuch.tl"; ' + mainOf('p(1);'));
