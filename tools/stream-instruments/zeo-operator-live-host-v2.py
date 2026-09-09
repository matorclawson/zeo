#!/usr/bin/env python3
# PROVES: host interpretation/proposal uses the actual admitted written commission.
# v2 corrects the host snapshot method; v1 interpretation receipt is retained.
# PAID-FAILURE: a UI label cannot bind a prepared artifact to its source.
# proven-at: candidate; receipts retained under the isolated runtime.
import base64
import hashlib
import json
import pathlib
import socket
import struct
import subprocess
import sys
import uuid

repo = pathlib.Path(sys.argv[1]).resolve()
root = pathlib.Path.home() / ".local/share/zeo/operator-live-20260909"
scope = {"organization_id": "zeroemployeeorg", "project_id": "zero-employee"}

def save(name, value):
    p = root / name
    p.write_text(json.dumps(value, indent=2) + "\n")
    p.chmod(0o600)

def call(method, params):
    request_id = str(uuid.uuid4())
    frame = json.dumps({"api_version": 1, "request_id": request_id, "method": method, "params": params}).encode()
    with socket.socket(socket.AF_UNIX) as channel:
        channel.settimeout(40)
        channel.connect(str(root / "service/zeo.sock"))
        channel.sendall(struct.pack(">I", len(frame)) + frame)
        def read(n):
            data = b""
            while len(data) < n:
                part = channel.recv(n - len(data))
                assert part, "runtime channel ended before the reply"
                data += part
            return data
        n = struct.unpack(">I", read(4))[0]
        assert 0 < n <= 1 << 20
        reply = json.loads(read(n))
    assert reply["request_id"] == request_id and reply["api_version"] == 1
    if reply.get("error"):
        raise RuntimeError(json.dumps(reply["error"]))
    return reply["result"]

admitted = json.loads((root / "import-receipt.json").read_text())
source = (root / "operator-written-commission.txt").read_bytes()
assert admitted["artifact_sha256"] == hashlib.sha256(source).hexdigest()
meeting_id = admitted["meeting_id"]
interpretation_id = "interpretation_native20260909sow34"
action_id = "action_native20260909sow34"
if sys.argv[2] == "interpret":
    if (root / "interpretation-receipt.json").exists():
        raise SystemExit("Interpretation already filed; inspect its receipt before any new revision")
    request = {"schema_version": 1, "interpretation_id": interpretation_id, "meeting_id": meeting_id, "artifact_sha256": admitted["artifact_sha256"], "summary": {"text": "The Operator commissions end-to-end native Zeo implementation under explicit Principal delegation.", "source_spans": [{"start": 0, "end": len(source)}]}, "action_candidates": [{"schema_version": 1, "action_id": action_id, "meeting_id": meeting_id, "source_spans": [{"start": 0, "end": len(source)}], "proposed_outcome": "Document the implemented native Operator journey and its verification boundaries in app/README.md", "proposed_project_id": scope["project_id"], "suggested_owner_seat": "principal", "effect_class": "DRAFT_ONLY", "state": "PROPOSED"}], "model_provenance": "Principal zeo-app; actual Operator written commission; SOW34 delegation", "runtime_version": "a938051"}
    save("interpretation-request.json", request)
    receipt = call("meeting.interpretation.admit", request)
    save("interpretation-receipt.json", receipt)
    print(json.dumps({"interpretation_id": interpretation_id, "action_id": action_id, "source_sha256": admitted["artifact_sha256"]}))
elif sys.argv[2] == "prepare":
    if (root / "proposal-receipt.json").exists():
        raise SystemExit("Proposal already filed; inspect its receipt before any new revision")
    snapshot = call("meeting.snapshot", {"meeting_id": meeting_id, **scope})
    assert any(d["action_id"] == action_id and d["state"] == "CONFIRMED" for d in snapshot["action_decisions"]), "Native confirmation missing from runtime"
    save("confirmed-snapshot.json", snapshot)
    head = json.loads(subprocess.check_output(["gh", "api", "repos/rodriveracom/zero-employee/git/ref/heads/main"], text=True))["object"]["sha"]
    contents = json.loads(subprocess.check_output(["gh", "api", "repos/rodriveracom/zero-employee/contents/app/README.md?ref=" + head], text=True))
    baseline = base64.b64decode(contents["content"])
    proposed = (repo / "app/README.md").read_bytes()
    assert baseline != proposed, "No real documentation change remains"
    proposal_id = "proposal_native20260909sow34"
    request = {"proposal_id": proposal_id, "meeting_id": meeting_id, "action_id": action_id, **scope, "repository": "rodriveracom/zero-employee", "target_path": "app/README.md", "destination_branch": "main", "base_revision": head, "target_baseline": base64.b64encode(baseline).decode(), "proposed_content": base64.b64encode(proposed).decode()}
    save("proposal-request.json", request)
    receipt = call("meeting.document-change.propose", request)
    save("proposal-receipt.json", receipt)
    print(json.dumps({"proposal_id": proposal_id, "base_revision": head, "baseline_sha256": hashlib.sha256(baseline).hexdigest(), "proposed_sha256": hashlib.sha256(proposed).hexdigest()}))
else:
    raise SystemExit("Expected interpret or prepare")

