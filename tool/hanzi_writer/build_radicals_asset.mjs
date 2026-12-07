// Builds assets/hanzi/radicals.json from an unpacked hanzi-writer-data package.
// Keys are taken from lib/utils/radicals.dart (kRadicals), so the asset always
// covers exactly the radicals the app lists. Fails if any radical is missing.
// Usage: node tool/hanzi_writer/build_radicals_asset.mjs <hanzi-writer-data-dir>
import { readFileSync, writeFileSync, copyFileSync, existsSync } from 'node:fs';
import { join } from 'node:path';

const dataDir = process.argv[2];
if (!dataDir) { console.error('usage: build_radicals_asset.mjs <hanzi-writer-data-dir>'); process.exit(2); }
const dartSrc = readFileSync('lib/utils/radicals.dart', 'utf8');
const chars = [...dartSrc.matchAll(/Radical\(\d+, '(.)'/gu)].map((m) => m[1]);
if (chars.length !== 214) throw new Error(`expected 214 radicals, found ${chars.length}`);

const out = {};
const missing = [];
for (const c of chars) {
  const f = join(dataDir, `${c}.json`);
  if (!existsSync(f)) { missing.push(c); continue; }
  out[c] = JSON.parse(readFileSync(f, 'utf8'));
}
if (missing.length) throw new Error(`missing stroke data for: ${missing.join(' ')}`);

writeFileSync('assets/hanzi/radicals.json', JSON.stringify(out));
copyFileSync(join(dataDir, 'ARPHICPL.TXT'), 'assets/hanzi/ARPHICPL.TXT');
console.log(`wrote ${chars.length} characters to assets/hanzi/radicals.json`);
