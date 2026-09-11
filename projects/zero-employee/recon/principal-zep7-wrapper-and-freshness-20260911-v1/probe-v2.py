"""Principal CI67: execute unchanged wrapper against disposable replicas only."""
import hashlib
import importlib.util
import io
import json
from pathlib import Path
import subprocess
import sys
import tarfile

HERE = Path(__file__).resolve().parent
WRAPPER = HERE / "retire-test1-wrapper-v2.py"


def rebuild_bundle():
    manifest = json.loads((HERE / "retire-test1-source-manifest-v1.json").read_text())
    with tarfile.open(HERE / "retire-test1-source-bundle-v1.tar.gz", "w:gz") as archive:
        for rel, expected in manifest["files"].items():
            data = (Path("/woodpecker/src/src/zero_employee") / rel).read_bytes()
            assert hashlib.sha256(data).hexdigest() == expected, rel
            entry = tarfile.TarInfo(manifest["package_name"] + "/" + rel)
            entry.size = len(data)
            archive.addfile(entry, io.BytesIO(data))
    print("RECONTAINERIZED: all 38 bundle members verified against original manifest and frozen source", flush=True)


def fixture(name):
    root = HERE / name
    ledger = root / "relay"
    corpus = root / "corpus"
    (ledger / "instances").mkdir(parents=True)
    corpus.mkdir(mode=0o700)
    ledger.chmod(0o700)
    (ledger / "instances/test-1.json").write_bytes((HERE / "test-1.json").read_bytes())
    (ledger / "principal-authority.json").write_bytes((HERE / "principal-authority.json").read_bytes())
    # The real lock is part of the original ledger, so its creation is not an
    # accidental fixture-only change attributed to the operation.
    (ledger / "principal.lock").touch()
    return root, ledger, corpus


def args(root, ledger, corpus, suffix=""):
    return ["--mode", "fixture", "--fixture-relay-root", str(ledger),
            "--fixture-provisioning-corpus", str(corpus), "--report", str(root / ("report" + suffix + ".json"))]


def call(root, ledger, corpus, suffix=""):
    proc = subprocess.run([sys.executable, str(WRAPPER), *args(root, ledger, corpus, suffix)], capture_output=True, text=True)
    report = json.loads((root / ("report" + suffix + ".json")).read_text())
    print(json.dumps({"case": root.name + suffix, "exit": proc.returncode, "report": report, "stderr": proc.stderr}), flush=True)
    return proc, report


def main():
    rebuild_bundle()
    failures = []
    root, ledger, corpus = fixture("positive")
    proc, report = call(root, ledger, corpus)
    if proc.returncode != 0 or report["result"] != "COMPLETED":
        failures.append("positive real retirement failed wrapper verification")
    proc, report = call(root, ledger, corpus, "-repeat")
    if proc.returncode != 2 or "double-run refusal" not in report.get("refusal_reason", ""):
        failures.append("second run did not refuse truthfully")

    for name in ["heartbeat-drift", "branch-drift", "authority-drift", "empty-receipt-dir", "nonjson-receipt-dir", "json-receipt-dir"]:
        root, ledger, corpus = fixture(name)
        target = ledger / "instances/test-1.json"
        if name in ("heartbeat-drift", "branch-drift"):
            raw = json.loads(target.read_text())
            raw["last_heartbeat" if name == "heartbeat-drift" else "branch"] = "2026-09-10T18:00:00Z" if name == "heartbeat-drift" else "unreviewed"
            target.write_text(json.dumps(raw))
        elif name == "authority-drift":
            with (ledger / "principal-authority.json").open("ab") as handle:
                handle.write(b"\n")
        else:
            receipt = corpus / ".zeo/provisioning/receipts/test-1"
            receipt.mkdir(parents=True)
            if name == "nonjson-receipt-dir":
                (receipt / "unreviewed.txt").write_text("unreviewed")
            elif name == "json-receipt-dir":
                (receipt / "receipt.json").write_text("{}")
        before = target.read_bytes()
        proc, report = call(root, ledger, corpus)
        if proc.returncode != 2 or report.get("act_attempted") is not False or target.read_bytes() != before:
            failures.append(name + " crossed mandatory precondition")

    root, ledger, corpus = fixture("post-act-transport-timeout")
    spec = importlib.util.spec_from_file_location("principal_wrapper_probe", WRAPPER)
    module = importlib.util.module_from_spec(spec)
    sys.modules[spec.name] = module
    spec.loader.exec_module(module)
    original = module.run_act

    def timeout_after_real_act(*values):
        result = original(*values)
        assert result["returncode"] == 0 and result["parsed"].get("ok") is True, result
        raise subprocess.TimeoutExpired("injected transport timeout AFTER real child succeeded", 60)

    module.run_act = timeout_after_real_act
    code = module.main(args(root, ledger, corpus))
    report = json.loads((root / "report.json").read_text())
    if code != 3 or report.get("act_attempted") is not True or report.get("unexpected_error_type") != "TimeoutExpired" or "ACT-ATTEMPTED-THEN-ERROR" not in report["result"]:
        failures.append("post-act exception missing truthful report")
    print(json.dumps({"failures": failures, "count": len(failures)}), flush=True)
    return bool(failures)


if __name__ == "__main__":
    raise SystemExit(main())
