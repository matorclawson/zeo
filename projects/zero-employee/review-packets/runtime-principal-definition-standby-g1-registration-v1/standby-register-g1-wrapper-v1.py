#!/usr/bin/env python3
"""standby-register-g1-wrapper-v1.py

Runnable wrapper for Packet 2's standby step: registering
`zeoruntime-principal-g1` with `write_authority: "none"`, per Master's
ruling (SOW-77): `principal.json`/`principal-allocations/` will never
exist under the current schema (`internal/terminalactivation/project.go`
:41 hard-refuses any `ProjectPlan` whose seat count is not exactly two,
:51 locks that pair positionally to `["master","sparring"]`, :177-209's
write loop iterates only `p.Seats` -- structurally incapable of a third
entry). This is not an incomplete rollout; `register()` needs no
project-level file to pre-exist, and writes an INSTANCE record under
`instances/` exactly like `p-second.json`/`test-1.json` already there.

*** THIS SCRIPT HAS NOT BEEN EXECUTED BY ITS AUTHORING STREAM. ***
Source and proposal work, same standing ceiling as Packet 1's wrapper
family (retire-test1-wrapper-v1 through v6): no pytest, no behavioral
execution of any kind, by this stream, on this host. Root may run
`--mode fixture` in isolated CI under the already-standing verification
authorization. `--mode live` requires the separate, still-outstanding
operator-reserved execution hold this script does not grant merely by
existing -- see `--i-understand-this-writes-live-state` below.

WHAT THIS CALL DOES AND DOES NOT DO (the whole point of the four-layer
separation this stream named and Master held it to): this registers an
INSTANCE ROW ONLY, with `write_authority="none"` -- standby identity,
nothing more. It never calls `promote_principal_authority()` or
`bootstrap_principal_authority()`. It grants no deciding authority. A
later, separate, explicitly reviewed act is required before this row
could ever become the decider -- this script does not perform, request,
or imply that act.

THE PINNED SOURCE ITSELF ENFORCES THE ONE INVARIANT THAT MATTERS MOST:
read this round (pinned `relay.py`, inside `register()`'s body): if a
caller supplies a `write_authority` value for `seat_type == "principal"`
that is not exactly `"none"`, `register()` raises `RelayError` naming
the reason -- "deciding authority is never granted through this
function, fresh id or existing; use bootstrap_principal_authority() ...
or promote_principal_authority() ...". This wrapper always passes
`write_authority="none"` and therefore can never be the mechanism by
which authority is granted, even in error -- the pinned function refuses
that path structurally, independent of anything this wrapper gets right
or wrong.

REGISTERING TWICE IS THE NORMAL, SUPPORTED PATH HERE, UNLIKE RETIREMENT.
`register()`'s own body branches on `existing = _load_instance_raw(...)`
being `None` or not, and legitimately UPDATES an existing row (carrying
forward unset fields from the prior row) rather than treating a second
call as an error. This wrapper therefore has NO unconditional double-run
refusal the way Packet 1's retire wrapper does -- re-running standby
registration is expected to be safe and is how a re-observed
runtime_address/thread_id would legitimately be refreshed. What IS
refused, unconditionally, before the ACT: an existing row whose
`status` is already `"retired"`/`"faulted"` (mirroring `register()`'s
own refusal for `seat_type == "principal"`, pinned relay.py, caught here
early with a named reason rather than surfacing as a raw exception), and
an existing row whose `write_authority` is anything other than
`"none"` (this wrapper's own boundary -- it will not "refresh" a row
that already carries a scope broader than standby).

EXECUTING FROM THE PIN, NO GIT AT RUNTIME, ENVIRON COPY-PLUS-OVERRIDE:
this wrapper reuses, unchanged in mechanism, the machinery proven across
`retire-test1-wrapper-v1` through `v6` -- the pinned `zero_employee`
package ships as a sibling tarball plus a per-file sha256 manifest,
extracted and provenance-checked via `tarfile`/`importlib`, never a `git`
subprocess (the CI-64 HOME/`safe.directory` failure class this avoids by
construction); the ACT's child process gets `os.environ.copy()` plus one
override, `ZEO_RELAY_ROOT`, never a hand-picked allowlist. No `zeo
relay`/`zeo seat` CLI call anywhere -- the standing CLI-relay-precedence
containment (SOW-67) is unaffected and this wrapper never reaches it.
This packet's own text supersedes SOW-18's stale CLI-relay boot recipe:
SOW-18 proposed `zeo relay`/`zeo seat` calls against a different pinned
runtime commit under a containment this stream's own finding (SOW-67)
already closed off; this wrapper never invokes the CLI at all, for
either mode.

WHOLE-RELAY-SURFACE AFTER PROOF, LIVE-MODE VOLATILE ALLOWLIST: the same
discipline CI-72 forced onto Packet 1's wrapper (SOW-75/76 -- a check
that only inspects the one path it expects is not a whole-surface proof)
is applied here from the start, not bolted on after a false green:
`diff_after()` enumerates the ENTIRE relay root before and after,
asserting the ONLY changed path is
`instances/zeoruntime-principal-g1.json`, that `principal-authority.json`
stays byte-identical (this call never touches it), and that any other
changed path in live mode is limited to the same named volatile-path
allowlist (`messages/**`, `principal.lock`, another instance's own row)
-- observed, never attributed to this operation.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import subprocess
import sys
import tarfile
import tempfile
from dataclasses import dataclass, field
from pathlib import Path

# ---------------------------------------------------------------------------
# Frozen configuration. NONE of these are CLI-overridable in --mode live.
# ---------------------------------------------------------------------------

PINNED_COMMIT = "91f1090e5bddc78a906ff9d21090fe3158acb9ac"

SOURCE_BUNDLE_FILENAME = "standby-g1-source-bundle-v1.tar.gz"
SOURCE_MANIFEST_FILENAME = "standby-g1-source-manifest-v1.json"

# The real managed relay ledger -- the ONLY value ZEO_RELAY_ROOT may ever
# be set to in live mode. Fixture mode never uses this constant.
LIVE_MANAGED_RELAY_ROOT = Path(
    "/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay"
)

TARGET_INSTANCE_ID = "zeoruntime-principal-g1"
TARGET_SEAT = "principal"
REQUIRED_WRITE_AUTHORITY = "none"
CURRENT_DECIDER_INSTANCE_ID_EXPECTED = "p-second"

EXPECTED_PRINCIPAL_AUTHORITY_SHA256 = (
    "21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db"
)


def _is_live_allowed_volatile(relpath: str) -> bool:
    if relpath.startswith("messages/"):
        return True
    if relpath == "principal.lock":
        return True
    if (
        relpath.startswith("instances/")
        and relpath != f"instances/{TARGET_INSTANCE_ID}.json"
    ):
        return True
    return False


# ---------------------------------------------------------------------------
# Errors
# ---------------------------------------------------------------------------


class WrapperRefusal(Exception):
    """Raised for every precondition/refusal gate, ALWAYS before the ACT
    is attempted."""


# ---------------------------------------------------------------------------
# Bundle extraction and loading (identical mechanism to the Packet 1
# wrapper family -- no git, no host path, no ambient fallback)
# ---------------------------------------------------------------------------


def load_manifest(bundle_dir: Path) -> dict:
    manifest_path = bundle_dir / SOURCE_MANIFEST_FILENAME
    if not manifest_path.is_file():
        raise WrapperRefusal(f"source manifest not found at {manifest_path}")
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    if manifest.get("pinned_commit") != PINNED_COMMIT:
        raise WrapperRefusal(
            f"manifest pinned_commit {manifest.get('pinned_commit')!r} does not match "
            f"this wrapper's own PINNED_COMMIT {PINNED_COMMIT!r}. Refusing."
        )
    return manifest


def extract_and_verify_bundle(bundle_dir: Path, dest_dir: Path, manifest: dict) -> Path:
    tar_path = bundle_dir / SOURCE_BUNDLE_FILENAME
    if not tar_path.is_file():
        raise WrapperRefusal(f"source bundle not found at {tar_path}")
    package_name = manifest["package_name"]
    expected_files: dict[str, str] = manifest["files"]
    package_root = dest_dir / package_name

    with tarfile.open(tar_path, "r:gz") as tf:
        members = [m for m in tf.getmembers() if m.isfile()]
        member_names = set()
        for member in members:
            if not member.name.startswith(f"{package_name}/"):
                raise WrapperRefusal(
                    f"tarball member {member.name!r} is outside the expected package root"
                )
            rel = member.name[len(f"{package_name}/") :]
            member_names.add(rel)
            extracted = tf.extractfile(member)
            if extracted is None:
                raise WrapperRefusal(
                    f"tarball member {member.name!r} could not be read"
                )
            data = extracted.read()
            expected_digest = expected_files.get(rel)
            if expected_digest is None:
                raise WrapperRefusal(
                    f"tarball contains {rel!r}, not in the manifest. Refusing."
                )
            actual_digest = hashlib.sha256(data).hexdigest()
            if actual_digest != expected_digest:
                raise WrapperRefusal(
                    f"BUNDLE DIGEST MISMATCH for {rel!r}: manifest says {expected_digest}, "
                    f"tarball content hashes to {actual_digest}. Refusing."
                )
            out_path = package_root / rel
            out_path.parent.mkdir(parents=True, exist_ok=True)
            out_path.write_bytes(data)
        missing = set(expected_files) - member_names
        if missing:
            raise WrapperRefusal(
                f"manifest lists file(s) the tarball does not contain: {sorted(missing)}"
            )
    return package_root


def load_pinned_modules(package_root: Path):
    package_name = package_root.name
    parent = str(package_root.parent)
    if parent not in sys.path:
        sys.path.insert(0, parent)
    import importlib

    if package_name in sys.modules:
        raise WrapperRefusal(
            f"module name {package_name!r} is already present in sys.modules before this "
            "wrapper imported anything. Refusing."
        )
    relay_mod = importlib.import_module(f"{package_name}.relay")

    package_root_resolved = str(package_root.resolve())
    for name, mod in list(sys.modules.items()):
        if not (name == package_name or name.startswith(f"{package_name}.")):
            continue
        mod_file = getattr(mod, "__file__", None)
        if mod_file is None:
            continue
        if not str(Path(mod_file).resolve()).startswith(package_root_resolved):
            raise WrapperRefusal(
                f"PROVENANCE CHECK FAILED: module {name!r} loaded from {mod_file!r}, outside "
                f"the extracted pinned package root {package_root_resolved!r}. Refusing."
            )
    return relay_mod


# ---------------------------------------------------------------------------
# Ledger enumeration
# ---------------------------------------------------------------------------


def enumerate_tree(root: Path) -> dict[str, str]:
    out: dict[str, str] = {}
    if not root.is_dir():
        return out
    for path in sorted(root.rglob("*")):
        if path.is_file():
            out[str(path.relative_to(root))] = hashlib.sha256(
                path.read_bytes()
            ).hexdigest()
    return out


# ---------------------------------------------------------------------------
# Preimage capture
# ---------------------------------------------------------------------------


@dataclass
class Preimage:
    relay_root: Path
    target_path: Path
    target_existed_before: bool
    target_raw_before: dict | None
    principal_authority_sha256: str
    ledger_before: dict[str, str]
    notes: list[str] = field(default_factory=list)


def capture_preimage(relay_root: Path) -> Preimage:
    target_path = relay_root / "instances" / f"{TARGET_INSTANCE_ID}.json"
    target_existed_before = target_path.is_file()
    target_raw_before: dict | None = None
    notes: list[str] = []

    if target_existed_before:
        target_raw_before = json.loads(target_path.read_bytes())
        if target_raw_before.get("seat_type") != TARGET_SEAT:
            raise WrapperRefusal(
                f"expected-before refusal: {target_path} exists with seat_type "
                f"{target_raw_before.get('seat_type')!r}, expected {TARGET_SEAT!r}. Refusing."
            )
        if target_raw_before.get("status") in ("retired", "faulted"):
            raise WrapperRefusal(
                f"expected-before refusal: {TARGET_INSTANCE_ID!r}'s existing row has status "
                f"{target_raw_before.get('status')!r}. register() itself refuses a principal "
                "instance already retired/faulted (pinned relay.py) -- caught here first with "
                "a named reason rather than surfacing as a raw exception. Refusing."
            )
        if target_raw_before.get("write_authority") != REQUIRED_WRITE_AUTHORITY:
            raise WrapperRefusal(
                f"expected-before refusal: {TARGET_INSTANCE_ID!r}'s existing row has "
                f"write_authority {target_raw_before.get('write_authority')!r}, not "
                f"{REQUIRED_WRITE_AUTHORITY!r}. This wrapper will not refresh a row already "
                "carrying broader-than-standby scope through this path. Refusing."
            )
        notes.append(
            f"{TARGET_INSTANCE_ID!r} already has a row (status "
            f"{target_raw_before.get('status')!r}, write_authority "
            f"{target_raw_before.get('write_authority')!r}) -- this call will UPDATE it, per "
            "register()'s own existing-instance branch. Re-registration is the normal, "
            "supported path here, unlike Packet 1's retirement wrapper."
        )
    else:
        notes.append(
            f"{TARGET_INSTANCE_ID!r} has no existing row -- this call creates a fresh one."
        )

    pa_path = relay_root / "principal-authority.json"
    if not pa_path.is_file():
        raise WrapperRefusal(f"expected-before refusal: {pa_path} does not exist")
    pa_bytes = pa_path.read_bytes()
    pa_sha256 = hashlib.sha256(pa_bytes).hexdigest()
    pa_raw = json.loads(pa_bytes)
    if pa_raw.get("decider_instance_id") == TARGET_INSTANCE_ID:
        raise WrapperRefusal(
            f"expected-before refusal: principal-authority.json's decider_instance_id already "
            f"equals {TARGET_INSTANCE_ID!r} -- this wrapper is for standby registration only, "
            "never a decider transition. Refusing."
        )
    if pa_raw.get("decider_instance_id") != CURRENT_DECIDER_INSTANCE_ID_EXPECTED:
        raise WrapperRefusal(
            f"expected-before refusal: principal-authority.json's decider_instance_id is "
            f"{pa_raw.get('decider_instance_id')!r}, expected "
            f"{CURRENT_DECIDER_INSTANCE_ID_EXPECTED!r}. The registry moved in a way this "
            "packet was not reviewed against."
        )
    if pa_sha256 != EXPECTED_PRINCIPAL_AUTHORITY_SHA256:
        raise WrapperRefusal(
            f"expected-before refusal: principal-authority.json's digest is {pa_sha256}, "
            f"expected {EXPECTED_PRINCIPAL_AUTHORITY_SHA256}."
        )

    ledger_before = enumerate_tree(relay_root)

    return Preimage(
        relay_root=relay_root,
        target_path=target_path,
        target_existed_before=target_existed_before,
        target_raw_before=target_raw_before,
        principal_authority_sha256=pa_sha256,
        ledger_before=ledger_before,
        notes=notes,
    )


# ---------------------------------------------------------------------------
# The ACT: one child process, full ambient environment, one override
# ---------------------------------------------------------------------------

_INNER_RUNNER_TEMPLATE = """
import importlib, json, sys

sys.path.insert(0, {parent!r})
relay = importlib.import_module({package_name!r} + ".relay")

try:
    inst = relay.register(
        {corpus!r},
        seat={seat!r},
        instance_id={instance_id!r},
        runtime={runtime!r},
        thread_id={thread_id!r},
        write_authority={write_authority!r},
    )
    payload = inst.model_dump(mode="json") if hasattr(inst, "model_dump") else str(inst)
    print(json.dumps({{"ok": True, "instance": payload}}))
except Exception as exc:
    print(json.dumps({{"ok": False, "error_type": type(exc).__name__, "error_str": str(exc)}}))
    sys.exit(1)
"""


def run_act(
    package_root: Path,
    corpus: Path,
    relay_root_env_value: Path,
    runtime: str,
    thread_id: str,
) -> dict:
    child_env = os.environ.copy()
    child_env["ZEO_RELAY_ROOT"] = str(relay_root_env_value)

    script = _INNER_RUNNER_TEMPLATE.format(
        parent=str(package_root.parent),
        package_name=package_root.name,
        corpus=str(corpus),
        seat=TARGET_SEAT,
        instance_id=TARGET_INSTANCE_ID,
        runtime=runtime,
        thread_id=thread_id,
        write_authority=REQUIRED_WRITE_AUTHORITY,
    )
    proc = subprocess.run(
        [sys.executable, "-c", script],
        env=child_env,
        capture_output=True,
        text=True,
        timeout=60,
    )
    stdout_tail = proc.stdout.strip().splitlines()[-1] if proc.stdout.strip() else ""
    try:
        payload = json.loads(stdout_tail) if stdout_tail else {}
    except json.JSONDecodeError:
        payload = {}
    return {
        "returncode": proc.returncode,
        "stdout": proc.stdout,
        "stderr": proc.stderr,
        "parsed": payload,
    }


def classify_act_result(act_result: dict) -> dict:
    parsed = act_result.get("parsed") or {}
    if act_result["returncode"] == 0 and parsed.get("ok") is True:
        return {"classification": "clean-success"}
    error_str = parsed.get("error_str", "") or act_result.get("stderr", "")
    return {
        "classification": "unrecognized-failure-shape",
        "detail": error_str
        or "no stderr/stdout captured -- missing or malformed output is UNKNOWN, not success",
    }


# ---------------------------------------------------------------------------
# AFTER: whole-relay-surface proof
# ---------------------------------------------------------------------------


def diff_after(preimage: Preimage, mode: str, runtime: str, thread_id: str) -> dict:
    if not preimage.target_path.is_file():
        raise WrapperRefusal(
            f"AFTER check failed: {preimage.target_path} does not exist post-ACT"
        )
    after_raw = json.loads(preimage.target_path.read_bytes())

    required = {
        "instance_id": TARGET_INSTANCE_ID,
        "seat_type": TARGET_SEAT,
        "write_authority": REQUIRED_WRITE_AUTHORITY,
        "runtime": runtime,
        "runtime_address": thread_id,
        "status": "active",
    }
    mismatches = {
        k: (after_raw.get(k), v) for k, v in required.items() if after_raw.get(k) != v
    }
    if mismatches:
        raise WrapperRefusal(
            f"AFTER check failed: {TARGET_INSTANCE_ID!r}'s row does not match the required "
            f"standby shape (field -> (actual, expected)): {mismatches}"
        )

    pa_path = preimage.relay_root / "principal-authority.json"
    pa_after_sha = hashlib.sha256(pa_path.read_bytes()).hexdigest()
    if pa_after_sha != preimage.principal_authority_sha256:
        raise WrapperRefusal(
            "AFTER check failed: principal-authority.json changed. Standby registration never "
            "touches it; a change here means something outside this operation's reviewed scope "
            "happened."
        )

    ledger_after = enumerate_tree(preimage.relay_root)
    before, after = preimage.ledger_before, ledger_after
    all_paths = set(before) | set(after)
    changed = sorted(p for p in all_paths if before.get(p) != after.get(p))

    target_key = f"instances/{TARGET_INSTANCE_ID}.json"
    if target_key not in changed:
        raise WrapperRefusal(f"AFTER check failed: {target_key} did not change at all")
    pa_key = "principal-authority.json"
    remaining = [p for p in changed if p not in (target_key, pa_key)]

    observed_not_attributed: list[str] = []
    unexplained: list[str] = []
    for p in remaining:
        if mode == "live" and _is_live_allowed_volatile(p):
            observed_not_attributed.append(p)
        else:
            unexplained.append(p)
    if unexplained:
        raise WrapperRefusal(
            f"AFTER check failed: unexplained change(s) outside the reviewed surface: {unexplained}"
        )

    return {
        "changed_total": changed,
        "attributed_to_this_operation": [target_key],
        "observed_not_attributed": observed_not_attributed,
        "principal_authority_unchanged": True,
        "target_after_status": after_raw.get("status"),
        "target_after_write_authority": after_raw.get("write_authority"),
        "target_after_runtime_address": after_raw.get("runtime_address"),
        "was_update": preimage.target_existed_before,
    }


# ---------------------------------------------------------------------------
# Orchestration
# ---------------------------------------------------------------------------


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--mode", choices=["fixture", "live"], required=True)
    parser.add_argument("--fixture-relay-root", type=Path)
    parser.add_argument(
        "--runtime",
        required=True,
        help="the real, observed provider runtime name (e.g. 'codex') -- never invented by this wrapper",
    )
    parser.add_argument(
        "--thread-id",
        required=True,
        help="the real, observed live transport identity from the actual launch -- never invented by this wrapper",
    )
    parser.add_argument("--source-bundle-dir", type=Path, default=None)
    parser.add_argument("--i-understand-this-writes-live-state", action="store_true")
    parser.add_argument("--report", type=Path, required=True)
    args = parser.parse_args(argv)

    report: dict = {
        "mode": args.mode,
        "pinned_commit": PINNED_COMMIT,
        "wrapper_version": "v1",
        "target_instance_id": TARGET_INSTANCE_ID,
    }
    act_attempted = False
    preimage: Preimage | None = None

    try:
        if args.mode == "live" and not args.i_understand_this_writes_live_state:
            raise WrapperRefusal(
                "--mode live requires --i-understand-this-writes-live-state. Its presence does "
                "not itself grant execution clearance -- the standing operator-reserved "
                "execution hold on this packet is unaffected by this script."
            )

        if args.mode == "fixture":
            if not args.fixture_relay_root:
                raise WrapperRefusal("--mode fixture requires --fixture-relay-root")
            relay_root = args.fixture_relay_root.resolve()
            relay_root_env_value = relay_root
            if (
                relay_root == LIVE_MANAGED_RELAY_ROOT.resolve()
                or LIVE_MANAGED_RELAY_ROOT.resolve() in relay_root.parents
            ):
                raise WrapperRefusal(
                    "--mode fixture refuses: --fixture-relay-root resolves under the real managed ledger"
                )
        else:
            relay_root = LIVE_MANAGED_RELAY_ROOT
            relay_root_env_value = LIVE_MANAGED_RELAY_ROOT

        bundle_dir = args.source_bundle_dir or Path(__file__).resolve().parent
        manifest = load_manifest(bundle_dir)
        report["source_bundle_dir"] = str(bundle_dir)

        with tempfile.TemporaryDirectory(prefix="standby-g1-pin-") as tmp:
            tmp_path = Path(tmp)
            package_root = extract_and_verify_bundle(bundle_dir, tmp_path, manifest)
            load_pinned_modules(package_root)

            preimage = capture_preimage(relay_root)
            report["preimage"] = {
                "relay_root": str(preimage.relay_root),
                "target_existed_before": preimage.target_existed_before,
                "notes": preimage.notes,
                "principal_authority_sha256": preimage.principal_authority_sha256,
                "ledger_before_file_count": len(preimage.ledger_before),
            }

            act_attempted = True
            act_result = run_act(
                package_root,
                relay_root,
                relay_root_env_value,
                args.runtime,
                args.thread_id,
            )
            report["act_result"] = dict(act_result)
            classification = classify_act_result(act_result)
            report["failure_classification"] = classification

            try:
                after = diff_after(preimage, args.mode, args.runtime, args.thread_id)
                after_ok = True
            except WrapperRefusal as after_exc:
                after = {"after_diff_error": str(after_exc)}
                after_ok = False
            report["after"] = after

            if classification["classification"] == "clean-success" and after_ok:
                report["result"] = "COMPLETED"
            elif (
                after_ok
                and after.get("target_after_write_authority")
                == REQUIRED_WRITE_AUTHORITY
            ):
                report["result"] = (
                    "COMPLETED-BUT-UNRECOGNIZED-CHILD-OUTPUT-SHAPE-VERIFY-MANUALLY"
                )
            else:
                report["result"] = "FAILED-OR-UNKNOWN-SEE-AFTER-DIFF-AND-CLASSIFICATION"

    except WrapperRefusal as exc:
        report["result"] = "REFUSED"
        report["act_attempted"] = act_attempted
        report["refusal_reason"] = str(exc)
        _write_report(args.report, report)
        print(json.dumps(report, indent=2, default=str))
        return 2

    except Exception as exc:  # noqa: BLE001 -- truthful catch-all, never silent
        report["act_attempted"] = act_attempted
        report["unexpected_error_type"] = type(exc).__name__
        report["unexpected_error_str"] = str(exc)
        if act_attempted and preimage is not None:
            try:
                after = diff_after(preimage, args.mode, args.runtime, args.thread_id)
                report["after"] = after
                report["result"] = (
                    "ACT-ATTEMPTED-THEN-ERROR-SEE-AFTER-DIFF-FOR-GROUND-TRUTH"
                )
            except Exception as after_exc:  # noqa: BLE001
                report["after_diff_also_failed"] = str(after_exc)
                report["result"] = (
                    "ACT-ATTEMPTED-THEN-ERROR-AFTER-DIFF-ALSO-FAILED-TRUE-STATE-UNKNOWN-MANUAL-INSPECTION-REQUIRED"
                )
        else:
            report["result"] = "ABORTED-BEFORE-ACT"
        _write_report(args.report, report)
        print(json.dumps(report, indent=2, default=str))
        return 3

    _write_report(args.report, report)
    print(json.dumps(report, indent=2, default=str))
    return 0 if report["result"] == "COMPLETED" else 1


def _write_report(path: Path, report: dict) -> None:
    path.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")


if __name__ == "__main__":
    raise SystemExit(main())
