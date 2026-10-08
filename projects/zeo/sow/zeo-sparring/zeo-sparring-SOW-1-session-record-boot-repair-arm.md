---
sow: zeo-sparring
project: zeo
rev: 1
n: 1
schema_rev: 16
created: 2026-08-05
updated: 2026-08-05
supersedes:
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: profrodai-org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/profrodai/org
branch: main
last_host: riverar
last_head_sow_repo: 6c1c94c
last_head_work_repo: 6c1c94c
ledger:
  - claim: c591b46-repair-relay-filed-answered-closed
    state: SHIPPED
    commit: sovereignagents-org@8d1e63e
    check: "git -C ../../sovereignagents/org log --oneline f79b27e 2f5a63c 8d1e63e -1 && grep -c 'This relay is CLOSED' ../../sovereignagents/org/ruling/SPARRING-RELAY-C591B46-REPAIR-2026-08-04.md  -> expect 1; durability: git branch -r --contains f79b27e showed origin/main"
  - claim: governance-strays-restored-to-org-homes
    state: SHIPPED
    commit: profrodai-zeo@d70e585
    check: "pre-restore diff gates printed IDENTICAL-202 and IDENTICAL-HANDOFF (SP-ZEO-05); restores were checkouts to HEAD (no new commit in either org); zeo deletions committed by pathspec at d70e585"
  - claim: controlling-research-charter-authored-and-landed
    state: SHIPPED
    commit: profrodai-zeo@a69034f
    check: "sha256 gate b647c8ea... PASS at drop; wc -l 75; eight C-module blocks present: grep -c 'C[1-8] ' theory/PROMPT-ZEO-CONTROLLING-MODULE-RESEARCH-CHARTER.md"
  - claim: zeo-governance-lane-stood-up
    state: SHIPPED
    commit: 25b5997
    check: "ls projects/zeo -> learnings/ ruling/ sow/ README.md; README boundary section states the operator's do-vs-teach rule; wart-fix follow-up commit verified by log read at SP-ZEO-19"
  - claim: namespace-sweep-run-and-filed
    state: FINDING
    commit: 6c1c94c
    check: "projects/zeo/ruling/SPARRING-RECORD-ZEO-NAMESPACE-SWEEP-2026-08-05.md section 5 states honest scope; discharge append onto RULING-017 remains the ruling owner's act"
  - claim: course-architecture-file
    state: HELD
    commit:
    check: "none - blocked on two inputs: the Nebius course outline (Blocks 2-3 mapping) and the ITAM calendar facts (week count, class times vs London); architecture shape proposed in-session, not yet ratified as bytes"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-01 — SESSION RECORD: THE SEAT BOOTS, REPAIRS, AND ARMS THE COURSE

The profrodai Sparring seat's first session on the ITAM-ZEO program, 2026-08-04/05,
operating from the handover at `ruling/SPARRING-HANDOFF-ITAM-ZEO-COURSE-2026-08-04.md`.
This SOW is the chain a resuming seat reads; the chat is not the record.

## What happened, in order
1. **Boot and ground.** Handshake per BOOT-SPARRING; learnings A1 read; boards run on
   both orgs; the handoff's two landing-unconfirmed artifacts confirmed on disk.
   Drift reported: the profrodai boot doc self-declares STALE (teaches Rev 16, upstream
   at Rev 17) — re-sync owed, not yet done.
2. **The c591b46 repair (the handoff's ordered-first item).** Relay drafted from ground,
   filed, answered by the Governance Master (all three requests: Rev21 never existed —
   birth-order numbering; true landing commit e47fa3c confirmed content-addressed; the
   bare-commit actor was the answering seat itself), and closed with the addendum and
   closure appended. A gate replaces the prose rule: DS-6 directed to refuse commits
   whose staged set spans stream directories. Instrument lesson taken personally: this
   seat asserted e47fa3c off --follow alone; only --find-object settles a moved path.
3. **The layout directive.** Operator ruled the boundary: org/ holds what tells someone
   what to DO; the zeo content repo holds what teaches. Strays restored both directions;
   the zeo repo is content-only; the boundary is written into projects/zeo/README.md.
4. **D19 resolved by grep, not memory.** The label the operator could not place proved
   to be the corpus's most-cited gate; RULING-017 had already cleared the term for
   teaching surfaces with the namespace sweep recorded OWED. This seat ran the sweep
   (first pass + deep research), operator reviewed and directed use of the term, and the
   sweep record is filed (see ledger). Standing guardrails live in that record.
5. **Course architecture proposed** (not yet bytes): six sliceable blocks, ITAM semester
   as the arch, monthly paid cohorts as block-slices, flipped format (recorded atoms as
   pre-work, live sessions as case-method + lab), roles as tags not containers, twin
   weekly tracks (theory + build lab). Awaiting operator ratification plus the two
   HELD inputs in the ledger.
6. **The Controlling pillar armed.** The C-series research charter authored and landed
   in the content repo (ledger) — eight module blocks, C1-C5 load-bearing, spawn order
   C1, C4, C2. Spawning can begin immediately.

## Corrections taken on the record this session
- Heredoc blocks must carry their block-id echo inside the same paste (operator rule,
  now standing; violated once at SP-ZEO-11's shape, corrected from SP-ZEO-16 on).
- The project structure for zeo did not exist until the operator pointed at it — the
  seat filed into top-level ruling/ without standing up its lane. Fixed at 25b5997.
- A filed README carried a conversational wart the seat had already noticed; the
  operator ran it anyway; fixed forward in-place (fixed-name doc exception).
These three fold into the session learnings file at close.

## Open at this pause
The two HELD inputs above; the boot-doc re-sync; the learnings file (at session close);
the Course Architecture file (first artifact once inputs land); RULING-017's discharge
append (ruling owner's act, ground now filed).

— Sparring (profrodai seat) · 2026-08-05
