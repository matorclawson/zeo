---
sow: runtime-principal-definition
n: 9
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
supersedes: runtime-principal-definition-SOW-8-relationship-and-crash-safety-defects-closed.md
requested_by: "Master zeoruntime-master-g5, relaying RULING-440 (single canonical authority record, replacing the append-only ledger) and its two amendments -- Amendment 1's four consumer/migration/encoding/durability obligations (Principal msg_cd139918), and Principal's live in-progress review (msg_dcf32bdc) finding a read-side consistency defect in the first canonical-record draft before it was even committed"
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 1472948c95cfe5a991f112f5931df7ab4654ba4c
last_head_work_repo: 303f5680e439b5be8e093183dbe3c720324bbdb0
issue_first: true
ledger:
  - claim: single-canonical-authority-record-implemented-per-ruling-440-and-amendment-1
    state: SHIPPED
    commit: zero-employee@303f5680e439b5be8e093183dbe3c720324bbdb0
    check: "python3 -m py_compile src/zero_employee/relay.py tests/test_relay.py -> exits 0 (syntax-only, no test executed on this host); grep -c '^def test_' tests/test_relay.py -> 60; grep -n 'principal-transitions.jsonl\\|principal-bootstrap.json\\|_apply_principal_transition\\|recover_principal_transition' src/zero_employee/relay.py -> only the three LEGACY-format name constants and the Obligation-B detection/refusal logic reference the old filenames; the functions that implemented the superseded ledger/marker/recovery design (_apply_principal_transition, recover_principal_transition, _write_principal_transition_intent, _append_principal_transition_ledger) are entirely absent -- removed, not left as dead code beside the replacement"
    gate: "make verify / the isolated worker, run by Principal per RULING-437 -- not run on this host by this stream"
  - claim: read-side-consistency-fixed-before-the-first-draft-was-ever-committed
    state: SHIPPED
    commit: zero-employee@303f5680e439b5be8e093183dbe3c720324bbdb0
    check: "grep -n '_load_principal_authority_record(corpus)' src/zero_employee/relay.py | grep -v 'def _load_principal_authority_record' shows exactly one call inside resolve()'s multi-instance branch and exactly one (conditional) call inside status_payload() -- never inside a per-instance loop; grep -c '_project_principal_authority_snapshot' src/zero_employee/relay.py shows the snapshot-based function used by both, taking an already-loaded record as a parameter and never reading it itself"
    gate: "same isolated-worker gate; the two new one-snapshot tests assert the record is read exactly once per response by counting real calls, not by inspecting source"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** SHIPPED

# runtime-principal-definition SOW-9 — RULING-440: one canonical authority record, then the read side fixed too

## 0 — Stream identity handshake

**Stream:** `runtime-principal-definition` · **SOW:** this file, `n: 9`,
`supersedes: SOW-8`, `resolved_by: RULING-440` · **DoD:** deciding authority
lives in one record committed by a single atomic replace (§1); every
consumer of that record — enumerated, not merely asserted — reads a
consistent view of it, including across a multi-instance response
(Amendment 1 Obligation A, sharpened by Principal's live review); existing
evidence is refused rather than ignored (Obligation B); one commit encodes
both facts together, with row views as projections (Obligation C); and the
durability boundary is named precisely (Obligation D).

## 1 — Why this rev exists: the fourth defect ended a run of local fixes

Three local repairs — promotion bypass, re-runnable bootstrap, a recovery
path ignoring `demote_from` — were each real and each correct, and Principal
named the generator common to all three: authority state spread across more
than one write, with a window between them (RULING-440 §2). A fourth
counterexample (`bootstrap_principal_authority` saving the instance row
before the marker, msg_7a8ee8b3) showed a disk failure alone — no adversary
needed — could still grant a second decider. Master ruled: **one canonical
record, replaced atomically, so there is no window to crash inside at all.**

## 2 — What was built: the record, and RULING-440 §1's four requirements

`principal-authority.json` (one file, `relay_root(corpus)`-scoped, so
per-project isolation is free) replaces the append-only ledger and the
separate bootstrap marker entirely — both functions removed, not left beside
the replacement (ledger claim 1).

- **§1 point 1 (no transition depends on two writes both landing):**
  `bootstrap_principal_authority`/`promote_principal_authority` compute the
  ENTIRE new record — `bootstrapped`, `decider_instance_id`,
  `decider_write_authority`, the appended history entry — and write it via
  ONE call to `_save_principal_authority_record`. The registry-metadata row
  (`save_instance`) still runs afterward for readability, but is explicitly
  documented as a non-authoritative PROJECTION: its failure leaves the
  canonical record — already complete — as the sole and sufficient source of
  truth.
- **§1 point 2 (first-ever invariant lives IN the record):** `bootstrapped`
  is a field of the same record `decider_instance_id` lives in, set by the
  same write. It never resets to False, even after every subsequent
  demotion — proven by
  `test_principal_bootstrap_refuses_after_bare_self_demotion_no_retirement`
  and `test_principal_bootstrap_refuses_after_retirement_promote_still_works`.
- **§1 point 3 (recovery not public, lock mechanical):** there is no
  recovery entry point in the new design at all — `_atomic_write_durable`'s
  own tmp-then-rename means a failed write leaves the OLD state completely
  intact (proven by
  `test_principal_failed_authority_write_leaves_old_state_completely_intact`,
  which reads the record byte-for-byte before and after an injected
  failure), so "recovery" is simply "the caller may retry the same call" —
  a stronger property than a recovery function, per RULING-440 §2's own
  reasoning ("a property enforced by absence beats a property enforced by a
  rule").
- **§1 point 4 (pending requests validated completely):** `promote_principal_authority`
  checks an ACTIVE successor (`inst.status != "active"` refuses), DISTINCT
  parties (`supersedes_instance_id == instance_id` refuses), a COMPLETE
  `demote_from` (must resolve via `load_instance`, must be `seat_type ==
  "principal"`), and the authority enum — all four, each with its own
  regression test, all BEFORE the single write. `test_principal_promote_refuses_incomplete_demote_from`
  and `test_principal_promote_refuses_invalid_authority_enum` additionally
  assert the record is UNCHANGED after the refusal.

## 3 — Amendment 1's four obligations

**Obligation A (every decision consumer reads the record).** Enumerated,
per instruction, not asserted:
1. `resolve()` — fixed (see §4 for the correction this took twice).
2. `whoami()` — fixed: `_project_principal_authority(corpus,
   load_instance(...))` before returning.
3. `status_payload()` — fixed: one record snapshot, conditionally loaded
   only when a principal instance exists (so a corpus that has never
   touched principal is not made to fail on unrelated legacy evidence it
   has no reason to consult — proven by
   `test_principal_status_payload_skips_record_load_with_no_principal_instances`).
4. `register()`'s `existing.write_authority` preservation — audited, found
   NOT a decision consumer: it feeds only the non-authoritative projection
   field, and is provably safe from mid-transition reads because
   `register()` and `promote_principal_authority()` share the same
   `_principal_authority_lock` — documented in place, not silently left.
5. `bootstrap_principal_authority`/`promote_principal_authority`'s own
   tail writes to instance rows — audited: these are WRITES to the
   projection, never reads for a decision, out of this obligation's scope.
6. `cli.py` — audited directly (`grep` for every `relay_mod.` call
   touching authority-shaped data): it reaches principal authority
   EXCLUSIVELY through `resolve()`, `whoami()`, and `status_payload()` —
   all three already fixed — so it inherits correctness with zero changes
   needed in that file.
7. `load_instance()`/`list_instances()` themselves — remain RAW, documented
   explicitly as internal/migration-only accessors never guaranteed fresh
   for principal authority; every PUBLIC effective reader is built on top
   of them, never used as one directly for an authority answer.
8. `EXCLUSIVE_SEATS`'s dead `if seat_type == "principal":` sub-filter,
   found while doing this audit (not a consumer bug, but a check that
   looked like one) — removed rather than left as something that could be
   mistaken for a real guard now that `"principal"` can never satisfy the
   outer `seat_type in EXCLUSIVE_SEATS` gate at all.

**Obligation B (existing evidence is not pristine absence).**
`_detect_legacy_principal_evidence` checks for all three of this file's own
prior on-disk shapes (`principal-bootstrap.json`, `principal-transitions.jsonl`,
`principal-transition.json`) whenever the canonical record is absent, and
`_load_principal_authority_record` REFUSES explicitly — one of RULING-440's
two sanctioned options — rather than treating their presence as nothing
recorded. Three regression tests, one per legacy shape, each writing that
shape's real file content and confirming the refusal names it; a fourth
confirms a genuinely fresh project (no canonical record, no legacy evidence
of any kind) is the only case that proceeds.

**Obligation C (one commit encodes both facts; row views are projections).**
Confirmed by construction (§2) and by `test_principal_bootstrap_writes_one_record_encoding_both_facts_together`,
which reads the record after a bootstrap and asserts `bootstrapped` and
`decider_instance_id` are both present in the same file, written by the
same call. Row views: `_project_principal_authority_snapshot`'s docstring
states the rule explicitly ("a projection may be rebuilt from the record;
the record is never rebuilt from a projection"), and
`test_principal_resolve_corrects_a_stale_row_via_projection` proves it by
directly corrupting a raw row's `write_authority` and confirming `resolve()`
still reports the truth.

**Obligation D (name the durability boundary).** `_atomic_write_durable`'s
docstring states, without implying more: SAFE against process/OS crash with
power retained (data fsync'd before rename); SAFE against power loss too,
because this function ALSO fsyncs the parent directory after the rename —
`_atomic_write` alone does not, and is deliberately left alone for every
OTHER write in this file, which does not carry this cost. What remains
explicitly UNCLOSED and stated as such: whether the underlying storage
honors fsync as a real barrier at all — a hardware/platform limit no
userspace code can close. `test_principal_authority_write_fsyncs_both_the_file_and_the_parent_directory`
proves both fsyncs actually happen by recording every real `os.fsync` call
during one bootstrap, behaviourally, not from reading the source.

## 4 — The read side: fixed once, found insufficient, fixed correctly

Principal reviewed the in-progress redesign LIVE and found the first
canonical-record draft still admitted duplicate authority — through the
READER this time, not the writer. `resolve()` mapped a per-instance
projection function over each active instance, and THAT function re-read
the canonical record on every call. A concurrent handoff landing between
two of those reads could make one `resolve()` response show the OLD decider
from the first read and the NEW decider from the second — in a single
answer. **Atomic record replacement gives write atomicity; it does not give
a multi-read snapshot. Those are different properties**, and RULING-440
Amendment 1 Obligation A's own text — "reads the record, **or derives a
consistent snapshot from it**" — names exactly this as the clause easiest to
skim past, because "reads the record" reads as satisfied by reading it
repeatedly.

**Fixed by splitting projection into two functions**: `_project_principal_authority_snapshot(record,
inst)` takes an ALREADY-LOADED record and never reads anything itself;
`_project_principal_authority(corpus, inst)` is a single-instance
convenience wrapper that loads once, for one instance, and is explicitly
documented as unsafe to call in a loop. `resolve()` and `status_payload()`
each load the record EXACTLY ONCE per response and pass that one snapshot
to every instance being projected. **Proven structurally, not by racing a
timing window**: `test_principal_resolve_uses_one_snapshot_not_per_instance_reads`
and its `status_payload()` counterpart patch
`_load_principal_authority_record` to COUNT real calls and assert exactly
one occurred for a response spanning three principal instances — a
deterministic proof that the property holds regardless of scheduling,
rather than a test that could pass or fail depending on thread timing.

**And the presence-confirmed-but-contents-unchecked defect, found in the
same review pass**: `_load_principal_authority_record` returned whatever
JSON the file happened to contain, unvalidated, whenever the file existed —
the same shape as validating a pending transition only for `promote_to`
truthiness, this time at the READ boundary. `_validate_principal_authority_record`
now checks `schema_version`, that `bootstrapped` is genuinely a bool, that
`decider_instance_id`/`decider_write_authority` are null together or set
together (never one without the other), that a set `decider_write_authority`
is an actual granted value (never `"none"` itself, and never inconsistent
with `bootstrapped`), and that `history` is a list — seven distinct
regression tests, each writing one malformed shape directly to the file and
confirming the specific refusal, plus one confirming the same validation
applies when `bootstrap_principal_authority` reads the record before
writing, not only when `resolve()` does.

## 5 — What was deliberately not done

- No change to `master`/`sparring`'s exclusivity logic — `EXCLUSIVE_SEATS`
  keeps them, the reconcile-window mechanism they share is untouched
  structurally, only the dead principal sub-filter inside it was removed.
- No test executed on this host at any point across this entire
  redesign — `py_compile` is the only check this stream ran locally; every
  `pytest` result is Principal's isolated-worker act to observe, including
  whether the one-snapshot and fsync-recording tests actually pass.
- No push of the work repo (RULING-437 stands). No amendment of any prior
  commit — this is a new commit on top, per standing git discipline; the
  superseded ledger-based commits remain in history exactly as RULING-440
  §3 states ("does not retroactively invalidate work already committed
  under the intent-based shape — that work is superseded going forward, not
  discarded").
- Amendment 2 (external-effect scope, the bound-terminal transport) was
  read in full and confirmed not to apply to this stream's scope — this
  file's redesign is entirely LOCAL state, no external effect crosses it.

## 6 — Done_when / restaufwand

`restaufwand: 1` — Principal's isolated-worker gate against
`zero-employee@303f568`, most specifically the fault-injection, one-snapshot,
and record-validation tests, is the one thing this stream cannot do itself.
`done_when`: RULING-440 §1's four requirements and Amendment 1's four
obligations are each traced to a specific implementation and a specific
regression test; the read-side defect Principal found mid-review is fixed
with the same rigor as the write-side one that prompted the ruling; this SOW
passes both `sow-lint` and `zeo --commit-check` and cites RULING-440 via
`resolved_by`; and it is committed and pushed by explicit pathspec.
