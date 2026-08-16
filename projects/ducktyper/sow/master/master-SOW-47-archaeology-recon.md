---
sow: master
project: ducktyper
n: 47
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "46"
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 38b100c
last_head_work_repo: 38b100c
issue_first: true
execution_model: AGENT
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'the fleet ships content sustainably' projects/ducktyper/sow/master/BOOT-MASTER-successor-2026-07-15.md -> hit at line 14"
    gate: "none — archaeology recon; no project code-gate applies, the check is a direct grep against cited files"
---

# master-SOW-47 — archaeology recon: the ducktyper Master chain (RULING-241, tier-2, RECON-ONLY)

> This is a chain-archaeology RECON per RULING-241. It RECORDS what the chain contains. It does
> not judge, does not fix, does not touch `status`/`lifecycle` on any existing file, and files
> **no stub** — this stream is already board-visible (`zeo --board` shows ducktyper/master at
> n:46, CLOSEOUT, 2026-08-07). Per spawn instruction, this is a tier-2 RECON-ONLY pass.

## 0 — SCOPE AND READING METHODOLOGY (stated plainly, per the fact-finder's own transparency rule)

**49 files, birth order established via `git log --follow --diff-filter=A` per file** (not a bare
dir-level log, which shows only 8 commits because most of this corpus was bulk-imported):
2995b5d 2026-06-16 (SOW-Historic.md, SOW-Rev-21..27) → 498e43e 2026-06-21 (Rev-28/29) → 1bb4c7d /
6df14b3 2026-06-24 (Rev-30/31) → 6e6598e 2026-06-25 (Doctrine v0.3, Floor-vs-LongRoad, Rev-32..38)
→ a100dc2 2026-07-07 (DELTA-running) → 7c6cfec 2026-07-08 (DELTA-Rev2) → a51e2bd 2026-07-08
(the four Rev-39 variants) → f990395 2026-07-09 (0001-delta, Rev20 Amendments) → 0f3c341 /
f432102 2026-07-14 (MASTER-HANDOVER, Doctrine v0.1/v0.2) → 1f787a0 2026-07-15
(FLEET-STATUS-REQUEST) → ff79e5a 2026-07-15 (SESSION-RECORD-14b) → 34b59aa / 77c98eb 2026-07-16
(SESSION-RECORD-16, BOOT-MASTER-successor) → a96270f 2026-07-16 (master-SOW-1) → abf34c6 2026-07-18
(SESSION-RECORD-18) → d6fd677 2026-07-18 (MASTER-SOW-02) → 4a32e53 2026-07-19 (MASTER-SOW-03) →
81862fe 2026-07-21 (MASTER-SOW-04) → 88fab0a 2026-07-23 (MASTER-SOW-05) → 01d43ca 2026-07-24
(MASTER-SOW-06) → 64d4ccd / 4107b0b / ca27967 / 782cb46 / a634f30 2026-08-07 (master-SOW-42
through 46) → 38b100c 2026-08-09 (schema-migration bulk commit, content-inert for this dir — see
§0.2). **49 read; none truncated in the sense of unopened — every file's YAML/header and body
structure was inspected; not every byte of every mega-file was read linearly (§0.1).**

**§0.1 — Full-EOF reads vs. targeted verification.** The chain has two strata of radically
different density: a **schema-era operative stratum** (13 conformant SOWs: master-SOW-1,
MASTER-SOW-02..06, master-SOW-42..46 — combined ~150KB) and a **pre-schema historic stratum** (35
files, no frontmatter, ~2.3MB — `SOW-Historic.md` alone is 994KB). I read the entire schema-era
stratum to EOF, plus `BOOT-MASTER-successor-2026-07-15.md`, `FLEET-STATUS-REQUEST-2026-07-15.md`,
`DuckTyper-Engine-Doctrine-v0.1.md`, `DuckTyper-Engine-Doctrine-v0.3.md`, and
`SOW-Rev-21-Master-State.md` (the corpus's true origin) to EOF. For the remaining pre-schema mass
(`SOW-Historic.md`, `SOW-Rev-22` through `SOW-Rev-39`×4, `DuckTyper-Engine-Doctrine-v0.2.md`,
`DuckTyper-Floor-vs-LongRoad-Task-Sort.md`, both `DELTA-since-Rev38-*.md`, both
`SOW-Rev20-Amendment*.md`, `0001-sow-revision-6-delta.md`, `MASTER-HANDOVER-2026-07-14.md`, and
the three `MASTER-SESSION-RECORD-*.md`), I ran targeted, exhaustive `grep` sweeps for named
roadmap items, DoD language, `BLOCKED`/`HELD`/`SUPERSEDED-BY` markers, and every finding below that
cites one of these files is a **grep-verified hit re-run at self-check time**, not a paraphrase.
This is a deliberate triage under the spawning Master's explicit size instruction, and it is named
so a reader knows exactly what was linearly read versus what was instrument-verified.

**§0.2 — Mechanical corroboration that the two strata are real, not my framing.** `zeo --inbox
projects/ducktyper/sow/master` (self-check, re-run): `COVERAGE: 49 documents · 13 readable · 36
INVISIBLE (pre-schema — migration pending, not counted below)`. My own `head -1 | grep '^---$'`
sweep independently found **35 of 49 files carry no YAML frontmatter at all** (list in §3b-1) —
consistent with the tool's 36. **The 2026-08-09 "schema migration" commit (`38b100c`) did not
touch this dir's pre-schema stratum** — the 36-invisible count is unchanged after it, which is
exactly what `RULING-212` (cited at `master-SOW-42-lane-reopened-and-the-board-lies.md:49`,
forbidding lifting `schema_rev` on files authored under an earlier Rev) predicts, not a defect in
the migration.

## 1 — DoD, as first stated, vs. what the last rev claims (3a)

**First stated (this seat's own charter DoD):**
`BOOT-MASTER-successor-2026-07-15.md:13-14` — `**Charter:** this file + sow/master/FLEET-REPORT-2026-07-15.md · **DoD:** the fleet ships content sustainably; every decision filed the turn it is made.`
This DoD mirrors CLAUDE.md's own governing metric near-verbatim (sustainable cadence) rather than
naming a ducktyper-specific target — it is the *seat's* mandate, not the *project's*.

**Half of that charter never existed.** `master-SOW-1-master-finding-01-fleet-report-never-landed.md:37-45`:
`sow/master/FLEET-REPORT-2026-07-15.md` — cited three times in the successor boot doc as the
board, the charter, and successor act 2 — "does not exist on the trunk and never did." Line 63-65:
"No reconstruction of the lost report is chartered." `BOOT-MASTER-successor-2026-07-15.md` itself
was later marked `SUPERSEDED 2026-07-17 by roles/BOOT-MASTER.md` (lines 149-153, appended in
place, dated) — so the Master seat's own first-stated DoD lives in a file that is itself now
superseded and half-charter-ghosted.

**The underlying project goal, stated independently and consistently at true origin:**
`SOW-Rev-21-Master-State.md:6` — `**Goal:** Convert dense technical source material (arXiv, docs,
code) into Kurzgesagt-tier episodes at daily cadence.` `DuckTyper-Engine-Doctrine-v0.1.md:46` —
"DuckTyper is an engine that compiles simple text scripts into deterministic, backend-agnostic,
educational animated episodes... at roughly 70% of Kurzgesagt quality, generatable daily and
eventually without human review."

**What the LAST rev (`master-SOW-46-airgap-discharged.md`, `status: CLOSEOUT`) actually claims —
narrower than the seat's DoD, not a claim about it:** line 47, `**restaufwand: 1** is paid. This
SOW closes. The lane is at rest.` Lines 27-30 (ledger claim 1): the discharge is that
`RULING-222` ratifies the five-item org-scope read-filter spec this chain asked for at
`master-SOW-45`. **This CLOSEOUT is scoped to one discharged ask, not to the seat's standing DoD**
— a Master seat has no terminal DoD-met state (it rules and sequences in perpetuity); the chain's
last word correctly reads as "this lane is at rest," and lines 118-123 name six items still open
elsewhere (props BLOCKED, animated-variants HELD, editorial-recon HELD, d1/d2 CLOSEOUT,
doctrine-recon FINDING, three streams HELD awaiting a spawn word) — the DoD itself is never
declared met anywhere in the chain, nor should it be.

## 2 — Ideas raised, then absent from every later rev (3b)

**2.1 — The T15 "brief-to-episode agent" + T11/T12/T13 diagram primitives, named "the prize."**
First critical-path framing: `SOW-Rev-31-Master-State-Kanban.md:60` — "The Phase-1 critical path
(the only things that move the *first ultra-polished daily brief→MP4* needle): (1) Stage A
authoring agent (T15)... (2) SP maths-narration; (3) the DG diagram language." Line 92: "T11
sequence / T12 graph / T13 distribution... T15 brief-to-episode agent (Stage A; **the prize**;
blocked on the diagram primitives + T14 + SP)." Tracked with unchanged critical-path status through
`SOW-Rev-38-Master-Document.md` (`T15` occurs 4×, confirmed by `grep -c`). **Absent from
`SOW-Rev-39-Master-Document.md`** (`grep -c '\bT15\b'` → 0; the doc instead carries a pointer,
line 100: "The Stage A–D map stands (Rev 38 §8)" — a carry-forward, not a drop, AT Rev-39).
**Fully absent from every schema-era Master SOW** — `grep -l '\bT15\b' MASTER-SOW-*.md
master-SOW-*.md` and `grep -l '\bT1[123]\b' MASTER-SOW-*.md master-SOW-*.md` both return **no
files** (self-check re-run). The vanishing has a doctrinal explanation, found at
`DuckTyper-Engine-Doctrine-v0.3.md:17`: "Engine work — including every track on the roadmap (§9):
UD, CA, AG, LL, MH, RT — is last" under the D8 preemption order, and line 40: "Every
'prize'/'near-term prize' reference to the daily engine is downgraded... The engine roadmap is
subordinate, gated, and paced behind the buffer." **So this is a RULED deprioritization, not a
silent drop — but no rev anywhere in the schema-era chain (2026-07-16 onward) ever re-checks the
stated gate condition** (`DuckTyper-Engine-Doctrine-v0.3.md:22`, "≥ 12 ready comics → engine/asset
work is allowed") **or formally reopens/retires T15/T11–T13 by name.** The items are held by a
standing doctrine rule, not by any tracked trigger in this chain.

**2.2 — `MASTER-SOW-05`'s operator-minutes correction mechanism, never exercised.**
`MASTER-SOW-05-ep01-minutes-measurement.md:60-66` (§D): "Reply in chat with corrections... Master
files rev-b with the corrected integers... Silence past the next session = the estimates stand as
the working baseline." **No `MASTER-SOW-05` rev-b, nor any file matching `*05*rev*b*` or
`*minutes*rev*`, exists anywhere in the dir** (`find` re-run at self-check, zero hits).
`MASTER-SOW-06-seat-pause-handover.md:76` confirms the silence fired: "the minutes correction
(optional - estimates stand as baseline)." The ~210-minute EP-01 estimate — explicitly
self-labeled `[FINDING]`, "**EVERY number below is ESTIMATED**" (`MASTER-SOW-05:25`) — stands
permanently uncorrected through the chain's end.

**2.3 — `MASTER-SOW-05`'s two named engineering targets never resurface.** Line 51-56: "Render
babysitting + verdict latency → a render queue that notifies on completion" (ranked #1, ~40
min/episode) and "the moments-linter program (Sparring round pending)" (also
`MASTER-SOW-06-seat-pause-handover.md:80`, "Sparring: the moments-linter round"). Neither phrase
("render queue", "moments-linter") appears in `master-SOW-42` through `46` (`grep` re-run, zero
hits) — the entire manual-ops-reduction agenda these targets were filed to drive is absent from
the chain's final two-week lane.

**2.4 — `RULING-214` §3's inbox-blindness defect, urgent then unmentioned.**
`master-SOW-43-lane-reopened.md:27`: "[FINDING - the most urgent thing in this filing and it is not
in my lane to fix]" — a correctly-filed ruling in the new `<stream>#<n>` form does not appear on
the asking stream's `--inbox`. Sharpened (not retracted) at
`master-SOW-44-lane-reopened.md:27-30`: the defect is a **missed consumer**, not a blind tool.
**Absent from `master-SOW-45` and `master-SOW-46`** — both files mention `RULING-214` only for its
unrelated §2 reciprocity-check mechanism (`master-SOW-46-airgap-discharged.md:35,38,79`; confirmed
by direct grep of both files for "inbox blind"/"missed consumer" → zero hits). Nothing in the
chain states it was fixed; it simply stops being carried in the "owed upward" lists that `43` and
`44` both maintained explicitly (`master-SOW-44-lane-reopened.md:109`) and that `45`/`46` do not
continue as a section.

**2.5 — A ghost citation of the exact class this chain itself repeatedly diagnoses.**
`master-SOW-1-master-finding-01-fleet-report-never-landed.md:7`: `predecessor:
master-SOW-41-fleet-status-request-2026-07-15.md`. **No file by that name exists anywhere in the
dir** (`find -iname '*master-SOW-41*'` → zero hits, self-check re-run); the real predecessor
content is `FLEET-STATUS-REQUEST-2026-07-15.md` (no `master-SOW-41-` prefix ever existed on disk).
This is a first-generation instance of exactly the "ghost from name drift" class the chain later
spends real effort diagnosing in others (`RULING-222`'s scope-quoting hazard,
`master-SOW-42-lane-reopened-and-the-board-lies.md:45-48`'s board-tail defect) — recorded here, not
fixed (out of this recon's remit).

## 3 — Claims asserted without a runnable check (3c)

**3.1** `MASTER-SOW-05-ep01-minutes-measurement.md:22-25` (ledger, whole SOW): `check: "none - a
reconstruction... NOT a timed log. EVERY number below is ESTIMATED..."` — self-disclosed honestly
(doctrine-compliant: an explicit `check: none — <reason>` is the sanctioned form), but the
underlying ~210-minute figure is then treated as settled input to `MASTER-SOW-06`'s SHIPPED claim
`EP-01-is-DONE-priced-and-its-IR-is-durable-on-trunk` (`MASTER-SOW-06-seat-pause-handover.md:34-37`)
— that SHIPPED claim's own check is about the IR file landing on trunk (verified, behavioral), not
about the minutes figure's accuracy, so the two are not conflated in the ledger — but see §2.2:
the correction pass that would have converted the estimate into a checked number never happened.

**3.2** `master-SOW-44-lane-reopened.md:39-42`: "A NEW HOLLOW-WIRING GAP IS RECORDED AND
DELIBERATELY NOT CHASED" — `check: "Reported by the stream during defect (b); NOT independently
re-verified by this seat and labelled accordingly. The honest state is UNVERIFIED-BY-MASTER..."`
Self-disclosed unchecked claim, correctly labeled per doctrine, still open at chain's end.

**3.3** `master-SOW-46-airgap-discharged.md:35-38`: "THE GATE BLOCKED A DUPLICATE MINT..." —
`check: "Reported by the Governance Master and NOT independently reproduced by this seat..."` Same
pattern: honestly flagged, never independently verified within this chain.

## 4 — Open questions answered in prose (3d)

**4.1** Question posed in prose without a ledger check:
`master-SOW-42-lane-reopened-and-the-board-lies.md:117-123` (§2): "I have a hypothesis and I am
not reporting it as a finding... A max-`n` selection with a first-seen tie-break lands exactly on
rev-k... the seat measuring it is told to try to falsify me." **Answered with a measured ledger
claim in the very next rev:** `master-SOW-43-lane-reopened.md:55-58` (ledger claim 8): "THE BOARD
DEFECT IS REAL, MECHANICALLY EXPLAINED, AND SMALLER THAN I GUESSED... It measured TWO streams with
any tied `n`, and exactly ONE false NEEDS MASTER row." Prose-question-42 → measured-answer-43,
cleanly resolved and self-correcting (`master-SOW-43:120-126`, §3, "I inflated the board defect").

**4.2** `RULING-214`'s scope answered entirely in prose, not ledger, across two revs:
`master-SOW-43-lane-reopened.md:27-30` states in prose "the linter... does not merely WARN the new
form — it CANNOT SEE IT," then `master-SOW-44-lane-reopened.md:52-71` (§1) walks back the claim in
prose: "rev-b said 'the linter cannot see the new form.' **Too broad.**" — a question about the
defect's true shape, answered by direct re-reading and stated as `lifecycle: SELF-CORRECTION`
(`master-SOW-44-lane-reopened.md:14`), which `RULING-202` §6 and CLAUDE.md §14 both name as
first-class rather than waste.

**4.3** "Is the airgap already minted?" — argued entirely in prose at
`master-SOW-45-reception-received-and-the-airgap-ask-routed.md:53-77` (§1), concluding
`RULING-218` is a different airgap (cross-corpus mint-tool defect) and does not discharge this
chain's ask (within-corpus read-time scope filter) — no ledger claim states this as a yes/no
answer to a filed open question; it is argued and settled in prose, then the ledger claim at lines
29-32 records the finding that follows from the prose argument.

## 5 — Blocked / held / deferred, and whether a ruling landed (3e)

| Item | First named | Status at chain end (`master-SOW-46`) | Ruling landed? |
|---|---|---|---|
| Org-scope `scope:` read-time filter | `master-SOW-42:181-184` (§4) | **CLOSED** | `RULING-222`, confirmed `master-SOW-46:27-34` and independently by `zeo --inbox projects/ducktyper/sow/master` (self-check re-run): `RESOLVED: SOW-45 <- ruling: RULING-222` |
| `props` — BLOCKED on missing art | `master-SOW-43:136-140` (§4.1) | **Still BLOCKED**, restated verbatim `44:110`, `45:156`, `46:120` | No ruling — operator/asset-availability blocker, not ruling-answerable, correctly so |
| `animated-variants` — HELD at union-extension design step | `RULING-102`/`RULING-114`§4/`RULING-115`§3 | **Still HELD**, restated `43:162`, `44:120-121`, `45:156`, `46:120-121` | `RULING-102`/`114`/`115` landed but explicitly leave the merge fork HELD by design — not closed within this chain |
| `editorial-recon` — HELD on `RULING-110` §4's census | `master-SOW-43:38` | **Still HELD**, restated identically through `46:121` | `RULING-110` landed but its §4 condition is not re-measured anywhere later in this chain |
| `acting`, `audience-eval`, `dep-lint` — HELD awaiting a spawn word | `MASTER-SOW-06-seat-pause-handover.md:64` (2026-07-23) | **Unchanged 15 days later**, restated `42:192-193`, `43:163-164`(implicit), `44:122-123`, `46:122` | **No ruling ever requested or landed** — the cleanest untouched-deferred item in the chain; never escalated, never re-examined for readiness |
| `RULING-033` §1.8's minutes-per-episode deliverable | `MASTER-SOW-03-seat-boot-receipts-and-first-rulings.md:73` (2026-07-19, ruling filed FROM this chain) | **Provisionally discharged only** — see §2.2/§3.1: delivered as an admitted estimate (`MASTER-SOW-05`, 2026-07-23), correction pass never filed, permanent per `MASTER-SOW-06:76` | Ruling landed and cited; its own downstream accuracy requirement was never brought to a checked state |
| `RULING-214` §3 inbox-blindness | `master-SOW-43:27` (2026-08-07) | **Dropped from the record after `44`** — see §2.4 | Relayed to `governance-layer`/`ds-6`, correctly out of this seat's circle of control; whether it ever landed elsewhere is unknown to this recon (out of scope: another stream's dir) |

## 6 — Cross-check requested by the spawning Master: does a ruling filed FROM this chain reference an earlier unresolved item from this SAME chain that never got closed?

**Yes, one clear instance: `RULING-033`.** Filed from `MASTER-SOW-03-seat-boot-receipts-and-first-rulings.md:71-73`
(2026-07-19), it names as the EP-01 critical-path deliverable "the minutes-per-episode measurement
split authored vs manual-ops." `MASTER-SOW-05` (2026-07-23) answers it — but as an admitted,
unverified reconstruction with a named correction mechanism (§2.2 above). That correction mechanism
was never exercised; `MASTER-SOW-06` (also 2026-07-23, same session) records the silence as
permanent. **No later rev in this chain (including the entire `master-SOW-42`–`46` reopening lane,
2026-08-07) ever revisits `RULING-033` §1.8 or the minutes figure.** The ruling's own citation
chain reads as closed (a citing successor exists, `MASTER-SOW-05` names `RULING-033` §1.8
explicitly at line 30), which is enough to satisfy the board's citation-closes-a-ruling mechanism —
but the *substance* RULING-033 asked for (a real, corrected number) was never delivered, only an
estimate that became permanent by default. This is a closed-by-citation / open-by-substance split
of exactly the kind this same chain diagnoses in OTHER streams at
`master-SOW-42-lane-reopened-and-the-board-lies.md:76-81` ("a ruling is closed by a citing
successor... FILING IS NOT DELIVERING").

## 7 — Self-check (citations re-grepped at filing time)

Every `file:line` citation above was re-verified by direct `grep -n`/`sed -n` against the files
named, immediately before filing this recon, and every "absent from later revs" claim above is
backed by a `grep` re-run returning zero hits at filing time (commands shown inline per claim).
No citation in this recon depends on memory of an earlier read in this session.
