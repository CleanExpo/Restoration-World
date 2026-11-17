// Prints the L2 zone values the service computes, as JSON, by replaying ordinary commands through its own reducer:
// the zones when the technician arrives, and each zone's drying progress after each option on the decision card.
// Run with the service's tsx: tsx tools/l2_values.ts <path to rw-service .../restoration-world/scenario.ts>
// tools/check_l2_values.py compares this output with client/harness/l2_zone_values.json (L2 review round 3, note 7).
import { pathToFileURL } from 'node:url'

const scenario = await import(pathToFileURL(process.argv[2]).href)
const address = { line1: '12 Fictional Rd', suburb: 'Fortitude Valley', region: 'QLD', postcode: '4006', country: 'AU' }
const arrive = [
  { id: 'business-1', expectedRevision: 0, type: 'create-business', name: 'Fictional Restorers Pty Ltd', address },
  { id: 'enter-1', expectedRevision: 1, type: 'enter-claim' },
]
const onSite = scenario.replayWorld(arrive)
if (!onSite.ok) throw new Error('replay to on-site refused: ' + onSite.code)
const claim = onSite.state.claim
const after: Record<string, number[]> = {}
let decided: unknown = null
for (const option of claim.options) {
  const r = scenario.replayWorld([...arrive, { id: 'decide-1', expectedRevision: 2, type: 'decide-claim', optionId: option.id }])
  if (!r.ok) throw new Error(`decide-claim ${option.id} refused: ${r.code}`)
  after[option.id] = r.state.claim.zones.map((z: { dryingProgressPercent: number }) => z.dryingProgressPercent)
  if (option.id === 'dry-in-place') decided = r.state.claim
}
// A1: the service's library and the job with a water call that has the most text on its card, played with every call
// wrong (the longest verdicts): on site, after every call, and complete. client/harness/a1_library_job.json must equal it.
// A3: each decision is called with a wrong option, found by asking the service, since the right one is not on the wire.
// UNI-3457: the service shows one decision at a time, the next after the one before is called, so the walk asks the job
// for its next open decision each time. w1 is W1 on its first house with its first decision open (after the stops and
// the water call), with its second decision open (the first called), and complete. open (openCards) holds every
// scenario's job with its last decision open and the others called, the most a card shows on site (A3c).
const opened = scenario.replayWorld(arrive.slice(0, 1))
if (!opened.ok) throw new Error('replay to a business refused: ' + opened.code)
const library = opened.state.homeBase.library
let a1: { library: unknown; onSite: unknown; called: unknown; complete: unknown; size: number } | null = null
let w1: { open: unknown; next: unknown; complete: unknown } | null = null
const openCards: Record<string, unknown> = {}
for (const x of library.scenarios) {
  const start = [...arrive.slice(0, 1), { id: 'job-1', expectedRevision: 1, type: 'start-job', scenarioId: x.id, houseType: x.houses[0] }]
  const calls: Array<Record<string, unknown>> = [...start, { id: 'stops-1', expectedRevision: 2, type: 'call-stops', stops: [] }]
  if (x.waterCall !== 'none') {
    calls.push({ id: 'water-1', expectedRevision: 3, type: 'call-water', category: 1, waterClass: x.waterCall === 'category-and-class' ? 1 : null })
  }
  const open = calls.slice()
  const steps: Array<Array<Record<string, unknown>>> = []
  for (;;) {
    const ready = scenario.replayWorld(calls)
    if (!ready.ok) throw new Error(`${x.id} replay refused: ${ready.code}`)
    const d = ready.state.job.decisions.find((y: { call: unknown }) => y.call === null)
    if (!d) break
    steps.push(calls.slice())
    const wrong = d.options.map((o: { id: string }) => {
      const r = scenario.replayWorld([...calls, { id: `decision-${d.id}`, expectedRevision: calls.length, type: 'call-decision', decisionId: d.id, optionId: o.id }])
      if (!r.ok) throw new Error(`${x.id} ${d.id} ${o.id} refused: ${r.code}`)
      return { id: o.id, call: r.state.job.decisions.find((y: { id: string }) => y.id === d.id).call }
    }).filter((o: { call: { correct: boolean } }) => !o.call.correct)
      .sort((a: { call: { why: string } }, b: { call: { why: string } }) => b.call.why.length - a.call.why.length)[0]
    calls.push({ id: `decision-${d.id}`, expectedRevision: calls.length, type: 'call-decision', decisionId: d.id, optionId: wrong.id })
  }
  if (steps.length < 2) throw new Error(`${x.id} has ${steps.length} decisions; the fixture expects two or more`)
  const played = [start, calls, [...calls, { id: 'finish-1', expectedRevision: calls.length, type: 'finish-job' }], open, steps[1], steps[steps.length - 1]].map(c => {
    const r = scenario.replayWorld(c)
    if (!r.ok) throw new Error(`${x.id} replay refused: ${r.code}`)
    return r.state.job
  })
  const size = JSON.stringify([played[2].briefing, played[2].stopsCall, played[2].waterCall, played[2].decisions, played[2].keyDecisions]).length
  if (x.waterCall !== 'none' && (!a1 || size > a1.size)) a1 = { library, onSite: played[0], called: played[1], complete: played[2], size }
  if (x.id === 'W1') w1 = { open: played[3], next: played[4], complete: played[2] }
  openCards[x.id] = played[5]
}
// UNI-3411: investigation jobs, played with the service's SIMULATED fixtures passed in (production has none). shape is
// W1 (SHAPE) at every stage, once on the best path and once with the unsafe choice first; max is M1 (MAX, every text at
// its cap) at every stage, for the layout checks. client/harness/investigation_jobs.json must equal it, byte for byte.
const fixtures = (await import(pathToFileURL(process.argv[2].replace(/scenario\.ts$/, 'investigation.fixture.ts')).href)).FIXTURES
type Inv = { causes: Array<{ id: string }>; steps: Array<{ id: string; options: Array<{ id: string; points: number; unsafe: boolean }> }>; accepted: string[] }
function investigationStages(sid: string, picks: (step: Inv['steps'][number], i: number) => string, cause: (x: Inv) => string) {
  const x: Inv = fixtures[sid]
  const lx = library.scenarios.find((y: { id: string }) => y.id === sid)
  const cmds: Array<Record<string, unknown>> = [...arrive.slice(0, 1), { id: 'job-1', expectedRevision: 1, type: 'start-job', scenarioId: sid, houseType: lx.houses[0] },
    { id: 'stops-1', expectedRevision: 2, type: 'call-stops', stops: [] }]
  if (lx.waterCall !== 'none') cmds.push({ id: 'water-1', expectedRevision: 3, type: 'call-water', category: 1, waterClass: lx.waterCall === 'category-and-class' ? 1 : null })
  const at = () => {
    const r = scenario.replayWorld(cmds, fixtures)
    if (!r.ok) throw new Error(`${sid} investigation replay refused: ${r.code}`)
    return r.state.job
  }
  const stages: unknown[] = [at()]
  x.steps.forEach((s, i) => {
    cmds.push({ id: `step-${s.id}`, expectedRevision: cmds.length, type: 'call-step', stepId: s.id, optionId: picks(s, i) })
    stages.push(at())
  })
  cmds.push({ id: 'cause-1', expectedRevision: cmds.length, type: 'call-cause', causeId: cause(x) })
  stages.push(at())
  for (;;) {
    const d = at().decisions.find((y: { call: unknown }) => y.call === null)
    if (!d) break
    cmds.push({ id: `decision-${d.id}`, expectedRevision: cmds.length, type: 'call-decision', decisionId: d.id, optionId: d.options[0].id })
  }
  cmds.push({ id: 'finish-1', expectedRevision: cmds.length, type: 'finish-job' })
  stages.push(at())
  return stages
}
const best = (s: Inv['steps'][number]) => s.options.reduce((a, b) => (b.points > a.points ? b : a)).id
const investigation = {
  shape: investigationStages('W1', best, x => x.accepted[0]),
  shapeUnsafe: investigationStages('W1', (s, i) => (i === 0 ? s.options.find(o => o.unsafe)!.id : best(s)), x => x.causes.find(c => !x.accepted.includes(c.id))!.id),
  max: investigationStages('M1', best, x => x.causes.find(c => !x.accepted.includes(c.id))!.id),
}
// decided: the whole claim after dry-in-place, which client/harness/l2_decided_claim.json must equal (Burst Hose R1).
console.log(JSON.stringify({
  investigation,
  zones: claim.zones.map((z: Record<string, unknown>) => ({ id: z.id, label: z.label, wetAreaPercent: z.wetAreaPercent })),
  onSite: claim.zones.map((z: { dryingProgressPercent: number }) => z.dryingProgressPercent),
  after,
  decided,
  a1: { library: a1!.library, onSite: a1!.onSite, called: a1!.called, complete: a1!.complete, w1, open: openCards },
}))
