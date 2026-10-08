---
sow: handover
project: profrod-site
rev: b
n: 2
schema_rev: 16
created: 2026-07-28
updated: 2026-07-28
supersedes: a
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 4b20e3a
last_head_work_repo: 4b20e3a
issue_first: true
ledger:
  - claim: address-correction-discharged
    state: SHIPPED
    commit: f8b46cc
    check: "HANDOVER-SOW-1 §2 owed the TOPOLOGY row for profrod-site and the RULING-003 §1 address amendment. Both landed in one commit: `git show f8b46cc --stat` -> TOPOLOGY.md +26/-4 (the profrod-site row plus the LEGACY marking of profrodai-website) and RULING-003 +81 (Amendment A1). `grep -c 'profrod-site' TOPOLOGY.md` -> non-zero; `grep '^status:' ruling/RULING-003-*.md` -> AMENDED."
  - claim: sa-site-precondition-met-and-the-base-is-copied
    state: SHIPPED
    commit: profrod-site@d3ad795
    check: "HANDOVER-SOW-1 §4 made the reskin conditional on sa-site building standalone with engine-grep zero. BUILD-SOW-3 ledger claim 1 recorded the precondition MET at sovereignagents/sa-site@7ba13a1 (make verify-full green from clean install, boundary 0 engine imports). The copy landed at profrod-site@d3ad795 and step 2 at d690857, both pushed. PROVENANCE PRECISION: the source was sa-site's WORKING TREE at 7ba13a1 with an uncommitted package-lock delta, not clean 7ba13a1 (BUILD-SOW-3 ledger claim 8)."
  - claim: extraction-surface-superseded-by-the-copy-decision-not-by-execution
    state: FINDING
    commit: 4b20e3a
    check: "HANDOVER-SOW-1 §3 mapped three couplings (content ../.. paths, the @sa/brand barrel trap, @sa/assets) for an extraction that this project never performed. BUILD-SOW-3 ledger claim 1: profrod-site COPIES the already-severed sa-site; seven couplings were severed there, four of them build-config coupling invisible to import analysis. The surface map is therefore CORRECT AND UNUSED - superseded by a better route, not by being wrong."
  - claim: the-ghost-charter-finding-is-UNRESOLVED-and-carries-forward
    state: FINDING
    commit: cd9b9d8
    check: "HANDOVER-SOW-1 §1 and ledger claim 1: sovereignagents/org/ruling/SPARRING-SPAWN-PROFROD-MASTER.md is 11 lines containing ONLY Amendment A1; `git log --oneline -- <that path>` -> ONE commit cd9b9d8, '1 file changed, 11 insertions(+)'. Re-verified unchanged as of this closeout. The seat's §0/§2/§3/§4/§5 mandate has never been filed. NOT discharged by this closeout - carried to the PROFROD Master's standing items."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# HANDOVER SOW-2 — CLOSEOUT: the stream is relieved, and what it handed over has landed

> **Created:** 2026-07-28 · supersedes rev-a · **Status: CLOSEOUT** (a RESTING status, Rev 16
> terminal-state rule). Authored by the **PROFROD Master**, not by a stream seat — see §0.
> Cross-org citations qualified per `profrodai/RULING-003 §2`. ASCII-only.

## 0 — WHO WROTE THIS, AND WHY THAT IS IRREGULAR

`handover` was a **one-shot stream with no continuing seat**: `HANDOVER-SOW-1` was filed by the
upstream sovereignagents GOVERNANCE Master to hand this property's extraction surface and a
blocking finding to the incoming PROFROD Master. There is no seat to close it, no worktree, and no
branch.

**`RULING-006` does not cover this case**, and the gap is recorded rather than glossed: the
worktree standard assumes a live seat. A relieved seatless stream's closeout is a **Master act on
trunk**, which is the only route available and is stated here so a reader does not mistake it for
a stream committing to trunk. This is deliberately NOT folded into `RULING-006` as an amendment —
one instance is not a pattern, and `§12`'s door is a paid failure, not an inconvenience.

## 1 — WHY IT CLOSES NOW

**Not because `FINDING` is an open state — it is not.** Rev 16's terminal-state rule lists
`FINDING` among the RESTING statuses, and the board correctly reported `0 open questions` while
this stream sat at `FINDING`. A resting stream is not an unfinished one.

It closes because it is **RELIEVED**: everything it handed over has been received and acted on
(ledger claims 1–3), and Rev 16 names the form directly — *"a relieved/complete stream's final
word is a CLOSEOUT citing its relieving ruling."*

**What relieved it:** `profrodai/RULING-003` Amendment A1 (the addresses it flagged, corrected),
`profrodai/RULING-004` and `RULING-005` (the design authority and launch surface its §4 deferred),
and the `build` stream's chain, which executed the copy its §4 gated.

## 2 — THE ONE THING THIS CLOSEOUT DOES NOT DISCHARGE

**The ghost charter.** `sovereignagents/ruling/SPARRING-SPAWN-PROFROD-MASTER.md` is eleven lines
containing only its own Amendment A1; its §0 mandate, §2 extraction discipline, §3 architecture
brief, §4 sequence and §5 first acts **were never filed**, and one commit (`cd9b9d8`) is the whole
history of that path. Re-verified unchanged today.

This stream found it and could not fix it — it lives in another org's corpus. **It carries forward
to the PROFROD Master's standing items and remains raised with the operator and Sparring.** No
stream cites that charter's mandate as authority; the property's real ground is
`sovereignagents/RULING-090`, `RULING-062 §3`, `RULING-053 §2`, the brand documents, and this
corpus's own rulings — all landed, all sufficient. Closing this stream does not close that.

## 3 — RESUME POINTER

There is nothing to resume. The `profrod-site` project's live streams are `build` (executing
Gate 1 under `RULING-007`) and `motion-elements` (recon, continuing under `RULING-008`). A reader
arriving at `HANDOVER-SOW-1` for the extraction surface should read §2 above first: the map is
accurate and was superseded by a better route.

## CHANNEL AUDIT

All decisions and findings this session are filed in the SOW chain: **yes.** The ghost charter
carries forward as a named standing item rather than being absorbed by this closeout, which is the
whole reason §2 exists as its own section.
