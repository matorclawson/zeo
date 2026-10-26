# one-time recorder for Tuesday 2026-10-27 (zbs-SOW-140): 16 real Jev Choice calls WITH per-call receipts (same method as the Monday classes). Never prints or stores the key.
import hashlib, json, sys, datetime
from pathlib import Path
sys.path.insert(0, ".")
import keyload, httpx2
from typesafe_sdk import Choice, RetryPolicy, TypeSafeClient
import typesafe_sdk

SPEC = json.load(open("recorded-mon27/jev/m27-tasks-in.json"))
if len(SPEC["items"]) > 16:
    sys.exit("more than 16 requests: refused")
if not keyload.load_key():
    print("no key: not recorded"); sys.exit(1)
RDIR = Path("recorded-mon27/jev/receipts"); RDIR.mkdir(exist_ok=True)
SECRET = {"authorization", "proxy-authorization", "x-api-key", "api-key", "cookie", "set-cookie"}
sha = lambda b: hashlib.sha256(b).hexdigest()
cap = {}

class Tap(httpx2.BaseTransport):
    def __init__(self): self.inner = httpx2.HTTPTransport()
    def handle_request(self, request):
        cap["at"] = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
        cap["req"] = {"method": request.method, "url": str(request.url), "body": request.content}
        resp = self.inner.handle_request(request); resp.read()
        cap["resp"] = {"status": resp.status_code, "body": resp.content, "headers": {k: v for k, v in resp.headers.items() if k.lower() not in SECRET}}
        return resp

QUESTIONS = {"route": Choice(instructions=SPEC["instructions"], criteria=SPEC["criteria"])}
out, manifest = {}, {}
for i, (iid, state) in enumerate(SPEC["items"].items(), 1):
    cap.clear()
    with TypeSafeClient(model="jev-latest", compression=False, retry=RetryPolicy(max_retries=0), http_client=httpx2.Client(transport=Tap())) as c:
        r = c.system_one(state=state, retry=RetryPolicy(max_retries=0), questions=QUESTIONS)
    a = r.choices["route"] if hasattr(r, "choices") else list(r.answers.values())[0]
    out[iid] = {"probabilities": dict(a.probabilities), "choice": getattr(a, "choice", None), "confidence": getattr(a, "confidence", None)}
    rq, rs = cap["req"], cap["resp"]
    rf, sf = RDIR / f"{i:02d}-{iid}.request.json", RDIR / f"{i:02d}-{iid}.response.json"
    rf.write_bytes(rq["body"]); sf.write_bytes(rs["body"])
    meta = {"item": iid, "at_utc": cap["at"], "sdk": f"typesafe-sdk {typesafe_sdk.__version__}", "model_asked": "jev-latest", "method": rq["method"], "url": rq["url"],
            "status": rs["status"], "response_headers": rs["headers"], "request_sha256": sha(rq["body"]), "response_sha256": sha(rs["body"]),
            "request_file": rf.name, "response_file": sf.name, "answer": out[iid]}
    (RDIR / f"{i:02d}-{iid}.receipt.json").write_text(json.dumps(meta, indent=1))
    manifest[iid] = {"receipt": f"{i:02d}-{iid}.receipt.json", "request_sha256": meta["request_sha256"], "response_sha256": meta["response_sha256"], "answer": out[iid]}
    print(iid, "ok", rs["status"])
json.dump(out, open("recorded-mon27/jev/m27-jev-route.json", "w"), indent=1)
json.dump(manifest, open(RDIR / "MANIFEST.json", "w"), indent=1)
print("calls:", len(out))
