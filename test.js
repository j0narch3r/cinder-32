// Run every test: node test.js
// Each file tests/test_*.js registers tests with tests/harness.js.
const fs = require('fs');
const path = require('path');
const h = require('./tests/harness.js');
const dir = path.join(__dirname, 'tests');
const only = process.argv[2];
for (const f of fs.readdirSync(dir).sort()) {
  if (!/^test_.*\.js$/.test(f)) continue;
  if (only && !f.includes(only)) continue;
  h.group(f.replace(/^test_|\.js$/g, ''));
  require(path.join(dir, f));
}
process.exit(h.runAll() ? 1 : 0);
