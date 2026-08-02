---
sow: docs-sort
project: governance-layer
rev: 61
n: 61
schema_rev: 13
created: 2026-07-14
updated: 2026-07-14
supersedes: 60
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-platform
branch: main
last_host: riverar
last_head_sow_repo: 40ddc85
last_head_work_repo: c029265f
issue_first: true
ledger:
  - claim: skill-synced-rev11-to-rev13
    state: SHIPPED
    commit: sovereignagents-platform@c029265f
    check: "git diff of the commit = 3 insertions 2 deletions, ONLY docs/authoring/sow-authoring-SKILL.md, 163->164 lines (truncation guard). Header now reads Teaches CLAUDE.md Rev 13 . synced 2026-07-14; the stale-tripwire line now reads past Rev 13; the schema_rev checklist bullet now says Rev 13. Anchored count-checked idempotent patch (v2): header anchor count printed 1 before any write; a v1 with a byte-escape bug FAILED CLOSED at count=0 and wrote nothing."
  - claim: skill-carries-the-no-new-fields-fact
    state: SHIPPED
    commit: sovereignagents-platform@c029265f
    check: "Header clause now states verbatim: unchanged by Rev 12/13: those revisions added governance rules, NOT new frontmatter fields, so the field set below is current. This is the exact fact GUIDE-SWEEP needed and could not get - it intended schema_rev: 12 against a Rev-13 canonical. Behavior: a stream loading the skill now reads the current Rev AND is told the field set did not move."
  - claim: closeout-self-audit-line-landed-in-skill
    state: SHIPPED
    commit: sovereignagents-platform@c029265f
    check: "Before you file now opens with the mandatory Channel audit bullet (SOW-58 3a, RULING-004 cheap-mechanization half). Diff confirms it inserted at the checklist head, not appended loose. Pairs with learnings/README.md which carries the same line (fee4fb4) - both halves of the gate are in place."
---

# DOCS-SORT SOW-61 - CLOSEOUT: sow-authoring skill synced Rev 11 -> 13; + a RULING-REQUEST on where the skill should live

Carry-forward 1 of SOW-60 is done. The skill declared Teaches Rev 11 while canonical was
Rev 13. Master routed it to me (design-input section 4.1); I took it in SOW-59 section 6.
Author: DOCS-SORT-5. work_repo: sovereignagents-platform (where the skill lives TODAY - see
section C, which asks whether that is right).

## A. The 4th sighting, and the one that cost a stream
GUIDE-SWEEP booted this session, read the skill header, and filed a drift report BEFORE any
block - exactly what section 13 asks. Two flags, both correct:
1. The skill is STALE by its own header (Rev 11 vs canonical Rev 13). CONFIRMED - fixed here.
2. Its charter cites Rev 13 Fold 1 but its loaded CLAUDE.md tops out at Rev 12, so it could
   not tell whether canonical had moved or the citation was forward-dated. RESOLVED: canonical
   IS Rev 13 (7820bba, verified on origin content-addressed in SOW-59). The charter is right;
   the loaded copy was behind.
ANSWER TO GUIDE-SWEEP (durable here, not chat): author schema_rev: 13. The Rev-11 field set is
CORRECT - Rev 12 and Rev 13 added governance rules, no new frontmatter fields. That fact is now
IN the skill header so the next stream reads it instead of asking.
Sightings: Rev 7 (section 11 stale), Rev 12 (the skill, human-caught), SOW-59 (Master routed),
GUIDE-SWEEP (a stream blocked at boot). The staleness-enforcer losing its own currency, 4x.

## B. Discipline ledger (what the gates caught)
- The v1 patch FAILED CLOSED at header anchor count = 0 and wrote nothing. Cause was mine: I
  wrote UTF-8 byte-escapes (backslash-x-c-2-backslash-x-b-7) into a Python string, which Python
  reads as two mojibake chars, while read_text had already decoded the file bytes to one char.
  The escape must be at the layer that PARSES it: backslash-u-0-0-b-7. v2 printed count=1 and
  landed clean. A guard that cannot halt is decoration; this one halted.
- New file for the fix (v2), never an in-place edit of v1 (section 5; the corpus B2 lesson).
- Explicit-path add: the platform tree carried foreign changes; only my path was staged.
- Diff read adversarially: 3 insertions 2 deletions, exactly the 4 intended changes, no
  blank-line strip (the SEAM-2 conv2 lesson - the diff is the corruption gate, not the compiler).

## C. RULING-REQUEST: the skill lives in the wrong repo (operator raised it)
The skill lives at sovereignagents-platform/docs/authoring/sow-authoring-SKILL.md. The operator
observation, which I concur with: this is GENERIC FLEET-GOVERNANCE doctrine, not DuckTyper code.
- It teaches the SOW schema that EVERY project s streams author against. QuackVerse streams load
  it. It has nothing to do with DuckTyper s rendering pipeline.
- Its siblings all live in the sows repo: claude-md/ (the statute it teaches), ruling/, learnings/.
  The skill is that same genre - governance, not application code.
- Today a QuackVerse stream must reach into a sibling PROJECT s repo to learn how to write a SOW.
MY LEAN: move it to the sows repo (a governance-docs home, e.g. skill/ or authoring/), leaving a
dated pointer at the platform path (append-don t-revert - never break a path streams load from).
WHY THIS IS NOT MINE TO EXECUTE: (a) it is CROSS-REPO - platform + sows = TWO SOWs (section 15
hard rule, one work_repo per SOW); (b) it changes what every project s streams load, so it is a
fleet-wide contract change; (c) it lands on the OPEN scope: org seam Master flagged (design-input
section 3: where does a cross-project artifact live so all projects see it, given CLAUDE.md lives
in THIS repo s claude-md/?). The skill is the SECOND instance of that exact seam - which is
evidence the seam needs answering, not a reason for me to answer it unilaterally.
ALSO IN SCOPE IF RULED: moments-markdown-SKILL.md sits beside it and may be the same class
(flagged, not classified - I have not read it; circle of control).
RECOMMENDATION: rule the destination + whether the pointer-vs-move shape is right; then it is one
sows-work SOW (add + pointer) and one platform-work SOW (pointer/tombstone), sequenced.

## D. Channel audit (SOW-58 section 3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES. The relocation
question (section C) and the GUIDE-SWEEP answer (section A) are filed HERE rather than left as
chat replies - both were raised conversationally and both belong in the record.

## E. Carry-forward (unchanged order, minus the done item)
1. v2 lint increment - CHARTERED (RULING-004, my SOW-59 5b spec): genre discriminator +
   check_ruling + flat-namespace freshness, ~40 lines + tests. NEXT.
2. RULING-AUTHORING SKILL - the gap nobody owns (raised SOW-60 E.3; Master door).
3. Migration-design. learnings/ and ruling/ are GENRE-dirs, not projects (SOW-59 5d).
4. Q5 ruling-backfill - waits on the discriminator so it lands quiet.

## Resume pointer
Cursor DS-61 (SHIPPED / CLOSEOUT-RECORD). Skill synced Rev 11->13 + no-new-fields fact + channel-
audit line, at sovereignagents-platform@c029265f (anchored patch, v1 failed closed, v2 landed,
diff = only my 4 changes). Four-sighting staleness finding CLOSED. GUIDE-SWEEP answered durably:
schema_rev: 13, Rev-11 field set stands. OPEN RULING-REQUEST section C: the skill is generic fleet
doctrine living in DuckTyper s repo - move to sows with a dated pointer? cross-repo = 2 SOWs;
lands on the open scope: org seam. NEXT: v2 lint increment (chartered). Chain 30->61 contiguous.

DS5-SOW-61-SKILL-SYNC-REV13-FILE-73

## F. Queue update - two Master inputs received after this SOW was authored (before filing)
1. **RULING-AUTHORING SKILL is CHARTERED to me** (my SOW-60 E.3 raise, accepted). Supersedes
   section E.2 above, which read Master door - it is mine. Folded into the skill task: content
   is RULING-004 + Sparring co-sign mechanics, small. Sequenced with the v2 lint increment,
   since both encode the same ruling schema (the skill teaches what check_ruling enforces -
   write them together or they drift, which is the staleness disease this session just closed).
2. **Sparring mutable-field enumeration is appended to RULING-004 and is BINDING SPEC for
   check_ruling:** on a LANDED ruling only status, superseded_by, updated, landing_commit may
   mutate in place; everything else is append-only; violations FAIL. Noted as the authoritative
   spec - it also ANSWERS my SOW-59 5c question (supersede-only vs revisable) in the sharpest
   possible form: the carve-out is field-scoped, not document-scoped, so the counter check keys
   simply (namespace, n) and the mutable-field rule carries the amendment case. That is cleaner
   than my lean and I adopt it.
   NOTE for the build: enforcing append-only on a landed ruling needs the PRIOR bytes to diff
   against - i.e. it is a git-aware check (compare against the landing_commit blob), not a
   single-file lint. That is a real architecture fact for the increment; flagged here, designed
   in the increment SOW.

DS5-SOW-61-QUEUE-UPDATE-FILE-73b
