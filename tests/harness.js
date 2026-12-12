// Tiny test harness. Test files call test(name, fn). test.js runs them.
const groups = [];
let current = null;
function group(name) { current = { name, tests: [] }; groups.push(current); }
function test(name, fn) { if (!current) group('tests'); current.tests.push({ name, fn }); }
function eq(actual, expected, msg) {
  const a = JSON.stringify(actual), e = JSON.stringify(expected);
  if (a !== e) throw new Error((msg ? msg + ': ' : '') + 'expected ' + e + ', got ' + a);
}
function ok(cond, msg) { if (!cond) throw new Error(msg || 'assertion failed'); }
function runAll() {
  let pass = 0, fail = 0;
  for (const g of groups) {
    let gp = 0, gf = 0;
    for (const t of g.tests) {
      try { t.fn(); gp++; } catch (e) { gf++; console.log('  FAIL ' + g.name + ' > ' + t.name + '\n       ' + e.message); }
    }
    console.log((gf ? 'FAIL ' : 'ok   ') + g.name + ': ' + gp + '/' + (gp + gf) + ' passed');
    pass += gp; fail += gf;
  }
  console.log('\n' + (fail ? 'FAILED' : 'ALL PASSED') + ': ' + pass + ' passed, ' + fail + ' failed, ' + (pass + fail) + ' total');
  return fail;
}
module.exports = { group, test, eq, ok, runAll };
