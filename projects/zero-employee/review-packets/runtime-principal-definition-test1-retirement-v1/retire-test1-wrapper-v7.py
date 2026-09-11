#!/usr/bin/env python3
"""retire-test1-wrapper-v7.py

Runnable wrapper for Packet 1 (test-1 retirement), runtime-principal-
definition SOW-78 (supersedes SOW-77/76/75/74/73/72/71/70/69/68). v1
through v6 are superseded, not deleted (append-only artifact
discipline) -- all six stay on disk in the same directory.

SELF-CORRECTION: v6's own module docstring never actually got its
title and intro bumped past v5 -- an earlier build script aborted on
an unrelated string-match failure before its title/intro edits ran,
and only a second, separate docstring-insertion script succeeded,
leaving v6's SHIPPED file with a stale "v5" title and intro even
though its actual code (the whole-subtree diff) was correctly v6's
own. Purely cosmetic -- py_compile/ruff do not read docstring prose --
but caught and corrected here rather than silently carried forward a
second time.

*** THIS SCRIPT HAS NOT BEEN EXECUTED BY ITS AUTHORING STREAM. ***
Source and proposal work. Root running it -- in either mode -- is a
separate act from this filing existing.

WHY v2 EXISTS (five source blockers CI found in v1, plus one CI itself
surfaced while finding them -- all fixed here, not patched into v1):

1. IMPORT GRAPH.  v1 extracted only relay.py and provisioning.py as two
   loose files under an EMPTY synthetic package `__path__`. Pinned
   relay.py does `from .schemas.execution_receipt import dump_canonical`
   and `from .schemas.relay import ...` (relative imports, pinned lines
   26-27) -- these cannot resolve through an empty package. CI-65
   confirmed this by execution: `ModuleNotFoundError:
   zero_employee_PINNED_91f1090.schemas`. Fixed by shipping the WHOLE
   pinned `src/zero_employee/` package (every .py file, all 38 of them,
   real directory structure, a real per-file sha256 manifest) as a
   sibling tarball + manifest, extracting the complete tree, and loading
   it as one real Python package so its own internal relative imports
   resolve exactly as they do in the pinned commit. No file is
   cherry-picked; the import graph is preserved whole, not inferred file
   by file.

2. A GIT-INVOKING WRAPPER LOSES THE WORKER'S ENVIRONMENT.  v1's `_git()`
   helper built its subprocess environment from three hand-picked keys,
   omitting `HOME` -- git then could not find the worker's
   `safe.directory` configuration and refused on dubious ownership
   (CI-64). The fix is not to add HOME back to a hand-picked allowlist
   (the same mistake would recur with the next variable something needs)
   -- it is that THIS WRAPPER NO LONGER INVOKES GIT AT ALL. The pinned
   source ships as a pre-built tarball, verified by content hash, not
   re-derived from a host git checkout at run time. This also directly
   answers "fixture mode needs a way to locate the immutable source
   bundle inside an isolated worker, not a host git path": the bundle and
   its manifest are ordinary sibling files next to this script, found via
   `Path(__file__).resolve().parent` by default (or `--source-bundle-dir`
   to point elsewhere) -- a CI worker that checks out this repo already
   has them, on host or isolated, with no git invocation required at
   wrapper run time.

   The one place this script DOES invoke a subprocess -- the ACT itself,
   `run_act()` -- learned the same lesson the other direction: it no
   longer builds its child environment from a hand-picked allowlist
   either. It copies the FULL ambient environment (`os.environ.copy()`)
   and overrides exactly one key, `ZEO_RELAY_ROOT`, to the one validated
   value this packet reviewed. That preserves whatever the child
   legitimately needs (HOME, LANG, USER, PATH, ...) while still
   guaranteeing the one deliberate override always wins over anything
   ambient -- "preserve what is legitimately needed, override only the
   reviewed value," not "strip everything and hope nothing was needed."

3. EXACT PREIMAGE, NOT A SEMANTIC SUBSET.  v1 replaced the exact,
   previously-reviewed test-1.json digest with a four-field semantic
   check, which would have silently accepted a changed repository,
   worktree, branch, or any other unreviewed field, on the theory that
   test-1's own heartbeat might legitimately advance. That reasoning
   does not apply to test-1 the way it applies to other LIVE instances:
   test-1's authorship is UNKNOWN (SOW-65/66's UNKNOWN-ORIGIN finding),
   so nothing about its own motion can be assumed legitimate. Fixed:
   the exact reviewed sha256 is the primary, preferred check again. If
   it does not match, this wrapper does NOT fall back to a broad
   semantic-equivalence check -- it falls back to a field-by-field
   comparison against every field EXCEPT `last_heartbeat`, refusing on
   ANY other difference, and explicitly, visibly reporting when the sole
   permitted exception (a `last_heartbeat`-only drift) is what
   ACTUALLY happened, rather than silently absorbing it into a wider
   check. This is the loosening returned explicitly for review, scoped
   to the one field, not folded in unannounced. `diff_after()` applies
   the identical discipline to the AFTER state, plus asserts the AFTER
   file's key SET is identical to the BEFORE file's key set (no field
   silently appears or disappears), and provisioning-receipt state is
   snapshotted and diffed both BEFORE and AFTER, not only checked for
   BEFORE absence.

4. THE ALLOW-RERUN PATH WAS UNREACHABLE, ORNAMENTAL DEAD CODE.  v1
   required `status == "active"` before double-run detection could ever
   see `status == "retired"`. Deleted rather than repaired: a second
   retirement now refuses unconditionally, no override flag exists. A
   truthful, unconditional refusal beats a flag that claimed a capability
   it could never reach.

5. EVERY POST-ATTEMPT PATH NOW WRITES TRUTHFUL EVIDENCE.  v1 only wrote
   a report inside its `WrapperRefusal` handler; any other exception
   (a loader failure, a malformed manifest, a subprocess timeout) skipped
   report generation and AFTER-state verification entirely -- exactly
   the "a child timeout may follow a committed row mutation" danger,
   turned into an actual gap. v2 wraps the whole extract-load-preimage-
   act-classify-diff sequence in one outer handler that ALWAYS writes a
   report, and once the ACT has actually been attempted, ALWAYS makes a
   best-effort attempt to run the AFTER diff regardless of what exception
   fired, so the report never simply omits ground truth because
   something else went wrong first. The "result" field is now derived
   from combining the child's own classified failure shape WITH an
   independent AFTER-diff confirmation -- never from the child's exit
   code alone, and never claiming "stage 2 failed" unless the AFTER diff
   independently proves stage 1's row change actually happened.

6. LIVE CORPUS SELECTION IS A REVIEWED CONSTANT, NOT RUNTIME INFERENCE.
   v1's "exactly one of N candidate directories must exist" check broke
   against the live host, where BOTH candidates already exist for
   unrelated reasons. The corpus is now a single named constant,
   reviewed once in source, with the OTHER candidate this stream found
   on the host (the sow_repo worktree's own unrelated
   `.zeo/provisioning/receipts/dryrun-principal`) named explicitly as
   NOT test-1's corpus, not silently forgotten.

7. LIVE MODE IS A REAL, GATED OPERATION, NOT A STUB.  v1's `--mode live`
   branch always returned `REFUSED-NO-LIVE-ACT-THIS-ROUND` and asked a
   future editor to fill in the actual call -- "a stub with a promise."
   v2's live and fixture paths share one real operation end to end
   (extract, load, preimage, act, classify, diff); they differ only in
   WHERE their configuration comes from (fixed reviewed constants for
   live; explicit disposable-replica paths for fixture) and in the
   live-only volatile-path allowlist applied during the AFTER diff.
   `--i-understand-this-writes-live-state` is still required before
   `--mode live` proceeds past argument parsing -- authoring a
   live-capable, unexecuted script does not invoke it and grants no
   clearance; that gate is unchanged and is checked before anything else
   in live mode runs.

WHY v3 EXISTS (one open concern from v2, not settled by shipping it):

8. THE last_heartbeat TOLERANCE IN POINT 3 IS REMOVED, NOT REFINED.
   v2's point 3 (above, left in place as the historical record of what
   v2 did and why -- append-don't-revert) tolerated exactly one field
   drifting from the exact reviewed preimage: test-1's own
   `last_heartbeat`, reasoning by analogy to a LIVE instance whose own
   heartbeat advancing is ordinary. The Principal named the flaw in that
   analogy directly: test-1 is not an ordinary live instance whose
   motion can be assumed benign -- it is THE ONE ROW NEITHER THIS STREAM
   NOR MASTER CAN ATTRIBUTE TO ANY ACTOR (SOW-65/66's UNKNOWN-ORIGIN
   finding). A moving heartbeat on exactly that row is not obviously
   safe to wave through by default -- it may be the most informative
   signal available about a row nobody can otherwise explain, and
   tolerating it silently would discard that signal at the one place it
   matters most.

   Fixed: `capture_preimage()`'s BEFORE check now refuses on ANY
   digest mismatch, unconditionally, including a `last_heartbeat`-only
   drift. There is no field-by-field fallback that permits proceeding
   in this version. The refusal message still computes and reports a
   full field-by-field diff (via `_diff_test1_fields()`) so a reviewer
   can see exactly what moved -- diagnosis without permission. If
   test-1's row legitimately needs to move (a future, separately
   reviewed and approved change), the correct fix is a deliberate,
   reviewed source edit to `EXPECTED_TEST1_SHA256` itself -- a new,
   uniquely named wrapper version citing the new reviewed digest and
   why it changed -- never a runtime tolerance that decides this for
   itself. `diff_after()`'s own field-by-field AFTER check is
   unaffected by this change: it confirms retire()'s OWN deliberate
   mutation happened correctly (status flipped, heartbeat advanced),
   which is a different question from whether an UNEXPLAINED drift
   happened BEFORE this wrapper ever ran.

WHY v4 EXISTS (CI-69 executed real retire() calls against v2 -- the
loader worked, three concrete failures surfaced that could only be
found by running the code, not by reading it):

9. THREE EXECUTED FAILURES, EACH A "RIGHT-LOOKING CHECK, WRONG
   QUESTION" SHAPE.

   9a. EXPECTED-BEFORE KEY SET IS NOT THE AFTER SERIALIZER SHAPE. A
   legitimate exact-preimage retirement returned child `ok: true` and
   wrote `retired` -- and `diff_after()` then rejected it, because
   `dump_canonical()` calls `model.model_dump(mode="json")` with no
   `exclude_none`/`exclude_unset`, so ANY fresh save serializes EVERY
   field the pinned `SeatInstance` schema declares, including three
   this row's ORIGINAL file predates: `native_session_name`,
   `native_session_bound_at`, `native_session_history` (all `None` by
   schema default, confirmed this round by reading
   `schemas/relay.py` lines 64-70 in the pinned bundle). One raw key
   set cannot describe both states truthfully. Fixed: BEFORE and
   AFTER now have SEPARATE, explicit expected key sets and field
   dicts -- `EXPECTED_TEST1_RAW_KEYS_BEFORE` (16 keys, unchanged) and
   `EXPECTED_TEST1_RAW_KEYS_AFTER` (those 16 plus exactly the three
   named additions, each required to equal `None`, nothing else
   permitted). This is an enumeration, not an allowlist: an
   allowlist wide enough to cover "any new optional field" would be
   wide enough to cover the next thing nobody predicted either, so
   the three names are spelled out in source and in this docstring
   for a reviewer to see exactly what is tolerated and why.

   9b. THE last_heartbeat EXCEPTION WAS EXECUTED EVIDENCE, NOT A
   CONCERN, BY THE TIME v3 SHIPPED. CI-69 ran against v2 (captured
   before v3 existed) and confirmed by execution exactly what the
   Principal warned v2's tolerance would allow: an altered
   `last_heartbeat` crossed the precondition and the row actually
   retired. v3's fix -- unconditional exact-digest refusal on
   test-1's BEFORE state, no field-by-field fallback that permits
   proceeding -- already closes this and is carried forward
   unchanged into v4. Named here so the record is explicit that v4
   inherits v3's fix rather than needing to redo it.

   9c. AN EMPTY OR NON-JSON PROVISIONING DIRECTORY WAS TREATED AS
   ABSENCE. `enumerate_receipt_dir()` globs for `*.json` and the
   precondition checked whether that RESULT was empty -- but an
   empty dict is also what a directory containing `unreviewed.txt`,
   or an entirely empty existing directory, produces. Both crossed
   the mandatory precondition and the row actually retired in CI-69.
   `glob` answering "no JSON files here" is not the same claim as
   "this directory does not exist" -- the check answered honestly
   and the refusal asked a different question than the one the
   mandate posed. Fixed: the precondition now checks
   `receipt_dir.exists()` directly -- the path's own existence,
   regardless of contents -- both BEFORE the ACT (refusing on any
   existing directory at all) and INDEPENDENTLY AFTER (refusing if
   the path exists post-ACT even though it did not before).
   `enumerate_receipt_dir()`'s JSON-file view is kept only as
   attached diagnostic detail on a refusal, never as the gate
   itself.

WHY v5 EXISTS (CI-70 executed v4 and found the precondition it added in
9c was itself a mutation -- fixing the previous gate by writing exactly
what it refused for):

10. THE PRECONDITION CHECK CREATED THE STATE IT THEN REFUSED FOR.
    v4's BEFORE gate called `provisioning_mod.receipt_dir(corpus,
    instance_id)` to locate the path, then checked `.exists()` on the
    result -- but `receipt_dir()` (pinned `provisioning.py:80-85`)
    itself calls `_ensure_plain_contained_dir(root, folder)`
    (`:694-712`, read again this round against the already-verified
    pinned bundle), which walks every path component and `mkdir()`s
    any that are missing. A "read" that mutates is not a read: CI-70's
    positive fixture -- a corpus with ONLY its root created, exactly
    as a real disposable replica should start -- refused immediately,
    `act_attempted=false`, because the wrapper's own precondition
    check had just built `.zeo/provisioning/receipts/test-1/` a
    moment earlier and then found it "already existing".

    A second, more consequential fact was hiding behind the first:
    `retire_instance()` itself (`:166-169`) calls the SAME
    `receipt_dir()`, so its documented "absent-folder no-op" is FALSE
    for directory creation specifically -- calling `retire_instance()`
    on an instance with no receipts still leaves behind a freshly
    created, empty leaf directory, every time. This is real, pinned
    production behaviour, not a bug in the wrapper's target -- the
    wrapper must observe and account for it honestly, never launder it
    by patching a fixture or deleting the path a real run created.

    Fixed, both halves: a new `_observe_receipt_dir()` helper mirrors
    `receipt_dir()`'s own path construction and
    `_ensure_plain_contained_dir()`'s own per-component symlink/type
    checks -- verified this round by direct comparison against the
    pinned blob, not assumed -- but never calls `.mkdir()`; it is a
    true dry run of the same walk the pinned mutator performs. Every
    path component is checked for `is_symlink()` FIRST (catching a
    dangling symlink, which `Path.exists()` alone silently reports as
    absent because it follows the link to a target that is not
    there), before any existence/directory-type check runs. The BEFORE
    gate uses this pure observer, never `provisioning_mod.receipt_dir()`
    directly. The AFTER check is updated to match the REVIEWED,
    NARROWLY ENUMERATED real effect rather than the previously assumed
    no-op: it now REQUIRES the leaf directory to exist post-ACT (not
    the reverse), to be a plain directory (not a symlink), and to be
    COMPLETELY EMPTY -- zero entries of any kind via a direct
    `iterdir()` count, not only zero `*.json` files -- proving no new
    filesystem path beyond that one, narrowly reviewed, empty
    directory appeared anywhere. Any other post-ACT state (the leaf
    still absent, present but non-empty, present but not a plain
    directory) refuses.

WHY v6 EXISTS (the Principal caught its own CI instrument lying, then
rebuilt it with a reached-assertion and found a real gap v5 did not
cover -- the leaf-only AFTER check was never the whole story):

11. THE AFTER CHECK PROVED ONE LEAF, NOT THE PROVISIONING SURFACE IT
    CLAIMED TO. v5's AFTER check inspected exactly one path --
    .zeo/provisioning/receipts/test-1 -- and returned COMPLETED once
    that one path matched its reviewed expectation. CI-72 (built after
    CI-71's sibling probe was caught NOT actually exercising the
    injected timing it claimed to -- found in its own complete log,
    not assumed innocent, and rebuilt in a fresh process with an
    explicit injection_reached assertion before being trusted again)
    planted corpus/.zeo/provisioning/unreviewed.txt DURING a real
    successful retire, confirmed the injection actually ran, and found
    v5 still returned COMPLETED -- a sibling file outside the one leaf
    this wrapper checked was invisible to it. SOW-74's own claim that
    the reviewed effect is "one leaf directory" was wrong in the
    general case and is corrected here: when every ancestor component
    was absent before, receipt_dir()'s own mkdir() walk (pinned
    provisioning.py:694-712) creates UP TO FOUR directories -- .zeo,
    .zeo/provisioning, .zeo/provisioning/receipts, and the instance
    leaf -- not one.

    Fixed: enumerate_zeo_subtree() snapshots the ENTIRE <corpus>/.zeo
    subtree -- every directory, every file's content digest, every
    symlink's target -- both BEFORE (captured in the preimage) and
    AFTER. The AFTER comparison allows ONLY the four named ancestor
    directories to newly appear, each strictly as type: dir -- nothing
    else may appear, nothing present before may disappear, and nothing
    present before may change type or content. Any violation is
    refused AND REPORTED IN FULL (every appeared/disappeared/changed
    path named in the refusal message) -- this wrapper never deletes
    or otherwise erases what it finds; it only observes, refuses, and
    reports, preserving the evidence for whoever investigates next.
    The old single-leaf iterdir() emptiness check is subsumed by this
    broader diff (a stray file under the leaf now surfaces as an
    unexplained appearance in the whole-subtree comparison, not a
    separate check) and is removed as redundant, not left duplicated.

WHY v7 EXISTS (CI-74, executed by the Principal, found the mirror image
of CI-72's gap in the very fix that closed it):

12. THE WHOLE-SUBTREE CHECK PROVES PRESERVATION, NOT PRESENCE. v6's
    section 11 above claimed the old single-leaf existence/emptiness
    check was "subsumed" by the whole-subtree diff and safe to remove as
    redundant. That claim was WRONG in one specific way: a preservation
    check ("did anything unexpected change relative to before") and an
    existence check ("does the required state actually exist right now")
    are different assertions, and CI-74 proved it by injection -- a
    fresh-process probe removed the ENTIRE disposable guest .zeo tree
    AFTER a real, successful retirement had already created it, so
    zeo_subtree_before (captured pre-ACT, empty) and zeo_subtree_after
    (captured post-injection, also emptied back out) were IDENTICAL --
    both {}. The preservation diff correctly found no unexpected
    difference between two equal snapshots and stayed silent; nothing
    in it ever independently asked "does the leaf exist RIGHT NOW." v6's
    AFTER report even carried a LITERAL hardcoded `True` for
    receipt_dir_exists_after, never read from the real filesystem at
    verification time at all -- the exact "carried forward from a flag,
    not independently computed" shape named in the fix instruction.

    Fixed: an independent existence/type/emptiness assertion is
    reinstated -- not as a replacement for the whole-subtree preservation
    check (which stays, unchanged, and still catches CI-72's class of
    gap: an unexpected SIBLING appearing), but ALONGSIDE it, computed
    fresh from receipt_leaf.exists()/.is_dir()/.is_symlink()/.iterdir()
    at the exact point of verification, every single time, never
    hardcoded and never derived from the before/after diff. Two
    assertions for two different claims: preservation proves nothing
    unexpected happened; existence proves the expected state is actually
    there. Neither one substitutes for the other, which is exactly the
    lesson v6's own docstring got backwards when it called the leaf check
    redundant.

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
from datetime import datetime
from pathlib import Path

# ---------------------------------------------------------------------------
# Frozen configuration. NONE of these are CLI-overridable in --mode live.
# ---------------------------------------------------------------------------

PINNED_COMMIT = "91f1090e5bddc78a906ff9d21090fe3158acb9ac"

SOURCE_BUNDLE_FILENAME = "retire-test1-source-bundle-v1.tar.gz"
SOURCE_MANIFEST_FILENAME = "retire-test1-source-manifest-v1.json"

# The real managed relay ledger -- the ONLY value ZEO_RELAY_ROOT may ever
# be set to in live mode. Fixture mode never uses this constant.
LIVE_MANAGED_RELAY_ROOT = Path(
    "/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay"
)
# The corpus whose .zeo/provisioning/receipts/test-1 subtree governs the
# mandatory absence precondition in live mode -- a single reviewed
# constant, not inferred at run time. This is LIVE_MANAGED_RELAY_ROOT's
# own parent, the corpus the real ledger actually belongs to.
#
# A DIFFERENT candidate exists on this host --
# workspaces/master-zeoruntime-repo1/.zeo/provisioning/receipts/ -- but it
# holds only a `dryrun-principal` receipt, unrelated to test-1, and is
# explicitly NOT this packet's corpus. Named here so a future reader does
# not rediscover it and wonder why it was not chosen.
LIVE_PROVISIONING_CORPUS = LIVE_MANAGED_RELAY_ROOT.parent

TARGET_INSTANCE_ID = "test-1"
CURRENT_DECIDER_INSTANCE_ID_EXPECTED = "p-second"  # must NOT equal TARGET_INSTANCE_ID

# The exact, reviewed preimage -- re-verified fresh, byte-for-byte, this
# round: cat + shasum -a 256 on the live instances/test-1.json. Every key
# the file actually contains, taken from its own bytes, not inferred from
# the SeatInstance schema (which declares more optional fields than this
# particular row happens to serialize).
EXPECTED_TEST1_SHA256 = (
    "c6a85b5f504092e5a178eabe831f84e9c663f6f0e1912e1135698ea753764d11"
)
# BEFORE and AFTER have SEPARATE, explicit key sets -- CI-69 (against v2)
# found a legitimate exact-preimage retirement rejected by diff_after()
# because dump_canonical() (schemas/execution_receipt.py:100-103) calls
# model_dump(mode="json") with no exclude_none/exclude_unset, so ANY
# fresh save serializes every field the pinned SeatInstance schema
# declares -- including three this row's ORIGINAL file predates:
# native_session_name, native_session_bound_at, native_session_history
# (schemas/relay.py:64-70, all declared `| None = None`, confirmed this
# round by reading the pinned bundle). One raw key set cannot describe
# both states truthfully.
EXPECTED_TEST1_RAW_KEYS_BEFORE = frozenset(
    {
        "base_sha",
        "branch",
        "conversation_id",
        "current_sow",
        "instance_id",
        "last_heartbeat",
        "registered_at",
        "repository",
        "runtime",
        "runtime_address",
        "schema_version",
        "seat_type",
        "status",
        "stream",
        "worktree",
        "write_authority",
    }
)
# Exactly the BEFORE keys plus exactly these three named additions -- an
# ENUMERATION, not a broad "any new optional field" allowlist, so a
# reviewer sees precisely what is tolerated in the AFTER shape and why.
EXPECTED_TEST1_RAW_KEYS_AFTER = EXPECTED_TEST1_RAW_KEYS_BEFORE | {
    "native_session_name",
    "native_session_bound_at",
    "native_session_history",
}
# Every field EXCEPT last_heartbeat. NOT a tolerance permitting proceeding
# on a mismatch -- as of v3, ANY digest mismatch on test-1.json refuses
# unconditionally (see capture_preimage()). This dict is used only to
# build a diagnostic field-by-field diff inside that refusal message (via
# _diff_test1_fields()), and as the base for EXPECTED_TEST1_FIELDS_AFTER
# below.
EXPECTED_TEST1_FIELDS_BEFORE = {
    "base_sha": None,
    "branch": None,
    "conversation_id": None,
    "current_sow": None,
    "instance_id": "test-1",
    "registered_at": "2026-09-10T17:12:08.268768Z",
    "repository": None,
    "runtime": "codex",
    "runtime_address": "t1",
    "schema_version": 1,
    "seat_type": "stream",
    "status": "active",
    "stream": None,
    "worktree": None,
    "write_authority": "workspace-write",
}
# diff_after()'s own, different purpose from the BEFORE check: confirming
# retire()'s OWN deliberate mutation happened correctly (status flips,
# last_heartbeat advances), PLUS the three serializer additions above,
# each required to equal None -- nothing else is permitted to differ.
EXPECTED_TEST1_FIELDS_AFTER = {
    **EXPECTED_TEST1_FIELDS_BEFORE,
    "status": "retired",
    "native_session_name": None,
    "native_session_bound_at": None,
    "native_session_history": None,
}

EXPECTED_PRINCIPAL_AUTHORITY_SHA256 = (
    "21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db"
)


# Paths under a relay root whose changes are LEGITIMATE, EXPECTED, and
# NEVER attributed to this operation, in live mode only. Fixture mode has
# no such allowance -- an isolated replica has no legitimate concurrent
# writer, so any other change there is a hard failure.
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
    is attempted. Distinct from any exception surfaced during or after
    the ACT, so the report can always say truthfully whether anything was
    even attempted."""


# ---------------------------------------------------------------------------
# Bundle extraction and loading (no git, no host path, no ambient fallback)
# ---------------------------------------------------------------------------


def load_manifest(bundle_dir: Path) -> dict:
    manifest_path = bundle_dir / SOURCE_MANIFEST_FILENAME
    if not manifest_path.is_file():
        raise WrapperRefusal(f"source manifest not found at {manifest_path}")
    manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    if manifest.get("pinned_commit") != PINNED_COMMIT:
        raise WrapperRefusal(
            f"manifest pinned_commit {manifest.get('pinned_commit')!r} does not match "
            f"this wrapper's own PINNED_COMMIT {PINNED_COMMIT!r} -- refusing rather than "
            "running against a bundle built from a different commit than this wrapper "
            "was reviewed against."
        )
    return manifest


def extract_and_verify_bundle(bundle_dir: Path, dest_dir: Path, manifest: dict) -> Path:
    """Extracts the ENTIRE pinned package from the sibling tarball,
    verifying every member's content against the manifest's frozen
    sha256 before writing it, and verifying the tarball contains EXACTLY
    the manifest's file set -- no fewer, no more (no smuggled extra
    file). Returns the extracted package root."""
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
                    f"tarball contains {rel!r}, which is not in the manifest -- refusing "
                    "an unaccounted-for file rather than silently including it in the "
                    "loaded package."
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
    """Loads the extracted package as a REAL Python package (not two
    loose files under an empty __path__), so its own internal relative
    imports (relay.py's `.schemas.execution_receipt`, `.schemas.relay`)
    resolve exactly as they do in the pinned commit. Verifies, after
    import, that every loaded submodule's own file lives under
    `package_root` -- proving no ambient installed `zero_employee` was
    silently substituted."""
    package_name = package_root.name
    parent = str(package_root.parent)
    if parent not in sys.path:
        sys.path.insert(0, parent)

    import importlib

    if package_name in sys.modules:
        raise WrapperRefusal(
            f"module name {package_name!r} is already present in sys.modules before this "
            "wrapper imported anything -- refusing rather than risk loading an ambient "
            "module under the name this wrapper believed was exclusively its own pinned "
            "extraction."
        )

    relay_mod = importlib.import_module(f"{package_name}.relay")
    provisioning_mod = importlib.import_module(f"{package_name}.provisioning")

    package_root_resolved = str(package_root.resolve())
    for name, mod in list(sys.modules.items()):
        if not (name == package_name or name.startswith(f"{package_name}.")):
            continue
        mod_file = getattr(mod, "__file__", None)
        if mod_file is None:
            continue  # namespace packages with no __init__.py legitimately have none
        if not str(Path(mod_file).resolve()).startswith(package_root_resolved):
            raise WrapperRefusal(
                f"PROVENANCE CHECK FAILED: module {name!r} loaded from {mod_file!r}, which "
                f"is not under the extracted pinned package root {package_root_resolved!r}. "
                "This means an ambient module was substituted for a pinned one -- refusing."
            )

    return relay_mod, provisioning_mod


# ---------------------------------------------------------------------------
# Ledger enumeration (whole-touched-surface property)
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


def enumerate_receipt_dir(receipt_dir: Path) -> dict[str, str]:
    out: dict[str, str] = {}
    if not receipt_dir.is_dir():
        return out
    for path in sorted(receipt_dir.glob("*.json")):
        out[path.name] = hashlib.sha256(path.read_bytes()).hexdigest()
    return out


def _observe_receipt_dir(
    root: Path, instance_id: str, provisioning_mod
) -> tuple[Path, bool]:
    """A PURE, NEVER-MUTATING mirror of provisioning.receipt_dir()'s path
    construction and _ensure_plain_contained_dir()'s per-component safety
    checks (pinned provisioning.py:80-85 and :694-712, verified this round
    by direct comparison against the pinned blob). CI-70 found that calling
    the real receipt_dir() during a precondition check MUTATES -- it
    mkdir()s any missing path component before returning -- so a BEFORE
    gate built on it creates the very state it then refuses for. This
    function walks the identical path components and performs the
    identical is_symlink()-then-is_dir() checks (refusing on a dangling
    symlink, which bare Path.exists() would silently miss, and on any
    component that exists but is not a plain directory) WITHOUT EVER
    CALLING mkdir(). Returns (leaf_path, leaf_existed_as_a_plain_dir) --
    the leaf's own existence is the only fact that gates the mandatory
    precondition; an ancestor component (e.g. a pre-existing .zeo/ from an
    unrelated instance) existing is not itself a refusal, only unsafe if
    it is a symlink or the wrong type."""
    safe = provisioning_mod.validate_instance_id(
        instance_id
    )  # pure: a regex match, no filesystem touch
    root_resolved = root.resolve()
    folder = root_resolved / ".zeo" / "provisioning" / "receipts" / safe
    rel = folder.relative_to(root_resolved)
    current = root_resolved
    for part in rel.parts:
        current = current / part
        if current.is_symlink():
            raise WrapperRefusal(
                f"provisioning path component is a symlink (possibly dangling, which bare "
                f"existence checks can silently miss): {current}. Refusing on sight, before "
                "any mutation, per the reviewed dry-run walk."
            )
        if current.exists() and not current.is_dir():
            raise WrapperRefusal(
                f"provisioning path component exists but is not a plain directory: {current}. "
                "Refusing on sight, before any mutation."
            )
    leaf_existed = folder.exists()
    return folder, leaf_existed


# The four ancestor directories receipt_dir()'s own mkdir() walk can create
# (pinned provisioning.py:694-712) -- named here once, used by both the
# whole-subtree enumerator's allowlist and the docstring above. If every
# component was absent before a real retire(), all four appear; if some
# already existed (another instance's receipts, say), only the missing
# suffix appears -- either way, nothing outside this named set may appear.
def _allowed_new_zeo_dirs(instance_id: str) -> frozenset[str]:
    return frozenset(
        {
            ".zeo",
            ".zeo/provisioning",
            ".zeo/provisioning/receipts",
            f".zeo/provisioning/receipts/{instance_id}",
        }
    )


def enumerate_zeo_subtree(corpus: Path) -> dict[str, dict]:
    """Snapshots the ENTIRE <corpus>/.zeo subtree -- every directory,
    every file's content digest, every symlink's own target -- not only
    the one instance leaf a narrower check would look at. CI-72 (the
    Principal's own re-verified instrument, rebuilt after it caught an
    earlier sibling probe's false green in its own complete log) found a
    sibling file created during a real retirement that a leaf-only AFTER
    check never saw. Relative paths are keyed from `corpus`, so `.zeo`
    itself, `.zeo/provisioning`, `.zeo/provisioning/receipts`, and the
    instance leaf all appear as their own distinct entries, exactly
    matching receipt_dir()'s own four path components."""
    root = corpus.resolve()
    zeo_root = root / ".zeo"
    out: dict[str, dict] = {}
    if not zeo_root.exists() and not zeo_root.is_symlink():
        return out
    for p in [zeo_root, *sorted(zeo_root.rglob("*"))]:
        rel = str(p.relative_to(root))
        if p.is_symlink():
            out[rel] = {"type": "symlink", "target": os.readlink(p)}
        elif p.is_dir():
            out[rel] = {"type": "dir"}
        elif p.is_file():
            out[rel] = {
                "type": "file",
                "sha256": hashlib.sha256(p.read_bytes()).hexdigest(),
            }
        else:
            out[rel] = {"type": "other"}
    return out


# ---------------------------------------------------------------------------
# Preimage capture, WITH the unconditional double-run refusal folded in
# (the only place that check can live and still be reachable)
# ---------------------------------------------------------------------------


@dataclass
class Preimage:
    relay_root: Path
    provisioning_corpus: Path
    test1_path: Path
    test1_raw_before: dict
    principal_authority_sha256: str
    ledger_before: dict[str, str]
    receipt_dir_checked: Path
    receipt_dir_existed_before: bool
    receipt_before: dict[str, str]
    zeo_subtree_before: dict[str, dict]
    exact_match: bool
    notes: list[str] = field(default_factory=list)


def _diff_test1_fields(raw: dict, expected: dict, keys: frozenset) -> dict:
    """Diagnostic-only: returns a {field: (actual, expected)} dict of every
    difference, including a key-set mismatch under the sentinel key
    "__keys__". Never raises -- callers decide what a difference means.
    `keys` is the caller's expected key set -- BEFORE and AFTER have
    DIFFERENT ones (the pinned serializer adds three None-valued fields on
    any fresh save), so this is never hardcoded to one constant."""
    diffs = {k: (raw.get(k), v) for k, v in expected.items() if raw.get(k) != v}
    if set(raw.keys()) != keys:
        diffs["__keys__"] = (sorted(raw.keys()), sorted(keys))
    return diffs


def _check_test1_fields(raw: dict, expected: dict, keys: frozenset, when: str) -> None:
    """Raises on ANY difference -- used by the AFTER check, which is
    confirming retire()'s OWN deliberate mutation happened correctly, a
    different question from whether an unexplained BEFORE drift occurred."""
    diffs = _diff_test1_fields(raw, expected, keys)
    if diffs:
        raise WrapperRefusal(
            f"{when} refusal: test-1.json field(s) do not match the reviewed expectation: "
            f"{diffs} (format: field -> (actual, expected); __keys__ means the key set itself differs)."
        )


def capture_preimage(
    relay_root: Path, provisioning_corpus: Path, provisioning_mod
) -> Preimage:
    test1_path = relay_root / "instances" / f"{TARGET_INSTANCE_ID}.json"
    if not test1_path.is_file():
        raise WrapperRefusal(f"expected-before refusal: {test1_path} does not exist")
    raw_bytes = test1_path.read_bytes()
    raw = json.loads(raw_bytes)

    # UNCONDITIONAL double-run refusal -- checked FIRST, on the raw read,
    # before the exact-preimage check (which requires status=="active" and
    # would otherwise mask this with a less truthful message). No override
    # flag exists in this wrapper.
    if raw.get("status") == "retired":
        raise WrapperRefusal(
            "double-run refusal: test-1.json's status is already 'retired'. This wrapper "
            "refuses a second retirement unconditionally -- there is no override flag."
        )

    digest = hashlib.sha256(raw_bytes).hexdigest()
    exact_match = digest == EXPECTED_TEST1_SHA256
    if not exact_match:
        # UNCONDITIONAL refusal on ANY drift from the exact reviewed
        # preimage, including a last_heartbeat-only change. test-1 is the
        # one row this packet cannot attribute to any actor (SOW-65/66's
        # UNKNOWN-ORIGIN finding) -- its own motion is not assumed benign
        # the way a live, attributed instance's heartbeat would be. No
        # field-by-field fallback permits proceeding here; the diff below
        # is diagnostic only, to tell a reviewer exactly what moved.
        diffs = _diff_test1_fields(
            raw, EXPECTED_TEST1_FIELDS_BEFORE, EXPECTED_TEST1_RAW_KEYS_BEFORE
        )
        raise WrapperRefusal(
            f"expected-before refusal: test-1.json's digest is {digest}, expected "
            f"{EXPECTED_TEST1_SHA256}. This wrapper refuses on ANY drift from the exact "
            "reviewed preimage for this specific row, including a last_heartbeat-only "
            "change -- test-1's authorship is unknown, so its own motion cannot be assumed "
            f"benign. Field-by-field diagnostic diff (field -> (actual, expected)): {diffs}. "
            "If this row's preimage legitimately needs to move, that is a separate, "
            "deliberately reviewed source change to EXPECTED_TEST1_SHA256 in a new wrapper "
            "version -- never a runtime tolerance."
        )
    notes: list[str] = [
        "test-1.json matched the exact reviewed preimage digest byte-for-byte."
    ]

    pa_path = relay_root / "principal-authority.json"
    if not pa_path.is_file():
        raise WrapperRefusal(f"expected-before refusal: {pa_path} does not exist")
    pa_bytes = pa_path.read_bytes()
    pa_sha256 = hashlib.sha256(pa_bytes).hexdigest()
    pa_raw = json.loads(pa_bytes)
    if pa_raw.get("decider_instance_id") == TARGET_INSTANCE_ID:
        raise WrapperRefusal(
            "expected-before refusal: principal-authority.json's decider_instance_id equals "
            f"{TARGET_INSTANCE_ID!r}. This wrapper's guarantees depend on test-1 NOT being the "
            "current decider. Refusing."
        )
    if pa_raw.get("decider_instance_id") != CURRENT_DECIDER_INSTANCE_ID_EXPECTED:
        raise WrapperRefusal(
            "expected-before refusal: principal-authority.json's decider_instance_id is "
            f"{pa_raw.get('decider_instance_id')!r}, expected {CURRENT_DECIDER_INSTANCE_ID_EXPECTED!r}."
        )
    if pa_sha256 != EXPECTED_PRINCIPAL_AUTHORITY_SHA256:
        raise WrapperRefusal(
            f"expected-before refusal: principal-authority.json's digest is {pa_sha256}, "
            f"expected {EXPECTED_PRINCIPAL_AUTHORITY_SHA256}. The registry moved in a way "
            "this packet was not reviewed against."
        )

    # Mandatory precondition, not a fact recorded once: a discovered test-1
    # provisioning directory REFUSES, full stop -- no capture-then-rollback.
    # THE GATE IS THE PATH'S OWN EXISTENCE, never the json-glob view, AND
    # THE CHECK ITSELF MUST NEVER MUTATE. CI-69 found that an EMPTY
    # existing directory, and one containing a non-json file
    # (unreviewed.txt), both produced an empty enumerate_receipt_dir()
    # result and crossed a truthy-dict gate. CI-70 then found v4's fix for
    # THAT bug had its own defect: calling the real provisioning_mod.
    # receipt_dir() to locate the path CREATES every missing path
    # component before returning -- the precondition check was creating
    # the very state it then refused for. _observe_receipt_dir() is a
    # pure, never-mutating mirror of that same function's path
    # construction and safety checks; receipt_before (the json-file
    # enumeration) is retained only as attached diagnostic detail, never
    # as the gate itself.
    receipt_dir, receipt_dir_existed_before = _observe_receipt_dir(
        provisioning_corpus, TARGET_INSTANCE_ID, provisioning_mod
    )
    receipt_before = enumerate_receipt_dir(receipt_dir)
    if receipt_dir_existed_before:
        raise WrapperRefusal(
            f"MANDATORY PRECONDITION FAILED: a provisioning receipt directory exists for "
            f"{TARGET_INSTANCE_ID!r} at {receipt_dir} (json-file view: {sorted(receipt_before)}, "
            "which may UNDERSTATE the directory's real contents -- the refusal is on the "
            "directory's own existence, not on this listing). This is amendment-and-review "
            "territory for a different packet, never capture-then-rollback under this one. "
            "Refusing."
        )

    ledger_before = enumerate_tree(relay_root)
    zeo_subtree_before = enumerate_zeo_subtree(provisioning_corpus)

    return Preimage(
        relay_root=relay_root,
        provisioning_corpus=provisioning_corpus,
        test1_path=test1_path,
        test1_raw_before=raw,
        principal_authority_sha256=pa_sha256,
        ledger_before=ledger_before,
        receipt_dir_checked=receipt_dir,
        receipt_dir_existed_before=receipt_dir_existed_before,
        receipt_before=receipt_before,
        zeo_subtree_before=zeo_subtree_before,
        exact_match=exact_match,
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
    inst = relay.retire({corpus!r}, {instance_id!r})
    payload = inst.model_dump(mode="json") if hasattr(inst, "model_dump") else str(inst)
    print(json.dumps({{"ok": True, "instance": payload}}))
except Exception as exc:
    print(json.dumps({{"ok": False, "error_type": type(exc).__name__, "error_str": str(exc)}}))
    sys.exit(1)
"""


def run_act(package_root: Path, corpus: Path, relay_root_env_value: Path) -> dict:
    """Runs relay.retire(corpus, 'test-1') in a child process whose
    environment is the FULL ambient environment, with exactly one
    override: ZEO_RELAY_ROOT. This preserves whatever the child
    legitimately needs (HOME, LANG, PATH, ...) while still guaranteeing
    the one deliberate override always wins over anything ambient."""
    child_env = os.environ.copy()
    child_env["ZEO_RELAY_ROOT"] = str(relay_root_env_value)

    script = _INNER_RUNNER_TEMPLATE.format(
        parent=str(package_root.parent),
        package_name=package_root.name,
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
        "parsed": payload,
    }


def classify_act_result(act_result: dict) -> dict:
    parsed = act_result.get("parsed") or {}
    if act_result["returncode"] == 0 and parsed.get("ok") is True:
        return {"classification": "clean-success"}
    error_str = parsed.get("error_str", "") or act_result.get("stderr", "")
    if "but provisioning teardown failed" in error_str:
        return {
            "classification": "row-retired-provisioning-teardown-failed",
            "detail": error_str,
        }
    return {
        "classification": "unrecognized-failure-shape",
        "detail": error_str
        or "no stderr/stdout captured -- missing or malformed output is UNKNOWN, not a successful retirement",
    }


# ---------------------------------------------------------------------------
# AFTER: whole-touched-surface, full field comparison, receipt-dir AFTER too
# ---------------------------------------------------------------------------


def diff_after(preimage: Preimage, mode: str) -> dict:
    test1_after_raw = json.loads(preimage.test1_path.read_bytes())
    _check_test1_fields(
        test1_after_raw,
        EXPECTED_TEST1_FIELDS_AFTER,
        EXPECTED_TEST1_RAW_KEYS_AFTER,
        "AFTER",
    )

    before_hb = preimage.test1_raw_before.get("last_heartbeat")
    after_hb = test1_after_raw.get("last_heartbeat")
    try:
        hb_advanced = datetime.fromisoformat(
            after_hb.replace("Z", "+00:00")
        ) > datetime.fromisoformat(before_hb.replace("Z", "+00:00"))
    except Exception as exc:
        raise WrapperRefusal(
            f"AFTER check failed: could not compare last_heartbeat timestamps: {exc}"
        )
    if not hb_advanced:
        raise WrapperRefusal(
            f"AFTER check failed: last_heartbeat did not advance (before={before_hb!r}, after={after_hb!r})"
        )

    pa_path = preimage.relay_root / "principal-authority.json"
    pa_after_sha = hashlib.sha256(pa_path.read_bytes()).hexdigest()
    if pa_after_sha != preimage.principal_authority_sha256:
        raise WrapperRefusal(
            "AFTER check failed: principal-authority.json changed. test-1 is not the current "
            "decider, so this file was expected to stay byte-identical."
        )

    # CI-70's second finding: retire_instance() (pinned provisioning.py
    # :166-169) calls the SAME mutating receipt_dir(), so it creates the
    # leaf directory as a side effect even when there is nothing to
    # retire -- its documented "absent-folder no-op" is false for
    # directory creation specifically. This is real, reviewed, pinned
    # production behaviour (not a defect in this stream's owned code, and
    # not something this wrapper repairs), so the AFTER expectation is
    # updated to match it exactly, narrowly: the leaf now EXISTS, is a
    # plain directory (never a symlink -- reusing the same dangling-
    # symlink-aware check as the BEFORE observer), and is COMPLETELY
    # EMPTY. "Completely empty" is checked via a direct iterdir() count,
    # not only the *.json glob view, so a stray non-json file or a
    # subdirectory appearing would also refuse -- proving no new
    # filesystem path beyond that one reviewed, empty directory exists
    # anywhere under it.
    # WHOLE-SUBTREE proof, not a single leaf (CI-72's finding): every
    # directory, file content digest, and symlink target under
    # <corpus>/.zeo is compared, before vs after. ONLY the four named
    # ancestor directories may newly appear, each strictly as a plain
    # directory -- nothing else may appear, nothing may disappear, and
    # nothing present before may change type or content. A violation is
    # refused WITH THE FULL DIFF ATTACHED, never silently or by erasing
    # what was found -- this wrapper observes and reports, it does not
    # clean up.
    zeo_subtree_after = enumerate_zeo_subtree(preimage.provisioning_corpus)
    allowed_new = _allowed_new_zeo_dirs(TARGET_INSTANCE_ID)
    before_zeo, after_zeo = preimage.zeo_subtree_before, zeo_subtree_after
    all_zeo_paths = set(before_zeo) | set(after_zeo)
    zeo_appeared = sorted(
        p for p in all_zeo_paths if p not in before_zeo and p in after_zeo
    )
    zeo_disappeared = sorted(
        p for p in all_zeo_paths if p in before_zeo and p not in after_zeo
    )
    zeo_changed = sorted(
        p
        for p in all_zeo_paths
        if p in before_zeo and p in after_zeo and before_zeo[p] != after_zeo[p]
    )
    zeo_unexpected_appeared = [
        p
        for p in zeo_appeared
        if not (p in allowed_new and after_zeo[p].get("type") == "dir")
    ]
    if zeo_disappeared or zeo_changed or zeo_unexpected_appeared:
        raise WrapperRefusal(
            "AFTER check failed: the whole .zeo provisioning subtree changed beyond the "
            f"reviewed effect. Disappeared: {zeo_disappeared}. Changed type/content: "
            f"{zeo_changed}. Appeared outside the four allowed ancestor directories "
            f"{sorted(allowed_new)}: {zeo_unexpected_appeared}. Nothing has been altered or "
            "erased by this check -- the live filesystem state is exactly as found; this is "
            "a report, not a repair."
        )

    # CI-74's finding (same family as CI-72, inverted): the whole-subtree
    # diff above proves PRESERVATION -- "nothing unexpected changed
    # relative to before" -- but before==after=={} is exactly as
    # consistent with "nothing ever happened" as with "something happened
    # and was then undone." A fresh-process injection that removed the
    # whole .zeo tree after a real, successful retirement produced
    # before_zeo == after_zeo == {} (both captured empty), so the
    # preservation check above found no disappearance to complain about
    # and v6 reported COMPLETED with receipt_dir_exists_after hardcoded to
    # the literal True -- never actually read from the filesystem at
    # verification time. Fixed: an EXISTENCE assertion, independent of and
    # in addition to the preservation check above, computed fresh from the
    # real filesystem state right here, never carried forward from a flag
    # set earlier in the run and never derived from the before/after diff.
    receipt_leaf = preimage.receipt_dir_checked
    receipt_leaf_is_symlink = receipt_leaf.is_symlink()
    receipt_leaf_exists_after = receipt_leaf.exists()
    receipt_leaf_is_dir_after = receipt_leaf.is_dir()
    if receipt_leaf_is_symlink:
        raise WrapperRefusal(
            f"AFTER check failed: the provisioning receipt directory for {TARGET_INSTANCE_ID!r} "
            f"is a symlink at verification time: {receipt_leaf}. This is not the reviewed effect."
        )
    if not receipt_leaf_exists_after or not receipt_leaf_is_dir_after:
        raise WrapperRefusal(
            f"AFTER check failed: the provisioning receipt directory for {TARGET_INSTANCE_ID!r} "
            f"does not exist as a plain directory at verification time: {receipt_leaf} "
            f"(exists={receipt_leaf_exists_after}, is_dir={receipt_leaf_is_dir_after}). "
            "retire_instance() is reviewed to create this leaf as a side effect even on a "
            "no-op retirement; its absence here, checked fresh and independently of the "
            "whole-subtree preservation check above, is itself unexplained -- a preservation "
            "check proving no UNEXPECTED change is not the same assertion as an existence "
            "check proving the EXPECTED state is actually present."
        )
    receipt_leaf_children_after = sorted(p.name for p in receipt_leaf.iterdir())
    if receipt_leaf_children_after:
        raise WrapperRefusal(
            f"AFTER check failed: the provisioning receipt directory for {TARGET_INSTANCE_ID!r} "
            f"is not empty at verification time: {receipt_leaf_children_after}."
        )
    ledger_after = enumerate_tree(preimage.relay_root)
    before, after = preimage.ledger_before, ledger_after
    all_paths = set(before) | set(after)
    changed = sorted(p for p in all_paths if before.get(p) != after.get(p))

    test1_key = f"instances/{TARGET_INSTANCE_ID}.json"
    if test1_key not in changed:
        raise WrapperRefusal(f"AFTER check failed: {test1_key} did not change at all")
    pa_key = "principal-authority.json"
    remaining = [p for p in changed if p not in (test1_key, pa_key)]

    observed_not_attributed: list[str] = []
    unexplained: list[str] = []
    for p in remaining:
        if mode == "live" and _is_live_allowed_volatile(p):
            observed_not_attributed.append(p)
        else:
            unexplained.append(p)

    if unexplained:
        raise WrapperRefusal(
            f"AFTER check failed: unexplained change(s) outside the reviewed surface: {unexplained}."
        )

    return {
        "changed_total": changed,
        "attributed_to_this_operation": [test1_key],
        "observed_not_attributed": observed_not_attributed,
        "principal_authority_unchanged": True,
        # NOT "unchanged" -- the reviewed real effect (10 above): the leaf
        # now exists, empty, where it did not before. Named truthfully as
        # the reviewed effect, not papered over as no change at all.
        "receipt_dir_reviewed_effect": "up to four ancestor directories created empty by "
        "receipt_dir()'s own mkdir() walk inside retire_instance(), as reviewed -- proven by "
        "a whole-.zeo-subtree diff, not a single-leaf check",
        "receipt_dir_existed_before": preimage.receipt_dir_existed_before,
        "receipt_dir_exists_after": receipt_leaf_exists_after,
        "receipt_dir_is_dir_after": receipt_leaf_is_dir_after,
        "receipt_dir_is_symlink_after": receipt_leaf_is_symlink,
        "receipt_dir_empty_after": receipt_leaf_children_after == [],
        "zeo_subtree_appeared": zeo_appeared,
        "zeo_subtree_before_entry_count": len(before_zeo),
        "zeo_subtree_after_entry_count": len(after_zeo),
        "test1_after_status": test1_after_raw.get("status"),
        "test1_after_last_heartbeat": after_hb,
    }


# ---------------------------------------------------------------------------
# Orchestration -- one real operation, both modes, truthful on every path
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
    parser.add_argument(
        "--source-bundle-dir",
        type=Path,
        default=None,
        help="directory containing the sibling bundle+manifest; defaults to this script's own directory",
    )
    parser.add_argument(
        "--i-understand-this-writes-live-state",
        action="store_true",
        help="required with --mode live; its absence refuses before anything else in live mode runs",
    )
    parser.add_argument(
        "--report", type=Path, required=True, help="path to write the JSON report to"
    )
    args = parser.parse_args(argv)

    report: dict = {
        "mode": args.mode,
        "pinned_commit": PINNED_COMMIT,
        "wrapper_version": "v7",
    }
    act_attempted = False

    try:
        if args.mode == "live" and not args.i_understand_this_writes_live_state:
            raise WrapperRefusal(
                "--mode live requires --i-understand-this-writes-live-state. This flag's "
                "presence does not itself grant execution clearance -- the standing "
                "operator-reserved execution hold on this packet is unaffected by this script."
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
            provisioning_corpus = LIVE_PROVISIONING_CORPUS
            corpus_for_act = provisioning_corpus

        bundle_dir = args.source_bundle_dir or Path(__file__).resolve().parent
        manifest = load_manifest(bundle_dir)
        report["source_bundle_dir"] = str(bundle_dir)
        report["source_manifest_file_count"] = len(manifest["files"])

        with tempfile.TemporaryDirectory(prefix="retire-test1-pin-") as tmp:
            tmp_path = Path(tmp)
            package_root = extract_and_verify_bundle(bundle_dir, tmp_path, manifest)
            _relay_mod, provisioning_mod = load_pinned_modules(package_root)

            preimage = capture_preimage(
                relay_root, provisioning_corpus, provisioning_mod
            )
            report["preimage"] = {
                "relay_root": str(preimage.relay_root),
                "provisioning_corpus": str(preimage.provisioning_corpus),
                "exact_digest_match": preimage.exact_match,
                "notes": preimage.notes,
                "principal_authority_sha256": preimage.principal_authority_sha256,
                "receipt_dir_checked": str(preimage.receipt_dir_checked),
                "receipt_dir_existed_before": preimage.receipt_dir_existed_before,
                "receipt_before_json_view": preimage.receipt_before,
                "ledger_before_file_count": len(preimage.ledger_before),
            }

            act_attempted = True
            act_result = run_act(package_root, corpus_for_act, relay_root_env_value)
            report["act_result"] = {k: v for k, v in act_result.items()}
            classification = classify_act_result(act_result)
            report["failure_classification"] = classification

            try:
                after = diff_after(preimage, args.mode)
                after_ok = True
            except WrapperRefusal as after_exc:
                after = {"after_diff_error": str(after_exc)}
                after_ok = False
            report["after"] = after

            if classification["classification"] == "clean-success" and after_ok:
                report["result"] = "COMPLETED"
            elif (
                classification["classification"]
                == "row-retired-provisioning-teardown-failed"
                and after_ok
            ):
                report["result"] = "COMPLETED-WITH-STAGE2-FAILURE"
            elif (
                classification["classification"]
                == "row-retired-provisioning-teardown-failed"
                and not after_ok
            ):
                report["result"] = (
                    "INCONSISTENT-STATE-CLASSIFICATION-DISAGREES-WITH-AFTER-DIFF-MANUAL-REVIEW-REQUIRED"
                )
            elif after_ok and after.get("test1_after_status") == "retired":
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
        if act_attempted:
            # The dangerous case: something failed AFTER the ACT was
            # invoked. Never assume "nothing was written" -- make a
            # best-effort attempt at ground truth, in its own guard so a
            # SECOND failure here does not also skip report-writing.
            try:
                after = diff_after(preimage, args.mode)  # noqa: F821 -- defined if we got this far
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
