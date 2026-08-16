---
sow: quackverse-track-B
project: quackverse
rev: 11
n: 12
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 11
status: FINDING
lifecycle: RECON
done_when: "n/a - RECON, not a WORKING artifact"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: e10a860
last_head_work_repo: cc521383
issue_first: true
requested_by: "RULING-241 (chain-archaeology program) via the ARCHAEOLOGY Master, spawned as a zeo-fact-finder seat against project quackverse, stream track-b. This variant is RECON-ONLY: the chain is already board-visible RESTING/CLOSEOUT, so no stub is filed and no status changes."
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    gate: "none - recon citation re-grep, not a project verify gate"
    check: "grep -n 'Two-desktop rule' projects/quackverse/sow/track-b/quackverse-track-B-SOW-3-trackb-forward-fixes.md -> hit at line 35; grep -n 'Two-desktop rule' projects/quackverse/sow/track-b/quackverse-track-B-SOW-4-trackb-forward-fixes.md ... -SOW-11-*.md -> 0 hits in all eight later files (SOW-4 through SOW-11) - see 3b."
---

# RECON — `quackverse-track-B` chain archaeology (SOW-12, n:12)

> Seat: `track-b-archaeology` (little-Claude FACT-FINDER, RULING-241). RECON-ONLY variant: this
> chain is already board-visible `RESTING`/`CLOSEOUT` (`zeo --board` shows `quackverse-track-B 11
> CLOSEOUT 2026-07-11`) — no stub filed, no status changed. This document RECORDS what the chain
> contains; it decides nothing.

## 0. Chain inventory

**11 files on disk** (`ls` confirms); all 11 read to EOF this session. `zeo --inbox track-b` (and
`--inbox track-B`, `--inbox quackverse-track-B` — all three resolve to the same stream): "COVERAGE:
11 documents · 10 readable · 1 INVISIBLE (pre-schema)"; "0 truly open · 0 answered-by-ruling · 0
resolved · 0 by-supersession" — see 3e for why that last line is misleading. `learnings/track-b/`
does not exist at the fleet-wide root prior to this recon.

**Git birth-commit order LIES on this chain, confirmed not merely expected.** `git log
--diff-filter=A` on each file returns only three distinct commits total for all 11 files:
`9ea53bc` 2026-08-02 (`SOW-TrackB-forward-fixes-Rev1.md` only — never renamed), `e59ffdd`
2026-08-08 (`quackverse-track-B-SOW-01-architectural-target.md` — a fresh add, unrelated content),
and `38b100c` 2026-08-09 ("migrating sows to latest schema" — a single bulk commit that
simultaneously renamed nine files: `SOW-TrackB-forward-fixes-Rev2.md` → `...-SOW-3-...md`,
`Rev3`→`SOW-4`, `Rev4`→`SOW-5`, `Rev5`→`SOW-6`, `Rev6`→`SOW-7`, `Rev7`→`SOW-8`, `Rev8`→`SOW-9`,
`Rev9`→`SOW-10`, `Rev10`→`SOW-11`; verified via `git diff-tree -r -M --name-status 38b100c`,
similarity R097/R098 on each pair). True order is recovered from each pre-rename filename's OWN
first-add commit (`git log --diff-filter=A --all -- '*SOW-TrackB-forward-fixes-RevN.md'`) and each
current file's `created:`/`updated:` frontmatter, which agree with each other:

1. `SOW-TrackB-forward-fixes-Rev1.md` — pre-schema (no frontmatter; genre-first read as a SOW per
   RULING-098, its body records work-state), content-dated 2026-07-09.
2. `quackverse-track-B-SOW-3-trackb-forward-fixes.md` (`legacy_name: SOW-TrackB-forward-fixes-Rev2.md`,
   born `20640d8` 2026-07-10) — `created: 2026-07-09`, `updated: 2026-07-10`.
3. `...-SOW-4-...md` (Rev3, born `51c27ab` 2026-07-10) — `updated: 2026-07-10`.
4. `...-SOW-5-...md` (Rev4, born `0c80570` 2026-07-11) — `updated: 2026-07-10` (sic; body is dated
   2026-07-11 in its own narrative).
5. `...-SOW-6-...md` (Rev5, born `21205e2` 2026-07-11) — `updated: 2026-07-11`.
6. `...-SOW-7-...md` (Rev6, born `ed24d9d` 2026-07-11) — `updated: 2026-07-11`.
7. `...-SOW-8-...md` (Rev7, born `f7a63d0` 2026-07-11) — `updated: 2026-07-11`.
8. `...-SOW-9-...md` (Rev8, born `ed715b3` 2026-07-11) — `updated: 2026-07-11`.
9. `...-SOW-10-...md` (Rev9, born `c9417e0` 2026-07-11) — `updated: 2026-07-11`.
10. `...-SOW-11-...md` (Rev10, born `3ebfed9` 2026-07-13) — `updated: 2026-07-11` (sic; body
    narrates the chain going offline, last content act of the original charter).
11. `quackverse-track-B-SOW-01-architectural-target.md` — `created: 2026-08-08`, `updated:
    2026-08-08` — the chronologically LAST file born in this directory, four weeks after item 10.

**Item 11 is a second, disjoint charter reusing the same stream id, not a continuation of items
1–10.** Its own frontmatter declares `n: 1`, `supersedes: none` (SOW-01:4-9) — as if opening a
fresh chain — inside a directory that already held `n:1` through `n:11` for an entirely different,
already-merged DoD ("two forward-fixes," item 1 above). `zeo --locate quackverse-track-B` computes
`latest` from the highest `n` on disk (`n:11`, `SOW-11`) and is blind to item 11's later birth
date, so the board's CLOSEOUT status is entirely item-10's, unaffected by item 11's existence. No
`SOW-02` (continuing item 11's own numbering) exists anywhere in this directory — item 11 has zero
follow-up on disk. Both charters are addressed below; 3a-3e are answered primarily against the
original ten-rev forward-fixes chain (the chain's real substance), with item 11 treated as its own
anomaly where it bears on a section.

**Numbering gap, citable and unresolved:** item 2's own frontmatter (`SOW-3`) carries
`predecessor: quackverse-track-B-SOW-2-trackb-forward-fixes.md` (line 4) — this file **does not
exist and never has**; `find . -iname "*SOW-2-*"` returns nothing. The migration commit renamed
Rev2→SOW-3, Rev3→SOW-4, … but never renamed Rev1→SOW-2 (Rev1 was left under its old pre-schema
name), so the chain has an `n:1` (item 11, unrelated content) and an `n:3` whose declared
predecessor filename was never created — `n:2` has never existed for the forward-fixes lineage.
Not fixed here (§6 — the seat records, never renames).

## 3a. DoD — first stated vs. last claimed

**First stated**, Rev1:5 (`SOW-TrackB-forward-fixes-Rev1.md`), restated identically at SOW-3:30:
"the Gmail stale import is fixed forward (imports from `config.loader`), and `quack-runner`
installs as a real package (no PYTHONPATH hack) — with NOTHING else touched."

**Last rev of the original chain claims** (SOW-11:41-46, `status: CLOSEOUT`, `lifecycle:
CLOSEOUT-RECORD`): "Track B is **merged and certified** into `feat/7` at `b1d9680d`... Work
complete, durable on the trunk... Stream B: two forward-fixes + tests, ratified on bytes, merged +
certified at `b1d9680d`... **COMPLETE. Going offline.**" (SOW-11:82). The ledger backs this with a
`FINDING` claim `track-b-merged-certified` (SOW-11:36-39) citing `quackverse@b1d9680d` and "Master
B-REBASE-CERT: B rebased onto A-greened feat/7, --no-ff, four hinges certified."

**A second, unresolved DoD sits in the same directory** (item 11, SOW-01): "Establish Track B
baseline post Track A closeout and define next architectural targets" (SOW-01:33), `done_when:
"make verify-full -> 0 errors (clean gate across all 8 steps)"` (SOW-01:12). Its own status
(`DESIGN`, SOW-01:10 — a WORKING status) has never advanced: baseline measured `arch-check` PASS,
`hygiene-check` FAIL (10 stack-inspection occurrences), `make test` FAIL (import errors on legacy
mixin names) (SOW-01:44-47), three sequential targets proposed (production hygiene remediation,
test-suite/mixin cleanup, full `make verify-full` certification — SOW-01:51-65), and "Next Three
Acts" listed (SOW-01:67-70). No file in this directory reports any of the three targets attempted,
partially done, or abandoned.

## 3b. Dropped ideas (raised in one rev, absent from the next and every later rev)

**B-1. The onboarding/handoff scaffold — "Charter bundle," "Two-desktop rule," and "Section 1
BOOT" — carried through the first two revs, then silently absent for the remaining eight, no
reason stated.** Raised Rev1:7-19 (`## Charter bundle` naming five upstream docs; `## Two-desktop
rule (CLAUDE.md section 9)`; `## Section 1 BOOT` with a three-step worktree-provisioning ritual)
and carried byte-for-byte into SOW-3:32-44 (Rev2). `grep -n "Charter bundle\|Two-desktop
rule\|Boot Block" quackverse-track-B-SOW-4-trackb-forward-fixes.md
quackverse-track-B-SOW-5-trackb-forward-fixes.md ... -SOW-11-*.md` → **zero hits across all eight
files** (SOW-4 through SOW-11). No rev states the worktree is already provisioned, no rev says the
sections became redundant — the escalation-and-closeout prose (SOW-4 onward) simply never mentions
them again. Plausibly obsolete once the worktree existed, but the chain never says so.

**B-2. Option A (bare `dependencies = ["quack-core"]`, no source pin) for Item 2's packaging — a
real proposal, weighed against Option B, then never named again once B was chosen — this one IS
explained, so it is a decided fork, not a silent drop, recorded here to distinguish it from B-1/B-3
below.** Raised and argued SOW-4:58 ("Option A — bare `dependencies`... Sets no new convention"),
dropped from SOW-5 onward once Master ruled Option B (SOW-5:41): `grep -n "Option A"
quackverse-track-B-SOW-6-...md ... -SOW-11-*.md` → zero hits. Contrast with B-1/B-3: this one
vanishes WITH a stated reason (a ruling), so it is not counted as a true drop.

**B-3. D2 ("`quack-core`-only" dependency declaration, relying on transitive resolution) — argued
against, then never named again once D1 was chosen — same decided-fork pattern as B-2.** Raised
SOW-5:52 ("Option D2 — `quack-core` only... under-declared"), absent from SOW-6 onward once Master
ruled D1 (SOW-6:39 ledger: "D1 — declared because the runner imports pydantic... and yaml..."):
`grep -n "D2\b" quackverse-track-B-SOW-6-...md ... -SOW-11-*.md` → zero hits. Also a decided fork,
not a silent drop.

No further candidates found: the `quackster`/`quack-cli` root-packaging wart (first raised SOW-4:53-54)
and the `quack-runner-hardening` charter (first raised SOW-7:49-53) are BOTH carried, verbatim or
near-verbatim, into every single later rev through the chain's own tail (SOW-11:79) — confirmed by
`grep -n "quackster" *.md` (hits in SOW-4/5/6/7/8/10/11 — SOW-9 alone omits the literal word
"quackster" but still carries the routing via "quack-runner-hardening", see next) and
`grep -n "quack-runner-hardening" *.md` (hits in SOW-7/8/9/10/11, i.e. every rev from the charter's
first mention onward, SOW-9 included). These are the chain's B-1-style carried-forward pattern
(see the reference recon's "video-human fixture" example) — the opposite of dropped.

## 3c. Claims asserted without a check (or whose citation doesn't resolve)

1. **`predecessor: quackverse-track-B-SOW-2-trackb-forward-fixes.md`** (SOW-3:4) — see 0 above; the
   named file has never existed on disk. Asserted as fact in frontmatter, never re-grepped by the
   chain itself.
2. **RULING-229's own tail claim does not hold against the live directory.** RULING-229
   (`projects/quackverse/ruling/RULING-229-...md`, created 2026-08-15) states at line 41: "No SOW
   supersedes SOW-11 in the chain — it is the tail," and its own `[BYTES-READ]` block (lines 22-25)
   lists only "SOW-4, SOW-5, SOW-7, SOW-9, and SOW-11... git log --oneline on
   projects/quackverse/sow/track-b/ confirming SOW-11 is the last file in the chain." **Item 11
   (`quackverse-track-B-SOW-01-architectural-target.md`) was already on disk one week earlier**
   (`created: 2026-08-08`, git birth `e59ffdd` — verified above in 0), sitting in the same
   directory, un-mentioned in RULING-229's bytes-read list and contradicting its "SOW-11 is the
   tail" claim by a full week. This is not adjudicated here (§6 — the seat records, it does not
   rule); it is the exact class of gap this archaeology program exists to surface: a ruling's
   ground-truth claim, checkable by a plain `ls`, was not re-checked against the live directory
   before being asserted.
3. **SOW-9's `rev7-record-durable` FINDING claim self-corrects a prior claim rather than
   introducing a new unchecked one** — noted here only because it is adjacent: SOW-8/Rev7's own
   durability check ("Q4") printed `NOT DURABLE` (referenced at SOW-9:51) with no runnable check
   string recorded IN Rev7 itself for what "Q4" actually tested; SOW-9:51 explains after the fact
   that Q4 tested bare `HEAD`, not the record's own SHA. The original Q4 assertion (whatever exact
   command it was) is not quotable from any file in this directory — it is described only in
   retrospect.

## 3d. Open questions answered in prose

- **"Whether the sows-repo push landed via the canonical remote" is raised and left explicitly
  open, not answered — flagging this by contrast with a genuine case elsewhere in the chain.**
  SOW-10:39 flags, parenthetically, inside a ledger `check:` string: "landed via `ducktyper-ai`
  remote alias; canonical-remote naming flagged to Master/operator per §10" and repeats it as a
  named routing at SOW-10:66 ("confirm canonical `sovereignagents` remote → Master/operator"). No
  file in this chain — including the final SOW-11 — records an answer; it stays a flagged, unshown
  question through the chain's own close (see 3e).
- **The false "NOT DURABLE" alarm is answered by prose investigation, not a fresh runnable check
  quoted at the point of correction.** SOW-9:51 ("Investigated (STEP-24): that check tested whether
  `origin/main` contained HEAD, but HEAD had advanced to `69ad592`... a foreign Track-A commit...
  Corrected here: Rev-7 durable on origin as `f7a63d0`") resolves the question in prose narrating a
  `STEP-24` investigation whose own command is not quoted in this file — the correction is stated,
  not re-demonstrated inline.

## 3e. Blocked / held / deferred items, and whether a ruling landed

**The chain filed FOUR separate `RULING-REQUESTED` revs** (SOW-4, SOW-5, SOW-7, SOW-9 —
`grep -H "^status:" *.md` confirms all four carry `status: RULING-REQUESTED`), yet `zeo --inbox
track-b` reports **zero** open, answered-by-ruling, resolved, or by-supersession — this is
misleading, not accurate, per the live ruling record found outside this directory:

1. **SOW-4/SOW-5's Item-2 dependency-wiring fork (Option A vs B; D1 vs D2)** — resolved IN-BAND,
   turn-by-turn, by Master's direct verdicts recorded in the chain's own prose (SOW-5:41 "Master
   RULED Item 2 = Option B..."; SOW-6:39 ledger "D1... Master ruled D1"), never as a numbered
   ruling at the time. Formally closed **five weeks later** by `RULING-229` §1 (2026-08-15), on
   terminal-state grounds ("an offline, merged, closed-out stream has no live fork left to fence"),
   explicitly WITHOUT re-litigating content: "these were live, working decisions made turn-by-turn
   between the stream and whoever was running Master at the time" (RULING-229:52-55).
2. **SOW-7's (Rev6's) S1-vs-S2 gate-scope fork** — this is the chain's one fork that WAS ruled on
   the merits by a numbered ruling: `RULING-070-track-streams-questions-disposed.md` (created
   2026-07-23), §1: "**RULED: S1**. Track B's scope is its own changes... plus its two regression
   tests." SOW-7's own frontmatter carries `resolved_by: "ruling: RULING-070"` (SOW-7:13) — but
   this field was written **eleven days after RULING-070 landed**, by a separate Master commit
   (`edb316f`, "execute RULING-214 s2 on the four rows that provoked it") whose message states
   plainly it deliberately did NOT write the same field onto SOW-4/SOW-5/SOW-9 ("I DELIBERATELY DID
   NOT WRITE track-B Rev3 Rev4 and Rev8... RULING-020 s7 says fail-closed on unverifiable, so they
   stay OPEN and reported rather than closed on an inference" — `edb316f` commit message, verified
   via `git log --oneline -- projects/quackverse/sow/track-b/`). That is exactly why items 1 and 2
   here needed a SECOND ruling (RULING-229) a further three weeks later to close on terminal-state
   grounds rather than content.
3. **SOW-9's ratification ask** ("Track B is ready to be marked ratified complete by Master" —
   SOW-9:57) — answered one rev later, in-chain, by SOW-10:43 ("Master returned B-RATIFY byte-green
   on all three legs and marked Track B ratified complete"), and formally closed by RULING-229 §3
   on the same terminal-state ground ("the answer was filed four revs downstream in the same
   stream's own closeout" — RULING-229:76-78).
4. **The canonical-remote-naming question (3d) and the `quack-runner-hardening` /
   `examples/http_adapter_usage.py` / `quack-core` `py.typed` / root-`pyproject.toml` `quackster`
   routings (SOW-11:79)** — none of these were ever formally ruled; each is a routing to a future
   stream or an external owner, not a fork this chain itself needed resolved to close. `find
   projects/quackverse/sow -maxdepth 1 -type d -iname "*hardening*" -o -iname "*runner*"` finds no
   `quack-runner-hardening` directory as of this recon — the charter this chain routed its ~90
   pre-existing reds to has not (yet, or not visibly) been spawned as its own stream.

**Item 11 (SOW-01, the architectural-target charter) names no ruling, escalation, or blocker at
all** — its three targets (3a) are stated as a plan with no `RULING-REQUESTED` status and no
follow-up file; it is simply unresumed, not blocked.

## Self-check note

Every citation above was re-grepped this session against the live files in
`projects/quackverse/sow/track-b/`, the live `git log` of that directory, and the two external
rulings (`RULING-070`, `RULING-229`) read to EOF. This RECON changes no status on
`quackverse-track-B`: it remains `CLOSEOUT`/`RESTING` on the board, per this task's variant
instructions.
