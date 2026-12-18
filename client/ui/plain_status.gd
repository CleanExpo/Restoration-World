class_name RWPlainStatus
extends RefCounted
## SP-02 (gap G8): the one vocabulary for where a job is up to. The service sends stage ids; a person reads these words,
## the same ones on the HUD and the claim card. Words only: nothing is judged or computed here.

const NONE := "-"
const NO_JOB := "No job yet"
## Claim stages and library job stages share their ids. Kept on one line so tools/run_level.py can read it from this file.
const WORDS := {"on-site": "On site", "decided": "Plan chosen", "complete": "Finished"}
## Said once, on the claim card, for the service's evidence level.
const PRACTICE := {"simulated": "Practice job"}


## The words for a stage id. An id without words shows NONE, never the id itself.
static func word(stage: Variant) -> String:
	return WORDS.get(stage, NONE)


static func practice(evidence_level: Variant) -> String:
	return PRACTICE.get(evidence_level, NONE)


## The status of the job in play: an open claim first, then a library job on site (the order the world shows its levels
## in), then a finished one. NONE before the service has sent a state.
static func of(state: Dictionary) -> String:
	if state.is_empty():
		return NONE
	var finished := NO_JOB
	for key: String in ["claim", "job"]:
		var record: Variant = state.get(key)
		if typeof(record) != TYPE_DICTIONARY:
			continue
		if record.get("stage") != RWTypes.CLAIMSTAGE_COMPLETE:
			return word(record.get("stage"))
		finished = word(RWTypes.CLAIMSTAGE_COMPLETE)
	return finished
