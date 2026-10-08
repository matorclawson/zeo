---
sow: zeo-sparring
project: zeo
rev: 1
n: 2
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
last_head_sow_repo: 057ded7
last_head_work_repo: 7f2d5a7
ledger:
  - claim: course-architecture-rev-1-shipped
    state: SHIPPED
    commit: profrodai/zeo@7f2d5a7
    check: "shasum -a 256 theory/ZEO-COURSE-ARCHITECTURE-Rev-1.md → ca832bd0ca5da157302fca10cb1e2b81f534ea4e6d92afe6ffda24f6a825ebf7, gated at SP-ZEO-33 before commit; content review (six blocks, unit tag schema, Nebius mapping, fence application) is the operator's ratification, given same-day in chat and recorded in claim 2"
  - claim: rasa-was-an-alibi-and-track-b-never-ports
    state: FINDING
    commit: self
    check: "Operator, 2026-08-05, verbatim: 'we will not cover rasa in our course, we bolted on rasa here to have an alibi, but we won't be covering it on the content of profrod and the course for itam.' This confirms ZEO-COURSE-ARCHITECTURE-Rev-1 section 4 as written: Nebius Track A ports, Track B (Voice Rasa/CALM) never crosses, the Two Schools frame survives tool-agnostically. The statement existed only in chat before this filing."
  - claim: sovereign-agents-is-intentional-nebius-vocabulary
    state: FINDING
    commit: self
    check: "Operator, 2026-08-05, verbatim: 'in this course with nebius we say that we are building sovereign agents.' This partially discharges the architecture file's section 4 item 4 flag: the Sovereign vocabulary on the Nebius property is deliberate, not accidental overlap. REMAINING OPEN, brand-canon lane: whether the vocabulary carries into ZEO atoms on profrod. The statement existed only in chat before this filing."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-2 — the architecture ships and two operator statements enter the record

> **Created:** 2026-08-05 · **Last-updated:** 2026-08-05 · **Status:** HELD
> (on the same operator inputs as SOW-1: cut-name ratification, ITAM calendar
> facts, C-series spawns). **lifecycle: DECISION-RECORD.**

## 0 — WHAT LANDED

The Nebius Module 1 Week-1 deck (with the five-week roadmap) arrived as the
awaited input. ZEO-COURSE-ARCHITECTURE-Rev-1.md was authored, sha-gated, and
landed at `profrodai/zeo@7f2d5a7`: six blocks with sources and operator-cut
flags, the unit tag schema (role is a tag, never a container — RULING-025 §2),
the Nebius-week-to-block mapping, the Rasa-fence application, flipped-format
rules, and the cut defined under the `[CUT-NAME]` placeholder.

## 1 — WHY THE TWO FINDINGS ARE FILED HERE

Both operator statements (ledger claims 2 and 3) were made in chat immediately
after the architecture landed and existed nowhere else in the corpus. The
BUILD-SOW-17 lesson, applied same-day: seats read documents, not transcripts —
an unfiled operator direction gets correctly re-derived against by the next
seat. Claim 2 removes any future doubt about porting Track B; claim 3 closes
the Nebius half of the vocabulary flag and leaves only the profrod half open,
in the brand lane where it belongs.

## 2 — RESUME POINTER

**State:** `profrodai/zeo@7f2d5a7` (architecture, pushed) ·
`profrodai/org@057ded7` (three-axes closure, pushed) · this SOW.
**Next acts, all gated on operator inputs:** (a) cut-name ratification →
one-pass `[CUT-NAME]` resolution across the architecture file and /school copy;
(b) ITAM calendar facts → architecture Rev 2 with the full numbered unit map,
Status → ACTIVE; (c) C-series spawns (order C1, C4, C2) → B5 unit list.
**Nothing is owed by this seat until an input lands.**

## CHANNEL AUDIT

All decisions and findings of this session segment are in the SOW chain as of
this file: yes.

— Sparring (zeo lane) · 2026-08-05
