# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.
# Values only. Rules live in the service (scenario.ts); the client owns none.
class_name RWTypes
extends RefCounted

const SCHEMA_SHA256 := "5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5"
const SCHEMA_VERSION := 1

const STAGE_BRIEFING := "briefing"
const STAGE_CONSEQUENCE := "consequence"
const STAGE_REFLECTED := "reflected"
const STAGE_COMPLETE := "complete"
const STAGE_ALL: Array[String] = ["briefing", "consequence", "reflected", "complete"]

const CHOICE_SEEK_SUPPORT := "seek-support"
const CHOICE_RUSH_RESPONSE := "rush-response"
const CHOICE_ALL: Array[String] = ["seek-support", "rush-response"]

const COMMANDTYPE_DECIDE := "decide"
const COMMANDTYPE_REFLECT := "reflect"
const COMMANDTYPE_COMPLETE := "complete"
const COMMANDTYPE_ALL: Array[String] = ["decide", "reflect", "complete"]

const RESULTCODE_INVALID_COMMAND := "invalid-command"
const RESULTCODE_ID_CONFLICT := "id-conflict"
const RESULTCODE_STALE_REVISION := "stale-revision"
const RESULTCODE_INVALID_STAGE := "invalid-stage"
const RESULTCODE_ALL: Array[String] = ["invalid-command", "id-conflict", "stale-revision", "invalid-stage"]

const CONSEQUENCEKIND_SUPPORT_REQUESTED := "support-requested"
const CONSEQUENCEKIND_WORK_STOPPED := "work-stopped"
const CONSEQUENCEKIND_ALL: Array[String] = ["support-requested", "work-stopped"]

const SERVICEMODE_LIVE := "live"
const SERVICEMODE_TEST := "test"
const SERVICEMODE_ALL: Array[String] = ["live", "test"]

const WORLD_STATE_KEYS: Array[String] = ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "history"]

static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:
	assert(CHOICE_ALL.has(choice))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}

static func reflect(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}

static func complete(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}

## True when a state dictionary from the service has exactly the schema keys.
static func is_world_state(value: Variant) -> bool:
	if typeof(value) != TYPE_DICTIONARY:
		return false
	var keys: Array = (value as Dictionary).keys()
	if keys.size() != WORLD_STATE_KEYS.size():
		return false
	for key in WORLD_STATE_KEYS:
		if not (value as Dictionary).has(key):
			return false
	return STAGE_ALL.has(String((value as Dictionary)["stage"]))
