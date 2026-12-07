# tool/hanzi_writer

Node scripts that support the Dart port of Hanzi Writer
(`lib/domain/hanzi_writer/`, `lib/presentation/widgets/shared/stroke_quiz/`).
None of this runs in the app or in CI; it regenerates committed files.

| Script | Produces | When to run |
|---|---|---|
| `build_radicals_asset.mjs` | `assets/hanzi/radicals.json`, `assets/hanzi/ARPHICPL.TXT` | `kRadicals` changes, or the data package is bumped |
| `extract_sources.mjs` | Hanzi Writer's original TypeScript, rebuilt from its source map | Before `gen_fixtures.mts`, or to read the reference code |
| `gen_fixtures.mts` | `test/fixtures/stroke_match_golden.json.gz` | The matcher's reference version is bumped |

All commands run from the repo root. Node 18+ is required.

```bash
mkdir -p /tmp/hw && cd /tmp/hw
npm pack hanzi-writer@3.5.0 hanzi-writer-data@2.0.1
mkdir hw hwd
tar xzf hanzi-writer-3.5.0.tgz -C hw
tar xzf hanzi-writer-data-2.0.1.tgz -C hwd
npm i tsx@4
cd -

# 1. Radical stroke-data asset
node tool/hanzi_writer/build_radicals_asset.mjs /tmp/hw/hwd/package

# 2. Reference sources (read these while porting: src/strokeMatches.ts,
#    src/geometry.ts, src/models/Stroke.ts, src/Positioner.ts, src/Quiz.ts,
#    src/characterActions.ts, src/quizActions.ts, src/Mutation.ts)
node tool/hanzi_writer/extract_sources.mjs /tmp/hw/hw/package /tmp/hw/oracle_src

# 3. Golden fixtures (runs the original strokeMatches as the oracle)
NODE_PATH=/tmp/hw/node_modules /tmp/hw/node_modules/.bin/tsx \
  tool/hanzi_writer/gen_fixtures.mts /tmp/hw/oracle_src assets/hanzi/radicals.json /tmp/hw/golden.json
gzip -9 -n -c /tmp/hw/golden.json > test/fixtures/stroke_match_golden.json.gz
```

The fixture generator is deterministic (seeded PRNG), so re-running it with the
same inputs gives byte-identical output.

Licences: Hanzi Writer is MIT (`assets/hanzi/HANZI_WRITER_LICENSE.txt`); the
stroke data (hanzi-writer-data, derived from Make Me a Hanzi / Arphic fonts) is
under the Arphic Public License (`assets/hanzi/ARPHICPL.TXT`).
