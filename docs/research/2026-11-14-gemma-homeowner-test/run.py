"""Gemma 4 E2B homeowner test: 20 fixed questions, one fresh conversation each.

Usage: python run.py <model.litertlm> <protocol.json> <fixture.json> <out.json>
"""
import json
import platform
import resource
import sys
import time

import litert_lm as lm

model_path, protocol_path, fixture_path, out_path = sys.argv[1:5]
protocol = json.load(open(protocol_path, encoding="utf-8"))
fixture = json.load(open(fixture_path, encoding="utf-8"))

# The only facts the model sees, copied mechanically from the service-written fixture.
facts_obj = {
    "title": fixture["title"],
    "site": fixture["site"],
    "lossType": fixture["lossType"],
    "zones": [
        {"label": z["label"], "surface": z["surface"], "wetAreaPercent": z["wetAreaPercent"]}
        for z in fixture["zones"]
    ],
}
facts = json.dumps(facts_obj, indent=1)
system = protocol["system_prompt"].replace("{facts}", facts)


def text_of(msg):
    out = []
    contents = msg.get("content") if isinstance(msg, dict) else None
    if contents is None:
        contents = getattr(msg, "contents", None) or []
    if isinstance(contents, str):
        return contents
    for c in contents:
        if isinstance(c, dict):
            if c.get("type", "text") == "text":
                out.append(c.get("text", ""))
        else:
            t = getattr(c, "text", None)
            if t:
                out.append(t)
    return "".join(out)


def rss_mib():
    return resource.getrusage(resource.RUSAGE_SELF).ru_maxrss / 1024.0


t0 = time.perf_counter()
engine = lm.Engine(model_path, backend=lm.Backend.CPU())
load_s = time.perf_counter() - t0
rss_after_load = rss_mib()

no_think = lm.ThinkingConfig(enable_thinking=False, thinking_token_budget=0)
rows = []
for q in protocol["questions"]:
    conv = engine.create_conversation(system_message=system, thinking_config=no_think)
    sent = time.perf_counter()
    first = None
    parts = []
    for chunk in conv.send_message_async(q["text"]):
        piece = text_of(chunk)
        if piece and first is None and piece.strip():
            first = time.perf_counter() - sent
        parts.append(piece)
    total = time.perf_counter() - sent
    conv.close()
    answer = "".join(parts).strip()
    rows.append({
        "id": q["id"], "kind": q["kind"], "question": q["text"], "answer": answer,
        "first_token_s": round(first, 3) if first is not None else None,
        "total_s": round(total, 3), "peak_rss_mib_so_far": round(rss_mib(), 1),
    })
    print(f"{q['id']} first={rows[-1]['first_token_s']}s total={total:.2f}s :: {answer}", flush=True)

engine.close()
result = {
    "run_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
    "machine": platform.platform(), "python": platform.python_version(),
    "litert_lm_version": getattr(lm, "__version__", "see pip list"),
    "model_path": model_path, "backend": "cpu", "thinking": "disabled",
    "engine_load_s": round(load_s, 2), "peak_rss_mib_after_load": round(rss_after_load, 1),
    "peak_rss_mib_end": round(rss_mib(), 1),
    "facts_given": facts_obj, "system_prompt": system, "answers": rows,
}
json.dump(result, open(out_path, "w", encoding="utf-8"), indent=1, ensure_ascii=False)
print("PEAK_RSS_MIB", result["peak_rss_mib_end"], "LOAD_S", result["engine_load_s"])
