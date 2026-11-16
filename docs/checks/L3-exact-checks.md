# L3 — Workforce, roles and recruitment: exact checks (APPROVED by the founder, 16 November 2026)

Drafted 16 November 2026 from LEVEL_MANIFEST.md (L3: ACC-3a to ACC-3d, RUL-3a, NEG-3a, NEG-3b),
GAME_SYSTEMS_CONTRACT.md (permissions are role-based, with a reason and an audit entry on denial),
PLAYER_PATHWAY_MAP.md (one person, one record, several roles) and DECISION_REGISTER.md DR-004 (person stats
belong to the person). Per the manifest rule, these checks are shown to the founder before any L3 build starts.
Nothing here is DONE until the filmed run is ACCEPTED and a cross-vendor review of the exact commit returns
CLEARED FOR USE.

## Setup
- Prerequisite: L1 is DONE. L3 does not need L2.
- The fictional business from L1 (ACC-1a). Every person and candidate is fictional. Test identities only: one
  test identity for each fictional person, held by the isolated test service. No real person, no real business.
- This is not the real identity model. D-identity still blocks L23 and L24; L3 does not resolve it.

## What the service has today, and what it must gain
Today (rw-service, `world-service.ts` and `world.schema.json`):
- Each test identity holds a list of roles. The service checks the role a command needs before it applies the
  command, refuses with `permission-denied` (HTTP 403), and writes an audit entry with the actor and a reason
  (`unknown-actor` or `missing-role`).
- One role rule only: `create-business` needs `owner`; every other command needs the scenario role
  (`technician`). The world holds one `person` record and no list of people.

L3 must add:
- A people list in the business: each person has an id, a fictional name, a list of roles and their own
  progression (DR-004 stats and credentials). Roles at L3: `owner`, `senior-technician`, `administrator`.
- A permission table in the service: for each command and each read, the roles allowed. The client holds no
  permission rule; it shows only what the service returns for the acting identity.
- Commands, each a replayable WorldCommand with an expected revision: `add-person`, `change-roles`,
  `post-vacancy`, `hire-candidate`.
- Fictional candidates for a vacancy, from the service's own data. The client never sends a candidate's details.
- One restricted record per person (the employment record), readable only by the roles the table allows.
- A third denial reason, `not-permitted`, for a role that exists but may not do this action or read this record.

Proposed permission table (the founder approves or changes it with these checks):

| Action or read | owner | senior-technician | administrator |
|---|---|---|---|
| add-person, change-roles, hire-candidate | yes | no | no |
| post-vacancy | yes | no | yes |
| see the people list (names and roles) | yes | yes | yes |
| read an employment record | yes | own only | yes |

## Checks
- ACC-3a Three people. Pass: the owner adds two fictional people, so the business holds three: an owner, a
  senior technician and an administrator. The film shows all three with their roles, and each name and role on
  screen equals the service state. Fail: fewer or more than three, a role missing, or a value the service does not
  hold.
- ACC-3b Two roles, one record. Pass: `change-roles` gives one person a second role (administrator and senior
  technician). The service still holds three people; that person has one id and both roles. Fail: a second record
  for the same person, or a duplicate id.
- ACC-3c Each role sees and does only what it may. Pass: acting as each of the three identities in turn, the
  client shows only the actions the service permits for that identity, and each permitted action is accepted.
  Fail: a role sees an action it may not do, or a permitted action is refused.
- ACC-3d Vacancy and hire. Pass: the owner posts a vacancy for a senior technician; the service lists fictional
  candidates; the owner hires one; the service now holds four people, the new person has the vacancy's role, and
  the vacancy is closed. The film shows the candidate list and the new person. Fail: no new person record, the
  wrong role, or the vacancy left open.
- RUL-3a A role change keeps progression. Pass: the person whose roles change in ACC-3b has the same stats and
  credentials before and after, field for field. Fail: any progression value changes or resets.
- NEG-3a Action outside a role. Pass: the senior technician sends `hire-candidate`; the service refuses with
  `permission-denied`, reason `not-permitted`, state and revision unchanged, and one audit entry naming the actor
  and the command. Fail: it is accepted, the state changes, or no audit entry is written.
- NEG-3b Restricted read. Pass: the senior technician asks for the administrator's employment record; the service
  refuses with `permission-denied`, reason `not-permitted`, returns none of the record, and writes an audit entry.
  The same read of their own record is allowed. Fail: any field of the other record is returned, or the denial has
  no audit entry.

## Controls that must go red (the check is only trusted if these are caught)
- A client that shows the Hire action to the senior technician (ACC-3c).
- A client that shows a person or a role the service does not hold (ACC-3a).
- A service change that makes `change-roles` create a second record (ACC-3b).
- A service change that resets stats on a role change (RUL-3a).
- A `hire-candidate` from the senior technician (NEG-3a).
- An employment-record read that leaks one field to a role not allowed to see it (NEG-3b).
- A hire carrying candidate details the client made up (refused as `invalid-command`).

## Evidence required
- Run recording and checkpoint PNGs at: people list after ACC-3a, the person with two roles, the vacancy with its
  candidates, the people list after the hire, the denial message for NEG-3a.
- Completion record: actions run and assertions run equal the counts in the run file; mismatch fails the run.
- Service tests for every command, every refusal and every row of the permission table, replay equality, frozen
  state, and the audit log after each denial.
- Display check: every name, role and action on screen equals what the service returned for the acting identity.
- Material audit and scene audit on anything new in the home base. Performance: record only.
- Cross-vendor review of frames and code: no blocking finding.

## Founder decisions (16 November 2026)
The founder replied "Go ahead with L3" to this draft and changed nothing, so the proposals stand:
1. The permission table above is kept as written.
2. The employment record holds the role, a start date and a pay level label (fictional, no dollar figure).
3. L3 is played in the Business tab of the HUD at the home base office.

## Approval
- Approved by the founder on 16 November 2026 ("Go ahead with L3"). The L3 build may start against these checks.
