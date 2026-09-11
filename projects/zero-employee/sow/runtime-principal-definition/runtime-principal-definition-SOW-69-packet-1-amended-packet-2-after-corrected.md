---
sow: runtime-principal-definition
n: 69
schema_rev: 17
project: zero-employee
genre: sow
status: RULING-REQUESTED
lifecycle: DESIGN-MEMO
created: '2026-09-11'
updated: '2026-09-11'
done_when: "A clearance decision on amended Packet 1 (accept/further-amend/refuse) is recorded, citable by path. Packet 2 is NOT up for a clearance decision this round -- it stays HELD/incomplete per the verdict, restated, not resubmitted. Neither packet is executed by this stream regardless of any ruling."
restaufwand: "If Packet 1 clears: the disposable-replica proof run itself (designed below, not yet executed by this stream -- no new execution authorization was granted by the returning verdict) must actually be performed and its real diff output attached before the real retire() call, by whichever seat holds execution clearance. If Packet 1 is further amended: address the specific defect named. Packet 2 stays fully open: genuine native binding values, a reviewed authority level, and a real-wrapper isolated-CI re-run all remain outstanding before it is resubmitted for its own clearance decision. No register(), no promote_principal_authority(), no retire(), no zeo relay/zeo seat CLI invocation, no registry file write, by this stream, under any disposition of this SOW."
binds: [operator-runtime-restoration]
resolved_by: "n/a -- amending one held proposal and correcting one open finding; not itself resolving either packet"
supersedes: runtime-principal-definition-SOW-68-two-separately-checkable-recovery-packets.md
requested_by: "Master zeoruntime-master-g5, relaying the Principal VERDICT msg_480c6018 (bound to commit 6cd37e22): Packet 1 returned for amendment, Packet 2 held incomplete. Three direct source contradictions named, one of which Master states it ratified without reading the function -- Master's own words: ratification by a reader who trusts you is not verification. (1) relay_root()'s ZEO_RELAY_ROOT precedence applies to direct library calls too, not only the CLI, and the env-absent fallback (corpus/executions/relay) is an architecturally different tree from the managed ledger, not an alternate path to it -- required fix: pin an exact reviewed source/executable, the exact corpus AND ledger, and an explicit verified child environment selecting that same ledger, then prove it on a disposable replica through that exact wrapper before any real execution. (2) Packet 2's AFTER-3 claim that p-second's own instance row is untouched is false -- promote_principal_authority() deliberately sets prior.write_authority='none' and prior.last_heartbeat=now on the superseded instance's own row inside the supersedes_instance_id-is-not-None branch; the canonical bootstrap history is preserved, the prior instance's projection row is deliberately updated, these are different artifacts -- required fix: state the correct expected change, and reframe byte-preservation as a separate preimage-capture step, never an AFTER condition. (3) Packet 1's no-other-file-is-touched claim is unproven because retire() calls provisioning.retire_instance(), which can roll back provisioning receipts in APPLIED/APPLYING/ROLLBACK_INCOMPLETE state -- required: inspect the exact corpus receipt path for test-1 before promising no extra effects; do not predict exact serialization bytes from counting source assignments, compare actual pinned-wrapper output against a disposable replica instead. Assignment: amend Packet 1 into a concrete finite operation carrying five properties -- a captured preimage, a whole-touched-surface check, refusal on unexpected pre-state, double-run behaviour, truthful partial-failure handling. Keep Packet 2 separate and held until genuine native binding values and a reviewed authority level exist; re-run the real wrapper in isolated CI before any live-clearance request; no native-state write is authorized by this return. Closing affirmation, unchanged: the separately-checkable structure and the no-shared-precondition finding both stand and were useful -- this is a correction to the packets' contents, not to their shape."
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 795da97eb59692c7a084433509831ea22287db26
last_head_work_repo: 91f1090e5bddc78a906ff9d21090fe3158acb9ac
issue_first: true
ledger:
  - claim: root-precedence-defect-confirmed-for-direct-library-calls-not-cli-only
    state: FINDING
    commit: none
    check: "Re-read relay_root(corpus) (relay.py:191-208) this round in full: if ZEO_RELAY_ROOT is set it is validated (absolute, resolve()==itself, is_dir, owned by euid, mode&0o077==0) and returned UNCONDITIONALLY -- the corpus argument is never consulted when the env var is present, regardless of caller. Every relay entry point (register, retire, promote_principal_authority, bootstrap_principal_authority) reaches instances_dir/principal-authority path exclusively through this function, confirmed by grep for relay_root( across relay.py finding no bypass. If ZEO_RELAY_ROOT is ABSENT, the fallback is Path(corpus)/'executions'/'relay' -- confirmed structurally distinct from the real managed ledger at .../projects/zeoruntime/relay/ (different parent, different name), not an alternate route to the same tree. This closes the false premise in SOW-68: passing an explicit corpus to a direct Python call does not escape the env precedence, and an env-absent run does not silently degrade to the same ledger -- it silently targets a DIFFERENT one."
    gate: "n/a -- direct source read of relay_root()'s full body plus a whole-file grep for other call sites, no code executed"
  - claim: exact-source-commit-pinned-relay-py-91f1090e-four-reviewed-functions-confirmed-unaffected-by-staged-diff
    state: FINDING
    commit: "zero-employee@91f1090e5bddc78a906ff9d21090fe3158acb9ac"
    check: "cd /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2 && git status --short shows relay.py still modified in the index (the SOW-65/66 UNKNOWN-ORIGIN staged content, unchanged, not touched by this stream) plus an untracked 'zeo' entry, neither investigated further per standing instruction. git diff HEAD -- src/zero_employee/relay.py shows exactly ONE hunk, @@ -2545,6 +2545,68 @@ inside/after resolve() (line 2545 onward) -- strictly after retire() (2392), register() (1015-1458), relay_root() (191-208), and promote_principal_authority() (1768-~2040+). All four functions this packet reasons about are therefore BYTE-IDENTICAL between the committed HEAD 91f1090e5bddc78a906ff9d21090fe3158acb9ac and the current dirty working tree -- this commit is the exact reviewed source pinned for both packets, not the ambient dirty tree."
    gate: "git status --short and git diff HEAD -- src/zero_employee/relay.py, run this round in the work_worktree, read-only"
  - claim: test-1-provisioning-receipt-search-exhaustive-within-stated-scope-none-found
    state: FINDING
    commit: none
    check: "provisioning.py's receipt_dir(root, instance_id) (line 80) resolves to root.resolve()/'.zeo'/'provisioning'/'receipts'/instance_id, using the corpus/root argument DIRECTLY -- confirmed to bypass relay_root()/ZEO_RELAY_ROOT entirely, meaning the relay-registry half and the provisioning-receipt half of one retire() call can resolve under DIFFERENT roots if ZEO_RELAY_ROOT is set. Bounded host-wide search this round: find /Users/rodbot/.local/share/zeo/runtime-operating-20260909 -type d -iname test-1 -> no match. find ... -type f -iname '*test-1*' -> only the already-known relay/instances/test-1.json. find ... -maxdepth 6 -path '*/.zeo/provisioning/receipts*' -> exactly one such directory on the whole host, at workspaces/master-zeoruntime-repo1/.zeo/provisioning/receipts/, containing only a dryrun-principal subdirectory (a different instance), no test-1 subdirectory. find on projects/zeoruntime -maxdepth 3 -iname '.zeo*' -> no .zeo directory at all under that corpus candidate. Stated precisely, not overclaimed: this is a bounded search under the paths this stream can read on this host, not a proof that no corpus anywhere could hold a test-1 receipt -- but under every corpus candidate this stream has identified (the real managed ledger's parent, and the sow_repo worktree, the only other place any receipts directory exists at all), no test-1 receipt exists. provisioning.retire_instance() returns [] immediately (folder.is_dir() is False) under any of these candidates, meaning the provisioning-teardown call-out is very likely a true no-op for test-1 specifically -- but Packet 1's ACT below still requires a live re-check of this exact path immediately before executing, per the refusal-on-unexpected-pre-state property, rather than resting on this round's search alone."
    gate: "four bounded find commands against /Users/rodbot/.local/share/zeo/runtime-operating-20260909, run this round, read-only, output pasted above"
  - claim: save-instance-atomicity-confirmed-write-then-rename-no-partial-write-possible
    state: FINDING
    commit: none
    check: "save_instance(corpus, instance) (relay.py:323) calls _atomic_write(path, dump_canonical(instance)) (def at line 223): writes to a sibling tempfile, flushes, fsyncs the file descriptor, then os.replace(tmp_name, path) -- an atomic rename. On ANY exception before os.replace() returns, the tempfile is unlinked and the exception re-raised; the target path is never opened for writing directly and is never left truncated or half-written. This grounds the truthful partial-failure property in Packet 1 below: a raised exception from retire()'s own save_instance() call means test-1.json is either fully updated to the new status/last_heartbeat values, or completely unchanged -- never a corrupted intermediate state."
    gate: "n/a -- direct source read of save_instance and _atomic_write's full bodies, no code executed"
  - claim: promote-principal-authority-prior-row-mutation-confirmed-and-distinguished-from-canonical-history-per-verdict
    state: FINDING
    commit: none
    check: "Re-read promote_principal_authority() (relay.py:1768) around lines 1990-2040 this round: inside `if supersedes_instance_id is not None and write_authority != 'none':`, the function loads the prior instance's row (_load_instance_raw), sets prior.write_authority='none' and prior.last_heartbeat=now, and calls save_instance(corpus, prior) -- a deliberate, intended mutation, with its own exception path raising RelayError describing the row as stale-until-explicitly-repaired if this save fails after the canonical record has already committed. This is DIFFERENT from principal-authority.json's history[] array, which is append-only and is never rewritten by this function for any prior entry -- confirmed by the earlier round's byte-identical-history-entry check. The verdict's correction is accepted as accurate: Packet 2's prior AFTER-3 ('p-second's own instance row is untouched') was false and is corrected below, not merely softened."
    gate: "sed -n on promote_principal_authority()'s full body around lines 1990-2040, run this round, read-only"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** RULING-REQUESTED

# runtime-principal-definition SOW-69 — Packet 1 amended into a concrete finite operation, Packet 2's AFTER-3 corrected (supersedes SOW-68)

## 0. What this filing is and is not

This is a **correction to SOW-68's contents, not to its shape** -- the
verdict said so explicitly and this filing agrees. Packet 1 below is a
full replacement of SOW-68's Packet 1, carrying five properties the
verdict named as missing. Packet 2 below is SOW-68's Packet 2 with
exactly one correction (its AFTER-3 condition) and one reframe (preimage
capture moved out of AFTER and into BEFORE) -- it is **not** being
resubmitted for clearance this round; it stays HELD, exactly as the
verdict left it, pending genuine native binding values and a reviewed
authority level that do not exist yet. Nothing below authorizes any
execution: no `register()`, no `retire()`, no `promote_principal_authority()`,
no `zeo relay`/`zeo seat` CLI invocation, no registry file write, by this
stream, regardless of how either packet is eventually decided.

## 1. Packet 1, amended: `test-1` retirement as a concrete finite operation

### 1a. Exact reviewed source (closing contradiction 1 and part of contradiction 3)

Pinned to `zero-employee@91f1090e5bddc78a906ff9d21090fe3158acb9ac` --
confirmed this round (ledger claim 2 above) that `retire()`, `register()`,
`relay_root()`, and `promote_principal_authority()` are byte-identical
between this commit and the work_worktree's current dirty state; the
work_worktree's own uncommitted, UNKNOWN-ORIGIN staged diff to `relay.py`
(SOW-65/66, still unresolved, still untouched) lands entirely inside/after
`resolve()` at line 2545 and does not reach any function this packet
depends on. **The wrapper that executes this packet must run from a
checkout of this exact commit, not from the shared work_worktree's dirty
state**, so that an unrelated, unexplained staging event cannot become
part of what actually runs.

### 1b. Exact corpus, ledger, and child environment (closing contradiction 1)

`relay_root()` prefers `ZEO_RELAY_ROOT` unconditionally over any passed
`corpus`, for CLI and direct library calls alike; if the env var is
absent the fallback lands on `corpus/executions/relay`, a structurally
different tree from the real managed ledger. Therefore the executor must,
**before invoking anything**:

1. Identify the exact absolute path of the real managed ledger this
   packet's BEFORE state was read from:
   `/Users/rodbot/.local/share/zeo/runtime-operating-20260909/projects/zeoruntime/relay/`.
2. Set `ZEO_RELAY_ROOT` in an **explicitly constructed child environment**
   (never the ambient/inherited environment) to a value that, when passed
   through `relay_root()`'s own validation (absolute, `resolve()` idempotent,
   `is_dir()`, owned by the executing euid, mode & 0o077 == 0), resolves to
   that exact ledger -- verified by calling `relay_root()` itself in a
   throwaway interpreter against the constructed environment and diffing
   its return value against the expected path, not by inspection alone.
3. Confirm the `corpus` argument passed to `retire()` is the value whose
   `.zeo/provisioning/receipts/` subtree is the one this packet's
   preimage (1c below) was captured against -- so the relay-registry half
   and the provisioning-receipt half of the call are verified to agree,
   closing the split-root hazard named in ledger claim 3.

No value is filled in as a placeholder here; the executor supplies and
verifies these independently, per the standing "blanks over placeholders"
discipline this verdict itself praised in SOW-68.

### 1c. Captured preimage (property 1 of 5)

- `instances/test-1.json`: full bytes captured, sha256
  `c6a85b5f504092e5a178eabe831f84e9c663f6f0e1912e1135698ea753764d11`
  (re-verified fresh in SOW-68's round; must be re-verified ONE MORE TIME
  immediately before the real ACT, per 1e below, since time has passed).
- `principal-authority.json`: full bytes captured, sha256
  `21c21209ad5a83a66ea558d354fbaeeab73405b5cb17ec1c3f50c267bc9f50db` --
  captured even though `test-1` is not a decider and this file is not
  expected to change, so the AFTER check can PROVE non-change rather than
  assume it.
- Provisioning receipt surface: this round's bounded search (ledger claim
  3) found no `.zeo/provisioning/receipts/test-1/` directory under any
  corpus candidate identified so far. This absence is itself part of the
  preimage -- recorded as "searched `<paths above>`, found no such
  directory," not silently assumed. **If, at execution time and under the
  verified corpus (1b.3), such a directory is found to exist after all,
  its full contents and each file's digest must be captured before
  proceeding, and the ACT must not run until that capture is done.**

### 1d. Disposable-replica proof (closing contradiction 1's "prove it" requirement and contradiction 3's serialization concern)

Before any real invocation, whoever holds execution clearance must:

1. Copy the entire relevant tree -- the managed ledger's `relay/`
   directory (all of `instances/`, `principal-authority.json`,
   `principal.lock`, `messages/`) and the corpus's `.zeo/provisioning/`
   tree, if any -- to a temporary, disposable location.
2. Point the constructed child environment's `ZEO_RELAY_ROOT` and the
   `corpus` argument at the replica, verified the same way as 1b.
3. Run the exact same call, `relay.retire(corpus=<replica-corpus>,
   instance_id="test-1")`, against the pinned commit (1a), against the
   replica only.
4. Diff **every file** under the replica's relay root and provisioning
   tree, before vs. after -- not only `test-1.json` and
   `principal-authority.json` -- to catch any file this packet did not
   anticipate touching at all (the whole-touched-surface property, 1f).
5. Confirm the actual diff is limited to `test-1.json`'s `status` and
   `last_heartbeat` fields, byte-for-byte, including catching any
   serialization surprise (added/reordered/default-valued fields) by
   observation of real output rather than by predicting it from counting
   source assignments -- directly answering the verdict's methodological
   point.

**This stream is not executing this replica run itself** -- no new
execution authorization was granted by the returning verdict, and the
standing no-execution ceiling on this stream is unchanged. This is the
step's design, handed to whoever holds clearance to run it, to be
performed and its real output attached before the real call.

### 1e. Refusal on unexpected pre-state (property 3 of 5)

Immediately before the real (non-replica) call, re-read `test-1.json`'s
live bytes and digest one more time. If the digest does not exactly match
`c6a85b5f...` (1c), **refuse to proceed** -- someone else may have
changed the row's meaning since this packet was reviewed, and retiring an
unreviewed state defeats the point of a reviewed packet. Likewise, if the
provisioning-receipt search under the verified corpus (1b.3) finds a
`test-1` receipt directory that was not present in 1c's capture, refuse
and re-capture rather than proceeding on a stale preimage.

### 1f. Whole-touched-surface check (property 2 of 5)

The AFTER state is verified by enumerating **every file** under the real
managed ledger's `relay/` tree and the corpus's `.zeo/provisioning/`
tree (the same enumeration used in the replica run, 1d.4) and asserting
the only bytes that changed anywhere are `test-1.json`'s `status` field
(to `"retired"`) and `last_heartbeat` field (to a fresh timestamp).
`principal-authority.json`'s digest must still equal
`21c21209...` exactly. If a provisioning receipt directory for `test-1`
existed and was rolled back, its resulting state must be enumerated and
attached, never silently omitted because it was "expected."

### 1g. Double-run behaviour (property 4 of 5)

`retire()` does not check whether the row is already retired before
acting -- it unconditionally sets `status='retired'` and a fresh
`last_heartbeat=utcnow()`. A second call is therefore **idempotent with
respect to `status`** (repeated calls leave it `"retired"`, no corruption,
no different final state) but **not idempotent with respect to
`last_heartbeat`** (each call overwrites it with a new timestamp). A
double-run is safe from a correctness standpoint but makes "time of
retirement" ambiguous if the field is later relied on for that purpose.
The authorized execution is exactly ONE real call; the packet's own AFTER
checks (1f) are run and recorded immediately following that one call, and
any retry is treated as a new, separately-logged event, not a free
verification re-run.

### 1h. Truthful partial-failure handling (property 5 of 5)

`retire()`'s structure has two stages with different failure semantics,
confirmed by reading the full body plus `_atomic_write`'s guarantee
(ledger claim 4):

- **Stage 1, under `_principal_authority_lock`**: loads the instance,
  no-ops the decider-lifecycle check (test-1 is `seat_type: "stream"`,
  never a decider), sets `status`/`last_heartbeat`, calls
  `save_instance()`. `save_instance()` writes to a sibling tempfile,
  fsyncs, then does an atomic `os.replace()`. Any exception here means
  `test-1.json` is **either fully updated or completely unchanged** --
  never partially written -- and the exception propagates directly,
  uncaught by `retire()` itself.
- **Stage 2, after the lock releases**: `provisioning_mod.retire_instance()`
  is called in its own try/except, and any exception it raises is
  re-wrapped as `RelayError(f"retired {instance_id!r}, but provisioning
  teardown failed: {exc}")`. Because this try/except wraps *only* the
  stage-2 call, and stage 2 runs strictly after stage 1's lock block has
  already completed, **this specific error message is proof that stage 1
  already succeeded** -- a caller seeing exactly this wording knows the
  row-level retirement committed and only the provisioning teardown
  failed. A refused or exception-raising `retire()` call is therefore
  **not automatically evidence that nothing was written** -- the exact
  exception text must be read to know which stage failed, and the AFTER
  check (1f) must be run regardless of which exception fired, to
  establish the true resulting state rather than assume one from the
  exception alone.

## 2. Packet 2: AFTER-3 corrected, preimage reframed, still HELD

Packet 2 (native Principal promotion) is **not** being resubmitted for a
clearance decision in this filing. It remains exactly where the verdict
left it: held, incomplete, pending genuine native binding values and a
reviewed authority level that do not exist yet, and a real-wrapper
isolated-CI re-run before any live-clearance request. The only change
here is correcting the one false claim and separating preimage capture
from the AFTER condition, so the held packet's text is no longer wrong
while it waits.

**Corrected AFTER-3** (replaces SOW-68's "p-second's own instance row is
untouched," which was false): `promote_principal_authority()`, when
`supersedes_instance_id` names `p-second` and `p-second`'s current
`write_authority != "none"`, **deliberately sets `p-second`'s own
instance row** (`instances/p-second.json`) to `write_authority = "none"`
and `last_heartbeat = <the promotion's own timestamp>`, then saves it.
This is the correct, expected, intended AFTER condition for that row --
not an untouched byte-identical file. Separately and distinctly,
`principal-authority.json`'s `history[]` array is append-only: the prior
bootstrap history entry already present there is expected to remain
byte-identical, and a NEW entry is expected to be appended for the
promotion itself -- this is the canonical-history claim that IS still an
AFTER condition, unlike the row.

**Preimage, not AFTER**: capturing `p-second`'s row bytes/digest **before**
any promotion call is a BEFORE-state evidence-capture step, kept for
audit and rollback reference. It is never restated as an AFTER condition,
because `promote_principal_authority()` correctly and deliberately changes
that row -- an AFTER check demanding byte-identity there would fail every
real run and manufacture a false "corruption" conclusion, exactly the
failure mode the verdict warned against.

No other part of Packet 2 -- its refusal to fill in concrete values, its
native/external Principal scoping, its dependence on `register()`'s real
`thread_id` parameter -- is changed by this filing.

## 3. Holds, unchanged

No execution, no `register()`, no `retire()`, no `promote_principal_authority()`,
no `zeo relay`/`zeo seat` CLI invocation, no registry file write, by this
stream, under any disposition of this SOW. The disposable-replica proof
(1d) is designed here, not performed here. Packet 2 stays held. This
filing asks for a clearance decision on amended Packet 1 only.
