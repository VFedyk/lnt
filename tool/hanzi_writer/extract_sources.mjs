// Rebuilds hanzi-writer's original TypeScript sources from the npm package's source map.
// Usage: node extract_sources.mjs <path-to-unpacked-hanzi-writer-package> <out-dir>
import { readFileSync, mkdirSync, writeFileSync } from 'node:fs';
import { dirname, join } from 'node:path';
const [pkg, out] = process.argv.slice(2);
const map = JSON.parse(readFileSync(join(pkg, 'dist/index.esm.js.map'), 'utf8'));
map.sources.forEach((src, i) => {
  const p = join(out, src.replace(/^(\.\.\/)+/, ''));
  mkdirSync(dirname(p), { recursive: true });
  writeFileSync(p, map.sourcesContent[i] ?? '');
});
console.log(`wrote ${map.sources.length} files to ${out}`);
