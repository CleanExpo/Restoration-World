// P3-A S2: golden traces for the GDScript dry_step, generated from the TypeScript physics library (read only).
//   node_modules/.bin/tsx tools/p3a_gen_goldens.mjs            writes client/tests/goldens/p3a/dry_step.json
//   node_modules/.bin/tsx tools/p3a_gen_goldens.mjs --check    regenerates in memory and exits 1 when the file differs
// Run it with the tsx that rw-physics installs: node <rw-physics>/apps/web/node_modules/tsx/dist/cli.mjs tools/p3a_gen_goldens.mjs
// Sources come from the rw-physics commit 4cd3413f (git show), not from its working tree.
// The library does not export the airRh range or the rhS bounds as numbers (spec G7), so they are read here from the
// registry text (registry.ts dryStep.inputs and derivedRanges.rhS) and cross-checked against moisture.ts. If the two
// disagree the generator exits 2 and writes nothing.
import { createHash } from 'node:crypto';
import { execFileSync } from 'node:child_process';
import { existsSync, readFileSync, writeFileSync, mkdirSync, mkdtempSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const here = dirname(fileURLToPath(import.meta.url));
const OUT = resolve(here, '..', 'client', 'tests', 'goldens', 'p3a', 'dry_step.json');
const REPO = process.env.RW_PHYSICS_REPO || 'D:/Restoration World/rw-physics';
const PINNED = '4cd3413f36da8dd8401a3a8d2210a2bbab4c25fa'; // supersedes 5336c385 (coordinator, 23/10/2026)
const SUBDIR = 'apps/web/src/lib/restoration-world/physics';
const gitOut = (args) => execFileSync('git', ['-C', REPO, ...args], { encoding: 'utf8', maxBuffer: 1 << 26 });

// The rw-physics working tree is under review and may differ from the pinned commit, so the sources are read from the
// commit itself (git show) into a temporary folder, never from the working tree. The repository is not modified.
const commit = gitOut(['rev-parse', PINNED + '^{commit}']).trim();
const PHYS = mkdtempSync(join(tmpdir(), 'p3a-physics-'));
for (const f of gitOut(['ls-tree', '--name-only', commit, SUBDIR + '/']).split('\n').filter(Boolean)) {
  if (!f.endsWith('.ts') || f.endsWith('.test.ts')) continue;
  writeFileSync(join(PHYS, f.slice(f.lastIndexOf('/') + 1)), gitOut(['show', `${commit}:${f}`]));
}
const imp = (f) => import(pathToFileURL(join(PHYS, f)).href);

const [drying, registry, moisture] = await Promise.all([imp('drying.ts'), imp('registry.ts'), imp('moisture.ts')]);
const { dryStep, DRYING_CALIBRATION } = drying;

function fail(code, msg) {
  console.error(`p3a_gen_goldens: ${msg}`);
  process.exit(code);
}

// ---- bounds -------------------------------------------------------------------------------------------------
const entry = registry.MODELS.dryStep;
const airRh = entry.inputs['conditions.airRh'];
const rhsText = entry.derivedRanges.rhS;
const m = /^timber ([\d.]+) to ([\d.]+); plasterboard ([\d.]+) to ([\d.]+)$/.exec(rhsText);
if (!m) fail(2, `registry rhS text not in the expected shape: ${JSON.stringify(rhsText)}`);
const rhS = { timber: [Number(m[1]), Number(m[2])], plasterboard: [Number(m[3]), Number(m[4])] };
const pb = moisture.PLASTERBOARD_EMC;
const fromMoisture = {
  timber: [0, moisture.TIMBER_EMC.maxRh],
  plasterboard: [pb[0][0], pb[pb.length - 1][0]],
};
for (const k of ['timber', 'plasterboard']) {
  if (rhS[k][0] !== fromMoisture[k][0] || rhS[k][1] !== fromMoisture[k][1]) {
    fail(2, `registry rhS ${k} ${rhS[k]} disagrees with moisture.ts ${fromMoisture[k]}`);
  }
}
const bounds = {
  source: 'airflow, airC, surfaceC: DRYING_CALIBRATION (drying.ts). airRh, rhS: registry.ts dryStep entry text, cross-checked with moisture.ts (not exported as numbers, spec G7).',
  airflow: [DRYING_CALIBRATION.airflow.min, DRYING_CALIBRATION.airflow.max],
  airC: [DRYING_CALIBRATION.airC.min, DRYING_CALIBRATION.airC.max],
  surfaceC: [DRYING_CALIBRATION.surfaceC.min, DRYING_CALIBRATION.surfaceC.max],
  maxHours: DRYING_CALIBRATION.maxHours,
  drying: Object.fromEntries(['timber', 'plasterboard'].map((k) => [k, {
    kc: DRYING_CALIBRATION[k].kc, kf: DRYING_CALIBRATION[k].kf, mcCrit: DRYING_CALIBRATION[k].mcCrit, maxMcPct: DRYING_CALIBRATION[k].maxMcPct,
  }])),
  airRh: [airRh.min, airRh.max],
  rhS,
  toleranceRel: entry.toleranceRel,
  registryRhSText: rhsText,
};

// ---- cases --------------------------------------------------------------------------------------------------
const MC = { timber: [0, 10, 29, 31, 40, 120, 200], plasterboard: [0, 2, 5, 20, 59, 60] };
const AIR_TC = [0, 5, 12.5, 20, 25, 30, 35, 50];
const HEAT = [0, 3, 6, 10];
const AIR_RH = [0, 0.05, 0.112, 0.113, 0.15, 0.25, 0.35, 0.45, 0.65, 0.85, 0.97, 0.974, 0.975, 0.98, 0.981, 0.99, 1];
const FLOW = [0.2, 1, 1.5, 2.5, 5];
const HOURS = [0, 1, 24, 100, 720, 8760];

const cases = [];
function run(material, mcPct, airTC, rh, surfaceTC, airflow, hours) {
  const rec = { m: material, mc: mcPct, a: airTC, rh, s: surfaceTC, f: airflow, h: hours };
  try {
    const r = dryStep({ material, mcPct }, { airTC, airRh: rh, surfaceTC, airflow }, hours);
    rec.out = { ok: true, mc: r.mcPct, regime: r.regime };
  } catch (e) {
    if (e.name !== 'PhysicsRangeError') throw e;
    rec.out = { ok: false, model: e.modelId, fn: e.fn, via: e.via, input: e.input };
  }
  cases.push(rec);
}

let n = 0;
for (const material of ['timber', 'plasterboard']) {
  for (const a of AIR_TC) {
    for (const heat of HEAT) {
      for (const rh of AIR_RH) {
        // Rotate the other inputs so the grid stays small but every value of each list is used under every material.
        const mc = MC[material][n % MC[material].length];
        const f = FLOW[(n * 3) % FLOW.length];
        const h = HOURS[(n * 5) % HOURS.length];
        run(material, mc, a, rh, a + heat, f, h);
        n++;
      }
    }
  }
  // Surface temperature edges and condensation: surface colder than air, surface at the range ends.
  for (const [a, s] of [[20, 10], [20, 15], [25, 0], [30, 60], [30, 61], [30, -0.5], [0, 0], [50, 60], [35, 45]]) {
    for (const rh of [0.3, 0.6, 0.9, 1]) {
      run(material, material === 'timber' ? 40 : 20, a, rh, s, 1, 24);
    }
  }
  // Both regimes: long and short hours from a wet start under dry conditions.
  for (const hours of [0.5, 5, 50, 500, 5000]) {
    run(material, material === 'timber' ? 80 : 30, 25, 0.35, 28, 2.5, hours);
    run(material, material === 'timber' ? 29 : 4, 25, 0.6, 25, 1, hours);
  }
  // One out-of-range input at a time, everything else valid: the library must name that input.
  const mc0 = material === 'timber' ? 40 : 20;
  run(material, -1, 25, 0.5, 25, 1, 24);
  run(material, material === 'timber' ? 200.5 : 60.5, 25, 0.5, 25, 1, 24);
  run(material, mc0, -0.5, 0.5, 25, 1, 24);
  run(material, mc0, 50.5, 0.5, 50.5, 1, 24);
  run(material, mc0, 25, -0.1, 25, 1, 24);
  run(material, mc0, 25, 1.01, 25, 1, 24);
  run(material, mc0, 25, 0.5, 25, 0.1, 24);
  run(material, mc0, 25, 0.5, 25, 5.1, 24);
  run(material, mc0, 25, 0.5, 25, 1, -1);
  run(material, mc0, 25, 0.5, 25, 1, 8761);
}

const sha = (f) => createHash('sha256').update(readFileSync(join(PHYS, f))).digest('hex');
const doc = {
  provenance: {
    generator: 'tools/p3a_gen_goldens.mjs',
    rw_physics_commit: commit,
    source_sha256: Object.fromEntries(['drying.ts', 'psychro.ts', 'moisture.ts', 'units.ts', 'registry.ts'].map((f) => [f, sha(f)])),
  },
  bounds,
  case_count: cases.length,
  cases,
};
const text = JSON.stringify({ ...doc, cases: undefined }, null, 1).replace(/\n}$/, '') + ',\n "cases": [\n' + cases.map((c) => '  ' + JSON.stringify(c)).join(',\n') + '\n ]\n}\n';

if (process.argv.includes('--check')) {
  if (!existsSync(OUT)) fail(1, `${OUT} is missing`);
  const have = readFileSync(OUT, 'utf8');
  if (have !== text) fail(1, `${OUT} differs from what the TypeScript gives now (regenerate and review the diff)`);
  console.log(`p3a_gen_goldens --check: ${cases.length} cases equal the checked-in file`);
} else {
  mkdirSync(dirname(OUT), { recursive: true });
  writeFileSync(OUT, text);
  console.log(`p3a_gen_goldens: wrote ${cases.length} cases to ${OUT}`);
}
