---
sow: runtime-seat-replacement
n: 6
schema_rev: 17
project: zero-employee
genre: sow
status: SUPERSEDED-BY runtime-seat-replacement-SOW-07-proof-1-split-and-bounded-first-use-proposal.md
lifecycle: DESIGN-MEMO
created: '2026-09-10'
updated: '2026-09-10'
supersedes: runtime-seat-replacement-SOW-05-three-edges-discoverability-idempotency-old-writer.md
restaufwand: 6
binds: [operator-runtime-restoration]
requested_by: "Master zeoruntime-master-g5 relaying Principal's three further edges against SOW-05 (launch-id collision, an over-generalized cardinality conclusion, and an unmapped old-35 threat boundary), coordinated with the independently commissioned runtime-replacement-design-review stream; no code until settled"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 7277ca533c73ef50dba241037da6bc7d47869ad7
last_head_work_repo: a7cdd036b8aa1075418f1b546cb37ab0300f1535
issue_first: true
ledger:
  - claim: launch-id-collision-confirmed-and-fixed-by-encoding-generation-unconditionally
    state: FINDING
    commit: none
    check: "reproduced the exact defect by tracing Store.Begin's own existing-ID collision handling (store.go): a second replacement of the same seat after an intervening full pair advance would recompute the identical fixed string <project>-<seat>-replaced, and Begin's own logic - existing.Intent.ID match with a differing Intent - returns activation.intent_conflict, blocking the successor's own boot. This is the console-id defect (Plan.Generation-derived ids colliding across time) reproduced one layer down, in my own minted id rather than in the inherited one. Fix: the console id unconditionally encodes generation (never omitted at 0, unlike the ledger PATH's directory convention, which is a separate, purely filesystem-organizational choice kept as ruled) - <project>-<seat>-g<generation>-replaced - which is unique for the project's whole lifetime because Generation itself never repeats"
    gate: "traced against Store.Begin's exact existing code, not executed; no test yet, per this round's design-only instruction"
  - claim: cardinality-conclusion-corrected-replace-not-append
    state: FINDING
    commit: none
    check: "the relay-loop trace (SOW-05) stands unmodified: for _, seat := range status.Seats never indexed. What was wrong was generalizing one consumer's tolerance of a third row to all consumers. Adopted design after independent evaluation, not by deference: ProjectStatus.Seats stays fixed at exactly two rows always (cardinality untouched for every consumer that assumes it - readiness aggregation, seat-kind selection, restoration/start/provision, operator projection); a replaced seat's row is REPLACED with the successor's live ConsoleID/Status, never appended alongside the original; the original's identity is retained separately as historical metadata, never iterated as a live seat. Re-traced syncProjectRelay specifically against this shape: it already reads existing relay records from DISK FIRST (a separate persistence mechanism from status.Seats), so the original's relay entry is retired via its own already-existing disk record regardless of what status.Seats currently lists - the replace-not-append shape is MORE compatible with the existing relay mechanism than append was, not merely equally compatible. Both named failure modes checked against this shape: retired-history-as-current cannot occur (no extra row exists to masquerade); permanent non-readiness cannot occur (the row's live status IS the successor's, which reaches ready when the successor does)"
    gate: "re-read syncProjectRelay's disk-then-reconcile logic in full this round to verify the claim rather than repeat the prior trace; no test yet, design-only"
  - claim: old-35-write-path-through-the-managed-system-located-precisely-with-file-line-evidence
    state: FINDING
    commit: none
    check: "cmd/zeo/main.go:35 - if tool := filepath.Base(os.Args[0]); tool == \"git\" || tool == \"gh\" { return terminalTool(tool, args) } - is the ENTIRE special-casing for the seatprofile-gated wrapper path. Any other invocation name, including the zeo-runtime alias confirmed present in this session's own terminal-tools/zeoruntime-master-g5/ directory, falls through to the plain, ungated switch args[0] { case \"project\": return projectCommand(args[1:]) ... } - meaning zeo-runtime project rotate --id ... goes directly to AdvanceGeneration with NO seatprofile.ValidateToolArguments/VerifyActionWithGrants gating at all. This is read directly from the dispatch function, not inferred. Threat boundary (B) - the managed system - therefore concretely includes Master's own live zeo-runtime alias, running 35b7d99f, which this stream's code fix can never reach because Master's own binary is, by this incident's own design, excluded from receiving it. Threat boundary (A) - a trusted host owner manually running an unrelated saved-elsewhere old binary - is out of scope and unaddressed by design, per instruction"
    gate: "grep + read of cmd/zeo/main.go's actual dispatch function, quoted verbatim; no test yet, design-only"
---

# SOW-06 — launch-id collision fixed, cardinality corrected to replace-not-append, old-35 threat boundary mapped precisely

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD (lifecycle: DESIGN-MEMO)

Supersedes SOW-05 (append-don't-revert). Binds `operator-runtime-restoration`.
**No Go source written or modified this round** - settling in coordination
with `runtime-replacement-design-review`, not implementing yet, per
instruction. **No new code candidate exists beyond `0efec35`**, which
remains committed, refused (not reverted) - see s4 for the precise current
state Principal asked for.

## 1 — Launch-ID collision: reproduced, and it is my own earlier defect one layer down

Confirmed by tracing, not assumed: `SeatReplacementRecord`'s `ConsoleID` in
SOW-05's design (`<project>-<seat>-replaced`, no generation, no sequence -
the sequence was dropped when the ledger was simplified to a single
present/absent artifact per generation) is a **fixed string that repeats**
across any two replacements of the same seat separated by an intervening
full pair advance. `Store.Begin` (`store.go`, unmodified, already-shipped)
handles a **repeated** intent ID by comparing the new `Intent` to the
existing one and refusing with `activation.intent_conflict` when they
differ - which a genuinely new replacement's launch attempt always will
(new nonce, new spec digest). **The successor's own boot would be blocked
by a collision with an unrelated, already-retired predecessor's launch
history.** This is exactly the `projectConsoleID`/`Plan.Generation` defect
this whole design exists to fix, reintroduced in the one place I invented a
new id format myself rather than reusing the audited one.

**Fix:** the console id **unconditionally** encodes generation -
`fmt.Sprintf("%s-%s-g%d-replaced", id, seat, generation)`, **even at
generation 0** - deliberately different from the ledger **path's**
existing, ruled convention of omitting the segment at 0
(`generationDir`/`projectConsoleID`'s own shape). These are two independent
decisions solving two different problems: the path convention is
filesystem style, kept as ruled; the id's content is a uniqueness
requirement, and generation-0 is **not** inherently unique across a
project's whole lifetime for a *replacement* the way it is for the
project's own one-time install - a project has exactly one generation 0,
ever, but it can have one *replacement* at generation 0, then (after a
rotation) another, unrelated replacement at generation 5, and the id must
tell those apart. Because `Plan.Generation` itself never repeats (the
existing, audited invariant), encoding it makes the replacement id fresh
for the project's entire lifetime with no added nonce or nonce-management.

**Validated lookup, not string trust:** `ConsoleProject`'s fallback (SOW-05
s1) is extended to parse `id`, `seat` **and** `generation` from the
requested console id, then confirm via `CurrentSeatReplacement(id,
parsedGeneration, seat)` that an entry exists **and** that
`parsedGeneration == currentPlan.Generation` - refusing (falling through to
`project.console_not_assigned`, never a distinct error, per the standing
condition) a console id that names a real but **orphaned** (superseded by a
later rotation) generation. A stale id is treated exactly like an unknown
one, never like a currently-valid one.

## 2 — Cardinality: replace the row, never append it - re-derived, not adopted on offer

Re-opened `internal/service/project_relay.go`'s `syncProjectRelay` in full
this round specifically to check the append design against it, rather than
re-cite the earlier trace. Two things are true simultaneously and were
conflated before: **the relay loop itself tolerates a third row** (still
true, still `for _, seat := range status.Seats`, never indexed) - and
**that tolerance says nothing about readiness aggregation, exclusive relay
membership, or seat-kind selection**, none of which were checked, which is
Principal's exact and correct point.

**Decision, reasoned independently rather than accepted because offered:**
`ProjectStatus.Seats` keeps its existing, always-exactly-two-rows shape,
unconditionally. A seat with an active replacement gets its **existing**
row's `ConsoleID`/`Status` **replaced** with the successor's live values -
never a third row. The original identity is retained as a clearly-labelled
historical field on that same row (e.g. `ReplacedFrom`), never iterated by
anything expecting a list of *live* seats.

**Why this is not merely "the safer-sounding option":** re-reading
`syncProjectRelay`'s actual body shows it builds its working set from **two
sources**, not one - `records` starts from **disk** (`os.ReadDir` over
already-existing relay instance files, read **before** anything from
`status.Seats` is consulted), and `status.Seats` only **adds** entries not
already present. The original seat's relay record, written when it was
first launched, is **already on disk** and gets reconciled to `retired` via
its own entry in that disk read, **regardless of what `status.Seats` says
right now**. Replacing `status.Seats`' row therefore loses nothing: the
original still gets marked retired in the relay directory through the
mechanism that already does that job, while the row that DOES flow through
`status.Seats` - readiness, seat-kind selection, restoration/start/
provision, operator projection - carries exactly one, live, correctly-typed
entry per seat, exactly as every one of those consumers already assumes.

**Both named failure modes re-checked against this shape and disproven:**
- *Retired history masquerading as current*: impossible - there is no
  extra row for it to occupy; the historical field is not a status a
  consumer would read as live.
- *A recovered pair held permanently non-ready*: impossible - the seat's
  one and only row now carries the successor's actual live status, which
  reaches ready exactly when the successor does; nothing about a stale
  second row can block it, because there is no second row.

## 3 — The old-35 writer: the two threat boundaries, separated with evidence, not merged

**Boundary (A) - a trusted host owner manually running an unrelated,
saved-elsewhere old binary.** Unbounded, not a property this or any code
design can establish, and explicitly out of scope per instruction. Named
once, not revisited.

**Boundary (B) - the managed system itself still exposing an old-`35`
write path - located precisely, not asserted:**

```
cmd/zeo/main.go:35   if tool := filepath.Base(os.Args[0]); tool == "git" || tool == "gh" {
                          return terminalTool(tool, args)
                      }
```

This is the **entire** special-case. Every other invocation name - `zeo`,
or the **`zeo-runtime` alias this very session's own
`terminal-tools/zeoruntime-master-g5/` directory contains, confirmed present
by this stream's own `which git`/directory-listing evidence in an earlier
round** - falls straight through to the plain, **ungated**
`switch args[0] { case "project": return projectCommand(args[1:]) ... }`.
**`zeo-runtime project rotate --id ... --runtime-root ...` reaches
`AdvanceGeneration` directly, with none of `seatprofile.
ValidateToolArguments`/`VerifyActionWithGrants`'s gating at all** - that
gating exists only for the `git`/`gh` names. This is read from the actual
dispatch function, not inferred from the git/gh wrapper's own behavior.

**Consequence, stated exactly as asked:**
- **A write action still invocable through the managed system:** `zeo-
  runtime project rotate` (and `replace-seat`, and every other `project`
  subcommand), on **any** binary revision, from **any** console whose
  wrapper directory contains the `zeo-runtime` alias - which every managed
  console's wrapper directory does, by the same mechanism that produced
  Master's own.
- **Read-only routes, confirmed distinct:** `zeo-runtime project status`/
  `list` read `<id>.json`/`<id>-generations/`/`Restoration()` only: no
  write. Running these from an old binary against a replaced project
  produces an incomplete (pre-replacement) view - a visibility gap already
  named (SOW-04/05), not a safety one.
- **What a supported migration or refusal would require, and why this
  stream cannot supply it:** the fix - a NEW-code additive refusal inside
  `advanceGeneration` when either seat has an active replacement (already
  designed, SOW-05 s3) - only ever executes inside a binary **built from a
  revision that contains it**. Master's own `zeo-runtime`, by this
  incident's own founding constraint, is never going to be that binary: the
  entire premise of seat replacement is that Master's process and its own
  tooling are **not** restarted or upgraded. **This is therefore not "a
  trusted admin running an old binary by hand" (boundary A) - it is
  Master's own, currently-live, managed console tool, permanently excluded
  from the fix by the incident's own design, which makes it boundary (B):
  real, present, and not closable by this stream's code, for a reason
  specific to this exact recovery, not a general limitation of the fix.**

**The residual, stated as the literal, quotable runbook sentence Master
asked for, and kept unedited by design so a Principal can lift it whole:**

> Runbook constraint (seat replacement): while any seat of a project carries
> an active seat-replacement record, no console's `zeo-runtime` binary may
> be used to invoke `zeo project rotate` (or any other pair-advancing
> command) against that project. This cannot be enforced in code against a
> console whose `zeo-runtime` predates the seat-replacement feature - most
> concretely, Master's own console, which this recovery deliberately never
> restarts or upgrades. If this rule is violated, `AdvanceGeneration` will
> succeed against the seats' original identities while the replacement's
> successor keeps running unaware, silently invalidating the replacement.
> `zeo project status`'s `OrphanedSeatReplacements` detection surface (SOW-
> 05 s3) is the only backstop: it will show a replacement record in a
> generation older than the plan's current one, which is the signature of
> exactly this violation, after the fact. There is no earlier warning.

## 4 — Current candidate state, exactly as asked

**No new code commit exists.** `0efec35a2af41c4088d2301a8c8bb0b269c468d8`
remains this stream's latest committed code, on `master/zeoruntime-repo2`,
**refused** (its lineage-record mechanism is superseded by the sibling-
ledger design; nothing in it was reverted). Implementation of the sibling
ledger, the four discoverability wiring points, the replace-not-append
status shape, the generation-encoded console id, and the `advanceGeneration`
extensions has **not started** - this round, like the last four, is design
only, now additionally gated on coordination with the independently
commissioned `runtime-replacement-design-review` stream before any code is
written, per instruction.

## 5 — The proof plan, stated precisely enough to run cold

Four proofs, each named with its exact intended command, what it proves,
and whether it needs a real old binary or runs anywhere. **None of these
exist as code yet** - this is the specification implementation must satisfy,
not a report of tests already written.

1. **Old-`35` binary acceptance.** Needs a real, separately-built binary at
   revision `35b7d99f` (or the live `terminal-tools/zeoruntime-master-g5/
   zeo-runtime`, read-only, never invoked with a mutating verb by this
   stream). Command shape: `<old-zeo-binary> project status --runtime-root
   <fixture-root> --id <project-id>` and `<old-zeo-binary> project rotate
   --runtime-root <fixture-root> --id <project-id>` against a store this
   stream's NEW code has already written a real replacement record into (a
   disposable fixture directory, never a live store). Proves: (a) `status`
   exits 0 and reports the survivor's original console id unchanged; (b)
   `rotate`, run while the successor is alive and un-retired, refuses with
   `project.previous_generation_not_retired` - the SAME refusal old code
   already produces today, now additionally correct because the check is
   against the successor's actual state via this design's read path, not
   because old code was patched (it wasn't, and can't be). **Requires
   Principal's isolated worker** to build/obtain the old revision; this
   stream cannot build or run a second binary revision, or run any binary,
   on this host.
2. **Successor capability.** Runs anywhere `go test` is permitted (isolated
   CI, not this host). Command shape:
   `go test ./internal/terminalactivation/... -run
   TestReplaceSeatIdentitySuccessorBoots`. Proves the successor, once
   `ProvisionSeatReplacement` + the ordinary `Begin/Advance/Redeem/
   RecordProvider` sequence run against it, reaches `Activated`/
   `ProviderStarted` with its OWN fresh console id, profile and grants -
   the "able to do the work" bar Master restated this round, not merely
   "a record exists."
3. **Unrelated project resolves.** Runs anywhere `go test` is permitted.
   Command shape: `go test ./internal/terminalactivation/... -run
   TestConsoleProjectResolvesUnaffectedProjectWhenReplacedProjectSortsFirst`.
   Two installed projects, the replaced one's id chosen to sort
   alphabetically first (`os.ReadDir`'s own ordering, the worst case);
   asserts the untouched project's `ConsoleProject` resolution is
   unaffected by the replaced project's ledger.
4. **Retry is refused, not double-applied.** Runs anywhere `go test` is
   permitted. Command shape: `go test ./internal/terminalactivation/... -run
   TestReplaceSeatIdentityRefusesRepeatCallDeterministically`. Two calls
   with identical arguments against the same starting state; asserts the
   second refuses with `project.seat_already_replaced` and that the ledger,
   the launch journal and the survivor's own state are byte-identical
   before and after the refused call.

**None of proofs 2-4 are run on this host, in any form, per the standing
execution boundary** - they are the specification Principal's isolated
worker (or, once cleared, an equivalent CI runner) executes; this stream
authors the test source only.

## 6 — restaufwand

1. Coordinate with `runtime-replacement-design-review`'s own findings before
   writing code - this round's three fixes are this stream's own
   independent settlement, not yet reconciled against a second reviewer.
2. Implement: the generation-encoded console id (s1); the replace-not-append
   `ProjectStatus.Seats` shape (s2); `ConsoleProject`'s validated-lookup
   fallback; `ProvisionSeatReplacement`; the `advanceGeneration` retirement-
   check extension; `OrphanedSeatReplacements`.
3. Write the four proofs (s5) as actual Go test source.
4. Land the s3 runbook sentence in whatever document governs this host's
   console/rotation tooling - a documentation deliverable outside this
   stream's own charter to place, named so it is not lost.
5. Confirm with Master/Principal whether the general `zeo-runtime`
   subcommand-authorization gap (s3 - **any** console's `zeo-runtime` can
   invoke **any** `zeo project` verb, unrelated to seat replacement and
   predating it) should be chartered as its own, separate unit - explicitly
   not something this stream should absorb into its own scope per this
   round's own discipline instruction.
6. The two peer-scope-shared surfaces this design still touches
   (`internal/service/project.go` for s2's shape,
   `internal/terminalactivation` throughout) remain to be implemented under
   explicit pathspec once code resumes.
