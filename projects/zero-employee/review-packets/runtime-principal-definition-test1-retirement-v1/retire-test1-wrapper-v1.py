#!/usr/bin/env python3
"""retire-test1-wrapper-v1.py

Runnable wrapper for Packet 1 (test-1 retirement), runtime-principal-
definition SOW-70 (supersedes SOW-69/SOW-68), authored against Principal
VERDICTs msg_480c6018 and msg_3e0c8c77.

*** THIS SCRIPT HAS NOT BEEN EXECUTED BY ITS AUTHORING STREAM. ***
The authoring stream's standing ceiling is py_compile-only: no pytest, no
behavioral execution of any kind, on this host, under the managed relay
root, by that stream. This file is SOURCE AND PROPOSAL WORK. Root may run
it in isolated CI under the already-standing verification authorization
(msg_3e0c8c77: "no new live clearance" needed for that). Running --mode
live against the real managed ledger is a SEPARATE, further-gated act --
see the --i-understand-this-writes-live-state flag below -- and this
script's existence grants no such clearance by itself.

WHY THIS SCRIPT EXISTS (the exact defect it is built to not repeat):
    relay_root(corpus) in zero_employee/relay.py prefers the
    ZEO_RELAY_ROOT environment variable UNCONDITIONALLY over any passed
    `corpus` argument, for CLI calls and direct library calls alike. If
    ZEO_RELAY_ROOT is absent, the fallback is `corpus/executions/relay` --
    a STRUCTURALLY DIFFERENT tree from the real managed ledger, not an
    alternate route to it. A prior proposal (SOW-68) assumed passing an
    explicit corpus argument was sufficient; it was not, and the Principal
    returned it for that reason (msg_480c6018). A second prior proposal
    (SOW-69) *described* a wrapper's required behavior but did not *build*
    one; the Principal returned that too (msg_3e0c8c77): "a described
    wrapper is not a wrapper, and a specified proof step is not a proof."
    This file is the actual wrapper.

EXECUTING FROM THE PIN (explicit wrapper property, required by
msg_3e0c8c77): this script never imports `zero_employee.relay` or
`zero_employee.provisioning` from whatever happens to be on sys.path or
installed in the ambient environment -- doing so could pick up the
work_worktree's own dirty, UNKNOWN-ORIGIN staged hunk to relay.py
(SOW-65/66, still unresolved as of this writing). Instead it extracts the
exact pinned git blobs below via `git cat-file blob <PIN>:<path>` into a
throwaway directory, verifies each extracted file's sha256 against the
frozen digest recorded here, and ONLY THEN loads them via
importlib.util.spec_from_file_location. If the extraction or either
digest check fails, the script refuses before touching anything else.

    This makes the file-position argument from SOW-69 moot regardless of
    its own correctness: the wrapper cannot run against the working
    tree's dirty state even if it wanted to, because it never reads the
    working tree's copy of these files at all.

    Independent verification performed by this authoring stream, against
    the pinned blob itself (not the dirty working tree, not the prior
    round's summary of it) -- corrects SOW-69's file-position argument
    per the Principal's own correction in msg_3e0c8c77: enumerating every
    occurrence of the substring "resolve(" in the pinned relay.py blob
    (3648 lines) finds exactly one genuine call to the module-level
    resolve() function -- `return not resolve(corpus, seat=seat_type)`
    inside should_spawn() (def at pinned line 2548, call at pinned line
    2567). Every other occurrence is either `root.resolve()` (a
    pathlib.Path method, unrelated to the module-level function, inside
    relay_root() itself) or a comment/docstring mention. save_instance()
    (323-1014), register() (1015-1767), promote_principal_authority()
    (1768-2391), and retire() (2392-2456) contain zero occurrences of
    "resolve(" anywhere in their bodies. Containment holds BY ENUMERATION
    OF EVERY CALLER, not by textual position -- Python resolves names at
    call time, and a function defined earlier can call one defined later;
    the position argument alone proved nothing, as the Principal noted.

PIN AND FROZEN DIGESTS (both re-derived independently this round, via
`git cat-file blob <PIN>:<path> | shasum -a 256`, against the work_repo
whose committed HEAD already equals this pin -- not assumed, not carried
forward from an earlier round's arithmetic):
"""

from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import os
import subprocess
import sys
import tempfile
import types
from dataclasses import dataclass, field
from pathlib import Path

# ---------------------------------------------------------------------------
# Frozen configuration. NONE of these are CLI-overridable in --mode live --
# an executor supplies no path/pin/env decisions for the live case; every
# decision the precedence defect could be exploited through is pinned here,
# in source, reviewed once, not chosen ad hoc at run time.
# ---------------------------------------------------------------------------

WORK_REPO_GIT_DIR = Path(
    "/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2"
)
PINNED_COMMIT = "91f1090e5bddc78a906ff9d21090fe3158acb9ac"

PINNED_FILES = {
    "relay.py": {
        "repo_path": "src/zero_employee/relay.py",
        "sha256": "6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66",
    },
    "provisioning.py": {
        "repo_path": "src/zero_employee/provisioning.py",
        "sha256": "fd7ced994ab541c2a4a81a048a8a5b7e98e36412b07c68bcf98c525348bff826",
    },
}

# The real managed relay ledger -- the ONLY value LIVE_ZEO_RELAY_ROOT may
# ever be, in live mode. Fixture mode never uses this constant.
LIVE_MANAGED_RELAY_ROOT = Path(
    "/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay"
)
# The corpus whose .zeo/provisioning/receipts/test-1 subtree governs the
# mandatory absence precondition in live mode (msg_3e0c8c77, constraint 1).
# This is a SEPARATE root from LIVE_MANAGED_RELAY_ROOT's parent by design --
# the split-root hazard named in SOW-69's ledger claim 3 is real, so both
# are stated here explicitly rather than derived from one another.
LIVE_PROVISIONING_CORPUS_CANDIDATES = (
    Path(
        "/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime"
    ),
    Path(
        "/Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1"
    ),
)

TARGET_INSTANCE_ID = "test-1"
CURRENT_DECIDER_INSTANCE_ID_EXPECTED = "p-second"  # must NOT equal TARGET_INSTANCE_ID

# Paths under a relay root whose changes are LEGITIMATE, EXPECTED, and NEVER
# attributed to this operation in live mode (msg_3e0c8c77, constraint 2).
# Fixture mode does NOT use this allowlist -- an isolated replica has no
# concurrent actors, so ANY change there beyond test-1.json is a hard
# failure, full stop.
LIVE_ALLOWED_VOLATILE_PREFIXES = ("messages/", "principal.lock")


def _is_live_allowed_volatile(relpath: str) -> bool:
    if relpath.startswith("messages/"):
        return True
    if relpath == "principal.lock":
        return True
    if (
        relpath.startswith("instances/")
        and relpath != f"instances/{TARGET_INSTANCE_ID}.json"
    ):
        # Another live instance's own heartbeat -- legitimate concurrent
        # write, e.g. Master's own periodic heartbeat. Observed, never
        # attributed to this operation, per msg_3e0c8c77 constraint 2.
        return True
    return False


# ---------------------------------------------------------------------------
# Errors
# ---------------------------------------------------------------------------


class WrapperRefusal(Exception):
    """Raised for every precondition/refusal gate. Distinct from an
    exception surfaced BY the pinned code under test, so a report can
    always say which side produced a given stop."""


# ---------------------------------------------------------------------------
# Pin extraction and loading (the "executing from the pin" property)
# ---------------------------------------------------------------------------


def _git(*args: str) -> str:
    proc = subprocess.run(
        ["git", "-C", str(WORK_REPO_GIT_DIR), *args],
        capture_output=True,
        text=True,
        env={"GIT_PAGER": "cat", "PAGER": "cat", "PATH": os.environ.get("PATH", "")},
        timeout=30,
    )
    if proc.returncode != 0:
        raise WrapperRefusal(f"git {' '.join(args)} failed: {proc.stderr.strip()}")
    return proc.stdout


def extract_and_verify_pin(dest_dir: Path) -> dict[str, Path]:
    """Extracts every file in PINNED_FILES from PINNED_COMMIT, verifies its
    digest against the frozen constant, refuses on any mismatch, and
    returns a name -> extracted-path map. Never reads the work_worktree's
    live files."""
    # Not a hard requirement that HEAD == PINNED_COMMIT (a resuming session
    # may have moved HEAD forward for unrelated reasons) -- what matters is
    # that PINNED_COMMIT itself is a real, reachable commit in this repo,
    # and that the CONTENT extracted from it matches the frozen digests.
    _git("cat-file", "-e", f"{PINNED_COMMIT}^{{commit}}")
    extracted: dict[str, Path] = {}
    for name, meta in PINNED_FILES.items():
        blob = subprocess.run(
            [
                "git",
                "-C",
                str(WORK_REPO_GIT_DIR),
                "cat-file",
                "blob",
                f"{PINNED_COMMIT}:{meta['repo_path']}",
            ],
            capture_output=True,
            timeout=30,
        )
        if blob.returncode != 0:
            raise WrapperRefusal(
                f"could not extract pinned blob for {name}: {blob.stderr!r}"
            )
        digest = hashlib.sha256(blob.stdout).hexdigest()
        if digest != meta["sha256"]:
            raise WrapperRefusal(
                f"PIN DIGEST MISMATCH for {name}: expected {meta['sha256']}, got {digest}. "
                "Refusing -- the pinned commit's content no longer matches what this wrapper "
                "was reviewed against. This is not something to override; it needs a fresh "
                "pin and a fresh review, not a retry."
            )
        out_path = dest_dir / name
        out_path.write_bytes(blob.stdout)
        extracted[name] = out_path
    return extracted


def load_pinned_modules(
    extracted: dict[str, Path],
) -> tuple[types.ModuleType, types.ModuleType]:
    """Loads relay.py and provisioning.py from the extracted, digest-
    verified pinned copies via importlib, under synthetic module names so
    they can never collide with (or silently fall back to) an ambient
    `zero_employee` install."""
    pkg_name = "zero_employee_PINNED_91f1090"
    pkg = types.ModuleType(pkg_name)
    pkg.__path__ = []  # mark as a package so relative imports resolve
    sys.modules[pkg_name] = pkg

    def _load(modname: str, path: Path) -> types.ModuleType:
        spec = importlib.util.spec_from_file_location(f"{pkg_name}.{modname}", path)
        if spec is None or spec.loader is None:
            raise WrapperRefusal(f"could not build an import spec for pinned {modname}")
        module = importlib.util.module_from_spec(spec)
        sys.modules[f"{pkg_name}.{modname}"] = module
        setattr(pkg, modname, module)
        spec.loader.exec_module(module)
        return module

    relay_mod = _load("relay", extracted["relay.py"])
    provisioning_mod = _load("provisioning", extracted["provisioning.py"])
    return relay_mod, provisioning_mod


# ---------------------------------------------------------------------------
# Ledger enumeration (whole-touched-surface property)
# ---------------------------------------------------------------------------


def enumerate_tree(root: Path) -> dict[str, str]:
    """relpath -> sha256, for every regular file under root. Empty dict if
    root does not exist (a fixture replica's relay dir may not exist until
    the fixture builder creates it; a live root not existing is itself a
    refusal condition checked separately, never silently treated as an
    empty-and-fine tree)."""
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
# Preconditions (captured preimage + refusal on unexpected pre-state +
# mandatory provisioning-directory-absence gate)
# ---------------------------------------------------------------------------


@dataclass
class Preimage:
    relay_root: Path
    provisioning_corpus: Path
    test1_path: Path
    test1_semantic: dict
    principal_authority_path: Path
    principal_authority_sha256: str
    ledger_before: dict[str, str]
    provisioning_receipt_dir_checked: Path
    provisioning_receipt_dir_existed: bool
    notes: list[str] = field(default_factory=list)


def capture_preimage(
    relay_root: Path, provisioning_corpus: Path, provisioning_mod
) -> Preimage:
    test1_path = relay_root / "instances" / f"{TARGET_INSTANCE_ID}.json"
    if not test1_path.is_file():
        raise WrapperRefusal(f"expected-before refusal: {test1_path} does not exist")
    test1_raw = json.loads(test1_path.read_text(encoding="utf-8"))

    # Semantic (not byte-frozen) pre-state check: test-1's own heartbeat may
    # have legitimately advanced since any earlier round's capture -- the
    # same "don't treat a live actor's own legitimate motion as a defect"
    # principle msg_3e0c8c77 applied to neighboring rows, applied here to
    # the target row's own volatile field.
    required_semantic = {
        "instance_id": TARGET_INSTANCE_ID,
        "seat_type": "stream",
        "status": "active",
        "write_authority": "workspace-write",
    }
    for key, expected in required_semantic.items():
        actual = test1_raw.get(key)
        if actual != expected:
            raise WrapperRefusal(
                f"expected-before refusal: test-1.json field {key!r} is {actual!r}, expected {expected!r}. "
                "Refusing rather than retiring a row whose reviewed preconditions no longer hold."
            )

    pa_path = relay_root / "principal-authority.json"
    if not pa_path.is_file():
        raise WrapperRefusal(f"expected-before refusal: {pa_path} does not exist")
    pa_raw = json.loads(pa_path.read_text(encoding="utf-8"))
    if pa_raw.get("decider_instance_id") == TARGET_INSTANCE_ID:
        raise WrapperRefusal(
            "expected-before refusal: principal-authority.json's decider_instance_id equals "
            f"{TARGET_INSTANCE_ID!r}. This wrapper's AFTER guarantee that principal-authority.json "
            "and the decider-lifecycle side effect stay inert depends on test-1 NOT being the "
            "current decider (_commit_decider_lifecycle_if_current returns False only when "
            "record['decider_instance_id'] != instance_id). Refusing rather than retiring a "
            "canonical decider through a packet reviewed for a non-decider row."
        )
    if pa_raw.get("decider_instance_id") != CURRENT_DECIDER_INSTANCE_ID_EXPECTED:
        raise WrapperRefusal(
            "expected-before refusal: principal-authority.json's decider_instance_id is "
            f"{pa_raw.get('decider_instance_id')!r}, expected {CURRENT_DECIDER_INSTANCE_ID_EXPECTED!r}. "
            "The registry has moved in a way this packet was not reviewed against; refusing."
        )
    pa_sha256 = hashlib.sha256(pa_path.read_bytes()).hexdigest()

    # Mandatory precondition, not a fact recorded once (msg_3e0c8c77,
    # constraint 1): a discovered test-1 provisioning directory REFUSES,
    # full stop -- this wrapper never captures-then-rolls-back one.
    receipt_dir = provisioning_mod.receipt_dir(provisioning_corpus, TARGET_INSTANCE_ID)
    receipt_dir_existed = receipt_dir.is_dir()
    if receipt_dir_existed:
        contents = sorted(p.name for p in receipt_dir.glob("*.json"))
        raise WrapperRefusal(
            f"MANDATORY PRECONDITION FAILED: a provisioning receipt directory exists for "
            f"{TARGET_INSTANCE_ID!r} at {receipt_dir} (files: {contents}). Per msg_3e0c8c77, this "
            "is not something this wrapper captures-then-rolls-back; it requires amendment and "
            "review of a DIFFERENT packet, not execution of this one. Refusing."
        )

    ledger_before = enumerate_tree(relay_root)
    if f"instances/{TARGET_INSTANCE_ID}.json" not in ledger_before:
        raise WrapperRefusal(
            "internal inconsistency: test-1.json read above but absent from enumeration"
        )

    return Preimage(
        relay_root=relay_root,
        provisioning_corpus=provisioning_corpus,
        test1_path=test1_path,
        test1_semantic=required_semantic,
        principal_authority_path=pa_path,
        principal_authority_sha256=pa_sha256,
        ledger_before=ledger_before,
        provisioning_receipt_dir_checked=receipt_dir,
        provisioning_receipt_dir_existed=receipt_dir_existed,
    )


# ---------------------------------------------------------------------------
# Double-run handling
# ---------------------------------------------------------------------------


def check_double_run(preimage: Preimage, allow_rerun: bool) -> None:
    raw = json.loads(preimage.test1_path.read_text(encoding="utf-8"))
    if raw.get("status") == "retired":
        if not allow_rerun:
            raise WrapperRefusal(
                "double-run refusal: test-1.json's status is already 'retired'. A second "
                "retire() call is idempotent on status but NOT on last_heartbeat (retire() "
                "unconditionally overwrites it with a fresh timestamp), so a silent rerun would "
                "make 'time of retirement' ambiguous. Pass --allow-rerun to proceed anyway; the "
                "resulting report is tagged rerun=true, a distinct logged event, not a free "
                "re-verification of the first run."
            )


# ---------------------------------------------------------------------------
# The ACT, in a child process with an EXPLICITLY CONSTRUCTED environment
# ---------------------------------------------------------------------------

_INNER_RUNNER_TEMPLATE = """
import importlib.util, json, sys, types

pkg = types.ModuleType({pkg_name!r})
pkg.__path__ = []
sys.modules[{pkg_name!r}] = pkg

def _load(modname, path):
    spec = importlib.util.spec_from_file_location({pkg_name!r} + "." + modname, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[{pkg_name!r} + "." + modname] = module
    setattr(pkg, modname, module)
    spec.loader.exec_module(module)
    return module

relay = _load("relay", {relay_path!r})
_load("provisioning", {provisioning_path!r})

try:
    inst = relay.retire({corpus!r}, {instance_id!r})
    print(json.dumps({{"ok": True, "instance": inst.__dict__ if hasattr(inst, "__dict__") else str(inst)}}))
except Exception as exc:
    print(json.dumps({{"ok": False, "error_type": type(exc).__name__, "error_str": str(exc)}}))
    sys.exit(1)
"""


def run_act(
    extracted: dict[str, Path],
    corpus: Path,
    relay_root_env_value: Path,
    mode: str,
) -> dict:
    """Runs relay.retire(corpus, 'test-1') in a CHILD PROCESS whose
    environment is built from scratch -- never `env=None` (which would
    inherit and merge the ambient environment, letting an inherited
    ZEO_RELAY_ROOT sneak back in). Only PATH and the one, explicitly
    validated ZEO_RELAY_ROOT are passed."""
    child_env = {
        "PATH": os.environ.get("PATH", "/usr/bin:/bin"),
        "ZEO_RELAY_ROOT": str(relay_root_env_value),
    }
    script = _INNER_RUNNER_TEMPLATE.format(
        pkg_name="zero_employee_PINNED_91f1090_inner",
        relay_path=str(extracted["relay.py"]),
        provisioning_path=str(extracted["provisioning.py"]),
        corpus=str(corpus),
        instance_id=TARGET_INSTANCE_ID,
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
        "child_env": child_env,
        "parsed": payload,
    }


# ---------------------------------------------------------------------------
# Truthful partial-failure classification
# ---------------------------------------------------------------------------


def classify_act_result(act_result: dict) -> dict:
    """Never infers "nothing was written" from a nonzero return code alone
    -- classifies against retire()'s known, pinned structure instead."""
    parsed = act_result.get("parsed") or {}
    if act_result["returncode"] == 0 and parsed.get("ok") is True:
        return {
            "stage1_committed": True,
            "stage2_failed": False,
            "classification": "clean-success",
        }
    error_str = parsed.get("error_str", "") or act_result.get("stderr", "")
    if "but provisioning teardown failed" in error_str:
        # retire()'s own wrapping text -- proof stage 1 (the row write)
        # already completed under the lock before stage 2 was even
        # attempted, per the pinned source's own control flow.
        return {
            "stage1_committed": True,
            "stage2_failed": True,
            "classification": "row-retired-provisioning-teardown-failed",
            "detail": error_str,
        }
    return {
        "stage1_committed": "unknown-verify-against-after-diff",
        "stage2_failed": "unknown-verify-against-after-diff",
        "classification": "unrecognized-failure-shape",
        "detail": error_str or "no stderr/stdout captured",
    }


# ---------------------------------------------------------------------------
# AFTER: whole-touched-surface, with the live volatile-path allowlist
# ---------------------------------------------------------------------------


def diff_after(preimage: Preimage, mode: str) -> dict:
    ledger_after = enumerate_tree(preimage.relay_root)
    before, after = preimage.ledger_before, ledger_after
    all_paths = set(before) | set(after)
    changed = sorted(p for p in all_paths if before.get(p) != after.get(p))

    test1_key = f"instances/{TARGET_INSTANCE_ID}.json"
    if test1_key not in changed:
        raise WrapperRefusal(f"AFTER check failed: {test1_key} did not change at all")
    test1_after_raw = json.loads(
        (preimage.relay_root / "instances" / f"{TARGET_INSTANCE_ID}.json").read_text()
    )
    if test1_after_raw.get("status") != "retired":
        raise WrapperRefusal(
            f"AFTER check failed: test-1.json status is {test1_after_raw.get('status')!r}, expected 'retired'"
        )

    pa_key = "principal-authority.json"
    pa_after_sha = after.get(pa_key)
    if pa_after_sha != preimage.principal_authority_sha256:
        raise WrapperRefusal(
            "AFTER check failed: principal-authority.json changed. test-1 is not the current "
            "decider, so this file was expected to be byte-identical -- a change here means "
            "something outside this operation's reviewed scope happened and must be investigated, "
            "not waved through as coincidental."
        )

    remaining = [p for p in changed if p not in (test1_key, pa_key)]
    attributed: list[str] = []
    observed_not_attributed: list[str] = []
    unexplained: list[str] = []
    for p in remaining:
        if mode == "live" and _is_live_allowed_volatile(p):
            # Per msg_3e0c8c77 constraint 2: a live ledger moves for
            # legitimate reasons. This change is OBSERVED, never claimed
            # to have been CAUSED by this operation, and never claimed to
            # have NOT been caused by it either -- no attribution either
            # way from a single bounded before/after snapshot.
            observed_not_attributed.append(p)
        else:
            unexplained.append(p)

    if unexplained:
        raise WrapperRefusal(
            f"AFTER check failed: unexplained change(s) outside the reviewed surface: {unexplained}. "
            + (
                "In fixture mode ANY change beyond test-1.json is a hard failure (an isolated "
                "replica has no legitimate concurrent writer)."
                if mode == "fixture"
                else "These paths are not on the live-mode allowed-volatile list."
            )
        )

    attributed.append(test1_key)
    return {
        "changed_total": changed,
        "attributed_to_this_operation": attributed,
        "observed_not_attributed": observed_not_attributed,
        "principal_authority_unchanged": True,
        "test1_after_status": test1_after_raw.get("status"),
        "test1_after_last_heartbeat": test1_after_raw.get("last_heartbeat"),
    }


# ---------------------------------------------------------------------------
# Orchestration
# ---------------------------------------------------------------------------


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--mode", choices=["fixture", "live"], required=True)
    parser.add_argument(
        "--fixture-relay-root",
        type=Path,
        help="required with --mode fixture: path to a disposable replica's relay/ directory",
    )
    parser.add_argument(
        "--fixture-provisioning-corpus",
        type=Path,
        help="required with --mode fixture: path to a disposable replica's provisioning corpus root",
    )
    parser.add_argument("--allow-rerun", action="store_true")
    parser.add_argument(
        "--i-understand-this-writes-live-state",
        action="store_true",
        help="required with --mode live; its absence refuses before any ACT regardless of other flags",
    )
    parser.add_argument(
        "--report", type=Path, required=True, help="path to write the JSON report to"
    )
    args = parser.parse_args(argv)

    report: dict = {"mode": args.mode, "pinned_commit": PINNED_COMMIT}

    try:
        if args.mode == "live" and not args.i_understand_this_writes_live_state:
            raise WrapperRefusal(
                "--mode live requires --i-understand-this-writes-live-state. This flag existing "
                "does not itself grant execution clearance -- the standing operator-reserved "
                "execution hold on this packet is unaffected by this script."
            )

        if args.mode == "fixture":
            if not args.fixture_relay_root or not args.fixture_provisioning_corpus:
                raise WrapperRefusal(
                    "--mode fixture requires --fixture-relay-root and --fixture-provisioning-corpus"
                )
            relay_root = args.fixture_relay_root.resolve()
            provisioning_corpus = args.fixture_provisioning_corpus.resolve()
            relay_root_env_value = relay_root
            corpus_for_act = provisioning_corpus
            # Belt-and-braces: fixture mode refuses outright if pointed at
            # the real managed ledger, even by mistake.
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
            existing_candidates = [
                c for c in LIVE_PROVISIONING_CORPUS_CANDIDATES if c.is_dir()
            ]
            if len(existing_candidates) != 1:
                raise WrapperRefusal(
                    f"live mode requires exactly one existing provisioning-corpus candidate, "
                    f"found {len(existing_candidates)}: {existing_candidates}. Ambiguous corpus "
                    "selection is exactly the executor-discretion this wrapper exists to remove; "
                    "refusing rather than guessing."
                )
            provisioning_corpus = existing_candidates[0]
            corpus_for_act = provisioning_corpus

        with tempfile.TemporaryDirectory(prefix="retire-test1-pin-") as tmp:
            tmp_path = Path(tmp)
            extracted = extract_and_verify_pin(tmp_path)
            _relay_mod, provisioning_mod = load_pinned_modules(extracted)

            preimage = capture_preimage(
                relay_root, provisioning_corpus, provisioning_mod
            )
            report["preimage"] = {
                "relay_root": str(preimage.relay_root),
                "provisioning_corpus": str(preimage.provisioning_corpus),
                "test1_semantic_checked": preimage.test1_semantic,
                "principal_authority_sha256": preimage.principal_authority_sha256,
                "provisioning_receipt_dir_checked": str(
                    preimage.provisioning_receipt_dir_checked
                ),
                "provisioning_receipt_dir_existed": preimage.provisioning_receipt_dir_existed,
                "ledger_before_file_count": len(preimage.ledger_before),
            }

            check_double_run(preimage, args.allow_rerun)

            if args.mode == "live":
                report["result"] = "REFUSED-NO-LIVE-ACT-THIS-ROUND"
                report["reason"] = (
                    "All preconditions passed. This script itself does not perform the live ACT "
                    "beyond this point in the current authorization state -- see holds in the "
                    "governing SOW. Re-run with the ACT stage enabled only under an explicit, "
                    "separate execution clearance."
                )
                _write_report(args.report, report)
                print(json.dumps(report, indent=2))
                return 0

            act_result = run_act(
                extracted, corpus_for_act, relay_root_env_value, args.mode
            )
            report["act_result"] = {
                k: v for k, v in act_result.items() if k != "child_env"
            }
            report["act_child_env_keys"] = sorted(act_result["child_env"].keys())
            report["failure_classification"] = classify_act_result(act_result)

            after = diff_after(preimage, args.mode)
            report["after"] = after
            report["rerun"] = args.allow_rerun
            report["result"] = (
                "COMPLETED"
                if act_result["returncode"] == 0
                else "COMPLETED-WITH-STAGE2-FAILURE"
            )

    except WrapperRefusal as exc:
        report["result"] = "REFUSED"
        report["refusal_reason"] = str(exc)
        _write_report(args.report, report)
        print(json.dumps(report, indent=2))
        return 2

    _write_report(args.report, report)
    print(json.dumps(report, indent=2))
    return 0


def _write_report(path: Path, report: dict) -> None:
    path.write_text(json.dumps(report, indent=2, default=str), encoding="utf-8")


if __name__ == "__main__":
    raise SystemExit(main())
