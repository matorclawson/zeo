---
sow: runtime-unattended-bridge
n: 32
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 31
resolved_by: "ruling: RULING-442"
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "RULING-442 Amendment 4 (ruling/RULING-442-receiver-structured-result-submission-contract.md, filed 566729b4): the same-authority recovery contract (SOW-31) is APPROVED, with one condition before build -- 'a count is only a generation if the thing counted never shrinks or is renumbered.' relay.py never prunes history, but does carry an explicit migration path for histories recorded in superseded shapes, and a migration that normalizes/de-duplicates/re-tags entries would silently change the count, invalidating every previously-issued expected generation in both directions. Required: (1) establish every migration path preserves the exact count of authority-bearing events, or derive the generation from something migration cannot renumber; (2) a fourth counterexample -- a migrated history with count preserved must still accept a valid expected generation, one whose count changed must refuse; (3) state the append-only dependency in the contract itself."
binds: [operator-runtime-restoration]
done_when: "Master rules on this resubmission -- ruling recorded in a superseding SOW rev (or a further ruling amendment) with status != RULING-REQUESTED, after which this stream builds the ruled shape, never before"
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo1
last_host: rodbot-local
last_head_sow_repo: 566729b4
last_head_work_repo: 5f831f0db655f5e0ba0baa8a44f2d4734cf18f96
ledger:
  - claim: migration-path-read-directly-and-generation-stability-established-structurally-fourth-counterexample-added-append-only-dependency-stated
    state: FINDING
    commit: "none — a design resubmission answering a ruling condition, no relay.py/schemas/relay.py/cli.py file modified against it"
    check: "See this SOW's own body. Grounded by direct reading this round of src/zero_employee/relay.py's _load_principal_authority_record (lines 587-614) and _detect_legacy_principal_evidence (343-372): confirmed no automated migration FUNCTION exists in this codebase at all -- legacy evidence is only ever detected-and-refused, forcing a human/Master-reviewed reconstruction; and confirmed _load_principal_authority_record only ever consults legacy evidence on the path.is_file()==False branch, never once the canonical record exists. No code was written against this finding."
    gate: "none — design, not implementation"
---

# SOW — runtime-unattended-bridge · Rev 32 · RULING-442 Amendment 4's generation-stability condition, addressed

Per Amendment 4, this resubmits SOW-31's same-authority recovery contract
against its one condition. Nothing new is built. The three original
counterexamples (SOW-31 §2-4) stand unchanged; this rev adds the fourth and
answers requirement 1 by structural argument grounded in a fresh direct
read of `relay.py`, not by assertion.

## 1 — What migration actually is today (read directly, not assumed)

**There is no automated migration function in `relay.py` at all.**
`_detect_legacy_principal_evidence` (lines 343-372) only DETECTS three
superseded on-disk shapes plus any non-`"none"`-authority principal
instance row, and returns a list of findings. `_load_principal_authority_
record` (587-614) is the ONLY caller: when legacy evidence is found, it
**raises**, requiring the project's prior history to be "explicitly
migrated into the canonical record or explicitly dispositioned by a
human/Master-reviewed act" -- migration is a **reviewed, out-of-band human
act**, not mechanized code this proposal could audit for a bug.

**The load-bearing structural fact: legacy detection is consulted ONLY on
the `path.is_file() == False` branch.** Once `principal-authority.json`
exists, every subsequent call to `_load_principal_authority_record`
returns its validated contents directly and never re-examines legacy
evidence again -- the branch is a straight `if/elif/else`, not a retry
loop. This means migration, as this codebase supports it today, can only
ever occur in exactly one circumstance: **before the canonical record
exists on disk.**

## 2 — Two cases that circumstance covers, and why only one is safe by construction

**Case A -- a genuinely fresh project.** No canonical record has ever
existed; nothing has ever been bootstrapped. **No caller could ever have
read an `expected_authority_generation` before migration runs, because
there was nothing to read.** Migration here cannot invalidate a
previously-issued generation -- there is no "previously" for it to
disagree with. This case is safe **structurally**, not by policy.

**Case B -- recovery from a LOST canonical record** (deleted, corrupted,
or otherwise absent despite real prior history -- the same code path fires
because `path.is_file()` is false again). **This is the real case
Amendment 4's condition is about, named honestly rather than folded into
Case A's safety:** generations may well have been issued and be in flight
against the record that is now gone. If the human-reviewed reconstruction
does not reproduce the exact same ordered set of prior `bootstrap`/
`promote` entries -- same count, same content -- a previously-issued
expected generation can silently match a reconstruction it should not
(the dangerous direction Amendment 4 names: "a stale value could match").

## 3 — The resolution: a hard contract clause on Case B, not a code change to Case A

Requirement 1 asks to establish count-preservation or make the generation
robust to migration by deriving it from something migration cannot
renumber. **Both, split by case:**

- **Case A is robust to migration by construction** (§2) -- no code
  needed, no claim to establish beyond what `_load_principal_authority_
  record`'s own existing branch structure already guarantees, read
  directly this round.
- **Case B requires a stated, binding contract clause, added to this
  proposal now (requirement 3), and enforced procedurally on any future
  reviewed reconstruction, since no mechanized migration function exists
  to enforce it in code:**

  > **CONTRACT CLAUSE (binding on every future reconstruction of a lost
  > canonical record, stated here per Amendment 4 requirement 3):**
  > `_decider_authority_generation()`'s count is meaningful ONLY if
  > `history` is treated as append-only for as long as the canonical
  > record exists, AND any reconstruction performed after a genuine loss
  > (Case B) either (a) reproduces the exact ordered set of prior
  > `bootstrap`/`promote` entries it can attest to, verbatim, from
  > independently-verifiable evidence -- never approximated, never
  > deduplicated, never re-tagged -- or (b) if exact reproduction is not
  > possible, the reconstruction MUST be treated as an authority
  > discontinuity: every previously-issued expected generation is
  > DECLARED invalid by policy at the moment of reconstruction (not
  > merely hoped to mismatch by coincidence), and every holder of an
  > in-flight rebind intention must re-read the record fresh before
  > attempting one. **A future author who adds ANY code path that
  > rewrites, prunes, or re-tags an EXISTING canonical record's `history`
  > entries (compaction, dedup, a repair tool) breaks this clause and must
  > satisfy it before that code ships, not after -- exactly the ordering
  > Amendment 4's requirement 3 asks for.**

This does not require building a migration tool now (none exists; none is
restaufwand from this rev). It binds whoever builds one later, which is
the whole point of stating it in the contract rather than only in this
stream's own head.

## 4 — Counterexample 4 (added, per requirement 2), stated as a buildable test independent of a live migration function

Because `_decider_authority_generation` and the two rebind guards (Guard
A, Guard B) operate purely on whatever `history` list they are handed --
never on how that list came to exist -- **this counterexample does not
require a live migration function to test.** It constructs two `history`
lists directly, each representing a plausible post-reconstruction state,
and asserts the guard's behavior against both:

1. **Migrated, count preserved:** a `history` list whose `bootstrap`/
   `promote`-tagged entry count is `N` (reconstructed, but count-faithful
   per §3's clause), with a caller presenting `expected_authority_
   generation=N` (correctly re-read post-reconstruction, or coincidentally
   matching a pre-loss value because reconstruction was exact) -- **MUST
   be accepted**, the ordinary Guard A pass.
2. **Migrated, count changed:** a `history` list whose count differs from
   what a caller's `expected_authority_generation` names (simulating an
   inexact reconstruction, per §3's discontinuity clause) -- **MUST
   refuse**, the ordinary Guard A failure, now exercised specifically
   against a migration-shaped `history` rather than only an
   ordinary-operation one.

Named for the build round (§5) alongside the original three counterexamples
(SOW-31 §6.3), as its own explicit test case, never inferred from them.

## 5 — Restaufwand if ruled as proposed (unchanged from SOW-31 §6, plus this rev's addition)

SOW-31 §6's five items stand unchanged. Added: the test for counterexample
4 (§4 above), and `_decider_authority_generation`'s own eventual doc
comment carrying this rev's §3 contract clause verbatim, not paraphrased,
so a future reader meets the dependency before breaking it.

## Resume pointer

Blocked on Master's ruling on this resubmission, same as SOW-31 was on
Amendment 3's own resubmission cycle (SOW-25→26). If ruled as proposed (or
amended), the next act is building exactly the ruled shape -- nothing
starts before that.

**Channel audit:** all decisions, findings, and this escalation are filed
in this SOW chain — yes, this rev.
