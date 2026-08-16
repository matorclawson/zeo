---
project: ducktyper
sow: ep01
rev: f
n: 6
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: e
status: FINDING
lifecycle: RECON
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 6749e527d10d2ef2a231e05c0c3dc60c9a6dee3a
last_head_work_repo: 6749e527d10d2ef2a231e05c0c3dc60c9a6dee3a
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'BLOCKED-while-shipped tail is real' projects/ducktyper/ruling/RULING-058-merge-session-opens.md → hit (line 74)"
    gate: "none — recon citation re-grep, not a code gate"
---

# SOW — EP 01 · Rev f — CHAIN ARCHAEOLOGY RECON (RULING-241)

> **Created:** 2026-08-16 · **Last-updated:** 2026-08-16 · **Status:** FINDING
> This is a chain-archaeology RECON per RULING-241, run against the ep01 stream, which is
> already board-visible at RESTING/CLOSEOUT (SOW-05, rev-e). This rev does NOT change ep01's
> status and is NOT a stub — it is a read-only record of what the chain raised, dropped,
> claimed-unchecked, and left blocked/deferred. Every citation below was re-grepped this
> session before filing (§step-4 self-check); the greps are shown, not asserted.

## 0. Chain read, in birth order (6 files, all read to EOF)

Filenames and rev letters lie about order on this chain — the spawn packet is the OLDEST
file (2026-07-15, `RULING-011` landing) despite sorting last alphabetically. Real birth
order, by first-add commit (`git log --follow --diff-filter=A`):

1. `EP01-SPAWN-PACKET-2026-07-19.md` — `cb0e170` 2026-07-15 (pre-schema; no frontmatter;
   the Master→stream spawn packet carrying RULING-033 + RULING-011 verbatim)
2. `EP01-SOW-01-research-plan-and-coverage.md` — `ddaf95b` 2026-07-20 (rev-a, n:1, DESIGN)
3. `EP01-SOW-02-blocked-directive-wont-stage.md` — `7ecb7ab` 2026-07-20 (rev-b, n:2, BLOCKED)
4. `EP01-SOW-03-rev-c-receipt-and-authoring-plan.md` — `bdd9cc4` 2026-07-21 (rev-c, n:3, DESIGN)
5. `EP01-SOW-04-sfx-dependency-and-llmals-comparison.md` — `7586372` 2026-07-21 (rev-d, n:4,
   RULING-REQUESTED)
6. `EP01-SOW-05-closeout-render-accepted-and-freshen.md` — `1dec9da` 2026-07-23 (rev-e, n:5,
   CLOSEOUT — current board-visible latest)

`zeo --inbox ep01` confirms 6 documents, 5 readable + 1 pre-schema (the packet, INVISIBLE to
the schema-era inbox count but read here per RULING-098 genre-first: its body records
work-state — the charter, the cast ruling, the producer-note gate — so it is treated as a
chain member, not skipped). `learnings/ep01/` does not exist on disk (`find . -path
"*/learnings/ep01*"` → empty) — flagged below, §3c.

## 3a. DoD as first stated vs. what the last rev claims

**First stated** (`EP01-SPAWN-PACKET-2026-07-19.md:29-31`, the Message-1 handshake DoD):
> "DoD: the golden episode compiles end-to-end, feature-coverage checklist satisfied, arc
> judged by the operator."

**Sharpened to three deliverables** at `EP01-SOW-03-rev-c-receipt-and-authoring-plan.md:41-50`
("EP 01 is DONE when all three exist, not when the script compiles"): (1) the episode script,
compiling end-to-end; (2) template notes for future question-lane episodes; (3) a measurement
handoff letting editorial-recon run the operator-minutes count.

**What the last rev (SOW-05, rev-e) claims**, ledger at
`EP01-SOW-05-closeout-render-accepted-and-freshen.md:22-37`:
- `why-meetings-renders-end-to-end` — SHIPPED, commit `0f2a571b`, 7529/7529 frames (deliverable 1).
- `rechoreographed-spatial-layer-accepted` — SHIPPED, operator eye-verdict (arc judged ✓).
- `template-question-lane-filed` — SHIPPED, commit `20b0d447` (deliverable 2).
- `freshen-directive-executed` — SHIPPED, commit `b64cbac0` (post-hoc merge/gate act, not a DoD item).

**Not carried into the last rev's claims:**
- **Deliverable 3 (measurement handoff)** — `EP01-SOW-05-…:101-103` states it "was DROPPED by
  operator direction, as ceremony: automation is itself the time-saver; a stopwatch count
  provides nothing." No ledger entry, SHIPPED or otherwise, exists for it.
- **The feature-coverage checklist** (first stated as part of the DoD itself, packet line 30) —
  see §3b item 1 below: never re-affirmed as satisfied anywhere after rev-c.

## 3b. Dropped ideas (raised in some rev, absent from every later rev)

**1. The 19-item FEATURE-COVERAGE CHECKLIST — raised as part of the DoD, never tallied.**
Enumerated in full at `EP01-SOW-01-research-plan-and-coverage.md:95-166` (cast/delivery,
scene/background, palette, camera, staging, bubbles, music, sfx, notation, text-layout,
diagram, container, code-blocks, furniture, stage-events — all `- [ ]` unchecked). Narrowed to
priority items (not tallied) at `EP01-SOW-03-rev-c-receipt-and-authoring-plan.md:100-108`.
Absent by name from both later revs — grepped:
```
grep -n "FEATURE-COVERAGE\|coverage-complete\|Coverage-complete" projects/ducktyper/sow/ep01/*.md
→ only hits in EP01-SOW-01 and EP01-SPAWN-PACKET; zero hits in SOW-02/03(body)/04/05
```
And no checkbox in the whole chain is ever marked done:
```
grep -rn '\[x\]\|\[X\]' projects/ducktyper/sow/ep01/*.md → exit 1, no matches
```
The closeout (SOW-05) narrates coverage informally ("five beats conforming... splitScreen...
matrix diagram...") but never returns to the enumerated list to state which of the 19 targets
were actually hit. The DoD's own "coverage-complete first" clause (packet A1.4) is therefore
un-tallied at the chain's resting point.

**2. RULING-058 Amendment A5's directive to ep01 — landed before SOW-05, never executed by it.**
`projects/ducktyper/ruling/RULING-058-merge-session-opens.md:74` (Amendment A5, commit
`cb0e158`, 2026-07-23 03:41:53+01:00 — 5 minutes BEFORE SOW-05's own landing commit `1dec9da`,
2026-07-23 03:46:47+01:00):
> "SETTLEMENT 3, the ep01 tail: the BLOCKED-while-shipped tail is real, the terminal-state
> class on that chain — added to ep01's owed next rev (seed sentence + lessons + tail heal,
> one filing)."
SOW-05 is chronologically the next ep01 rev after this directive landed, and is filed as the
chain's terminal CLOSEOUT — but it does not name Amendment A5, "tail heal," "seed sentence,"
or "BLOCKED-while-shipped" anywhere:
```
grep -n "A5\|tail heal\|seed sentence\|BLOCKED-while-shipped\|Amendment A" \
  projects/ducktyper/sow/ep01/EP01-SOW-05-closeout-render-accepted-and-freshen.md
→ one hit only: "RULING-058 Amendment A3" (the FRESHEN directive, a different amendment)
```
Same amendment, SETTLEMENT 2, also states the minutes-measurement is not simply dropped but
RE-OWNED by Master ("editorial-recon owes NOTHING on the minutes... ep01's deliverable-3 is a
data HANDOFF into it" — files as `MASTER-SOW-05`, owner = Master per RULING-051 s3). SOW-05's
own account of the same deliverable (§3a above: "DROPPED... as ceremony") does not cite or
reconcile against this settlement. Both the tail-heal directive and the ownership settlement
are absent from the chain's resting file.

## 3c. Claims asserted without a check

**1. SOW-05's citation of "RULING-039" does not resolve to the content it describes.**
`EP01-SOW-05-closeout-render-accepted-and-freshen.md:43-44` states the SOW "Cites RULING-039
(the render path cleared, SFX-less ship ratified, LLMaLS routed to Sparring)" and repeats the
citation at lines 104, 106, 143. The only `RULING-039` on disk is
`ruling/RULING-039-036-collision-disposition.md` — a GOVERNANCE ruling about a SOW-numbering
collision between two `RULING-036` files, unrelated to ep01/SFX/LLMaLS:
```
grep -c "SFX\|LLMaLS\|sfx-vault" ruling/RULING-039-036-collision-disposition.md → 0
```
The content SOW-05 describes — Q1 ruled SFX-less-now, the preflight contract ratified, Q2
routed to Sparring — is actually in `projects/ducktyper/ruling/RULING-043-ep01-sfx-and-render-
path.md` (`requested_by: ducktyper/sow/ep01/EP01-SOW-04-…`, its own §6 reception line: "ep01's
next rev cites RULING-043"):
```
grep -n "SFX-less\|LLMaLS" projects/ducktyper/ruling/RULING-043-ep01-sfx-and-render-path.md
→ hits at lines 3, 24, 60, 61 (title, Q1 ruling, Q2 routing)
```
So the closeout's own receipt citation is to the wrong ruling number; the correct citation
(RULING-043) is never named in SOW-05 at all. Filed as a citation-integrity finding, not
adjudicated — the content SOW-05 relies on IS real, just mis-numbered at the point of citation.

**2. Ten "paid lessons owed to `learnings/`" across four revisions, never filed.**
Promised at `EP01-SOW-02-blocked-directive-wont-stage.md:154-165` (3 lessons, "for the diary
once unblocked"), repeated/expanded at `EP01-SOW-03-…:143-144` (resume pointer: "diary entry…
recording the four paid lessons"), `EP01-SOW-04-…:99-111,121-122` (7 lessons, "owed at close"),
and `EP01-SOW-05-…:118-133,144` (10 lessons, "owed to `learnings/ep01/`"). No such directory
exists:
```
find /Users/rodbot/code/zeroemployeeorg/org -path "*/learnings/ep01*" → empty
ls learnings/ | grep -i ep01 → no match (ep01 absent from the learnings/ directory listing)
```
A claim repeated as "owed" across 4 consecutive revisions is a claim never checked against its
own promise.

**3. "Coverage-complete first" (the DoD's own framing) has no running check anywhere in the
chain** — see §3b item 1; the absence of any `- [x]` and the absence of a final tally is the
check that was never run.

## 3d. Open questions answered in prose

**1. Repo-naming/location drift, raised → closed.** Raised at
`EP01-SOW-01-research-plan-and-coverage.md:212-217` ("`STATE.md` self-titles
'sovereignagents-sows'… the packet routes to pre-restructure paths that no longer exist").
Answered at `EP01-SOW-03-rev-c-receipt-and-authoring-plan.md:130`: "STATE.md
'sovereignagents-sows' title: a known template string, already ruled at RULING-027 §3. CLOSED."

**2. sow-authoring skill `project:` field gap, raised → closed.** Raised at
`EP01-SOW-01-…:218-225`. Answered at `EP01-SOW-03-…:131-132`: "relayed to Governance with
SOW-02 as the finding of record. CLOSED (tracked at Governance)."

**3. voiceId recast timing, raised → closed.** Raised at `EP01-SOW-01-…:226-230` ("if ep01
compiles before voice-cast's R2 sitting lands egbert/pilaster… "). Answered at
`EP01-SOW-03-…:133`: "voiceId recast timing: read correctly against standing law. CLOSED."

## 3e. Blocked / held / deferred items, and whether a ruling landed

**1. SOW-02's git-staging anomaly (BLOCKED) — ruling landed, resolved.**
`EP01-SOW-02-blocked-directive-wont-stage.md` (whole file, status BLOCKED) escalates a
`git add` no-op on `ducktyper/ruling/SPARRING-DIRECTIVE-EP01-GOLDEN-EPISODE.md`. Resolved at
`EP01-SOW-03-rev-c-receipt-and-authoring-plan.md:26-29,35-39`: directive durable at `6257ad9`,
ratified by Master at `98d6468`.

**2. SOW-04's two Master questions (RULING-REQUESTED) — one ruled, one only partially.**
Q1 (SFX sequencing, `EP01-SOW-04-…:45-60`) ruled at `RULING-043` §1 (option a, SFX-less now).
Q2 (LLMaLS comparison scope, `EP01-SOW-04-…:75-90`) is explicitly NOT ruled at
`RULING-043-ep01-sfx-and-render-path.md:60-68` ("Q2 IS NOT RULED HERE: the LLMaLS comparison
goes to Sparring… ep01 does NOT begin the comparison work until that round closes"). `zeo
--inbox ep01` marks SOW-4 fully "ANSWERED-BY-RULING ← RULING-043" — true for the SOW as a
ruling-request, but the underlying Q2 work item (the twice-render comparison) is still
unstarted at the chain's last word: `EP01-SOW-05-…:106-108` records it "FENCED, not forgotten…
does not begin until Sparring's round closes." No later ep01 rev exists to record that round
closing.

**3. The `.ir.json` tracking question — raised three times, never filed as its own SOW.**
First flagged as deferred at `EP01-SOW-04-…:114-115` ("the `.ir.json` tracking ruling-request…
is a SEPARATE forthcoming SOW, deferred by operator to after the episode"). Repeated at
`EP01-SOW-05-…:113-116` ("remains an unfiled ruling-request") and again in the Channel-audit
at `EP01-SOW-05-…:135-137` ("has not yet been filed as its own RULING-REQUESTED SOW"). No
ruling has landed because the request itself was never filed.

**4. RULING-058 Amendment A5 Settlement 3 (the "ep01 tail" heal directive) — ruling landed,
not executed.** See §3b item 2 above in full; repeated here because it is a landed ruling with
no executing rev. This is the chain's most consequential open item: the board reads
CLOSEOUT/RESTING at SOW-05, but a Master directive that predates SOW-05 by five minutes,
naming ep01 by name and ordering "one filing" to heal a named terminal-state defect on this
exact chain, has no corresponding rev anywhere in the six files read.

## Channel audit
All findings above are cited to `file:line` and re-grepped this session (shown inline, not
asserted from memory). No status field on ep01's existing chain was touched; this rev does not
change SOW-05's CLOSEOUT/RESTING state on the board. No stub is filed per this program's
variant instructions (ep01 is already board-visible).

## Resume pointer
This RECON is a record, not a ruling. §3b item 2 / §3e item 4 (the unexecuted RULING-058 A5
"ep01 tail" directive) is the item most likely to warrant Master's attention: a landed,
ep01-named directive with no executing SOW. §3c item 1 (the RULING-039/RULING-043 citation
mismatch) is a live citation defect on the chain's own closeout rev. Both are handed to Master
as findings; this stream does not adjudicate them.
