"""Publish the authorized issue 602 packet and verify exact API readback."""
import datetime
import hashlib
import json
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parent
API = "repos/rodriveracom/org-zeroemployeeorg/issues/602"

def sha(body):
    return hashlib.sha256(body.encode()).hexdigest()

def api(method, path, payload=None):
    cmd = ["gh", "api", "--method", method, path]
    if payload is not None:
        cmd += ["--input", "-"]
    result = subprocess.run(cmd, input=json.dumps(payload) if payload is not None else None,
                            text=True, capture_output=True)
    if result.returncode:
        raise RuntimeError("GitHub API failed; inspect remote state before resuming: " + result.stderr)
    return json.loads(result.stdout)

def create_or_verify(filename, content):
    path = ROOT / filename
    if path.exists():
        assert path.read_text() == content, filename + " conflicts with existing artifact"
    else:
        with path.open("x") as out:
            out.write(content)

def comments():
    rows = []
    page = 1
    while True:
        batch = api("GET", API + "/comments?per_page=100&page=" + str(page))
        rows.extend(batch)
        if len(batch) < 100:
            return rows
        page += 1

existing = comments()

def publish(filename, receiptname):
    body = (ROOT / filename).read_text()
    header = body.splitlines()[0]
    matching = [row for row in existing if row["body"].splitlines()[0] == header]
    assert len(matching) <= 1, "Duplicate packet header: " + header
    if matching:
        row = matching[0]
        assert row["body"] == body, "Existing comment differs: " + header
    else:
        row = api("POST", API + "/comments", {"body": body})
        existing.append(row)
    assert row["body"] == body, "Post response differs"
    receipt = {"file": filename, "id": row["id"], "url": row["html_url"],
               "sha256": sha(body), "bytes": len(body.encode())}
    create_or_verify(receiptname, json.dumps(receipt, indent=2) + "\n")
    remote = api("GET", "repos/rodriveracom/org-zeroemployeeorg/issues/comments/" + str(row["id"]))
    assert remote["body"] == body, "Comment readback differs"
    print("Verified", filename, row["html_url"], flush=True)
    return receipt

manifest = json.loads((ROOT / "source-manifest.json").read_text())
receipts = {}
for part in manifest["parts"]:
    assert sha((ROOT / part["file"]).read_text()) == part["sha256"]
    receipts[part["n"]] = publish(part["file"], "publication-part-%02d.json" % part["n"])
host = publish("host-evidence.md", "publication-host-evidence.json")
index = ["| Part | Embedded contents |", "| --- | --- |"]
for part in manifest["parts"]:
    index.append("| [Part %02d/14](%s) | %s |" % (part["n"], receipts[part["n"]]["url"],
        ", ".join(part["source_ids"])))
source_index = ["| ID | File | Classification | Parts | SHA-256 |", "| --- | --- | --- | --- | --- |"]
for source in manifest["sources"]:
    links = ["[%02d](%s)" % (part["n"], receipts[part["n"]]["url"])
             for part in manifest["parts"] if source["id"] in part["source_ids"]]
    source_index.append("| %s | `%s` | %s | %s | `%s` |" %
        (source["id"], source["path"], source["kind"], ", ".join(links), source["sha256"]))
body = (ROOT / "issue-body-template-v2.md").read_text()
for token, value in {
    "{{INDEX}}": "\n".join(index),
    "{{SOURCE_INDEX}}": "\n".join(source_index),
    "{{HOST_EVIDENCE}}": "[Host evidence, actual nonsecret account expectations, reproduction commands and limits](" + host["url"] + ").",
}.items():
    assert body.count(token) == 1
    body = body.replace(token, value)
assert "{{" not in body
assert len(body.encode()) < 60000
create_or_verify("issue-body-published-v1.md", body)
title = "Self-contained implementation review: runtime operator consoles and per-seat Git identity"
api("PATCH", API, {"title": title, "body": body})
issue = api("GET", API)
assert issue["body"] == body and issue["title"] == title
readback = {row["id"]: row for row in comments()}
all_receipts = list(receipts.values()) + [host]
for receipt in all_receipts:
    assert sha(readback[receipt["id"]]["body"]) == receipt["sha256"]
verification = {"verified_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    "head": manifest["head"], "issue_url": issue["html_url"],
    "body_sha256": sha(body), "body_bytes": len(body.encode()),
    "comment_count": len(all_receipts), "comment_bytes": sum(r["bytes"] for r in all_receipts),
    "all_exact_readbacks_match": True, "comments": all_receipts}
# Re-running verifies again without changing the first successful durable receipt.
if not (ROOT / "publication-verification-v1.json").exists():
    create_or_verify("publication-verification-v1.json", json.dumps(verification, indent=2) + "\n")
print(json.dumps({k: v for k, v in verification.items() if k != "comments"}, indent=2))
