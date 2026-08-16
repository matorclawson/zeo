---
sow: dep-lint
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: a
status: FINDING
lifecycle: RECON
execution_model: AGENT
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 6d7535afa05bf4e8d35d15bcf157b3383eaf3ed2
last_head_work_repo: 6d7535afa05bf4e8d35d15bcf157b3383eaf3ed2
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'Fold it or file why not' projects/ducktyper/ruling/RULING-091-brand-neutral-package-clarification.md -> hit at line 202 (RULING-091 reception line addressed to DEP-LINT, unanswered anywhere in this stream's own chain)"
---
# RECON — dep-lint — chain archaeology (RULING-241)

> This stream is already board-visible (`zeo --board`: HELD, RESTING) with a single filed SOW.
> This RECON reads that one file plus its cited rulings and the wider corpus's references to
> `dep-lint` to EOF, and records what is there. No stub is filed (this stream is not dark); no
> status is changed.

## 0. The chain, in full
1 file. Birth: `projects/ducktyper/sow/dep-lint/DEP-LINT-SOW-01-charter-dependency-direction-gate.md`
(commit `9ea53bc`, 2026-08-02, moved here under the `projects/` restructure; content itself
authored 2026-07-24 per commit `36e85ed` at its pre-restructure path
`ducktyper/sow/dep-lint/DEP-LINT-SOW-01-...md`). 87 lines, read in full. `rev: a`, `n: 1`,
`status: HELD`, `lifecycle: DESIGN-MEMO`. This is the whole chain — read, not truncated.

`zeo --inbox dep-lint`: 1 document, all readable, 0 truly-open, 0 answered-by-ruling, 0
resolved, 0 by-supersession. No `learnings/dep-lint/` directory exists on disk.

## 3a. The DoD as first stated, and what the last (only) rev claims
DoD as stated, `DEP-LINT-SOW-01:46-52` (section C): four items — (1) the gate red-tests on a
known leak and green-tests on a clean package, both demonstrated not asserted; (2) wired into
`make verify`; (3) a MEASURED baseline filed with its reproduction command, "Never the estimated
53"; (4) `make verify-full` green twice at full depth.

The last (and only) rev's claim about that DoD is explicit non-completion:
`DEP-LINT-SOW-01:84-86` — "**F. Resume pointer** — Nothing built. On spawn: section E." The
file's one ledger entry (`DEP-LINT-SOW-01:23-26`) claims only that the CHARTER was "refreshed
into bytes" (i.e., the operator's directive to keep standing work in bytes was carried out),
never that any DoD item shipped. `held_on` (`DEP-LINT-SOW-01:12`) states the block plainly: "the
operator's spawn word... nothing is built and nothing waits on a stream." This is a HELD (chosen
wait), not a BLOCKED (external obstruction) per the status enum's own distinction — consistent
with the filed `status: HELD`.

Cross-check against the chartering ruling: `RULING-053-engine-split-phase-0.md:46-54` states the
same four-item DoD in the same order (red-test/green-test, wired into `make verify`, MEASURED
baseline never the estimate, plus a fencing-not-fixing boundary) — the charter is a faithful
restatement, not a drift. `RULING-053:46-54` does not itself state item 4 ("`make verify-full`
green twice") — that is the charter's own addition, consistent with the standing certification
doctrine (CLAUDE.md §10) rather than a contradiction.

## 3b. Ideas raised in one rev, absent from later revs
N/A by structure: this chain has exactly one rev, so nothing can be shown dropped BETWEEN this
stream's own revs. The two design cruxes the charter poses as open work for a future spawn —
D.1 the ratchet mechanism ("baseline-and-ratchet, allow-list with the count, or path-scoped: the
stream designs it and states the choice", `DEP-LINT-SOW-01:54-58`) and D.2 the seam-2 shim
carve-out (`DEP-LINT-SOW-01:59-63`) — were never carried forward because no later rev exists to
carry them; they are UNSTARTED, not dropped.

One idea from the WIDER corpus never entered this stream's own chain at all:
`RULING-091-brand-neutral-package-clarification.md:150-153` (§4) names a "**DEP-LINT neutrality
assertion**" mechanism (a package self-declares neutrality; the lint fails if its import graph
grows `@sa/*`, a renderer, or brand tokens) and states it is "**deliberately NOT chartered**...
named here so a future stream does not invent it." Grep confirms it is absent from dep-lint's own
file: `grep -n "neutrality assertion" projects/ducktyper/sow/dep-lint/*.md` → no hit. This is not
a dropped idea (the ruling itself disposes it as "moot today, not chartered") — it is an idea
that never crossed INTO this chain, recorded here so a future dep-lint spawn does not have to
rediscover it by re-reading RULING-091 cold.

## 3c. Claims asserted without a check
None found. The chain's only ledger claim (`DEP-LINT-SOW-01:23-26`,
`charter-refreshed-into-bytes-so-the-spawn-never-depends-on-a-transcript`) carries a falsifiable
check ("read RULING-053 s3 and compare") that this recon exercised directly —
`sed -n '46,54p' projects/ducktyper/ruling/RULING-053-engine-split-phase-0.md` confirms the
charter's section C restates RULING-053 §3's DoD faithfully (see 3a). No `SHIPPED` claims are
present in the chain to audit — the charter is honest that nothing shipped (3a).

## 3d. Open questions answered in prose
None found. `DEP-LINT-SOW-01:57-58` poses the ratchet-choice as an open question ("the stream
designs it and states the choice") and the file ends without answering it (section F: "Nothing
built"). `grep -n "the stream designs it and states the choice" DEP-LINT-SOW-01*.md` → hit at
line 58, unresolved by anything later in the same file (there is nothing later).

## 3e. Blocked, held, or deferred items, and whether a ruling landed
- **HELD on the operator's spawn word** (`DEP-LINT-SOW-01:10,12`) — chosen wait, not an
  obstruction. Corroborated as still the state through at least 2026-08-07 by four independent
  Master SOWs, none of which report a spawn: `projects/ducktyper/sow/master/master-SOW-42-lane-
  reopened-and-the-board-lies.md:192` ("`dep-lint` stay HELD... awaiting a spawn word and I am
  not giving"), `master-SOW-43-lane-reopened.md:164`, `master-SOW-44-lane-reopened.md:122`
  ("`acting`, `audience-eval`, `dep-lint` still HELD"), `master-SOW-46-airgap-discharged.md:122`
  ("`dep-lint` HELD awaiting a spawn word"). No Master SOW newer than `master-SOW-46`
  (2026-08-07) exists on disk (`ls projects/ducktyper/sow/master/*.md` highest is SOW-46), and
  `stream-index.md:28` / `STATE.md:32` both still show `dep-lint` at `n:1, HELD` as of this
  session (2026-08-16) — so the HELD state is current, not stale.
- **RULING-091 directs DEP-LINT by name and is UNANSWERED in this chain.**
  `projects/ducktyper/ruling/RULING-091-brand-neutral-package-clarification.md:151-155` (§5.2)
  finds `stickers.ts:20-21` hardcoding `INK = "#2A2520"` under a comment naming it the `@sa/brand`
  INK token inside a shared ENGINE module — "the DEP-LINT gate greps imports and will walk
  straight past it... **Referred to DEP-LINT as a leak class its charter does not currently
  catch.**" The reception line at `RULING-091:202` reads verbatim: "**DEP-LINT:** §5.2 is a leak
  class your charter does not catch — a brand token as a string constant in an engine module.
  Fold it or file why not." This ruling landed 2026-07-29, six days after `DEP-LINT-SOW-01`
  (2026-07-23), and no later dep-lint filing exists to fold it or state why not — confirmed by
  `find . -iname "DEP-LINT-SOW-0[2-9]*"` returning nothing prior to this recon. Note:
  `zeo --inbox dep-lint` reports 0 answered-by-ruling for this stream, which does not surface
  RULING-091's directed-but-unrequested reception line — the inbox check appears keyed to
  rulings that answer a `RULING-REQUESTED` this stream itself filed (dep-lint never filed one;
  it has never spawned), not to rulings that address a HELD stream by name unprompted. Recorded
  here since the corpus grep, not the inbox tool, is what surfaced it.
- No other ruling citation in `DEP-LINT-SOW-01` (`RULING-062` §3, `RULING-072` §1-2,
  `RULING-073` §3, `RULING-082`) states anything pending on dep-lint specifically; all four are
  general ducktyper filing-discipline citations (three-entity separation, commit-by-pathspec,
  sow-lint CANNOT-GRADE, `.episode-cache/` tracked) and all four resolve on disk as cited
  (verified: `grep -n "^## " projects/ducktyper/ruling/RULING-062-...md` /
  `RULING-072-...md` / `RULING-073-...md` / `RULING-082-...md`, each section number matches
  what `DEP-LINT-SOW-01` cites it for).
- **External corroboration nothing has shipped:** `projects/ducktyper/sow/d2-watcher-voice/
  D2-WATCHER-VOICE-SOW-01-gate-fix-and-freshen.md:92` records, from a different stream, "the
  DEP-LINT gate (053 s3) is NOT yet wired into this repo's `make verify`" — an independent,
  dated confirmation that the gate remains unbuilt.

## F. Orphan artifact found in passing (not asked for; recorded because found)
A byte-differing duplicate of `DEP-LINT-SOW-01` is tracked and still present on disk at
`ruling/DEP-LINT-SOW-01-charter-dependency-direction-gate.md` (top-level `org/ruling/`, NOT
`org/projects/ducktyper/sow/dep-lint/` — the wrong directory for a SOW). `diff` against the
canonical copy shows exactly one differing line: the stray copy's frontmatter reads `n: "01"`
(quoted) where the canonical reads `n: 1` (unquoted) — the stray predates commit `bce3c0d`
(2026-07-24, "unquote the n field on this seats six filings so the board can parse them a
quoted n passes the linter but renders UNKNOWN") and was never removed once the corrected copy
landed at its proper path. `stream-index.md` and `zeo --locate dep-lint` both resolve only the
canonical copy, so the stray is currently inert, but it is a live tracked file a future
path-based grep (`find . -iname "DEP-LINT-SOW-01*"`) will still surface twice.

## Self-check performed before filing
Every citation above was re-grepped against the live files in this session (not recalled from
memory): `DEP-LINT-SOW-01` lines 10,12,23-26,46-58,84-86; `RULING-053` lines 46-54;
`RULING-062` §3 heading; `RULING-072`/`RULING-073`/`RULING-082` section headings;
`RULING-091` lines 151-155 and 202; `master-SOW-42/43/44/46`; `D2-WATCHER-VOICE-SOW-01:92`;
`stream-index.md:28`; `STATE.md:32`; the stray `ruling/DEP-LINT-SOW-01-...md` diff. All resolved.
