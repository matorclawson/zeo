"""One CAPPED live run of ProfRod's designed same-task comparison (zbs-SOW-138): the SQLite path and the hosted Agents API path, same four steps
(write stock 12, follow-up read, verified export, forget and probe), common receipt fields. Architect GO (20:02Z, retry 22:42Z): only the restricted
project key read at run time from ~/.config/zbs/openai.env (never printed or written), at most 5 hosted runs in total (RUNS.txt is shared with
live_hosted_run.py), 1 USD each; the quickstart documents no per-session spend field, so the operator's project limit is the cap. Source: 90df570c."""
import json, sys, tempfile, time, traceback
from pathlib import Path

HERE = Path(__file__).resolve().parent
LAB = HERE.parent / "incoming/profrod/bound-zbs-SOW-138-90df570cc39d/source/shows/profrod/lessons"
sys.path.insert(0, str(LAB))
import itam_1020_comparison as cmp              # noqa: E402
import itam_1020_hosted_lab as lab              # noqa: E402
from itam_1020_memory_store import Memory       # noqa: E402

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

from openai import OpenAI                       # noqa: E402
client = OpenAI(api_key=key, default_headers={"OpenAI-Beta": "agents=v1"}, timeout=180.0)
rec = {"run": n, "kind": "same-task comparison (itam_1020_comparison.local_task + hosted_task, live=True)", "cap_cents": CAP_CENTS,
       "cap_enforced_by": "operator project spend limit (no documented per-session field)", "model": MODEL,
       "started": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())}
try:
    with tempfile.TemporaryDirectory() as d1:
        rec["sqlite_rows"] = cmp.local_task(d1)
    mem = Memory(str(out / "hosted-local.db"))
    try:
        policy = lab.DemoPolicy(model=MODEL, limit_cents=CAP_CENTS)
        rec["hosted_rows"] = cmp.hosted_task(client, policy, mem, out, live=True)
    finally:
        mem.close()
except Exception as e:
    rec["failed"] = type(e).__name__; rec["error"] = redact(e)[:400]; rec["trace_tail"] = redact(traceback.format_exc())[-600:]
rec["finished"] = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
(out / "receipt.json").write_text(json.dumps(rec, indent=1, default=str))
print(json.dumps({"run": n, "ok": "failed" not in rec, "error": rec.get("error"),
                  "hosted": [(r["step"], r["elapsed_seconds"], r["input_tokens"], r["output_tokens"]) for r in rec.get("hosted_rows", [])],
                  "sqlite": [(r["step"], r["elapsed_seconds"]) for r in rec.get("sqlite_rows", [])]}, indent=1))
