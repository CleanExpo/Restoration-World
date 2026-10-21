# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.
# Values only. Rules live in the service (scenario.ts); the client owns none.
class_name RWTypes
extends RefCounted

const SCHEMA_SHA256 := "04547120efe05aa9c832c2e480948eb55873221af6a2af9bc8a16b72def48da8"
const SCHEMA_VERSION := 3
const ACTOR_HEADER := "x-rw-actor"
const LOCAL_TEST_IDENTITY_ID := "local-test-identity"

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
const COMMANDTYPE_CREATE_BUSINESS := "create-business"
const COMMANDTYPE_ENTER_CLAIM := "enter-claim"
const COMMANDTYPE_CALL_CATEGORY := "call-category"
const COMMANDTYPE_DECIDE_CLAIM := "decide-claim"
const COMMANDTYPE_COMPLETE_CLAIM := "complete-claim"
const COMMANDTYPE_ALL: Array[String] = ["decide", "reflect", "complete", "create-business", "enter-claim", "call-category", "decide-claim", "complete-claim"]

const RESULTCODE_INVALID_COMMAND := "invalid-command"
const RESULTCODE_ID_CONFLICT := "id-conflict"
const RESULTCODE_STALE_REVISION := "stale-revision"
const RESULTCODE_INVALID_STAGE := "invalid-stage"
const RESULTCODE_INVALID_ADDRESS := "invalid-address"
const RESULTCODE_CATEGORY_NOT_CALLED := "category-not-called"
const RESULTCODE_CATEGORY_ALREADY_CALLED := "category-already-called"
const RESULTCODE_ALL: Array[String] = ["invalid-command", "id-conflict", "stale-revision", "invalid-stage", "invalid-address", "category-not-called", "category-already-called"]

const SERVICECODE_PERMISSION_DENIED := "permission-denied"
const SERVICECODE_ALL: Array[String] = ["permission-denied"]

const DENIALREASON_UNKNOWN_ACTOR := "unknown-actor"
const DENIALREASON_MISSING_ROLE := "missing-role"
const DENIALREASON_ALL: Array[String] = ["unknown-actor", "missing-role"]

const ADDRESSREASON_COUNTRY_OUTSIDE_AU_NZ := "country-outside-au-nz"
const ADDRESSREASON_REGION_UNKNOWN := "region-unknown"
const ADDRESSREASON_POSTCODE_INVALID := "postcode-invalid"
const ADDRESSREASON_ALL: Array[String] = ["country-outside-au-nz", "region-unknown", "postcode-invalid"]

const CONSEQUENCEKIND_SUPPORT_REQUESTED := "support-requested"
const CONSEQUENCEKIND_WORK_STOPPED := "work-stopped"
const CONSEQUENCEKIND_ALL: Array[String] = ["support-requested", "work-stopped"]

const SERVICEMODE_LIVE := "live"
const SERVICEMODE_TEST := "test"
const SERVICEMODE_ALL: Array[String] = ["live", "test"]

const COUNTRY_AU := "AU"
const COUNTRY_NZ := "NZ"
const COUNTRY_ALL: Array[String] = ["AU", "NZ"]

const CURRENCY_AUD := "AUD"
const CURRENCY_NZD := "NZD"
const CURRENCY_ALL: Array[String] = ["AUD", "NZD"]

const AREAID_OFFICE := "office"
const AREAID_DISPATCH := "dispatch"
const AREAID_EQUIPMENT_BAY := "equipment-bay"
const AREAID_VEHICLE_AREA := "vehicle-area"
const AREAID_DRYING_STORAGE := "drying-storage"
const AREAID_ALL: Array[String] = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]

const CLAIMSTAGE_ON_SITE := "on-site"
const CLAIMSTAGE_DECIDED := "decided"
const CLAIMSTAGE_COMPLETE := "complete"
const CLAIMSTAGE_ALL: Array[String] = ["on-site", "decided", "complete"]

const ZONEID_LAUNDRY_FLOOR := "laundry-floor"
const ZONEID_LOUNGE_CARPET := "lounge-carpet"
const ZONEID_LOUNGE_WALL := "lounge-wall"
const ZONEID_ALL: Array[String] = ["laundry-floor", "lounge-carpet", "lounge-wall"]

const ZONESURFACE_TILE := "tile"
const ZONESURFACE_CARPET := "carpet"
const ZONESURFACE_PLASTERBOARD := "plasterboard"
const ZONESURFACE_ALL: Array[String] = ["tile", "carpet", "plasterboard"]

const OPTIONID_DRY_IN_PLACE := "dry-in-place"
const OPTIONID_LIFT_AND_DRY := "lift-and-dry"
const OPTIONID_REPLACE_FLOORING := "replace-flooring"
const OPTIONID_POWER_ON_SHORTCUT := "power-on-shortcut"
const OPTIONID_ALL: Array[String] = ["dry-in-place", "lift-and-dry", "replace-flooring", "power-on-shortcut"]

const WATERSOURCE_SUPPLY_HOSE := "supply-hose"
const WATERSOURCE_DRAIN_HOSE := "drain-hose"
const WATERSOURCE_ALL: Array[String] = ["supply-hose", "drain-hose"]

const TIMEBEFOREARRIVAL_SAME_DAY := "same-day"
const TIMEBEFOREARRIVAL_FOUR_WARM_DAYS := "four-warm-days"
const TIMEBEFOREARRIVAL_ALL: Array[String] = ["same-day", "four-warm-days"]

const WATERCATEGORY_ALL: Array[int] = [1, 2, 3]

const WORLD_STATE_KEYS: Array[String] = ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "business", "person", "homeBase", "claim", "history"]

static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:
	assert(CHOICE_ALL.has(choice))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}

static func reflect(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}

static func complete(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}

## address: {"line1", "suburb", "region", "postcode", "country"}. The service decides whether it is allowed.
static func create_business(id: String, expected_revision: int, name: String, address: Dictionary) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CREATE_BUSINESS, "name": name, "address": address}

static func enter_claim(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_ENTER_CLAIM}

## B1: a job from the job builder. The service picks the job for this pair of choices.
static func enter_job(id: String, expected_revision: int, water_source: String, time_before_arrival: String) -> Dictionary:
	assert(WATERSOURCE_ALL.has(water_source) and TIMEBEFOREARRIVAL_ALL.has(time_before_arrival))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_ENTER_CLAIM,
		"setup": {"waterSource": water_source, "timeBeforeArrival": time_before_arrival}}

## B1: the technician's Category call. The service judges it.
static func call_category(id: String, expected_revision: int, category: int) -> Dictionary:
	assert(WATERCATEGORY_ALL.has(category))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CALL_CATEGORY, "category": category}

## The command names an option only. Its effects live in the service (L2 NEG-2a).
static func decide_claim(id: String, expected_revision: int, option_id: String) -> Dictionary:
	assert(OPTIONID_ALL.has(option_id))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE_CLAIM, "optionId": option_id}

static func complete_claim(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE_CLAIM}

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
