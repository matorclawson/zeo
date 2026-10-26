"""One CAPPED live run of Tuesday's same-task comparison against the hosted Agents API (zbs-SOW-138).
Architect GO 2026-10-17 20:02Z (retry authorised 22:42Z): only the restricted project key (read at run time from ~/.config/zbs/openai.env,
never printed or written), at most 5 runs before Tuesday, 1 USD each, logged in live/run-N/receipt.json. The quickstart documents no per-session
spend field: the real cap is the operator's project spend limit; usage reported by the run is logged. Uses ProfRod's amended source (90df570c)."""
import json, sys, time, traceback
from pathlib import Path

HERE = Path(__file__).resolve().parent
LAB = HERE.parent / "incoming/profrod/bound-zbs-SOW-138-90df570cc39d/source/shows/profrod/lessons"
sys.path.insert(0, str(LAB))
import itam_1020_hosted_lab as lab          # noqa: E402
from itam_1020_memory_store import Memory   # noqa: E402

MAX_RUNS, CAP_CENTS, MODEL = 5, 100, "gpt-6-astra"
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
client = OpenAI(api_key=key, default_headers={"OpenAI-Beta": "agents=v1"}, timeout=180.0)
mem = Memory(str(out / "local.db"))
rec = {"run": n, "cap_cents": CAP_CENTS, "cap_enforced_by": "operator project spend limit (no documented per-session field)", "model": MODEL,
       "steps": [], "started": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())}

def step(name, fn):
    t = time.time()
    try:
        r = fn(); rec["steps"].append({"step": name, "seconds": round(time.time() - t, 2), "ok": True, "result": r}); return r
    except Exception as e:
        rec["steps"].append({"step": name, "seconds": round(time.time() - t, 2), "ok": False, "error": type(e).__name__, "message": redact(e)[:400]}); raise

session_id = None; exported = None
try:
    policy = lab.DemoPolicy(model=MODEL, limit_cents=CAP_CENTS)   # unverified_spend_control stays False
    first = step("1 write: start session, write memory.json", lambda: lab.start_demo(client, policy, mem))
    session_id = first["session_id"]
    exported = step("2 export the artifact before anything is deleted", lambda: lab.export_memory(client, session_id, first["turn_id"], out / "memory.json"))
    step("3 read: follow-up in the same session", lambda: lab.follow_up(client, mem, session_id, first["turn_id"], f"zbs-{n}-q1",
         "What is the vanilla stock? Answer from this session's memory in one sentence."))
    step("4 saved state after the turn", lambda: (lambda s: {k: v for k, v in s.items() if k != "items"} | {"n_items": len(s["items"])})(lab.recover_saved_state(client, session_id)))
except Exception as e:
    rec["failed"] = type(e).__name__; rec["trace_tail"] = redact(traceback.format_exc())[-600:]
finally:
    if session_id and exported:
        try:
            step("5 forget: delete the session (export verified first)", lambda: lab.delete_exported_demo(client, session_id, exported, confirm=True))
            def probe():
                try:
                    client.beta.agents.sessions.retrieve(session_id); return {"still_there": True}
                except Exception as e:
                    return {"still_there": False, "error": type(e).__name__, "message": redact(e)[:200]}
            step("6 probe: ask for it again", probe)
        except Exception as e:
            rec["cleanup_failed"] = type(e).__name__
    mem.close()
    rec["finished"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    (out / "receipt.json").write_text(json.dumps(rec, indent=1))
    print(json.dumps({"run": n, "ok": "failed" not in rec, "steps": [(s["step"], s["ok"], s["seconds"]) for s in rec["steps"]]}, indent=1))
