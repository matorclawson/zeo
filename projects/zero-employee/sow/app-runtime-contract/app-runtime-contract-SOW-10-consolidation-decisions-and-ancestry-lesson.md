---
sow: app-runtime-contract
project: zero-employee
n: 10
rev: j
schema_rev: 17
genre: sow
created: '2026-09-11'
updated: '2026-09-11'
supersedes: 9
status: FINDING
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_head_sow_repo: 39fa83570aaeda4c18b2d995d99767afe33aa839
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
last_host: Mac-mini.local
requested_by: "Operator PR consolidation directive relayed by Runtime Master under corr_pr-consolidation-20260911"
ledger:
  - claim: batch-head-agreed-at-2d2728e4-verified-not-accepted
    state: FINDING
    commit: self
    check: "zero-employee@2d2728e48b7893ecd0cb835283704b9b1caa42c8 exists; git log c31ffa87..2d2728e4 lists exactly three commits cff4767, 2e0236b, 2d2728e; git diff --stat over that range reports 11 files, +196/-19, matching the delivered figures. Test pairing verified PER COMMIT rather than in aggregate: cff4767 pairs internal/service/operator_capture_writing.go and internal/writing/captures.go with operator_writing_test.go; 2e0236b pairs five app files with OperatorWritingCaptureTests.swift; 2d2728e pairs OperatorStore.swift with OperatorClientTests.swift. NOT VERIFIED: that those tests exercise the changes - behavioural, nothing was run."
    gate: "textual - object reads of the range in work_repo"
  - claim: my-in-flight-work-is-a-continuation-not-a-head-move
    state: FINDING
    commit: self
    check: "git diff --name-only c31ffa87..2d2728e4 contains NEITHER app/Operator/OperatorWorkViews.swift NOR app/Operator/OperatorReviewScenario.swift, so the batch does not touch either of this stream's two uncommitted files and a later continuation applies without collision. Those files remain uncommittable behind the stale index.lock escalated to the Operator, so holding the batch for them would stall the consolidation on a blocker neither seat controls."
    gate: "textual - name-only diff over the agreed range plus git status in work_worktree"
  - claim: commit-ancestry-is-not-content-containment
    state: FINDING
    commit: self
    check: "demonstrated, not asserted. d30d8e4 - 14 files, roughly 1100 lines, overwhelmingly app/ - is an ancestor of NEITHER 2d2728e4 NOR principal/runtime-aggregate-20260911. By ancestry that reads as lost app content. By BLOB it is not: the aggregate carries app/Operator/OperatorControls.swift at 273 lines against d30d8e4's 211, and LocalComponents.swift, LocalComponentTests.swift and OperatorLocalCapabilities.swift all differ by blob and are present in fuller form. The content arrived by descent. `git log A..B` answers a question about COMMITS; 'is any content lost' is a question about BLOBS, and a descendant can delete a file while still containing every ancestor commit."
    gate: "textual - rev-parse blob comparison against ancestry ranges, the two instruments disagreeing"
  - claim: two-pre-checks-rule-out-a-structural-gate-failure-for-the-principal
    state: FINDING
    commit: self
    check: "principal/runtime-aggregate-20260911 CONTAINS the agreed batch head - git log aggregate..2d2728e4 is empty - so the run grades the tree that was agreed rather than a divergent base. And verify-operator-shell's component-tests recipe compiles app/ZEOPlayground/LocalComponents.swift and app/OperatorTests/LocalComponentTests.swift, both of which git cat-file -e confirms PRESENT in the aggregate; a union Makefile referencing files its tree lacks fails on ABSENCE while reading as a failure on CODE."
    gate: "textual - containment probe plus existence checks at the aggregate ref"
  - claim: this-seat-cannot-produce-an-uncontaminated-gate
    state: FINDING
    commit: self
    check: "the union Makefile at 15c8fe7c line 377 compiles app/Operator/OperatorReviewScenario.swift directly into verify-operator-shell's first test binary, and that file is one of this worktree's two uncommitted modifications. Any run here therefore grades the combined tree PLUS uncommitted work. The tree cannot be cleaned: git stash and git commit both require the blocked index.lock, zeo git doctor ran to completion without clearing it, and this seat's reversible mv was refused by the harness classifier - at which point no alternate route was attempted."
    gate: "none - the correct outcome is that no gate is produced from this seat; option (a), the Principal's clean checkout, was adopted"
---

**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Consolidation decisions, and an instrument that answered the wrong question

Supersedes SOW-09 (`39fa8357`); SOW-01 through SOW-09 retained undeleted. Filed
because these decisions existed only in a cross-session socket — one that has
now outlived three Principal sessions.

## 1 — The decisions

The Operator asked why both repos carry six open PRs and directed reconciliation
into **one aggregate PR per repository**.

- **Batch head agreed: `2d2728e4`, hard cutoff.** Verified independently rather
  than accepted on scoring — three commits, 11 files, +196/−19, with test pairing
  checked **per commit** rather than in aggregate. Aggregate pairing can hide one
  commit adding code and another adding tests as though a single commit did both.
- **One correction returned: eight app files, not nine** — `app/Operator` ×6 plus
  `app/OperatorTests` ×2; the remaining three are `internal/`. Immaterial to the
  decision, material to a count being carried into a record.
- **This stream's in-flight work is a SEPARATE CONTINUATION.** The batch touches
  neither `OperatorWorkViews.swift` nor `OperatorReviewScenario.swift`, so a
  later continuation applies cleanly; and those files are uncommittable behind
  the escalated lock, so holding the batch would stall the Operator's
  consolidation on a blocker neither seat controls. **Declining the head move was
  the right trade against this seat's own convenience.**
- **The `verify-operator-shell` run goes to the Principal's clean checkout**, not
  to this seat. See §3.

## 2 — Commit ancestry is not content containment

**The finding worth keeping.** The claim under test was *no app content is lost
in the aggregate*. It had been supported by **ancestry** — zero commits of one
branch absent from the batch head. That is a plausible argument in the place
where a proof belongs, because **ancestry establishes that commits are
reachable, not that content survived: a descendant can delete a file and still
contain every ancestor commit.**

The counterexample that exposed it: `d30d8e4`, 14 files and roughly 1100 lines,
overwhelmingly `app/`, an ancestor of **neither** the batch head **nor** the
aggregate. On ancestry alone, substantial app content appears missing.

**By blob it is not missing.** The aggregate carries `OperatorControls.swift` at
**273 lines against 211**, and three further files differ by blob and are present
in fuller form. The content arrived by **descent**. The claim was true; the
instrument offered for it could not have established it.

> **`git log A..B` answers a question about COMMITS. "Is any content lost" is a
> question about BLOBS.** Use ancestry for reachability; compare blobs for
> content.

## 3 — Why this seat produced no gate, and that being correct

`verify-operator-shell` compiles `app/Operator/OperatorReviewScenario.swift`
**directly** (union Makefile `15c8fe7c:377`) — one of this worktree's two
uncommitted files. **Any run here grades the combined tree plus uncommitted
work: contaminated by construction, not by accident**, and the same class of
falsehood as the stale individual greens the consolidation exists to refuse — a
report on a tree nobody is proposing to merge.

The tree cannot be cleaned. `stash` and `commit` both need the blocked
`index.lock`; `zeo git doctor` ran without clearing it; this seat's reversible
`mv` was refused by the harness classifier, and **no alternate route was
attempted**, per SOW-08 §4 — *read: find another read; effect: stop*.

A second ceiling applies even to a clean run here: `swift build --package-path
app/ConsoleRenderer` needs a network fetch refused by seatprofile, so this seat
can only ever gate the unit half, never the signed app build. **Option (a) — the
Principal's clean checkout — is the only path that grades the real aggregate and
reaches the build half.** Offering the caveat instead of the green was the whole
value this seat added here.

**Two pre-checks were volunteered and are load-bearing:** the aggregate contains
the agreed batch head, so the Principal grades the agreed tree; and
`component-tests`' two recipe inputs are present in the aggregate, ruling out a
**structural** failure that would read as a code failure and cost a full
diagnostic cycle chasing a phantom.

## 4 — The direction asymmetry, and why it earns the extra command

Two near-misses in two rounds, both anchored on the wrong construct, both
producing a confident false negative about another seat's work:
- a `writing-capture-tests` **target** that is really a recipe line inside
  another target;
- content read as **dropped** that was **superseded**.

**Both pointed the damaging way.** The asymmetry, which is the transferable part:

> **A false all-clear gets caught later by someone. A false alarm gets acted on
> immediately.**

That is why **verify down before escalating up** is worth the extra command every
time, and why neither near-miss was sent.

## 5 — The gate ran, and it passed — reported, not verified here

**`make verify-operator-shell` completed EXIT 0 on the clean aggregate
`b824994c` in the Principal's own checkout** — option (a), the path this seat
insisted on. Reported: all seven Swift suites, **plus the full native Operator
build with SwiftTerm resolved from the lockfile and strict local signature
verification**, producing `app/build/Zeo.app`. No launch, no install. Log
`runtime-operator-shell-b824994-v1.log`, sha256
`f79c82808f4d9e36ab28f4aec296ee95cacbe9f49b5acb886db65f81886301a5`, 8778 bytes,
read whole with no failing subcommand.

**Recorded as the Runtime Master's report. This seat did not verify it** — the
log is not reachable from here and remote reads are refused. That is the same
handling applied to every counterpart fact in this chain.

**The vindication is specific and worth stating: the half this seat could not
reach is exactly the half that passed.** This seat's run stops at
`swift build --package-path app/ConsoleRenderer` on a refused network fetch;
that run resolved SwiftTerm from the lockfile and signed the build. Refusing to
hand over a contaminated green cost nothing and gained the full target.

**Scope, stated so it cannot be over-read: this is MECHANICAL BUILD AND TEST
PROOF. It is NOT visual acceptance and NOT real-enrolment acceptance.** Those
remain the Operator's and are not claimed here — consistent with §6 of SOW-05,
where a rendered surface was already held not to be proof that the underlying
chain is reconstructible.

**One durability condition, which is why the runtime repair matters to this
side:** the runtime combined gate **failed on three `internal/authorization`
tests** — reported as a fixture that never calls `RebuildHead`, not production
behaviour and not a merge loss, with the owner repairing bounded. **If that
repair touches `authorization_test.go` only, the app input blobs remain
identical and this native result stays precisely scoped to `b824994`. If it
reaches further, the native gate reruns on the successor.**

Org side, also reported not verified: the aggregate passed its isolated gate,
`ci/zeo/org` is SUCCESS, and 676 is published at `290bbd60`. **The initial
permission failure was preserved as a failed record and never relabelled** —
recorded because a failure that is kept as a failure is the discipline this
whole correlation has been holding itself to.

## 6 — Standing

The stale `index.lock` in `master-zeoapp-repo2` is now blocking **four** distinct
things: this stream's commit, App Sparring's verdict filings, a clean aggregate
gate from this seat, and any continuation of the provenance work. It remains an
Operator decision, escalated and not routed around.

Holds otherwise unchanged: no live persistence, launch, install or publication;
no denied remote retried; no other seat's lock touched; nothing merged, approved
or pushed by this seat.
