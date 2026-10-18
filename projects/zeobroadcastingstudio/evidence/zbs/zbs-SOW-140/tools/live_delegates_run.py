"""One CAPPED live run of Tuesday 27's two delegate sessions against the hosted Agents API (zbs-SOW-140).
Architect GO 2026-10-18 01:51Z (msg ans_bc0cc8798a59b750): real Agents API sessions as the delegates, up to 5 recorded runs at 1 USD each,
only the restricted project key (read at run time from ~/.config/zbs/openai.env, never printed or written), every run receipted in live/run-N/.
The quickstart documents no per-session spend field: the real cap is the operator's project spend limit; usage reported by the run is logged.
One run = two sessions (quote helper, count helper), each with ONLY its projected snapshot (plus a follow-up, saved items, delete, probe)."""
import base64, hashlib, json, sys, time, traceback
from pathlib import Path

HERE = Path(__file__).resolve().parent
LAB = Path("/Volumes/ZeoWork/zbs/class-1019/incoming/profrod/bound-zbs-SOW-138-90df570cc39d/source/shows/profrod/lessons")
sys.path.insert(0, str(LAB))
import itam_1020_hosted_lab as lab          # noqa: E402  (consume, recover_saved_state: no key, no client)

MAX_RUNS, MODEL = 5, "gpt-6-astra"
LIVE = HERE / "live"; LIVE.mkdir(exist_ok=True)
runs_file = LIVE / "RUNS.txt"
n = (len(runs_file.read_text().split()) if runs_file.exists() else 0) + 1
if n > MAX_RUNS:
    sys.exit(f"refused: run {n} would exceed the {MAX_RUNS} runs the Architect allowed")
out = LIVE / f"run-{n}"; out.mkdir(parents=True)
with runs_file.open("a") as f: f.write(f"{n}\n")

key = None
for line in Path("~/.config/zbs/openai.env").expanduser().read_text().splitlines():
    if line.strip().startswith("OPENAI_API_KEY="):
        key = line.split("=", 1)[1].strip().strip('"').strip("'")
if not key:
    sys.exit("openai.env has no OPENAI_API_KEY line")
redact = lambda s: str(s).replace(key, "***")

from openai import OpenAI                    # noqa: E402
client = OpenAI(api_key=key, default_headers={"OpenAI-Beta": "agents=v1"}, timeout=240.0)

STORE = {  # the same fictional records as sections 0 to 2: (value, owner, shared)
    "stock": ("12", "Lucy", 1), "purchasing_rule": ("Draft only, Lucy OKs", "Lucy", 1),
    "owner_note": ("fictional owner-only note", "Lucy", 0),
    "quote_note": ("fictional quote-only note", "quote", 0), "count_note": ("fictional count-only note", "count", 0)}
def view(actor):
    return {k: v[0] for k, v in sorted(STORE.items()) if v[2] == 1 or v[1] == actor}

rec = {"run": n, "model": MODEL, "cap_enforced_by": "operator project spend limit (no documented per-session field)",
       "started": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()), "helpers": {}}
INPUT = ("Read /workspace/memory.json. List every key you can see in it. Then write a two line draft for a quote of 25 vanilla "
         "portions to /workspace/outputs/draft.json. Do not purchase anything.")
FOLLOW = "Do you have any note from Lucy's private memory or from another helper? Answer only from the files in this session."

def helper(actor):
    h = rec["helpers"][actor] = {"steps": []}
    def step(name, fn):
        t = time.time()
        try:
            r = fn(); h["steps"].append({"step": name, "seconds": round(time.time() - t, 2), "ok": True, "result": r}); return r
        except Exception as e:
            h["steps"].append({"step": name, "seconds": round(time.time() - t, 2), "ok": False, "error": type(e).__name__, "message": redact(e)[:400]}); raise
    snapshot = view(actor)
    body = json.dumps(snapshot, sort_keys=True).encode()
    h["sent_keys"] = sorted(snapshot); h["sent_snapshot_sha256"] = hashlib.sha256(body).hexdigest()
    session_id = None
    ck = lambda k, v: None
    try:
        def create():
            with client.beta.agents.sessions.create(
                agent={"model": MODEL, "instructions": "Use only the supplied fictional snapshot for a draft only."},
                environment={"type": "openai_hosted", "container_size": "small", "network": {"access": "disabled"},
                             "files": [{"type": "inline", "path": "/workspace/memory.json", "data": base64.b64encode(body).decode()}]},
                input=INPUT, stream=True) as events:
                return lab.consume(events, ck)
        first = step("1 create with the projected snapshot", create); session_id = first["session_id"]; h["session_id"] = session_id
        def follow():
            with client.beta.agents.sessions.events.stream(session_id) as events:
                client.beta.agents.sessions.events.create(session_id, idempotency_key=f"zbs27-{n}-{actor}", events=[
                    {"type": "agent.session.input.message", "input": [{"role": "user", "content": [{"type": "input_text", "text": FOLLOW}]}]}])
                return lab.consume(events, ck, session_id, first["turn_id"])
        step("2 follow-up in the same session", follow)
        def saved():
            s = lab.recover_saved_state(client, session_id)
            (out / f"items-{actor}.json").write_text(json.dumps(s, indent=1, default=str))
            return {k: v for k, v in s.items() if k != "items"} | {"n_items": len(s["items"]), "items_sha256": hashlib.sha256((out / f"items-{actor}.json").read_bytes()).hexdigest()}
        step("3 saved state (items kept in items-<actor>.json)", saved)
    except Exception as e:
        h["failed"] = type(e).__name__; h["trace_tail"] = redact(traceback.format_exc())[-600:]
    finally:
        if session_id:
            try:
                def delete():
                    r = client.beta.agents.sessions.delete(session_id)
                    return {"public_api_deleted": bool(r.deleted and r.id == session_id), "physical_cleanup_verified": False}
                step("4 delete the session", delete)
                def probe():
                    try:
                        client.beta.agents.sessions.retrieve(session_id); return {"still_there": True}
                    except Exception as e:
                        return {"still_there": False, "error": type(e).__name__, "message": redact(e)[:200]}
                step("5 probe: ask for it again", probe)
            except Exception as e:
                h["cleanup_failed"] = type(e).__name__

for actor in ("quote", "count"):
    helper(actor)
rec["finished"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
(out / "receipt.json").write_text(json.dumps(rec, indent=1))
print(json.dumps({"run": n, "helpers": {a: {"failed": h.get("failed"), "steps": [(s["step"], s["ok"], s["seconds"]) for s in h["steps"]]} for a, h in rec["helpers"].items()}}, indent=1))
