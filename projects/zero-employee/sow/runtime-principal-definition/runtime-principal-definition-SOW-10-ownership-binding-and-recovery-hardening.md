---
sow: runtime-principal-definition
n: 10
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
resolved_by: "ruling: RULING-440"
supersedes: runtime-principal-definition-SOW-9-ruling-440-single-canonical-authority-record.md
requested_by: "Master zeoruntime-master-g5, relaying a long live-review chain from Principal against the 303f5680 commit and this session's own in-progress edits: msg_dec5718a (ownership-binding immutability finding), msg_5d763e77 (five gaps in Obligation A/B/C/D and bootstrap ordering), msg_25ec871a (real full-gate run, four Python failures), msg_96c18945 (real-process bootstrap/promotion proof, plus a retired-seat resurrection race found by ordinary scheduling), msg_141fc614 (fabricated-liveness regression in the first recovery redesign, and reader disagreement between load_instance and list_instances/resolve), and msg_fbd4310c (RULING-440 Amendment 5: a swallowed canonical lifecycle-commit failure reopening the same resurrection a third way)"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 7bb24f4a2523a8c3d3213f83c90738bc012be10b
last_head_work_repo: 8e566795b75ad9d41c6599a834f2a6e19c731dac
issue_first: true
ledger:
  - claim: ownership-binding-immutable-via-register-checked-against-record-not-just-row
    state: SHIPPED
    commit: zero-employee@e62ba06b367c0c4deedcca19a627cce84e0e240c
    check: "grep -n 'immutable via register' src/zero_employee/relay.py -> one raise site in register(); grep -c 'def test_principal_register_refuses_changed_\\|def test_principal_register_same_binding_refresh_is_accepted' tests/test_relay.py -> 4 (thread, runtime, conversation_id, same-binding-refresh); python3 -m py_compile src/zero_employee/relay.py tests/test_relay.py -> exits 0"
    gate: "syntax-only on this host (RULING-435); behavioural proof is the four new isolated tests plus the redirect test below, for the isolated worker to run"
  - claim: redirect-of-already-granted-authority-refused-even-when-row-is-missing
    state: SHIPPED
    commit: zero-employee@e62ba06b367c0c4deedcca19a627cce84e0e240c
    check: "test_principal_register_rejects_redirect_of_approved_binding_when_row_missing simulates the crash window (save_instance patched to fail during bootstrap), then asserts two mismatched register() calls (different runtime; matching runtime but different thread_id) both raise 'immutable via register', and a matching call succeeds and shows the TRUE granted authority, not a fresh-instance default"
    gate: "same as above"
  - claim: load_instance-and-list_instances-are-the-effective-public-readers-everywhere-raw-accessors-distinctly-named
    state: SHIPPED
    commit: zero-employee@e62ba06b367c0c4deedcca19a627cce84e0e240c
    check: "grep -n '^def _load_instance_raw\\|^def _list_instances_raw\\|^def load_instance\\|^def list_instances' src/zero_employee/relay.py shows the raw pair distinctly named with leading underscore and a _raw suffix, and the public pair projecting by default; grep -c '_load_instance_raw(corpus\\|_list_instances_raw(corpus' src/zero_employee/relay.py shows every internal call site inside register()/bootstrap/promote/resolve/status_payload/send/receive deliberately uses the raw accessor where projection would be redundant or premature, never by omission"
    gate: "syntax-only on this host; the enumerated-consumer list is in the SOW body below, produced once and not re-asked for"
  - claim: legacy-evidence-detection-covers-authority-bearing-instance-rows-not-only-the-three-marker-filenames
    state: SHIPPED
    commit: zero-employee@e62ba06b367c0c4deedcca19a627cce84e0e240c
    check: "grep -n '_list_instances_raw(corpus)' src/zero_employee/relay.py | grep _detect_legacy_principal_evidence -A2 shows the row scan flags any principal row with write_authority != 'none', INCLUDING retired rows (no status filter), never a plain standby (write_authority == 'none') as a false positive"
    gate: "syntax-only; test_principal_legacy_marker_evidence_blocks_rather_than_pristine_absence now also asserts register() itself is blocked, not just bootstrap"
  - claim: bootstrap-validates-and-constructs-the-complete-binding-before-the-one-authority-write
    state: SHIPPED
    commit: zero-employee@e62ba06b367c0c4deedcca19a627cce84e0e240c
    check: "grep -n 'inst = SeatInstance(' src/zero_employee/relay.py shows the SeatInstance construction inside bootstrap_principal_authority appears BEFORE 'new_record: dict' and BEFORE _save_principal_authority_record in source order"
    gate: "syntax-only; test_principal_bootstrap_refuses_same_id_overwrite additionally asserts no record file exists after a row-collision refusal"
  - claim: incomplete-binding-after-a-post-commit-projection-failure-replaced-by-deterministic-side-effect-free-reconstruction-not-an-operator-repair-requirement
    state: SHIPPED
    commit: zero-employee@8e566795b75ad9d41c6599a834f2a6e19c731dac
    check: "grep -n '_rebuild_decider_instance_from_record\\|_reconstructed_decider_or_none' src/zero_employee/relay.py shows one rebuild function used by load_instance, list_instances, resolve, and status_payload uniformly; grep -n 'save_instance(corpus, rebuilt)\\|save_instance(corpus, inst)' around the rebuild path confirms NO persisting write happens inside load_instance's self-heal (side-effect-free, per Amendment 5's ordering requirement extended to recovery); the canonical record schema (schema_version 2) carries decider_runtime/decider_runtime_address/decider_conversation_id/decider_repository/decider_worktree/decider_branch/decider_stream/decider_current_sow/decider_base_sha/decider_last_known_status, so reconstruction never has to null real addressing metadata or fabricate a status/heartbeat -- last_heartbeat is honestly None, status comes from decider_last_known_status, never utcnow()/'active'"
    gate: "syntax-only; behavioural proof is test_principal_bootstrap_marker_window_is_structurally_impossible (crash-after-canonical-write + restart), test_principal_retired_decider_row_loss_never_resurrects_it (retired-row-loss, the exact regression this closes), and the two Amendment-5 fault-injection tests below"
  - claim: atomic-write-durable-docstring-and-behavior-no-longer-claim-rollback-for-the-post-replace-dirfsync-failure-window
    state: SHIPPED
    commit: zero-employee@e62ba06b367c0c4deedcca19a627cce84e0e240c
    check: "grep -n 'AMBIGUOUS\\|durability could not be confirmed' src/zero_employee/relay.py shows _atomic_write_durable now tracks a 'replaced' flag and raises a distinct RelayError naming the ambiguous, non-rolled-back state when the parent-directory fsync fails AFTER os.replace() already succeeded, instead of falling into the same generic except-and-unlink-temp path used for a pre-replace failure"
    gate: "syntax-only on this host; no test kills the process mid-syscall (that requires OS-level fault injection this stream cannot run under RULING-435), so this claim is bounded to the docstring/code-path honesty, not a behavioural proof of the crash itself -- flagged for the isolated worker or Principal's own harness, which has already demonstrated real-process fault injection at other boundaries in this file"
  - claim: four-v15-full-gate-python-failures-closed
    state: SHIPPED
    commit: zero-employee@e62ba06b367c0c4deedcca19a627cce84e0e240c
    check: "FAILURE 1 (legacy evidence not blocking register()): closed by register()'s new record-consulting gate, see the legacy-evidence claim above. FAILURE 2 (bootstrap_refuses_same_id_overwrite asserting the wrong refusal): test isolated to a genuinely row-exists-but-never-bootstrapped fixture so it exercises the row-collision guard by name, not the first-ever guard. FAILURE 3 (bootstrap_refuses_after_retirement_promote_still_works assuming retirement vacates the canonical seat): test corrected to pass supersedes_instance_id explicitly, per the deliberate Obligation-C contract that a retired row never implicitly frees canonical authority. FAILURE 4 (concurrent_promoters fixture never bootstrapping, proving zero winners instead of exactly one): fixture now bootstraps first and both racers supersede the same recorded decider"
    gate: "syntax-only on this host; the real full-gate re-run (RULING-437's isolated worker) is what actually re-proves these, not this stream"
  - claim: heartbeat-retire-mark_faulted-share-the-principal-authority-lock-a-delayed-heartbeat-can-no-longer-resurrect-a-terminal-transition
    state: SHIPPED
    commit: zero-employee@e62ba06b367c0c4deedcca19a627cce84e0e240c
    check: "grep -n 'with _principal_authority_lock(corpus):' src/zero_employee/relay.py shows heartbeat(), retire(), and mark_faulted() each open with the shared lock around their whole read-modify-write, and each checks status freshly INSIDE the lock before writing, refusing to touch an already-retired/faulted row; register()'s own terminal-status refusal extended from retired-only to retired-or-faulted, matching"
    gate: "syntax-only; test_principal_retire_cannot_be_resurrected_by_a_racing_heartbeat is a real threading.Barrier race proving the lock closes the window, for the isolated worker to execute"
  - claim: ruling-440-amendment-5-canonical-lifecycle-fact-commits-before-the-row-and-a-failed-canonical-commit-refuses-explicitly
    state: SHIPPED
    commit: zero-employee@8e566795b75ad9d41c6599a834f2a6e19c731dac
    check: "grep -n '_commit_decider_lifecycle_if_current' src/zero_employee/relay.py shows retire()/mark_faulted() call it BEFORE mutating and saving the row (source order), it is never wrapped in try/except (a failure propagates, un-swallowed), and its bool return value gates whether the SUBSEQUENT row save is best-effort (True -- reconstruction-backed, this instance IS the decider) or must-propagate (False -- no canonical fact backs a non-decider row, unchanged from prior behaviour)"
    gate: "syntax-only; test_principal_retire_refuses_explicitly_when_canonical_lifecycle_commit_fails and test_principal_retire_survives_projection_write_failure_after_canonical_commit are real fault-injection tests (monkeypatching _atomic_write_durable and save_instance respectively) for the isolated worker to run, alongside the existing retired-row-loss test for the third required proof (later row loss)"
  - claim: full-touched-file-set-passes-syntax-and-lint-on-this-host
    state: SHIPPED
    commit: zero-employee@8e566795b75ad9d41c6599a834f2a6e19c731dac
    check: "python3 -m py_compile src/zero_employee/relay.py tests/test_relay.py -> exits 0; uv run ruff format --check src/zero_employee/relay.py tests/test_relay.py -> '2 files already formatted'; uv run ruff check src/zero_employee/relay.py tests/test_relay.py -> 'All checks passed!'"
    gate: "these are the only gates this stream is permitted to run (RULING-435: no pytest, no host test execution, ever). make verify-full / the isolated worker's real run is the actual behavioural gate and has not been executed by this stream for this revision"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# runtime-principal-definition SOW-10 — ownership-binding immutability, five review-round gaps, four v15 gate failures, a real resurrection race, and RULING-440 Amendment 5

## Why this SOW exists

SOW-9 closed RULING-440's architecture (one canonical authority record, one-snapshot reads,
read-boundary validation, legacy-evidence refusal) and was committed at `303f5680`. Everything in
*this* SOW is what Principal's live review found wrong or incomplete in that commit and in this
session's own successive attempts to fix it — six more review rounds, landing in two commits. It is
filed as its own SOW rather than folded into SOW-9 because SOW-9's ledger already describes a
SHIPPED, closed state; this is the next revision of that same chain, per §5's append-don't-revert
naming rule, not an edit to SOW-9.

The six review rounds, in the order they arrived, and what each one forced:

1. **msg_dec5718a** — `register()` checked identity (seat_type) but not the underlying binding
   (runtime/thread/conversation_id). An existing principal instance id could be silently
   re-registered onto a different owner.
2. **msg_5d763e77** — five gaps in the committed `303f5680`: `load_instance`/`list_instances` still
   raw; legacy-evidence detection only checked three filenames, not authority-bearing instance rows;
   `bootstrap_principal_authority` committed the canonical record before validating the
   `SeatInstance`; a post-commit metadata-write failure had no explicit handling; and
   `_save_principal_authority_record`'s docstring claimed a rollback guarantee the post-replace
   dirfsync-failure window does not actually provide.
3. **msg_25ec871a** — a real `make verify-full` run at `f381cb98`: 4 Python failures, one real
   (Obligation B not enforced through `register()`), one a dangerous zero-winners fixture bug
   (`concurrent_promoters` never bootstrapped, so the race it exists to prove was never actually
   run), two contract-adjudication questions this SOW answers explicitly rather than assumes.
4. **msg_96c18945** — real-process proof that bootstrap and promotion each correctly produce exactly
   one winner under concurrency (the strongest evidence in this program's scope), **and** a real
   defect: a paused heartbeat process reading a row before a concurrent retirement, then writing its
   stale in-memory copy back, resurrects a retired deciding seat with ordinary scheduling — no crash,
   no adversary.
5. **msg_141fc614** — the FIRST fix for the crash-recovery gap (msg_5d763e77's fourth point)
   fabricated liveness: it reconstructed a missing decider row as `status="active", last_heartbeat=now`
   unconditionally, which resurrects a *retained retired* decider (Obligation C deliberately keeps a
   retired owner named in the record pending an explicit supersede) the moment its row is lost. The
   same message also found `load_instance` and `list_instances`/`resolve` disagreeing about whether a
   missing decider exists at all.
6. **msg_fbd4310c**, and **RULING-440 Amendment 5** — the SECOND fix (a best-effort, swallowed
   lifecycle note written *after* the row) reopened the identical resurrection a third way: the note
   could silently fail while the row-level retirement still reported success, leaving the canonical
   record's `decider_last_known_status` stale. Amendment 5 states this as doctrine, not a one-off:
   §1's "no authority transition may depend on two or more writes both succeeding" now explicitly
   covers every fact an authority decision or a recovery path depends on, not only the authority
   field itself.

## The consumer enumeration Master asked for three times (Obligation A)

Every call site of `load_instance`/`list_instances` inside `src/zero_employee/relay.py`, and what it
now uses:

| Call site | Function | Accessor used | Why |
|---|---|---|---|
| `register()` existing-row read | `register` | `_load_instance_raw` | Protected by the shared lock; only feeds identity/preserve-across-refresh fields, never a decision |
| `register()` EXCLUSIVE_SEATS peer scan | `register` | `_list_instances_raw` | master/sparring only (principal is never in `EXCLUSIVE_SEATS`); projection is irrelevant here |
| `bootstrap_principal_authority` row-collision check | `bootstrap_principal_authority` | `path.is_file()` (no load at all) | Existence only |
| `promote_principal_authority` promoted/superseded instance reads | `promote_principal_authority` | `_load_instance_raw` (×3) | Only `.seat_type`/`.status`/binding fields read, inside the lock, before the record write |
| `promote_principal_authority` final return | `promote_principal_authority` | `load_instance` (effective) | The caller-facing return value must show the TRUE granted authority |
| `heartbeat` / `retire` / `mark_faulted` | (same names) | `load_instance` (effective) | Effective by default, and each now holds the lock around the whole read-modify-write |
| `resolve()` single-instance branch | `resolve` | `load_instance` (effective) | One record load, no redundant second projection |
| `resolve()` multi-instance branch | `resolve` | `_list_instances_raw` + `_reconstructed_decider_or_none` | Its OWN one-snapshot projection; loading the effective `list_instances` here would double-project and double-read |
| `status_payload()` | `status_payload` | `_list_instances_raw` + `_reconstructed_decider_or_none` | Same one-snapshot reasoning as `resolve()` |
| `send()` / `receive()` existence checks | `send`, `receive` | `_load_instance_raw` | Pure existence/status checks, never authority-relevant |
| `whoami()` | `whoami` | `load_instance` (effective) | The CLI-facing identity surface; must show effective authority |
| Anything outside this file (`cli.py`, etc.) | — | `load_instance`/`list_instances` (effective, unchanged public names) | Zero call-site changes required anywhere outside this file — the public names became safe by default instead of being renamed |

`load_instance`/`list_instances` are now the PUBLIC, effective-by-default readers everywhere,
including for every external caller that was already using those exact names (`cli.py`'s `whoami`
and instance-list surfaces included) — no external call site needed to change. `_load_instance_raw`/
`_list_instances_raw` are the distinctly-named, underscore-prefixed raw accessors, used only at the
handful of internal call sites enumerated above where the raw value is genuinely what is wanted.

## Schema 2: the canonical record now carries the complete approved binding and a lifecycle note

RULING-440 Amendment 1's Obligation C said rows are projections of the canonical record. This session
found that a *missing* row could not be projected onto — it needed to be *rebuilt*, and the record
did not originally carry enough to rebuild it honestly. Schema 2 adds, alongside the existing
`decider_instance_id`/`decider_write_authority`: `decider_runtime`, `decider_runtime_address`,
`decider_conversation_id`, `decider_repository`, `decider_worktree`, `decider_branch`,
`decider_stream`, `decider_current_sow`, `decider_base_sha` (the complete addressing metadata a
`SeatInstance` carries, one-for-one), and `decider_last_known_status` (a lifecycle note, updated by
bootstrap, promote, retire, and mark_faulted whenever the instance they act on is the current
decider). None of these are authority-bearing — `decider_instance_id`/`decider_write_authority`
remain the only two fields a grant decision ever reads. Schema 1 is refused outright as an
unrecognized version; there was no live schema-1 data anywhere to migrate.

Reconstruction (`_rebuild_decider_instance_from_record`) uses only what is recorded: status comes
from `decider_last_known_status`, never a fabricated `"active"`; `last_heartbeat` is honestly `None`
(a value this schema already treats as valid) rather than a fabricated `utcnow()`; `registered_at` is
approximated from the most recent history entry naming that instance, real recorded evidence rather
than invention. It is deliberately **side-effect-free** — no persisting write — so a reader can never
race a concurrent terminal transition and reopen the exact lost-update this session closed for
heartbeat/retire. `list_instances`, `resolve`, and `status_payload` all use the same
`_reconstructed_decider_or_none` helper so every effective reader agrees with `load_instance` about
whether a missing decider exists.

## What is explicitly NOT re-verified here, and why

Every check cited above is `python3 -m py_compile` and `ruff format`/`ruff check`, scoped to exactly
the two touched files — syntax and static lint only. **No pytest, no host test execution, ever**
(RULING-435). The real behavioural gate — `make verify-full`, run by the isolated worker per
RULING-437 — has already caught real defects in earlier revisions of this exact file (msg_25ec871a's
four failures, msg_96c18945's real-process proofs) and is the only thing that can actually run the
threading races, the fault-injection tests, and the full suite this SOW's ledger names. This SOW
claims the code is syntactically sound, internally consistent by inspection, and that every test named
above exists and is structurally correct for what it claims to prove — not that it has been seen to
pass.

## Still open, not addressed in this revision

- The isolated worker's own re-run of `make verify-full` against `8e566795` — not run by this stream.
- Whether `_DECIDER_ADDRESS_FIELDS`/`decider_last_known_status` should also be threaded through a
  migration path if any pre-schema-2 record ever existed in a real (non-test) corpus — believed moot
  (no live data), flagged for Master to confirm rather than assumed.
- Go-side validation (`internal/unattendedbridge/*`) — untouched by this stream, and per this
  session's own observation, other files under that path show as modified in this shared worktree by
  a peer stream; not read, not touched, not claimed here.

## Location and commit record

Work landed in `zero-employee` (work_repo), worktree `master-zeoruntime-repo2`, branch
`master/zeoruntime-repo2`, as two commits: `e62ba06b367c0c4deedcca19a627cce84e0e240c` (ownership-binding
immutability, the five `msg_5d763e77` gaps, the four v15 failures, the heartbeat/retire race fix, and
the first crash-recovery redesign) and `8e566795b75ad9d41c6599a834f2a6e19c731dac` (RULING-440 Amendment
5's canonical-first lifecycle-commit ordering). Neither commit was pushed — local commits only, per
RULING-437; a receipt-gated publisher pushes, this stream never does.
