---
sow: runtime-principal-definition
n: 8
schema_rev: 17
project: zero-employee
genre: sow
status: SHIPPED
lifecycle: SELF-CORRECTION
created: '2026-09-10'
updated: '2026-09-10'
restaufwand: 1
binds: [operator-runtime-restoration]
supersedes: runtime-principal-definition-SOW-7-five-duplicate-authority-defects-closed.md
requested_by: "Master zeoruntime-master-g5, relaying Principal's second review of e30d4a5 (msg_81fa0af7, five relationship/crash-safety defects) and, while this stream was still building the fix, Principal's live read of the uncommitted draft (msg_9e037806) finding the recovery path itself could manufacture a second decider"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 0bea564e4f6a6e49d90e12d330160225260292b1
last_head_work_repo: a3051717149c77f819bb229e3446a47decd44daf
issue_first: true
ledger:
  - claim: five-relationship-and-crash-safety-defects-closed
    state: SHIPPED
    commit: zero-employee@255c82be3451a49cd080b24663b9d0ccaae752e6
    check: "the initial fix for lock-before-read, heartbeat/retire lock coverage, the durable bootstrap witness, and no-implicit-reactivation landed at this commit; its own recovery-intent mechanism (defect 4's fix) was then found defective before ever being pushed -- see the superseding claim below, which is what actually ships"
    gate: "superseded by the next claim; this commit alone is not the final state"
  - claim: recovery-path-fixed-and-proven-at-all-three-crash-boundaries
    state: SHIPPED
    commit: zero-employee@a3051717149c77f819bb229e3446a47decd44daf
    check: "python3 -m py_compile src/zero_employee/relay.py tests/test_relay.py -> exits 0 (syntax-only, no test executed on this host); grep -c '^def test_' tests/test_relay.py -> 47; grep -n 'principal-transition.json\\|_clear_principal_transition_intent' src/zero_employee/relay.py tests/test_relay.py -> EMPTY, the defective single-file intent design left no trace; grep -c '_append_principal_transition_ledger' src/zero_employee/relay.py -> the ledger is append-only, no delete/unlink call exists anywhere in the principal-authority path"
    gate: "make verify / the isolated worker, run by Principal per RULING-437 -- not run on this host by this stream"
  - claim: fault-injection-proof-at-three-distinct-crash-boundaries-not-one
    state: FINDING
    commit: zero-employee@a3051717149c77f819bb229e3446a47decd44daf
    check: "three tests, each patching a different call (save_instance call #1, save_instance call #2, _append_principal_transition_ledger call #2) to raise a real OSError at a distinct point in one promote_principal_authority() invocation: immediately after the intent is recorded (before either row write), after the demotion (before the promotion), and after both writes land (before the completion record). Two further tests prove fail-closed behavior: an unresolvable party in a pending intent blocks ALL subsequent principal-authority calls, not only the one that found it; an unrecognized ledger phase blocks and is never deleted."
    gate: "same isolated-worker gate; this claim is honest specifically because the isolated worker, not this stream, will be the one to see all five tests actually pass"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# runtime-principal-definition SOW-8 — relationship/crash-safety defects closed, then the recovery mechanism itself corrected before it ever shipped

## 0 — Stream identity handshake

**Stream:** `runtime-principal-definition` · **SOW:** this file, `n: 8`,
`supersedes: SOW-7` · **DoD:** each of Principal's five relationship/
crash-safety defects has a traced fix; the recovery mechanism built for
DEFECT 4 was itself found defective by Principal reading the UNCOMMITTED
draft, and that correction is what this SOW actually ships — not the first
draft; the fault-injection proof covers all three real crash boundaries in
a two-write transition, not only the one boundary first attempted.

## 1 — Two review passes in one rev, both recorded, neither hidden

**Pass one** closed five defects found by reading `e30d4a5`: lock-taken-
after-the-read in `register()`, `heartbeat`/`retire` bypassing the lock
entirely, the first-ever-bootstrap invariant still being falsifiable via a
bare self-demotion, an atomicity comment that was false under a crash, and
implicit reactivation of a retired principal via a plain `register()` call.
That pass's fix for the atomicity defect was a recoverable transition
intent: a single JSON file recording `{phase, promote_to,
promote_write_authority, demote_from}`, written before either row changed,
checked by `recover_principal_transition()` on every subsequent
principal-authority call.

**Pass two, before any of pass one's code was pushed or even committed to
this SOW**, found that mechanism itself broken: `recover_principal_transition()`
read `successor.write_authority == "none"` as sufficient grounds to grant
authority, entirely IGNORING whether `demote_from` had actually been
demoted yet. A crash immediately after the intent was recorded — before
EITHER row was touched — would recover by installing the successor while
the incumbent was still, in fact, deciding: **two deciders**, produced by
the exact mechanism built to prevent zero of them, on the exact path
(crash mid-transition) that mechanism exists to handle. Principal named the
pattern precisely: `successor is none` -> grant authority is "absence means
vacant" recurring a FOURTH time in this file (after `register`, `bootstrap`,
and `should_spawn`), now inside recovery itself.

**Neither pass is hidden behind the other.** Pass one's commit
(`zero-employee@255c82b`) is named in the ledger and superseded explicitly,
not silently overwritten in the historical record — it happened, it shipped
to a local commit, and it was wrong in a way only a second, independent
read caught. Pass two's commit (`zero-employee@a305171`) is what this
stream actually stands behind.

## 2 — Pass one: the five defects, each traced to its fix

1. **Lock taken after the read** — `register()` loaded `existing` and
   derived `authority` before entering the lock. Fixed: the lock is now the
   outermost thing `register()` does for a principal seat; every read it
   decides anything from happens after `recover_principal_transition()` runs
   first, inside the lock.
2. **`heartbeat`/`retire` bypassed the lock** — both wrote an
   authority-bearing row with no lock at all. Fixed: a cheap peek decides
   whether the lock is needed (master/sparring/stream never touch it); if
   the target is a principal, the read-modify-write is redone entirely
   inside the lock.
3. **The first-ever-bootstrap invariant was falsifiable** — the one-time
   check scanned current instance state, which a bare `promote(id,
   write_authority="none")` (no successor required) can erase. Fixed: a
   permanent marker file, written once inside the same locked transaction
   that creates the first decider, checked instead of current state.
4. **The atomicity comment was false** — corrected in pass one with the
   recoverable-intent mechanism pass two then found defective; see below.
5. **Implicit reactivation of a retired principal** — `register()` always
   set `status="active"`, regardless of `existing.status`. Fixed:
   `register()` now refuses outright if the existing principal instance is
   retired.

## 3 — Pass two: the recovery mechanism, redesigned

**The fix has three parts, each answering one of Principal's numbered
requirements (`msg_9e037806`):**

- **An append-only ledger, never a single mutable file** (points 4 and 7):
  `principal-transitions.jsonl`. Every transition appends exactly two
  records over its life — a `"pending"` record before either row changes,
  a `"completed"` record after both have landed and been re-verified.
  Nothing is ever deleted. "Is there a pending transition" is answered by
  reading the LAST line, never by a file's mere existence.
- **Demotion always replayed before promotion, checking REAL current
  state** (point 2 — this is the actual fix for the two-decider hole): a
  new shared function, `_apply_principal_transition()`, loads BOTH named
  parties fresh, demotes the incumbent if (and only if) it is still
  showing deciding authority, and ONLY THEN considers the successor. This
  function is used by BOTH the normal completion path in
  `promote_principal_authority()` and by `recover_principal_transition()`
  — a crash-recovered completion and a normal one run byte-identical
  logic, so they cannot quietly diverge into two almost-the-same
  implementations.
- **Fail closed on anything unresolved** (points 1, 3, 5, 6): a pending
  record missing required fields, or naming an instance id that cannot be
  loaded, raises — it is never treated as "nothing to recover." Critically,
  this failure is NOT scoped to the call that found it: because
  `recover_principal_transition()` is called first, inside the lock, by
  every principal-authority function, an unresolvable intent blocks EVERY
  subsequent call (`register`, `bootstrap_principal_authority`,
  `promote_principal_authority`, `heartbeat`) until a human/Master-reviewed
  act resolves it — proven by
  `test_principal_recovery_refuses_unresolvable_intent_and_blocks_new_work`,
  which shows the block on a `register()` call for a THIRD, unrelated
  instance id, not merely a repeat of the call that first hit it. An
  unrecognized ledger phase is treated the same way — blocked, and (being
  append-only) never deleted — proven by
  `test_principal_recovery_refuses_unrecognized_ledger_phase`. Recovery
  runs under the same `_principal_authority_lock` as every other
  authority-bearing write, by construction (it is only ever called from
  inside a `with` block already holding it), documented in its own
  docstring as a hard requirement rather than left implicit.

## 4 — Required proof: fault injection at all three real crash boundaries, not one

A two-write transition (demote incumbent, promote successor, record
completion) has three places a process can die: **before either write**,
**between the two writes**, and **after both writes but before the
completion record**. All three are now real, injected `OSError`s — not
hypotheticals, not assertions in prose:

- `test_principal_recovery_after_crash_immediately_following_intent` —
  patches `save_instance` to raise unconditionally, so the very FIRST
  attempted write (the demotion) fails; confirms on disk that the incumbent
  is STILL deciding and the successor is still standby, then confirms
  recovery demotes the incumbent before promoting the successor — this is
  the literal reproduction of the defect Principal found, and the test that
  would have failed against pass one's code (it would have shown the
  incumbent AND the successor both deciding after recovery).
- `test_principal_recovery_after_crash_following_demotion` — the original
  fault-injection test, retargeted at the new ledger paths: the incumbent's
  demotion succeeds, the successor's promotion raises; confirms ZERO
  deciding instances exist on disk, then confirms recovery completes
  correctly.
- `test_principal_recovery_after_crash_following_promotion_before_ledger_completion` —
  patches the ledger-append function itself (not `save_instance`) to fail
  on its second call, so both rows are correctly written but the completion
  record never lands; confirms recovery is a pure, idempotent no-op on both
  rows (neither re-applied nor reverted) and only appends the missing
  record.

## 5 — What was deliberately not done

- The two test-regex mismatches and `resolve()`'s standby-count logic from
  an earlier gate result — still not touched this rev, per the standing
  instruction that a later iteration already addresses them.
- `mark_faulted()` was not given lock coverage — only `heartbeat`/`retire`
  were named; extending to a third, unnamed function stays out of scope,
  named here as a conscious boundary.
- No test executed on this host at any point in either pass — `py_compile`
  is the only check this stream ran; every `pytest` result, including
  whether the fault-injection tests actually pass, is Principal's isolated-
  worker act to observe.
- No push of the work repo (RULING-437 stands). No amendment of the pass-one
  commit — pass two is a new commit on top, per standing git discipline
  (never amend), so the historical record shows both passes rather than a
  silently rewritten one.
- The "single authority record, one atomic replace" alternative Principal
  offered as the stronger form was not adopted this round — the append-only
  ledger plus unconditional re-verification closes the specific defect
  found without a larger structural change; if this class of defect
  recurs, escalation to switch shapes is Principal's own stated fallback,
  not something this stream substitutes its own judgment for pre-emptively.

## 6 — Gate-instrument note, applied to this filing

Per the standing note that `sow-lint` and `zeo --commit-check` are
different instruments with different severities for
`resolved-by-missing-citation`, `zeo --commit-check` was run directly
against this file before filing, not only `sow-lint`.

## 7 — Done_when / restaufwand

`restaufwand: 1` — Principal's isolated-worker gate against
`zero-employee@a305171`, most specifically the three fault-injection tests
and the two fail-closed tests, is the one thing this stream cannot do
itself. `done_when`: both passes are recorded honestly (pass one's defect
in its own fix named, not hidden), the fault-injection proof covers all
three real crash boundaries, the two fail-closed regressions exist, and
this SOW passes both `sow-lint` and `zeo --commit-check` before being
committed and pushed by explicit pathspec.
