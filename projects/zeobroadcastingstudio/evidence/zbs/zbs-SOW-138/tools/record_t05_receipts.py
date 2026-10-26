# one-time recorder for Tuesday section 5 (Jev Score) WITH per-call receipts, same method as Monday (council ans_0b888653). Never prints or stores the key.
import hashlib, json, sys, time, datetime
from pathlib import Path
sys.path.insert(0, ".")
import keyload, httpx2
from typesafe_sdk import Score, TypeSafeClient
import typesafe_sdk

FACTS = json.load(open("recorded-tue/jev/t05-facts-in.json"))
if not keyload.load_key():
    print("no key: not recorded"); sys.exit(1)
WRITE = {"trust": Score(instructions=FACTS["instructions"], criteria=FACTS["criteria"])}
RDIR = Path("recorded-tue/jev/receipts"); RDIR.mkdir(exist_ok=True)
SECRET = {"authorization", "proxy-authorization", "x-api-key", "api-key", "cookie", "set-cookie"}
sha = lambda b: hashlib.sha256(b).hexdigest()
cap = {}

class Tap(httpx2.BaseTransport):
    def __init__(self): self.inner = httpx2.HTTPTransport()
    def handle_request(self, request):
        cap["at"] = datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
        cap["req"] = {"method": request.method, "url": str(request.url), "body": request.content}
        resp = self.inner.handle_request(request)
        resp.read()
        cap["resp"] = {"status": resp.status_code, "body": resp.content,
                       "headers": {k: v for k, v in resp.headers.items() if k.lower() not in SECRET}}
        return resp

out, manifest = {}, {}
for i, (fid, msg) in enumerate(FACTS["items"].items(), 1):
    cap.clear()
    with TypeSafeClient(model="jev-latest", compression=False, http_client=httpx2.Client(transport=Tap())) as c:
        r = c.system_one(state=msg, questions=WRITE)
    (q, a), = r.answers.items()
    out[fid] = {"score": a.score, "confidence": a.confidence, "legend": a.legend, "probabilities": dict(a.probabilities)}
    rq, rs = cap["req"], cap["resp"]
    req_f, resp_f = RDIR / f"{i:02d}-{fid}.request.json", RDIR / f"{i:02d}-{fid}.response.json"
    req_f.write_bytes(rq["body"]); resp_f.write_bytes(rs["body"])
    meta = {"fact": fid, "at_utc": cap["at"], "sdk": f"typesafe-sdk {typesafe_sdk.__version__}", "model_asked": "jev-latest",
            "method": rq["method"], "url": rq["url"], "status": rs["status"], "response_headers": rs["headers"],
            "request_sha256": sha(rq["body"]), "response_sha256": sha(rs["body"]),
            "request_file": req_f.name, "response_file": resp_f.name, "answer": out[fid]}
    (RDIR / f"{i:02d}-{fid}.receipt.json").write_text(json.dumps(meta, indent=1))
    manifest[fid] = {"receipt": f"{i:02d}-{fid}.receipt.json", "request_sha256": meta["request_sha256"], "response_sha256": meta["response_sha256"], "answer": out[fid]}
    print(fid, "ok", rs["status"])
json.dump(out, open("recorded-tue/jev/t05-jev-score.json", "w"), indent=1)
json.dump(manifest, open(RDIR / "MANIFEST.json", "w"), indent=1)
print("calls:", len(out))
