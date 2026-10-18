# one-time recorder for Monday 2026-10-26 (zbs-SOW-139): 24 real Jev Noul calls WITH per-call receipts (same method as Monday 19 and Tuesday 20). Never prints or stores the key.
import hashlib, json, sys, datetime
from pathlib import Path
sys.path.insert(0, ".")
import keyload, httpx2
from typesafe_sdk import Noul, TypeSafeClient
import typesafe_sdk

SPEC = json.load(open("recorded-mon26/jev/m26-facts-in.json"))
if len(SPEC["items"]) > 24:
    sys.exit("more than 24 requests: refused")
if not keyload.load_key():
    print("no key: not recorded"); sys.exit(1)
RDIR = Path("recorded-mon26/jev/receipts"); RDIR.mkdir(exist_ok=True)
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

QUESTIONS = {"trusted": Noul(instructions=SPEC["instructions"])}
out, manifest = {}, {}
for i, (iid, state) in enumerate(SPEC["items"].items(), 1):
    cap.clear()
    with TypeSafeClient(model="jev-latest", compression=False, http_client=httpx2.Client(transport=Tap())) as c:
        r = c.system_one(state=state, questions=QUESTIONS)
    (q, a), = r.answers.items()
    out[iid] = {"noul": a.noul, "confidence": getattr(a, "confidence", None)}
    rq, rs = cap["req"], cap["resp"]
    rf, sf = RDIR / f"{i:02d}-{iid}.request.json", RDIR / f"{i:02d}-{iid}.response.json"
    rf.write_bytes(rq["body"]); sf.write_bytes(rs["body"])
    meta = {"item": iid, "at_utc": cap["at"], "sdk": f"typesafe-sdk {typesafe_sdk.__version__}", "model_asked": "jev-latest", "method": rq["method"], "url": rq["url"],
            "status": rs["status"], "response_headers": rs["headers"], "request_sha256": sha(rq["body"]), "response_sha256": sha(rs["body"]),
            "request_file": rf.name, "response_file": sf.name, "answer": out[iid]}
    (RDIR / f"{i:02d}-{iid}.receipt.json").write_text(json.dumps(meta, indent=1))
    manifest[iid] = {"receipt": f"{i:02d}-{iid}.receipt.json", "request_sha256": meta["request_sha256"], "response_sha256": meta["response_sha256"], "answer": out[iid]}
    print(iid, "ok", rs["status"])
json.dump(out, open("recorded-mon26/jev/m26-jev-noul.json", "w"), indent=1)
json.dump(manifest, open(RDIR / "MANIFEST.json", "w"), indent=1)
print("calls:", len(out))
