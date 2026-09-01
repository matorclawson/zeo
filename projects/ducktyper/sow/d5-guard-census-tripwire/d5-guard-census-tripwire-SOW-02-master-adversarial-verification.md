---
sow: d5-guard-census-tripwire
n: 2
rev: b
schema_rev: 17
project: ducktyper
genre: sow
status: FINDING
lifecycle: RECON
created: '2026-09-01'
updated: '2026-09-01'
supersedes: 1
requested_by: "d5-guard-census-tripwire#1 (the stream's own filing, graded here by the dispatching Master rather than accepted from its summary)"
incarnation: 9b04e443
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-d5-guard-census-tripwire
work_repo: same-as-sow_repo
work_worktree: /private/tmp/org-d5-guard-census-tripwire
branch: stream/dtm3-guardcensus/d5-guard-census-tripwire-20260901
last_head_sow_repo: de6aab0b398d4b5af9e106b13b7c5536617c5278
last_head_work_repo: de6aab0b398d4b5af9e106b13b7c5536617c5278
last_host: matormini-01.local
issue_first: true
restaufwand: 0
ledger:
  - claim: census-has-teeth-against-a-violation-the-stream-never-saw
    state: FINDING
    commit: self
    gate: "CLAUDE.md sec6 adversarial self-review, FORCE stance - a stream's own injection proves the shape it chose; only a shape the stream never considered proves the class"
    check: "Master planted a switch/case clause -- const dtm3Probe = (k: string) => { switch (k) { case \"RollingHill\": return 1; default: return 0; } } -- at transform-ordering.test.mts:45, a real scanned file, a fourth syntactic shape distinct from the stream's ternary. Census went RED: 'Census cannot classify 1 occurrence(s) -- escalate this packet to AST-based checking (Sparring PR #215 ruling)', naming transform-ordering.test.mts:45 and quoting the offending line in the failure text. TWO independent assertions fired: the census test and the JSON receipt check (by_bucket.UNCLASSIFIED expected 0, got 1). Both over-fire controls and the offender-regression control stayed GREEN."
  - claim: restore-is-byte-identical-after-master-probing
    state: FINDING
    commit: self
    gate: "never leave an instrument root mutated by a verification pass"
    check: "Master took its OWN pre-injection backup and sha256 before touching anything: 71182acbd58293cf0a97b631fe47d653cf44055548bc472677d75134f0b48b78. After both injections and both restores, shasum -a 256 transform-ordering.test.mts -> identical hash; diff against the backup -> EMPTY; grep -c dtm3Probe -> 0. Full suite after all probing: 8 files, 63/63 passed. Restore by cp of a single named file - no rm, no directory operation inside the instrument root."
  - claim: census-bounds-classification-risk-not-detection-risk
    state: FINDING
    commit: self
    gate: "measured boundary on the standing limitation Sparring granted in the PR #215 ruling, produced by adversarial probing and NOT reported by the stream"
    check: "Master planted a concatenation -- const dtm3Evade = \"Rolling\" + \"Hill\" -- in the same real scanned file. Suite went 63/63 GREEN. It evaded silently. This is NOT a defect against the census's stated domain (quoted string literals), and no regex can close it; it is the exact seam the tripwire does not cover, measured rather than reasoned."
  - claim: refusal-criteria-verified-by-master-not-by-the-stream
    state: FINDING
    commit: self
    gate: "every binding constraint in the dispatch, re-checked at the ground by the dispatching seat"
    check: "Zero DuckTyper production bytes: in /private/tmp/ducktyper-d5-instrument-guard-widening-20260901, git status --short EMPTY and git log origin/main..HEAD EMPTY, HEAD 3234da3e, trunk unmoved. v1 accepted archive re-verified BY MASTER AFTER all probing: shasum -c file-inventory-sha256-promoted.txt -> 41 OK, 0 FAILED. sow-lint on the stream's SOW-01 -> 1 passed 0 failed. PR #259 changedFiles = 1 (explicit pathspec held). No existing v2 harness file rewritten; one new file added."
---

# SOW-02 — Master's adversarial verification of the tripwire, and one boundary the stream did not report

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** FINDING ·
**Supersedes:** SOW-01 (which stays authoritative on what was built — this
revision grades it and retracts nothing)

## 0 — Why a second rev exists

The stream reported its own success, including its own injection test. Under this
corpus's FORCE stance that is an instrument, not a verdict: **a stream's own
injection proves the shape it chose, not the class.** The dispatching Master
re-ran the load-bearing claim against an offense the stream had never seen.

**The tripwire passed.** SOW-01's claims stand. This rev records the independent
proof and one thing SOW-01 does not contain.

## 1 — The teeth test, by a shape the stream never considered

The stream proved teeth with a ternary. Master planted a **`switch`/`case`
clause** — a fourth syntactic shape, distinct from the assertion-position and
comparison-position offenders the guard already knew and from the ternary — into
`transform-ordering.test.mts:45`, a real scanned file.

The census went **RED**, and the failure text is worth quoting because its quality
is the point:

> `Census cannot classify 1 occurrence(s) -- escalate this packet to AST-based checking (Sparring PR #215 ruling):`
> `  transform-ordering.test.mts:45: const dtm3Probe = (k: string) => { switch (k) { case "RollingHill": return 1; default: return 0; } };`

It names the file, names the line, **quotes the offending text**, and **states the
remedy inline** — the escalation the ruling mandates is in the failure a future
reader will actually see, not in a document they would have to find. Two
independent assertions fired (the census test and the JSON-receipt check), and
all three passing controls stayed green, so the census **generalizes** the guard
rather than loosening it.

## 2 — The boundary, measured — and the precise words for it

Master also planted a **concatenation**: `const dtm3Evade = "Rolling" + "Hill";`.
The suite went **63/63 green**. It evaded silently.

**This is not a defect.** A concatenated value is outside the census's stated
domain — quoted string literals — and no regex can see it. But the standing
limitation must now be stated in its precise form, because the loose form is
actively dangerous:

> **The census bounds CLASSIFICATION risk, not DETECTION risk.** It guarantees
> that nothing it *sees* is silently mis-bucketed. It guarantees nothing about a
> domain value **constructed** rather than written as a literal.

A future packet must not read a green census as proof of absence. Only AST or
dataflow closes that seam — which is precisely where the PR #215 ruling already
routes an escalated packet. This filing names the seam so the escalation trigger
is understood as *narrower than intuition suggests*.

**The stream did not report this**, and it was not asked to — its charter was to
build the tripwire, and it built it correctly. Finding the boundary is the
grading seat's job, and recording it is why this rev exists rather than a chat
message (§CHANNEL-DISCIPLINE: a finding lives in a SOW, or the next reader never
sees it).

## 3 — One credit to the stream, recorded because credits are evidence too

The stream inferred `schema_rev: 18` from CLAUDE.md's body text, ran the linter,
found canonical was **17**, and **trusted the tool over its own read.** That is
instrument-over-memory applied in the hardest direction — against one's own
reasoning — and it is the same discipline that produced this whole verification
chain. Worth a line in the record.

## 4 — What is still in force

**Sparring's refusal criterion stands and Master is holding it:** *no
guard-leaning packet dispatches before the tripwire lands.* PR #259 is **open**,
not merged. Master does **not** merge on a protected trunk (`main` verified
`protected: true`), so landing is the Operator's act after Sparring's grading.
A green re-run by the dispatching seat does not substitute for the criterion —
the criterion says *lands*, and it has not landed.
