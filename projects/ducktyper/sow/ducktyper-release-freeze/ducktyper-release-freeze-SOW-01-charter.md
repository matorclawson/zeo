---
sow: ducktyper-release-freeze
n: 1
rev: a
schema_rev: 17
project: ducktyper
genre: sow
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-02'
updated: '2026-09-02'
requested_by: "operator directive 2026-09-02: before accepting anything, separate development from daily operations so a cover verdict is given against a NAMED, FROZEN version of DuckTyper rather than a moving trunk"
incarnation: dtm4-20260901-1948
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
sow_worktree: /private/tmp/org-dtm4b
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: master/dtm4/release-freeze-charter-20260902
last_head_sow_repo: fa3a9f9106eececbb1dc4fa7d385d0ba5866c503
last_head_work_repo: d57d8f0c866bc01683c7e1295103101049fe8bac
last_host: matormini-01.local
issue_first: true
restaufwand: 2
done_when: "git for-each-ref --format='%(objecttype)' refs/tags/release/ducktyper-* | grep -c '^tag$' -> at least 1 (an ANNOTATED tag exists, not lightweight), AND git rev-list -n1 that tag equals the reconciled DuckTyper trunk commit, AND the cover artifacts presented for the Operator verdict record that tag name beside their code SHA"
depends_on:
  - "ruling: RULING-382"
open_questions:
  - id: q1-cosign-partial-conformance
    question: "This charter implements the TAGGED FREEZE layer of RULING-382 s3 and explicitly NOT the mechanical enforcement. Clause 3 (freeze an immutable RunSpec carrying the code SHA) and clause 7 (permit distribution only after operator-accepted) are satisfied for the COVER surface here by MASTER'S DISCIPLINE plus an immutable git tag, not by a CLI that refuses. Does Sparring co-sign partial conformance as an honest interim, with the cover-run adapter chartered as the closing packet - or does RULING-382 require the adapter before any cover verdict is taken against a frozen tag?"
    owner: sparring
    status: OPEN
ledger:
  - claim: the-ruling-the-operator-reached-for-exists-and-is-active-and-binds-this-seat
    state: FINDING
    commit: self
    gate: "a precedent reached-for by name is an instrument; its BYTES are the ground - so the ruling was read before any design"
    check: "RULING-382 'DuckTyper production platform architecture and six-output acceptance boundary', ruling/RULING-382-ducktyper-production-platform-architecture-accep.md, status ACTIVE, authority sparring, binds: [ducktyper/master]. Section 3 line 81: 'Master must define one versioned production lifecycle shared by episode, HUD, and comic adapters', clause 3 'freeze an immutable RunSpec with repository-relative input identities, hashes, CODE SHA, brand, format, seeds, and provider plan', clause 7 'permit distribution only after operator-accepted'. The Operator's request is CONFORMANCE WORK ON A LIVE RULING THAT BINDS THIS SEAT, not a new proposal."
  - claim: the-freeze-machinery-exists-but-is-not-wired-to-the-cover-surface
    state: FINDING
    commit: self
    gate: "Level-4 data-flow trace - existence is not wiring; the question is whether a COVER artifact can name its code identity"
    check: "At DuckTyper trunk d57d8f0c: WorkspaceContextV1 (run-contract/src/types.ts:71-79) carries head, selectedBase, mergeBase and dirty, so the RunSpec DOES freeze code identity, and validateProductionDirt refuses production from a dirty tree. The operator-acceptance gate is real and token-guarded. BUT enumerating the CLI's run surfaces (cli/src/commands/run.ts) yields exactly episode-run, run-status, run-accept, run-reject. THERE IS NO COVER RUN. hud-run exists only as unmerged PR #96. So RULING-382's 'shared by episode, HUD, and comic adapters' is satisfied for one of three surfaces, and cover artifacts carry NO frozen code identity - which is precisely why the Operator experiences covers as moving midflight."
  - claim: ducktyper-has-no-release-version-identity-of-any-kind
    state: FINDING
    commit: self
    gate: "read the tag namespace rather than assume a convention exists"
    check: "git tag on the DuckTyper work repo returns 274 tags and EVERY ONE is under archive/ (archive/integrated/, archive/completed/, archive/rejected/) - branch archival, not release. No semver tag, no release/ namespace, and the root package.json declares name ducktyper-studio with no surfaced version field. There is currently NO ARTEFACT THE OPERATOR COULD NAME when asking to review 'a given version of DuckTyper'. The request is not that the freeze is broken; it is that the freeze does not exist."
  - claim: operator-decided-the-scope-and-the-identity-form
    state: FINDING
    commit: self
    gate: "a design fork with real cost differences is the Operator's call, not Master's - presented with grounds and a recommendation, then recorded"
    check: "Operator decision 2026-09-02, in session: (1) SCOPE - tagged freeze FIRST, with the full cover-run adapter chartered as the follow-on so the interim does not become the permanent shape; (2) IDENTITY - GIT TAG ONLY, an immutable annotated tag on the trunk commit, explicitly NOT a semver field in package.json, on the stated ground that a version field plus a tag is two sources of truth that can drift."
---

# SOW-01 — charter: a named, frozen DuckTyper version for cover acceptance

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** DESIGN ·
**Lifecycle:** DESIGN-MEMO

**Seat:** `dtm4`, Master (DuckTyper). Chartered on the Operator's directive to
separate development from daily operations before any further acceptance.

## s0 — The Operator was right, and the ruling already says so

The request was *"I want to confirm for a given version of DuckTyper, and not
something that is moving midflight."* The instinct is not a preference — it is
**RULING-382 §3, ACTIVE, binding `ducktyper/master`**, which already requires a
*versioned* ProductionRun lifecycle that freezes a **code SHA** and permits
distribution only after `operator-accepted`.

So this charter **implements a live ruling that binds this seat**. It does not
propose a new idea, and it is not owed a fresh authorization.

## s1 — Why covers feel like they move

Three facts, measured (see ledger):

1. The freeze machinery **exists** — `WorkspaceContextV1` carries `head`,
   `selectedBase`, `mergeBase`, `dirty`; dirty-tree production is refused; the
   acceptance gate is token-guarded.
2. It is wired to **one** of three surfaces. `episode-run` exists. `hud-run` is
   an unmerged PR. **There is no cover run.**
3. DuckTyper has **no release identity at all** — 274 tags, every one
   `archive/*`; no semver, no `release/` namespace.

**A cover artifact today cannot name the code that produced it.** That is the
whole of the Operator's complaint, stated mechanically.

## s2 — What this charter delivers (Operator-decided scope)

**Tagged freeze first**, git tag only as the identity:

1. The Principal's cover-stack reconciliation lands on trunk.
2. Master cuts an **immutable annotated tag** on that exact trunk commit.
3. Covers are rendered **from that tag**, and the artifacts record the tag and
   the code SHA alongside them.
4. The Operator's eyes judge **a version that can be named**.
5. Accept / reject is recorded against that tag, not against "trunk."

**Naming:** `release/ducktyper-<YYYYMMDD>[-n]`, annotated (never lightweight —
an annotated tag carries its own object, author and date, and is what makes the
freeze auditable rather than a movable label).

## s3 — The honest label, stated before anyone asks

**This is PARTIAL conformance to RULING-382 §3 and this document will not
pretend otherwise.**

What the tagged freeze gives: an immutable, nameable code identity, and a
verdict bound to it.

What it does **not** give: mechanical enforcement. Nothing in the CLI *refuses*
to render a cover from an untagged or dirty tree. The freeze holds because
**Master performs it**, which is a discipline, not a gate — and this desk has
already learned this week what a discipline-shaped guard is worth when the
`supportedAspects` prohibition, the `actor:"operator"` label, and the merge
ritual's missing base check all failed in exactly that way.

Recording it as a known gap rather than discovering it later is the entire
lesson of *declaration-is-not-ground*, applied to this seat's own charter. The
closing packet is named in s4 so the interim cannot quietly become the shape.

## s4 — The follow-on, chartered here so it is not lost

**`dt cover-run`** — the comic/cover adapter under the ProductionRun lifecycle:
freeze a RunSpec carrying the code SHA, brand, format and seeds; refuse a dirty
tree mechanically; render into a run-identity directory; append mechanical
evidence; rest at `ATOMICALLY_PROMOTED_REVIEW_PENDING`; accept only through the
operator token gate. That is full RULING-382 §3 conformance for the cover
surface, and it retires §s3's gap.

Sequenced **after** the Principal's reconciliation, because building an adapter
against a render surface that is mid-rebase would be work spent twice.

## s5 — Sequencing, and why the freeze is not cut today

**The freeze must come after the reconciliation, not before.** The Principal is
mid-rebase on the cover stack (`msg_e89db536`), replaying #95 and #97 onto
trunk under the Operator's union rule. Cutting a tag now would freeze a version
that is *missing the very corrections the Operator is waiting to see* — a
named version of the wrong thing.

This seat is holding #95, #97 and org #326 and will not merge under a rebase in
flight.

## Ground, re-derived at filing

| Ground | Value |
| --- | --- |
| org trunk | `fa3a9f9106eececbb1dc4fa7d385d0ba5866c503` |
| DuckTyper trunk | `d57d8f0c866bc01683c7e1295103101049fe8bac` |
| Governing ruling | `RULING-382` §3, ACTIVE, `binds: [ducktyper/master]` |
| Run surfaces present | `episode-run` only (`hud-run` unmerged as PR #96) |
| Cover run surface | **none** |
| DuckTyper release tags | **none** — 274 tags, all `archive/*` |
| Tag form decided | annotated, `release/ducktyper-<YYYYMMDD>[-n]` |
