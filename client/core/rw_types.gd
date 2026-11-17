# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.
# Values only. Rules live in the service (scenario.ts); the client owns none.
class_name RWTypes
extends RefCounted

const SCHEMA_SHA256 := "cd266fc5028f11bf74263f5f226ae7b03bef4a0aab6a266e99d1d5e6e0b2df8b"
const SCHEMA_VERSION := 9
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
const COMMANDTYPE_START_JOB := "start-job"
const COMMANDTYPE_CALL_STOPS := "call-stops"
const COMMANDTYPE_CALL_WATER := "call-water"
const COMMANDTYPE_CALL_DECISION := "call-decision"
const COMMANDTYPE_CALL_STEP := "call-step"
const COMMANDTYPE_CALL_CAUSE := "call-cause"
const COMMANDTYPE_FINISH_JOB := "finish-job"
const COMMANDTYPE_ADD_PERSON := "add-person"
const COMMANDTYPE_CHANGE_ROLES := "change-roles"
const COMMANDTYPE_POST_VACANCY := "post-vacancy"
const COMMANDTYPE_HIRE_CANDIDATE := "hire-candidate"
const COMMANDTYPE_ALL: Array[String] = ["decide", "reflect", "complete", "create-business", "enter-claim", "call-category", "decide-claim", "complete-claim", "start-job", "call-stops", "call-water", "call-decision", "call-step", "call-cause", "finish-job", "add-person", "change-roles", "post-vacancy", "hire-candidate"]

const RESULTCODE_INVALID_COMMAND := "invalid-command"
const RESULTCODE_ID_CONFLICT := "id-conflict"
const RESULTCODE_STALE_REVISION := "stale-revision"
const RESULTCODE_INVALID_STAGE := "invalid-stage"
const RESULTCODE_INVALID_ADDRESS := "invalid-address"
const RESULTCODE_CATEGORY_NOT_CALLED := "category-not-called"
const RESULTCODE_CATEGORY_ALREADY_CALLED := "category-already-called"
const RESULTCODE_HOUSE_NOT_SUITED := "house-not-suited"
const RESULTCODE_STOPS_NOT_CALLED := "stops-not-called"
const RESULTCODE_STOPS_ALREADY_CALLED := "stops-already-called"
const RESULTCODE_WATER_NOT_CALLED := "water-not-called"
const RESULTCODE_WATER_ALREADY_CALLED := "water-already-called"
const RESULTCODE_DECISION_ALREADY_CALLED := "decision-already-called"
const RESULTCODE_DECISIONS_OPEN := "decisions-open"
const RESULTCODE_PERSON_UNKNOWN := "person-unknown"
const RESULTCODE_PERSON_ALREADY_ADDED := "person-already-added"
const RESULTCODE_VACANCY_ALREADY_OPEN := "vacancy-already-open"
const RESULTCODE_VACANCY_NOT_OPEN := "vacancy-not-open"
const RESULTCODE_NO_CANDIDATES := "no-candidates"
const RESULTCODE_STEP_ALREADY_CALLED := "step-already-called"
const RESULTCODE_CAUSE_ALREADY_CALLED := "cause-already-called"
const RESULTCODE_STEPS_NOT_DONE := "steps-not-done"
const RESULTCODE_CAUSE_NOT_CALLED := "cause-not-called"
const RESULTCODE_ALL: Array[String] = ["invalid-command", "id-conflict", "stale-revision", "invalid-stage", "invalid-address", "category-not-called", "category-already-called", "house-not-suited", "stops-not-called", "stops-already-called", "water-not-called", "water-already-called", "decision-already-called", "decisions-open", "person-unknown", "person-already-added", "vacancy-already-open", "vacancy-not-open", "no-candidates", "step-already-called", "cause-already-called", "steps-not-done", "cause-not-called"]

const SERVICECODE_PERMISSION_DENIED := "permission-denied"
const SERVICECODE_NOT_FOUND := "not-found"
const SERVICECODE_METHOD_NOT_ALLOWED := "method-not-allowed"
const SERVICECODE_PRIVILEGED_REFUSED := "privileged-refused"
const SERVICECODE_INTERNAL_ERROR := "internal-error"
const SERVICECODE_ALL: Array[String] = ["permission-denied", "not-found", "method-not-allowed", "privileged-refused", "internal-error"]

const DENIALREASON_UNKNOWN_ACTOR := "unknown-actor"
const DENIALREASON_MISSING_ROLE := "missing-role"
const DENIALREASON_NOT_PERMITTED := "not-permitted"
const DENIALREASON_ALL: Array[String] = ["unknown-actor", "missing-role", "not-permitted"]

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

const HOUSETYPEID_T1 := "T1"
const HOUSETYPEID_T2 := "T2"
const HOUSETYPEID_T3 := "T3"
const HOUSETYPEID_T4 := "T4"
const HOUSETYPEID_T5 := "T5"
const HOUSETYPEID_T6 := "T6"
const HOUSETYPEID_T7 := "T7"
const HOUSETYPEID_T8 := "T8"
const HOUSETYPEID_T9 := "T9"
const HOUSETYPEID_T10 := "T10"
const HOUSETYPEID_ALL: Array[String] = ["T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8", "T9", "T10"]

const SCENARIOID_W1 := "W1"
const SCENARIOID_W2 := "W2"
const SCENARIOID_W3 := "W3"
const SCENARIOID_W4 := "W4"
const SCENARIOID_W5 := "W5"
const SCENARIOID_W6 := "W6"
const SCENARIOID_W7 := "W7"
const SCENARIOID_W8 := "W8"
const SCENARIOID_W9 := "W9"
const SCENARIOID_W10 := "W10"
const SCENARIOID_WM1 := "WM1"
const SCENARIOID_WM2 := "WM2"
const SCENARIOID_WM3 := "WM3"
const SCENARIOID_WM4 := "WM4"
const SCENARIOID_WM5 := "WM5"
const SCENARIOID_WM6 := "WM6"
const SCENARIOID_WM7 := "WM7"
const SCENARIOID_WM8 := "WM8"
const SCENARIOID_WM9 := "WM9"
const SCENARIOID_WM10 := "WM10"
const SCENARIOID_M1 := "M1"
const SCENARIOID_M2 := "M2"
const SCENARIOID_M3 := "M3"
const SCENARIOID_M4 := "M4"
const SCENARIOID_M5 := "M5"
const SCENARIOID_F1 := "F1"
const SCENARIOID_F2 := "F2"
const SCENARIOID_F3 := "F3"
const SCENARIOID_F4 := "F4"
const SCENARIOID_F5 := "F5"
const SCENARIOID_C1 := "C1"
const SCENARIOID_C2 := "C2"
const SCENARIOID_C3 := "C3"
const SCENARIOID_B1 := "B1"
const SCENARIOID_B2 := "B2"
const SCENARIOID_B3 := "B3"
const SCENARIOID_ST1 := "ST1"
const SCENARIOID_ST2 := "ST2"
const SCENARIOID_ST3 := "ST3"
const SCENARIOID_ST4 := "ST4"
const SCENARIOID_SW1 := "SW1"
const SCENARIOID_SW2 := "SW2"
const SCENARIOID_SW3 := "SW3"
const SCENARIOID_HS1 := "HS1"
const SCENARIOID_HS2 := "HS2"
const SCENARIOID_CL1 := "CL1"
const SCENARIOID_CL2 := "CL2"
const SCENARIOID_AS1 := "AS1"
const SCENARIOID_AS2 := "AS2"
const SCENARIOID_ALL: Array[String] = ["W1", "W2", "W3", "W4", "W5", "W6", "W7", "W8", "W9", "W10", "WM1", "WM2", "WM3", "WM4", "WM5", "WM6", "WM7", "WM8", "WM9", "WM10", "M1", "M2", "M3", "M4", "M5", "F1", "F2", "F3", "F4", "F5", "C1", "C2", "C3", "B1", "B2", "B3", "ST1", "ST2", "ST3", "ST4", "SW1", "SW2", "SW3", "HS1", "HS2", "CL1", "CL2", "AS1", "AS2"]

const SCENARIOFAMILY_WATER := "water"
const SCENARIOFAMILY_WATER_MOULD := "water-mould"
const SCENARIOFAMILY_MOULD := "mould"
const SCENARIOFAMILY_FIRE := "fire"
const SCENARIOFAMILY_CRIME_SCENE := "crime-scene"
const SCENARIOFAMILY_BIOHAZARD := "biohazard"
const SCENARIOFAMILY_STORM := "storm"
const SCENARIOFAMILY_SEWAGE := "sewage"
const SCENARIOFAMILY_HOARDING := "hoarding"
const SCENARIOFAMILY_CLANDESTINE_LAB := "clandestine-lab"
const SCENARIOFAMILY_ASBESTOS := "asbestos"
const SCENARIOFAMILY_ALL: Array[String] = ["water", "water-mould", "mould", "fire", "crime-scene", "biohazard", "storm", "sewage", "hoarding", "clandestine-lab", "asbestos"]

const SAFETYSTOP_ELEC := "ELEC"
const SAFETYSTOP_STRUC := "STRUC"
const SAFETYSTOP_ASB := "ASB"
const SAFETYSTOP_LEAD := "LEAD"
const SAFETYSTOP_PPE := "PPE"
const SAFETYSTOP_HBV := "HBV"
const SAFETYSTOP_TRADE := "TRADE"
const SAFETYSTOP_POLICE := "POLICE"
const SAFETYSTOP_WASTE := "WASTE"
const SAFETYSTOP_ALL: Array[String] = ["ELEC", "STRUC", "ASB", "LEAD", "PPE", "HBV", "TRADE", "POLICE", "WASTE"]

const JOBSTAGE_ON_SITE := "on-site"
const JOBSTAGE_COMPLETE := "complete"
const JOBSTAGE_ALL: Array[String] = ["on-site", "complete"]

const WATERCALLKIND_NONE := "none"
const WATERCALLKIND_CATEGORY := "category"
const WATERCALLKIND_CATEGORY_AND_CLASS := "category-and-class"
const WATERCALLKIND_ALL: Array[String] = ["none", "category", "category-and-class"]

const ROLE_OWNER := "owner"
const ROLE_SENIOR_TECHNICIAN := "senior-technician"
const ROLE_ADMINISTRATOR := "administrator"
const ROLE_ALL: Array[String] = ["owner", "senior-technician", "administrator"]

const STAFFROLE_SENIOR_TECHNICIAN := "senior-technician"
const STAFFROLE_ADMINISTRATOR := "administrator"
const STAFFROLE_ALL: Array[String] = ["senior-technician", "administrator"]

const L3ACTION_ADD_PERSON := "add-person"
const L3ACTION_CHANGE_ROLES := "change-roles"
const L3ACTION_POST_VACANCY := "post-vacancy"
const L3ACTION_HIRE_CANDIDATE := "hire-candidate"
const L3ACTION_READ_PEOPLE := "read-people"
const L3ACTION_READ_RECORD_ANY := "read-record-any"
const L3ACTION_READ_RECORD_OWN := "read-record-own"
const L3ACTION_ALL: Array[String] = ["add-person", "change-roles", "post-vacancy", "hire-candidate", "read-people", "read-record-any", "read-record-own"]

const VACANCYSTATUS_OPEN := "open"
const VACANCYSTATUS_CLOSED := "closed"
const VACANCYSTATUS_ALL: Array[String] = ["open", "closed"]

const WATERCATEGORY_ALL: Array[int] = [1, 2, 3]
const WATERCLASS_ALL: Array[int] = [1, 2, 3, 4]

const WORLD_STATE_KEYS: Array[String] = ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "business", "person", "homeBase", "claim", "job", "history"]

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

## A1: a library job, one scenario on one house. The service refuses a house that does not suit the scenario.
static func start_job(id: String, expected_revision: int, scenario_id: String, house_type: String) -> Dictionary:
	assert(SCENARIOID_ALL.has(scenario_id) and HOUSETYPEID_ALL.has(house_type))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_START_JOB, "scenarioId": scenario_id, "houseType": house_type}

## A1: the safety stops called before entry. The service judges them.
static func call_stops(id: String, expected_revision: int, stops: Array) -> Dictionary:
	for s in stops:
		assert(SAFETYSTOP_ALL.has(String(s)))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CALL_STOPS, "stops": stops.duplicate()}

## A1: the water call. water_class is null when the job has no Class to call.
static func call_water(id: String, expected_revision: int, category: int, water_class: Variant) -> Dictionary:
	assert(WATERCATEGORY_ALL.has(category) and (water_class == null or WATERCLASS_ALL.has(int(water_class))))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CALL_WATER, "category": category, "waterClass": water_class}

## A3: one decision on the job card. The ids come from the job the service sent; the service judges the call.
static func call_decision(id: String, expected_revision: int, decision_id: String, option_id: String) -> Dictionary:
	assert(decision_id != "" and option_id != "")
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CALL_DECISION, "decisionId": decision_id, "optionId": option_id}

## UNI-3411: one investigation step. The ids come from the job the service sent; the service judges the call.
static func call_step(id: String, expected_revision: int, step_id: String, option_id: String) -> Dictionary:
	assert(step_id != "" and option_id != "")
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CALL_STEP, "stepId": step_id, "optionId": option_id}

## UNI-3411: the cause call, after the last step. The service judges it.
static func call_cause(id: String, expected_revision: int, cause_id: String) -> Dictionary:
	assert(cause_id != "")
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CALL_CAUSE, "causeId": cause_id}

static func finish_job(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_FINISH_JOB}

# L3: ids and role names only. The service holds every person, candidate and record.
static func add_person(id: String, expected_revision: int, person_id: String, roles: Array) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_ADD_PERSON, "personId": person_id, "roles": roles.duplicate()}

static func change_roles(id: String, expected_revision: int, person_id: String, roles: Array) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CHANGE_ROLES, "personId": person_id, "roles": roles.duplicate()}

static func post_vacancy(id: String, expected_revision: int, role: String) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_POST_VACANCY, "role": role}

static func hire_candidate(id: String, expected_revision: int, vacancy_id: String, candidate_id: String) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_HIRE_CANDIDATE, "vacancyId": vacancy_id, "candidateId": candidate_id}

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
