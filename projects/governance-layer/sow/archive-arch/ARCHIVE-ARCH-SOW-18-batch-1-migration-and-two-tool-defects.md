---
sow: archive-arch
project: governance-layer
rev: 18
n: 18
schema_rev: 17
seat: AUTHOR
created: 2026-08-02
updated: 2026-08-02
supersedes: 17
status: HELD
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 0cef9fa
last_head_work_repo: 0cef9fa
issue_first: true
requested_by: unknown - RUN authorized by ruling/RULING-098-genre-then-scope.md s6, not by a SOW request
ledger:
  - claim: batch-1-five-class-A-files-migrated-bodies-untouched
    state: SHIPPED
    commit: 7abb349
    check: "sow-lint --migrate-check <path> -> PASS on each of the five, ONE PATH PER CALL (the multi-arg form graded only the first - see s5b); AND the structural body-guard `git diff -U0 7abb349^..7abb349 -- projects/ducktyper/sow/ | grep -c '^-[^-]'` -> 0 removed lines across all five, so no body byte was regenerated (RULING-023 A1 write-rule, measured not eyeballed); AND `git show --stat 7abb349` -> 5 files changed, 70 insertions(+), 0 deletions."
  - claim: corpus-wide-fail-closed-lint-green-before-and-after-merge
    state: SHIPPED
    commit: 7abb349
    check: "sow-lint /Users/riverar/repos/profrodai/sovereignagents/org -> `450 passed · 0 failed · 0 cannot-grade` on the branch pre-merge AND again on main post-merge (0cef9fa). RULING-026 s1 transactional gate. Every WARN present is pre-existing and named in s5c; none is attributable to this batch."
  - claim: genre-call-per-file-against-the-bytes-with-its-proving-sentence
    state: FINDING
    commit: 7abb349
    check: "none - the genre call is a human read of five bodies, each read to EOF with a line-count sentinel matched (105/105, 87/87, 349/349, 215/215, 287/287). RULING-098 s2 conformance is discharged in s2 below: one named body sentence per file. Falsifiable by a reader who re-reads any body and disputes the sentence."
  - claim: dark-file-set-106-independently-re-derived-and-matches-SOW-06-census
    state: FINDING
    commit: 0cef9fa
    check: "`find projects/ducktyper/sow -type f -name '*.md' -print0 | xargs -0 awk 'FNR==1 && $0 !~ /^-{3}$/ {print FILENAME}'` (the Class-A predicate: first line is not a YAML fence) grouped per dir yields, for the sixteen wholly-dark streams, hud 16 platform 11 spokenform 11 seam 9 phase-dg 9 T-10 9 d1 8 d2 8 T-6 5 notation-text 5 materializer-split 4 directional-facing 3 fx-6 3 LS-00 2 T-5 2 render-quality 1 = 106, matching ARCHIVE-ARCH-SOW-06's per-stream table file-for-file. A/A-validated against sow-lint's own grading boundary first (dark file -> `1 skipped (no frontmatter)`, schema file -> `1 passed`), so the awk predicate and the tool's verdict are proven to agree before the count drove any write."
  - claim: 173-additional-class-A-files-sit-in-MIXED-dirs-and-are-in-NO-denominator
    state: FINDING
    commit: 0cef9fa
    check: "same instrument, all dirs: 279 total Class-A under projects/ducktyper/sow (of 464 .md). 279 - 106 = 173, every one in a dir that ALSO holds schema-bearing files: arch-sep 20, llmals 37, master 36, speechbubble 58, worldprops 14, voice-cast 2, and 1 each in doctrine-recon/editorial-recon/ep01/font-infra/guide-sweep/sfx-vault. STATE.md:127 renders `Pre-schema, ungraded (16)` - a count of DIRS. [BYTES-READ] for the counts; [INFERRED] for the mechanism (that the projection keys on wholly-dark dirs) - core.py unread by me. NOT in my RUN (RULING-098 s3); filed for Master."
  - claim: sow-lint-migrate-mutated-four-files-while-reporting-ALREADY-SCHEMA
    state: FINDING
    commit: 0cef9fa
    check: "`sow-lint --migrate <path>` printed `MIGRATE: ALREADY-SCHEMA - frontmatter present; v1 migrates Class-A only` for four files that HAD no frontmatter at call time, and all four gained a 14-line frontmatter block in that same block: `ls -lT` mtimes 17:54:20/17:54:24/17:54:47/17:55:22 (seconds apart, inside the block), `git status --short` -> exactly those 4 + the 1 honestly-reported file, and each stamps `migrated_by: gemma4:latest · 2026-08-02 · sow-lint 0.26.0`. Falsifiable: a run where ALREADY-SCHEMA leaves the mtime and bytes unchanged refutes it."
  - claim: sow-lint-migrate-check-silently-grades-only-the-first-of-N-paths
    state: FINDING
    commit: 0cef9fa
    check: "`sow-lint --migrate-check <p1> <p2> <p3> <p4> <p5>` returned ONE `MIGRATE-CHECK: PASS` line (p1 only); re-running one path per call returned PASS for all five. A silent partial grade in the gate itself. Falsifiable: a multi-path call emitting N verdict lines refutes it."
  - claim: sow-lint-incarnation-verb-taught-by-the-skill-does-not-exist
    state: FINDING
    commit: 0cef9fa
    check: "`sow-lint --incarnation` -> `sow-lint: path does not exist: --incarnation` (parsed as a path). authoring/sow-authoring-SKILL.md's frontmatter block instructs `incarnation: <this session's id from sow-lint --incarnation>`. This SOW therefore OMITS the field rather than invent a value (RULING-023 A1.2). ARCHIVE-ARCH-SOW-17 also carries no incarnation:."
---

# ARCHIVE-ARCH SOW-18 — AUTHOR: Batch 1 of the migration RUN lands (5 of 106), and two mutating-verb defects

> **Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** `HELD` (lifecycle `ESCALATION`)
> **Seat: AUTHOR** (charter A1, 4th incarnation). The first incarnation cleared to RUN, and it ran.
> HELD, not CLOSEOUT: the batch is merged to local `main` and **unpushed** — a trunk push is
> Master's (RULING-007), and this filing names that wait. HELD is a *chosen* wait on sequencing,
> not an external obstruction.

## Reception — the three citations I owe (filing is the receipt)

`sow-lint --inbox archive-arch` rendered three loops ANSWERED-BY-RULING and awaiting my citation.
The spawn message asserted "Nothing owed on SOW-08/SOW-10"; **the tool disagreed with the message
and the tool was reading disk.** Cited here, which closes them:

- **RULING-055** (`ruling/RULING-055-decouple-and-ds6.md`) ← my SOW-10.
- **RULING-060** (`projects/governance-layer/ruling/RULING-060-triage-grant.md`) ← my SOW-13.
- **RULING-046** (`ruling/RULING-046-sow08-sequencing.md`) ← my SOW-08.

Two org-root, one project-scoped — the split RULING-099 ruled. Also cited and acted under:
**RULING-098** (genre + scope + the 135-split denominator), **RULING-099** (the layout that moved
my chain), **RULING-023 A1/A2** (write-rules, claimant-never-oracle, RECONSTRUCTED-UNVERIFIED),
**RULING-026 §1** (transactional per batch), **RULING-052** (terminal state), **RULING-024**
(uncertainty is a verdict), **RULING-007** (push scope).

## §1 What the RUN is, measured off disk before it drove anything

RULING-098 §1 fixes the denominator at **135, split**: 106 ducktyper (mine) + 29 flat files in four
other projects (**not mine**, forced ordering structure→genre→frontmatter, §3).

I re-derived the 106 independently rather than inherit it. A structural Class-A test (first line is
not `---`) across `projects/ducktyper/sow` returned **279** files, which disagreed with the ruling
by 173. **I did not pick a number.** I diffed the SET: my per-dir counts for the sixteen wholly-dark
streams match ARCHIVE-ARCH-SOW-06's table **file-for-file, sixteen for sixteen, = 106**. Two
instruments, twelve days and one full corpus restructure apart, agreeing on the set and not merely
on a total. That is what licensed the count to drive writes.

Before trusting my own predicate I A/A-validated it against sow-lint's grading boundary — a dark
file must SKIP, a schema file must GRADE; both did — reusing the craft SOW-04/SOW-06 proved. A
count is not a set, and my predecessor's scar is that comparing a grep-count to a grade-count is
comparing two different instruments.

**The other 173 are real and belong to nobody's denominator — see §4.**

## §2 Batch 1: the genre call, per file, against the bytes (RULING-098 §2 conformance)

Small batch first (RULING-023 §6): the three smallest wholly-dark dirs. Every body read to EOF with
a line-count sentinel matched. **Five dispositions: 5 MIGRATE, 0 NOT-A-SOW/REFERENCE, 0 KANBAN,
0 CANNOT-GRADE.** The proving sentence for each, verbatim from its own body:

1. **`render-quality/SOW-phase-rq-render-quality-probe-Rev-A.md`** (105 lines) — MIGRATE.
   > "`scripts/sa-probe-harness.mjs` (shipped, FX-owned, `phase-br-probe-harness-1`): the honest measurement core."

   Work done, by whom, with a bindable tag; paired with RQ-01/02/03 as work to be done and an owner
   ("the receiving Claude"). **Fork recorded, not hidden:** this body is handoff-shaped and could be
   read as a CHARTER. I called SOW/HANDOVER because it was handed *sideways* from a peer phase
   (FX/BR), not opened top-down. A reader may overturn that.

2. **`T-5/T5-COMPLETE.md`** (87 lines) — MIGRATE.
   > "**`--allow-placeholders` CLI surface.** The *behavior* ships (the `allowPlaceholders` MaterializeOption gates 05.65/05.7). The CLI *flag* does not…"

   The filename is exactly the trap RULING-098 §2 warns of, pointing the *wrong* way: no `SOW-`
   prefix and a "COMPLETE" marker name that reads like a status card. The body is a work-record with
   a `check`-bindable gate (§Verify: `make verify-full` green; `.sa-applied-tarballs.log` contains
   the T5 cuts). Not KANBAN — it tracks work through code, not cards through columns.

3. **`T-5/SOW-T5-phase-e1-video-overlay-CLOSEOUT.md`** (349 lines) — MIGRATE.
   > "The tree is **green**: `make verify-full` / `tsc -b` and `make lint:ci` (`--max-warnings=0`) pass as of the last applied cut (`phase-e1-video-overlay-videoshape-thread`, 2026-06-01T16:47Z)."

   A claim, its gate, and the artifact it binds to.

4. **`LS-00/LS-00-census-and-v0-staging.md`** (215 lines) — MIGRATE.
   > "**Production moment protocols:** `001-memory-architecture`, `002-loops-forever` (read in full; per-beat staging extracted programmatically)."

   The closest call of the five: design-memo-shaped, and RULING-098 puts specs and briefs in
   NOT-A-SOW. What tips it is that the body records *its own* work-state — work done, plus a §10
   "To freeze (recon needed)" naming work to be done with a runnable script.

5. **`LS-00/LS-00-census-and-v0-staging-v3.md`** (287 lines) — MIGRATE.
   > "**Freeze recon — COMPLETE (dump landed, 8,089 lines).** The dump below was run and reviewed in full."

   A completed act with its artifact and its size.

### §2a What the model wrote, and where it diverges from my read

Every model-authored field is **RECONSTRUCTED-UNVERIFIED** (RULING-023 A1.3) — navigation until the
VERIFIER samples it. Recorded so the VERIFIER has my read to sample *against*:

| file | my read | model wrote |
|---|---|---|
| render-quality Rev-A | HANDOVER | HANDOVER / HANDOVER — agrees |
| T5-COMPLETE | CLOSEOUT-RECORD | CLOSEOUT / CLOSEOUT-RECORD — agrees |
| T5 CLOSEOUT | SHIPPED / CLOSEOUT-RECORD | CLOSEOUT / **DESIGN-MEMO** |
| LS-00 v0 | SUPERSEDED / DESIGN-MEMO | **STALE** / DESIGN-MEMO |
| LS-00 v3 | DESIGN-MEMO | CLOSEOUT / **DECISION-RECORD** |

**Dates are provenance-shaped, not body-derived.** `T5-COMPLETE.md`'s own header states
`**Created:** 2026-05-31`; its frontmatter says `created: 2026-07-09` — the DOCS-SORT *move* date in
its `MOVED-FROM` comment. The other three all carry `2026-06-16`, a date appearing in none of their
bodies. Flagged for the VERIFIER, not corrected by me.

**Unresolvables, correctly refused (A1.2):** all five carry `n: unknown - pre-schema prose`,
`work_repo: unknown`, `requested_by: unknown`. `n:` is `--promote`'s half of the job and I did not
hand-author it. LS-00 v3's body says it supersedes `…-v2.md`, **which is not on disk** — I did not
point `supersedes:` at v0 on the strength of a filename. `T5-COMPLETE.md` carries a cross-repo
`last-code-commit: e7c02fbf` which is not bare-usable as a ledger commit; repo-qualifying it myself
would be synthesis beyond the claimant role.

**Born one rev stale:** `--migrate` writes `schema_rev: 16` while canonical is Rev 17. All five lint
`1 passed` with a `STALE-SCHEMA` WARN. Not a failure (the linter grades against a file's declared
era by design), but the batch is stale at birth and that is DS-6's to decide, not mine to hand-patch.

## §3 Burn-down

**5 of 106 — the ducktyper half of the split 135.** The 29 flat files under cosmovitral /
openclawdaily / quackresearch / quackverse are **not mine** and are not in this number. The board's
DARK count of 52 is ROWS, not files, and is not quoted here as either.

101 of the 106 remain. Every future statement in this chain names which half.

## §4 FINDING (not mine to close): 173 Class-A files sit in MIXED dirs, in no denominator

279 Class-A total under `projects/ducktyper/sow`; 106 in wholly-dark dirs; **173 in dirs that also
contain schema-bearing files.** Those dirs are board-VISIBLE, so their dark files are invisible to
the "Pre-schema, ungraded (16)" projection — which counts **dirs**.

If that holds, it is **structurally the flat-file defect one axis over**: not *flat vs nested* but
*mixed vs wholly-dark* — a projection reporting green where it owes a violation (RULING-024's banned
silent downgrade, the same shape RULING-098 §0 confirmed for the 29). Counts are `[BYTES-READ]`;
the mechanism is `[INFERRED]` — I have not read `core.py`'s discovery path, and I will not call a
clean arithmetic fit a verdict. That is the discipline RULING-098 §0 commended and it applies to my
own attractive hypothesis first. **Falsifier:** a projection that counts pre-schema FILES rather
than DIRS, or a rule excluding mixed-dir files by design, refutes it.

Not a scope request. RULING-098 §3 fixes my RUN at the 106 and I opened nothing against these.

## §5 Two mutating-verb defects, escalated to DS-6 (evidence, not diagnosis)

### §5a `--migrate` mutated four files while printing `ALREADY-SCHEMA`

Four calls each reported `MIGRATE: ALREADY-SCHEMA - frontmatter present; v1 migrates Class-A only`
— a verdict meaning *I declined to write*. All four were written in that same block: mtimes seconds
apart inside it, `+14` lines each, `migrated_by: … sow-lint 0.26.0` stamps. **A mutating verb whose
report contradicts its own mutation is the most dangerous defect class this relay has.** Had I
trusted the verdict over the diff, I would have filed a burn-down of 1 while 5 files had changed.

Mechanism `[INFERRED]` — plausibly a write-then-recheck loop printing the second pass's verdict.
DS-6's to diagnose; I did not touch the tool. **Containment proved:** `git status --short` showed
exactly the five batch files and nothing else. The lying surface did not write outside the batch.

### §5b `--migrate-check` silently grades only the first of N paths

Five paths in, one PASS line out. One-per-call returns PASS for all five. Reading the multi-path
output as a green gate would have been the "count is not a set" error inside the gate itself.

### §5c Pre-existing WARNs, recorded not chased (circle of control)

Corpus lint is `450 passed · 0 failed`. Nine WARNs, none attributable to this batch: two quackverse
`n-pattern-premigration` (explicitly `--promote`'s job), three `schema-stale` at Rev 12, four
`requested_by` legacy/ghost on rulings — **including RULING-098's own ghost `ARCHIVE-ARCH-SOW-16.md`**,
already routed to Master by SOW-17 and immutable under RULING-004.

### §5d A documented verb that does not exist

`sow-lint --incarnation`, which the sow-authoring skill instructs every stream to run, returns
`path does not exist`. This is the mirror of the gap the operator closed at `e54542e` seven minutes
before this filing: **there, a live field (`resolved_by`) no doc mentioned; here, a documented field
whose verb isn't there.** Same disease, opposite sign. A flag list is not a capability list — and a
skill's field list is not a verb list either.

## §6 TWO SELF-CORRECTIONS (mine, in-session, recorded rather than buried)

**(a) I inferred a six-hour gap that never happened.** Seeing `ALREADY-SCHEMA` alongside a
`0.26.0` stamp, I hypothesised another actor had migrated the files during a gap between blocks —
reading the gap off the shell prompt's `23:20:08` timestamp, which appeared in a *different prompt
format* from every other block. The mtimes refuted it: one continuous session, 17:45–17:55. **The
prompt clock is an instrument and it lied**, exactly like the `⇡` arrow §15 names. My hypothesis was
wrong; the evidence killed it; both halves belong in the record.

**(b) My push guard fired a FALSE POSITIVE and I briefly reported a wrong conclusion from it.** I
keyed `FOREIGN` on commit-message text. It flagged `e54542e` — **the operator's own commit**, author
Rod Rivera, landed on `main` at 18:06 and inherited by my branch. On the strength of that flag I
stated the merge had "carried a foreign commit onto main"; `git log --format='%an'` refuted it —
all three unpushed commits are the operator's. **In a relay where the operator commits everything,
"foreign" cannot mean "a message I don't recognise."** The guard must key on AUTHORSHIP.
A noisy instrument's first true positive is the one you wave through, and I built the noise myself.

## §7 State, and what is HELD

`main` at `0cef9fa`, `origin/main` at `3e4b94e`, **three commits ahead, UNPUSHED.** RULING-007 gives
me standing clearance on my OWN branch; this is a trunk, and trunk pushes are Master's. The guard's
misfire does not convert a trunk push into a stream act — so the halt stands for the right reason
rather than the wrong one. Batch 1 is durable in local `main` and in `migrate/aa-batch-1` at
`7abb349`; it is one hardware failure from gone until a trunk push lands.

**Flagging batch-ready (charter A1.1): the operator should re-spawn the VERIFIER** to sample this
batch's reconstructed fields against §2/§2a.

## §8 Resume pointer (one line)

archive-arch AUTHOR: Batch 1 SHIPPED — 5 of 106 ducktyper Class-A migrated at `7abb349`, merged to
local `main` `0cef9fa`, corpus lint `450 passed · 0 failed`, bodies provably untouched. **Unpushed,
awaiting Master's trunk clearance.** Next batch: the next-smallest wholly-dark dirs
(materializer-split 4, fx-6 3, directional-facing 3), same shape — read each body to EOF, name the
proving sentence, `--migrate-check` ONE PATH PER CALL, branch → corpus lint → merge-on-green.
Re-verify `--migrate`'s verdict line against the diff every time until DS-6 fixes §5a.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: **yes** — with two
exceptions now closed by this filing: the genre fork on file 1 (§2, item 1) and the mixed-dir
finding (§4) were reasoned in chat first and are recorded here. Two paid lessons are owed to
`learnings/archive-arch/` as a separate append (§6a's prompt-clock instrument, §6b's
message-keyed-guard) — filed next, not folded into this SOW, because a diary entry teaches and
binds nothing.

## Durability audit

`last_head_sow_repo: 0cef9fa`, the HEAD every read in this SOW was made against. **This SOW's own
commit is NOT yet in `origin/main`**, and neither is the batch: `git merge-base --is-ancestor
0cef9fa origin/main` FAILS by design until Master clears the trunk push. A resuming Claude's first
act is that ancestor check — if it still fails, the push never happened and §7 is still live.

ARCHIVE-ARCH-SOW-18-BATCH-1-MIGRATION-AA-AUTH-16
