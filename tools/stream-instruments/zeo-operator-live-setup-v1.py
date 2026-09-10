#!/usr/bin/env python3
# PROVES: explicit isolated enrollment for the delegated real README review.
# PAID-FAILURE: a configured label does not establish a current credential identity.
# proven-at: pending execution; never modifies standing runtime roots.
import datetime as dt
import json
import pathlib
import subprocess
import sys

repo = pathlib.Path(sys.argv[1]).resolve()
root = pathlib.Path.home() / ".local/share/zeo/operator-live-20260909"
root.mkdir(parents=True, exist_ok=False, mode=0o700)
client = root / "client"
client.mkdir(mode=0o700)
binary = repo / "build/operator-client/zeo"
now = dt.datetime.now(dt.timezone.utc)
stamp = lambda hours: (now + dt.timedelta(hours=hours)).isoformat()
scope = {"organization_id": "zeroemployeeorg", "project_id": "zero-employee"}

def save(name, value):
    path = root / name
    path.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
    path.write_text(json.dumps(value, indent=2) + "\n")
    path.chmod(0o600)
    return path

settings = {"operator_id": "principal-delegated", "shift_id": "principal-readme-qualification", "revision": 1, "timezone": "Europe/London", "availability_source": "DECLARED", "valid_until": stamp(24), "projects": [scope], "windows": [{"id": "qualification", "start": stamp(0), "end": stamp(12)}], "rest": [{"id": "rest", "start": stamp(12), "end": stamp(24)}], "policy": {"max_prepared": 5, "window_exceptions": [], "rest_exceptions": []}}
device = {"id": "principal-native-proof", "operator_id": settings["operator_id"], "revision": 1, "revoked": False, "expires_at": stamp(24), "scopes": [scope], "capabilities": ["read", "plan", "intake", "decide", "submit"], "bindings": [{"scope": scope, "capsule_id": "principal-delegated-sow34", "github_subject_id": 325801611}]}
project = {"schema_version": 1, **scope, "seats": ["operator", "principal", "master", "sparring"]}
binding = {"schema_version": 1, "event_id": "evt_principal_delegated_sow34", **scope, "seat": "operator", "lease_epoch": 1, "runtime_id": "principal-isolated-native-proof", "provider_session_id": "principal-zeo-app-sow34", "capsule_id": "principal-delegated-sow34", "github_subject_id": 325801611, "github_login": "profrod-principal", "recorded_at": stamp(0), "expires_at": stamp(24)}
profile = {"schema_version": 1, "identity": {"app_id": "4796237", "installation_id": 158299297, "slug": "zeo-delivery", "api_base_url": "https://api.github.com", "expected_integration_id": 4796237}, "scope": {"repositories": ["zero-employee"], "permissions": {"contents": "write", "pull_requests": "write"}}, "keychain_service": "zeo-delivery", "keychain_account": "app-4796237"}
save("profiles/github-document-change.json", profile)
project_path = save("qualification-project.json", project)
for command, value in [("configure", settings), ("enroll", device)]:
    path = save("qualification-" + command + ".json", value)
    receipt = subprocess.check_output([str(binary), "operator", command, "--runtime-root", str(root), "--file", str(path)], text=True)
    save(command + "-receipt.json", json.loads(receipt))
receipt = subprocess.check_output([str(binary), "organization", "bind", "--root", str(root), "--project", str(project_path)], input=json.dumps(binding), text=True)
save("binding-receipt.json", json.loads(receipt))
assert json.loads(receipt)["decision"] == "AUTHORIZED"
epoch = json.loads((root / "operator/state.json").read_text())["epoch"]
save("client/connection.json", {"mode": "local", "executable": str(binary), "runtimeRoot": str(root), "deviceID": device["id"], "serverID": epoch, "operatorID": settings["operator_id"]})
commission = root / "operator-written-commission.txt"
commission.write_text("Operator: the elders have spoken. You are in judge dredd mode, work all night until you have implemented this end to end and don't stop. We must win an apple design award\n")
commission.chmod(0o600)
save("qualification-authority.json", {"source": "actual written Operator commission in this session", "delegation": "Judge Dredd; SOW34", "acting_github_login": "profrod-principal", "acting_github_subject": 325801611, "personal_rod_click": False, "recorded_audio": False, "scope": "one app/README.md review proposal; no merge or release", "declared_windows": "isolated qualification windows, not Rod's production calendar"})
print(json.dumps({"root": str(root), "binding": "AUTHORIZED", "secret_values_written": False}))
