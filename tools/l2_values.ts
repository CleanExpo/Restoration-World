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
// decided: the whole claim after dry-in-place, which client/harness/l2_decided_claim.json must equal (Burst Hose R1).
console.log(JSON.stringify({
  zones: claim.zones.map((z: Record<string, unknown>) => ({ id: z.id, label: z.label, wetAreaPercent: z.wetAreaPercent })),
  onSite: claim.zones.map((z: { dryingProgressPercent: number }) => z.dryingProgressPercent),
  after,
  decided,
}))
