---
sow: runtime-principal-definition
n: 70
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision (accept/further-amend/refuse) on the authored wrapper script is recorded, citable by path. This SOW authorizes no execution by itself -- Root running the wrapper's --mode fixture path in isolated CI, under the already-standing verification authorization, requires no further clearance from this filing; --mode live requires the separate, still-outstanding operator-reserved execution hold, unaffected by this SOW's filing or any CI result it produces."
restaufwand: "The wrapper's --mode fixture path has not been executed by anyone yet -- only py_compiled and ruff-checked by this stream, per its standing no-execution ceiling. Root's isolated-CI fixture run, and the real diff output it produces, are still outstanding and must be attached to a future revision before --mode live is considered further. Packet 2 (native Principal promotion) remains fully open and untouched by this filing: genuine native binding values, a reviewed authority level, and its own real-wrapper isolated-CI re-run all remain outstanding."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- authoring a runnable artifact and correcting one reasoning error; not itself resolving either packet"
supersedes: runtime-principal-definition-SOW-69-packet-1-amended-packet-2-after-corrected.md
requested_by: "Master zeoruntime-master-g5, relaying Principal VERDICT msg_3e0c8c77: SOW-69's source correction and prior-projection-versus-canonical-history distinction accepted and stand, but FURTHER AMENDMENT REQUIRED before live clearance. The gap named: the packet still delegates corpus selection, explicit child-environment construction, and all wrapper behaviour to the executor -- no executable wrapper exists in it and no replica output is attached; a specified proof step is not a proof, and a described wrapper is not a wrapper. Assignment: author a uniquely named runnable wrapper carrying exact live configuration, a separate fixture mode, expected-before refusal, and double-run handling (folding forward SOW-69's already-accepted truthful-partial-failure-handling property). Root can run it in isolated CI under the already-standing verification authorization -- source and proposal work needing no new live clearance, no operator approval question yet. Two preconditions made mandatory gates in the wrapper, not facts recorded once: test-1 provisioning-directory absence (a discovered directory requires amendment and review of a different packet, never capture-then-rollback under this one); and whole-ledger live digests must explicitly account for legitimate concurrent Master heartbeat and message writes, never equate every concurrent change with a retire side effect, never claim attribution from a bounded snapshot. Separately, a correction to the containment argument: the prior claim that the work_worktree's unknown-origin staged hunk was safe because it was 'confined to resolve() starting line 2545, strictly after every function this packet depends on' does not support its own conclusion -- Python resolves names at call time, not definition time, so file position proves nothing about call order on its own; the Principal verified via enumeration of every genuine caller of module-level resolve() in the pinned commit (should_spawn at 2567 is the only one; retire, register, promote_principal_authority, and save_instance do not call it), and instructed the containment be stated that way, plus that executing from the pin be made an explicit wrapper property so the argument is unnecessary regardless once the wrapper never reads the dirty working tree at all. Packet 2 stays held. Preserve the staged relay.py and untracked zeo. No execution, no register/retire/promote_principal_authority, no zeo relay/zeo seat, no registry write. Local commits; Master publishes."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 48ca436715007af9a205f8c6b01c5fbc7bd5783e
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: containment-argument-corrected-and-independently-reverified-by-caller-enumeration-not-position
    state: FINDING
    commit: none
    check: "Extracted the PINNED blob (not the dirty working tree) via `git cat-file blob 91f1090e...:src/zero_employee/relay.py` into scratchpad, sha256 6bea5c00e58ae502ef9251393fabd32d61b1cea772c3883c8d6935a97c1c4c66, 3648 lines. grep -n 'resolve(' against this pinned content, independently, finds exactly one genuine call to the module-level resolve() function: line 2567, `return not resolve(corpus, seat=seat_type)`, inside should_spawn (def at pinned line 2548). Every other occurrence is `root.resolve()` (pathlib.Path.resolve, unrelated, inside relay_root() at line 201) or a comment/docstring mention (lines 1320, 1990, 2006, 2022, 2322, 2469, 2558) or the def line itself (2457). Located every function's exact pinned def line via grep on '^def ': save_instance 323, register 1015, promote_principal_authority 1768, retire 2392 -- none of their bodies (323-1014, 1015-1767, 1768-2391, 2392-2456 respectively) contain the substring 'resolve(' at all. This independently reconfirms the Principal's correction against the pinned blob itself, not merely by trusting the verdict's own text: containment holds by enumeration of every caller, not by file position, and the prior filing's file-position argument is retracted as unsupported reasoning even though its conclusion was correct."
    gate: "git cat-file blob + grep -n + a def-line enumeration, all run this round against the pinned commit's blob content, read-only, no working-tree read involved"
  - claim: runnable-wrapper-authored-uniquely-named-py-compiled-and-lint-clean
    state: SHIPPED
    commit: "2f84faea3f98827e971cf747539c61b2edc3f344"
    check: "Authored projects/zero-employee/review-packets/runtime-principal-definition-test1-retirement-v1/retire-test1-wrapper-v1.py (715 lines, sha256 c528b8850d893dcb1561186363cd5bb6ab7f9828a75b5b7fbb28f72175583064), drafted in a private scratchpad area first per standing discipline, then copied byte-identical (digest re-verified equal) into the sow_repo only after confirming the shared worktree was clean before and after the copy. Verified this round: `python3 -m py_compile` exits 0 (the authoring stream's standing ceiling -- no pytest, no behavioral execution, of the wrapper itself); `ruff format --check` and `ruff check` both pass clean (two findings from an earlier draft -- an unused `shutil` import and an unused `head` local -- were fixed and re-verified, not left for a reviewer to find); a stray docstring reference to a non-existent symbol (LIVE_ACT_REQUIRES_FLAG, an artifact of drafting before the final flag name was settled) was found and corrected via an anchored, count-checked replace, then re-verified with py_compile and ruff again. NOT executed in any mode by this stream -- neither --mode fixture nor --mode live -- consistent with the standing no-execution ceiling; Root running --mode fixture in isolated CI is the outstanding step this filing hands off, named explicitly in restaufwand."
    gate: "python3 -m py_compile (exit 0), ruff format --check (exit 0 after one reformat), ruff check (exit 0 after two fixes), all run this round in the private scratchpad area, then re-run identically against the byte-identical copy landed in the sow_repo"
  - claim: wrapper-carries-all-five-sow-69-properties-plus-the-two-new-mandatory-gates-plus-pin-execution
    state: FINDING
    commit: "2f84faea3f98827e971cf747539c61b2edc3f344"
    check: "Read back the finished wrapper source in full this round and confirm each required property has a corresponding, named function or gate, not merely a comment claiming it exists: (1) captured preimage -- capture_preimage() reads test-1.json's semantic fields (not a frozen byte hash, since a legitimate heartbeat may have advanced the row since any earlier capture), principal-authority.json's digest and decider_instance_id, and enumerates the whole relay-root ledger via enumerate_tree(). (2) whole-touched-surface check -- diff_after() enumerates the FULL relay-root tree before/after, not only the two named files. (3) refusal on unexpected pre-state -- capture_preimage() raises WrapperRefusal if test-1's instance_id/seat_type/status/write_authority fields do not match the reviewed expectation, or if principal-authority.json's decider_instance_id is not exactly 'p-second' (and hard-refuses if it were ever 'test-1' itself, which would invalidate the whole packet's safety argument about _commit_decider_lifecycle_if_current). (4) double-run handling -- check_double_run() refuses a second retirement by default once status is already 'retired', requiring an explicit --allow-rerun flag, tagging the resulting report rerun=true. (5) truthful partial-failure handling -- classify_act_result() distinguishes retire()'s own 'but provisioning teardown failed' wrapping text (proof stage 1's row write already committed under the lock) from an unrecognized failure shape, and diff_after() is run regardless of which branch fired, establishing ground truth rather than assuming one from the exception alone. PLUS the two new mandatory gates: capture_preimage() calls provisioning_mod.receipt_dir() (the pinned, digest-verified copy, not an ambient import) and hard-refuses if a test-1 receipt directory exists, with explicit text that this is amendment-and-review territory, never capture-then-rollback under this wrapper. diff_after() partitions every non-test-1/non-principal-authority changed path through _is_live_allowed_volatile() in live mode only (messages/**, principal.lock, and any OTHER instance's own row) -- these are logged as observed_not_attributed, never claimed as caused BY or ruled out AS CAUSED BY this operation; fixture mode treats any such path as a hard failure since an isolated replica has no legitimate concurrent writer. PLUS pin-execution: extract_and_verify_pin() extracts relay.py and provisioning.py from the pinned commit via git cat-file blob, verifies each against a frozen sha256 constant, and refuses before anything else runs on a mismatch; load_pinned_modules() loads ONLY those digest-verified extracted files via importlib, under a synthetic module name, never touching whatever is on ambient sys.path; run_act() invokes retire() in a child subprocess whose environment dict is built from exactly two keys (PATH, ZEO_RELAY_ROOT) rather than via env=None, which would inherit and could leak an ambient ZEO_RELAY_ROOT back in."
    gate: "n/a -- direct source read of the finished, py_compiled, lint-clean wrapper's full body, this round, no code executed"
  - claim: commit-decider-lifecycle-branch-re-verified-against-pinned-blob-not-carried-forward-from-an-earlier-round
    state: FINDING
    commit: none
    check: "Re-read retire()'s exact pinned body (lines 2392-2431) and _commit_decider_lifecycle_if_current()'s exact pinned body (lines 2344-2391) this round, from the pinned blob, not from an earlier round's paraphrase of them. Confirmed: retire() calls is_decider = _commit_decider_lifecycle_if_current(corpus, instance_id, 'retired', 'retire') FIRST; _commit_decider_lifecycle_if_current loads principal-authority.json and returns False, WITHOUT WRITING ANYTHING, when record['decider_instance_id'] != instance_id. Since principal-authority.json's decider_instance_id is 'p-second' and TARGET_INSTANCE_ID is 'test-1', is_decider is False for this packet's case, so retire()'s ELSE branch runs: save_instance(corpus, inst) UNGUARDED -- any exception propagates normally, never swallowed. (retire()'s OTHER branch, taken only when is_decider is True, wraps save_instance in a try/except that swallows failures as best-effort -- inapplicable here specifically because test-1 is confirmed, by the preimage check, to never be the current decider; the wrapper hard-refuses if that ever stopped being true, per the prior claim's refusal-gate #3.) This also reconfirms, precisely rather than by assumption, why principal-authority.json is expected to stay byte-identical through this specific packet's ACT: _commit_decider_lifecycle_if_current never reaches its own _save_principal_authority_record call on the non-decider path."
    gate: "sed -n on the pinned blob's exact line ranges for retire() and _commit_decider_lifecycle_if_current(), run this round, read-only"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-70 — a runnable wrapper, authored; the containment argument, corrected to enumeration-of-callers (supersedes SOW-69)

## 0. What changed from SOW-69

Two things, both responding to Principal VERDICT `msg_3e0c8c77`:

1. **The wrapper now exists as a file**, not a description of one:
   `projects/zero-employee/review-packets/runtime-principal-definition-test1-retirement-v1/retire-test1-wrapper-v1.py`
   (715 lines, sha256 `c528b8850d893dcb1561186363cd5bb6ab7f9828a75b5b7fbb28f72175583064`).
   It is `py_compile`-clean and `ruff`-clean. It has **not been executed** by
   this stream, in either mode — that ceiling is unchanged. Root may run its
   `--mode fixture` path in isolated CI under the already-standing
   verification authorization; that run's real output is still outstanding
   and is named in `restaufwand`.
2. **The containment argument is corrected.** SOW-69 said the unknown-origin
   staged hunk was safe because it was "confined to `resolve()` starting
   line 2545, strictly after every function this packet depends on." That
   reasoning does not support its own conclusion — Python resolves names at
   call time, not definition time, so a function's position in the file says
   nothing about who can call it. The correct argument, independently
   re-derived this round against the **pinned blob itself** (ledger claim
   1): containment holds because **enumerating every genuine call site** of
   module-level `resolve()` in the pinned commit finds exactly one —
   `should_spawn` at line 2567 — and `retire`, `register`,
   `promote_principal_authority`, and `save_instance` call it nowhere in
   their bodies. Separately, the wrapper makes this argument unnecessary in
   practice: it never reads the working tree at all (§2 below), so the
   dirty staged hunk cannot reach it regardless of which functions call
   what.

## 1. The wrapper

`retire-test1-wrapper-v1.py` implements, as actual code rather than
prose, every property required across both verdicts:

- **Exact live configuration**: the pinned commit, the two pinned files'
  frozen sha256 digests, the real managed ledger path, and the
  provisioning-corpus candidates are all module-level constants, not CLI
  arguments — an executor supplies no path/pin/environment decision for
  `--mode live` at all, which is the entire point: the precedence defect
  is exploitable exactly through executor discretion, so this wrapper
  removes it.
- **A separate fixture mode**: `--mode fixture` requires
  `--fixture-relay-root`/`--fixture-provisioning-corpus` explicitly, and
  refuses outright if either resolves under the real managed ledger. It
  exercises the identical `ZEO_RELAY_ROOT`-driven mechanism `--mode live`
  will use (not a different corpus-fallback code path), so a fixture run
  is a genuine rehearsal of the live mechanism, not a different one.
- **Expected-before refusal**: semantic field checks on `test-1.json`
  (not a frozen byte hash — see §3), a digest and `decider_instance_id`
  check on `principal-authority.json`, and a **mandatory, hard-refusing**
  check that no `test-1` provisioning receipt directory exists — a
  discovered one refuses immediately, with no capture-then-rollback path
  in this wrapper at all, per the verdict's explicit instruction.
- **Double-run handling**: a second retirement is refused by default once
  `status` is already `"retired"`, requiring an explicit `--allow-rerun`
  acknowledgment and tagging the report accordingly.
- **Truthful partial-failure handling**: `retire()`'s own
  `"but provisioning teardown failed"` exception text is recognized as
  proof stage 1 already committed; the whole-tree AFTER diff runs
  regardless of which failure shape fired, so the true resulting state is
  established rather than inferred from the exception alone.
- **Executing from the pin**: `relay.py` and `provisioning.py` are
  extracted from the pinned commit via `git cat-file blob`, digest-checked
  against frozen constants, and loaded via `importlib` under a synthetic
  module name — the dirty work_worktree is never read by this script for
  any purpose.
- **The live-mode volatile-path allowlist**: `diff_after()` partitions any
  changed path beyond `test-1.json`/`principal-authority.json`, in live
  mode only, into `messages/**`, `principal.lock`, and other instances'
  own rows — these are recorded as *observed, not attributed*, never
  claimed as caused by (or ruled out as caused by) this operation from a
  single bounded snapshot. Fixture mode has no such allowance: an isolated
  replica has no legitimate concurrent writer, so any other change there
  is a hard failure.

## 2. What this filing does not do

It does not execute the wrapper. It does not grant `--mode live` any new
authorization — that flag exists and is checked, but passing it grants
nothing beyond what this SOW's own holds already forbid. It does not
touch the work_worktree's staged `relay.py` hunk or the untracked `zeo`
entry, both preserved exactly as found. It does not reopen Packet 2,
which stays held for the reasons already on record.

## 3. One refinement worth naming explicitly

The verdict's "don't treat a live system's legitimate motion as a defect"
principle (constraint 2) is applied in the wrapper to more than the
neighboring instance rows it was stated against: `test-1.json`'s own
*expected-before* check is semantic (`status`, `write_authority`,
`seat_type`, `instance_id` match), not a frozen byte-identical hash,
specifically because `test-1`'s own heartbeat may have legitimately
advanced between any earlier round's preimage capture and the moment the
wrapper actually runs. Generalizing the principle to the target row
itself, not only to its neighbors, avoids manufacturing a false refusal
against `test-1`'s own ordinary liveness the same way a whole-tree
byte-identity AFTER check would have manufactured a false positive
against the ledger's neighbors.

## 4. Holds, unchanged

No execution of `--mode live`, no `register()`/`retire()`/
`promote_principal_authority()` call outside the wrapper's own,
unexecuted source, no `zeo relay`/`zeo seat` CLI invocation, no registry
file write, by this stream, under any disposition of this SOW. Packet 2
stays held. The staged `relay.py` hunk and untracked `zeo` entry in the
work_worktree remain exactly as found, untouched.
