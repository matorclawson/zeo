---
sow: zeo-sparring
project: zeo
rev: 1
n: 4
schema_rev: 16
created: 2026-08-05
updated: 2026-08-05
supersedes:
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/riverar/repos/profrodai/profrodai/zeo
branch: main
last_host: rodrivera
last_head_sow_repo: b999c1e
last_head_work_repo: ebcacff
ledger:
  - claim: architecture-rev-2-shipped-and-rev-1-superseded
    state: SHIPPED
    commit: profrodai/zeo@ebcacff
    check: "sha256 gate passed at SP-ZEO-38 (dfe2317e...b91b); Rev 1 status flip verified by paired grep gates (1 before, 1 after) in the same block; both files in one pathspec commit. Rev 2 delivers: calendar canon, the 25-minute atomic unit, the 99-unit block-to-week map summing exactly, Week 1 fully specified at atom level (six units, all operator-cut), weeks 2-17 at theme granularity, Status ACTIVE."
  - claim: the-name-slate-is-rejected-and-the-front-door-must-be-plain
    state: FINDING
    commit: self
    check: "Operator, 2026-08-05, verbatim: 'i disagree with the proposed name, as nobody yet knows what is zeo, it is such a cryptic thing, people require simplicity.' RULING-025 section 3's slate (THE ZEO CHARTER and alternates) is REJECTED. The constraint is encoded as a binding naming rule at Rev 2 section 5: plain buyer language on the commercial front door; ZEO remains the concept taught inside, never the door sign. Re-proposal owed by the brand lane (profrod Master proposes, operator ratifies). This seat offered three plain-language inputs in chat (Scale Without Hiring / The One-Person Company / Build Your AI Workforce) as input only, not a proposal."
  - claim: calendar-canon-landed-with-one-verified-correction
    state: FINDING
    commit: self
    check: "Operator's facts, 2026-08-05: first class Aug 11, every Tuesday and Thursday, ends Dec 2, counted as 17 weeks / 34 classes / 102 blocks. VERIFIED against the 2026 civil calendar before encoding: Dec 2 is a Wednesday, so last Tue = Dec 1, last Thu = Nov 26, Thu Dec 3 falls outside -> 17 weeks, 33 sessions, 99 atoms (week 17 Tuesday-only). No Tue/Thu national-holiday collisions in the window. ITAM's own academic calendar may still subtract; Rev 2 section 0 is the single correction point and the map renumbers mechanically."
  - claim: the-25-minute-block-is-the-atomic-unit
    state: FINDING
    commit: self
    check: "Operator's structural proposal, same message: 90-minute session split into 25-minute blocks with 5-minute breaks. Ratified at Rev 2 section 1 as the atomic unit of the entire program: the atom is simultaneously the classroom block, the recorded library unit, and the source for derived segments - one weekend authoring act per atom serves all three surfaces. Unit ids are calendar-anchored (W<week>-<T|R><slot>) so schedule shifts renumber one week, not the map."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-4 — the map is numbered: Rev 2 ships on three operator decisions

> **Created:** 2026-08-05 · **Last-updated:** 2026-08-05 · **Status:** HELD
> (two waits: class TIME SLOTS in CDMX hours — the last thin calendar fact,
> driving live-vs-recorded capacity; and the cut-name re-proposal from the
> brand lane under the plain-language constraint). **lifecycle:
> DECISION-RECORD.**

## 0 — WHAT HAPPENED

In one exchange the operator rejected the cut-name slate with a stated
constraint, delivered the ITAM calendar, and proposed the 25-minute block
structure. This seat verified the calendar arithmetic before encoding
(catching the 34-vs-33 session edge), ratified the atom, authored
ZEO-COURSE-ARCHITECTURE-Rev-2.md, and landed it at `profrodai/zeo@ebcacff`
with Rev 1 flipped to SUPERSEDED-BY in the same commit. The course now has a
numbered 99-atom spine; **Week 1's six atoms are named and are the operative
authoring work — first class is Tuesday 2026-08-11, six days from this
filing.**

## 1 — WHAT THE NEXT SESSION DOES

Author the Week 1 atoms (W01-T1 through W01-R3, specified at Rev 2 §3) against
their named sources (M01, M04, M14, C2/C5 previews, Nebius W1 foundations).
All six are operator-cut material, so the authoring pays twice. The cut's
CONTENTS are unblocked regardless of its name: under the map, the cut is
W01–W02 + W13–W17, 39 atoms.

## 2 — RESUME POINTER

**State:** `profrodai/zeo@ebcacff` (Rev 2 + Rev 1 supersession, pushed) ·
`profrodai/org@b999c1e` (SOW-3, pushed) · this SOW.
**Open inputs:** CDMX class times (thin) · cut name (brand lane).
**Nothing else is owed by this seat.**

## CHANNEL AUDIT

All decisions and findings of this session segment are in the SOW chain as of
this file: yes.

— Sparring (zeo lane) · 2026-08-05
