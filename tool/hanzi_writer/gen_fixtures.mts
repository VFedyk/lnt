// Generates golden stroke-matching fixtures by running hanzi-writer's own strokeMatches.
// Usage: npx tsx gen_fixtures.mts <oracle-src-dir> <radicals.json> <out.json>
// <oracle-src-dir> is the out-dir of extract_sources.mjs; radicals.json is assets/hanzi/radicals.json.
import { readFileSync, writeFileSync } from 'node:fs';
import { join, resolve } from 'node:path';

const [srcDir, radicalsPath, outPath] = process.argv.slice(2);
const root = resolve(srcDir, 'src');
const { default: strokeMatches } = await import(join(root, 'strokeMatches.ts'));
const { default: parseCharData } = await import(join(root, 'parseCharData.ts'));
const { default: UserStroke } = await import(join(root, 'models/UserStroke.ts'));

type P = { x: number; y: number };
const data: Record<string, any> = JSON.parse(readFileSync(radicalsPath, 'utf8'));

// Deterministic PRNG (mulberry32) so the fixture is reproducible.
let seed = 0x1a2b3c4d;
const rand = () => {
  seed |= 0; seed = (seed + 0x6d2b79f5) | 0;
  let t = Math.imul(seed ^ (seed >>> 15), 1 | seed);
  t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
  return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
};
const r1 = (v: number) => Math.round(v * 10) / 10;
const rp = (p: P) => ({ x: r1(p.x), y: r1(p.y) });

// Resample a polyline to n points evenly spaced by index along segments.
const resample = (pts: P[], n: number): P[] => {
  const out: P[] = [];
  for (let k = 0; k < n; k++) {
    const t = (k / (n - 1)) * (pts.length - 1);
    const i = Math.min(Math.floor(t), pts.length - 2);
    const f = t - i;
    out.push({ x: pts[i].x + (pts[i + 1].x - pts[i].x) * f, y: pts[i].y + (pts[i + 1].y - pts[i].y) * f });
  }
  return out;
};

const variants: Record<string, (m: P[], next: P[] | null) => P[] | null> = {
  exact: (m) => m,
  reversed: (m) => [...m].reverse(),
  jitter: (m) => resample(m, 16).map((p) => ({ x: p.x + (rand() - 0.5) * 60, y: p.y + (rand() - 0.5) * 60 })),
  offset: (m) => m.map((p) => ({ x: p.x + 140, y: p.y - 90 })),
  truncated: (m) => resample(m, 16).slice(0, 5),
  wrongNext: (_m, next) => next,
};
const optionSets = [
  { leniency: 1, isOutlineVisible: true },
  { leniency: 1, isOutlineVisible: false },
  { leniency: 0.5, isOutlineVisible: true },
  { leniency: 1.5, isOutlineVisible: true },
];

const cases: any[] = [];
for (const char of Object.keys(data)) {
  const character = parseCharData(char, data[char]);
  character.strokes.forEach((stroke: any, strokeNum: number) => {
    const median = stroke.points as P[];
    const next = character.strokes[strokeNum + 1]?.points ?? null;
    for (const [name, make] of Object.entries(variants)) {
      const pts = make(median, next);
      if (!pts) continue;
      const points = pts.map(rp);
      // Only the jitter variant is run under every option set; others use the default set.
      const sets = name === 'jitter' || name === 'offset' ? optionSets : [optionSets[0]];
      for (const options of sets) {
        const us = new UserStroke(1, points[0], points[0]);
        points.slice(1).forEach((p) => us.appendPoint(p, p));
        const res = strokeMatches(us, character, strokeNum, options);
        cases.push({
          char, strokeNum, variant: name, ...options, points: points.map((p) => [p.x, p.y]),
          isMatch: res.isMatch, isStrokeBackwards: res.meta.isStrokeBackwards,
        });
      }
    }
  });
}
writeFileSync(outPath, JSON.stringify({ generator: 'hanzi-writer@3.5.0 strokeMatches', cases }));
const tally: Record<string, [number, number]> = {};
for (const c of cases) {
  const k = `${c.variant}`; tally[k] ??= [0, 0]; tally[k][c.isMatch ? 0 : 1]++;
}
console.log(cases.length, 'cases', JSON.stringify(tally),
  'backwards flags:', cases.filter((c) => c.isStrokeBackwards).length);
