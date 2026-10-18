---
sow: zeo-sparring
project: zeo
rev: 1
n: 28
schema_rev: 17
incarnation: 5f44dc55
created: 2026-08-07
updated: 2026-08-07
supersedes: 27
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
restaufwand: 54
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrodai/zeo
work_worktree: /Users/rodbot/code/profrodai/zeo
branch: zeo-sparring/sow-25-filing
last_host: matormini-01
last_head_sow_repo: 8795efc
last_head_work_repo: a56788d
ledger:
  - claim: w08-lands-48-of-102
    state: SHIPPED
    commit: profrodai/zeo@a56788d
    check: "make verify at zeo@a56788d -> 0 failed, 2 warned (the same two inherited W01 warns), UNITS 48/102, RESTAUFWAND 54, words 40,751 - matching the operator's predicted target exactly. Branched from zeo@4819212 (Part A's landed trunk, not the old unmerged branch), pushed as zeo-sparring/w08-authoring. W08-T1 authored fresh from sources/modules/ZEOM09RESEARCHDOSSIER.md (Trust and Verification), chosen over M07 (Managers) after reading both dossiers in full - not assumed from the module title, per the standing instruction. W08-T2/T3 split the loop into a planner (decides, never touches a tool) and executor (acts, never decides), graded against real receipts. W08-R1/R2 add bounded retry and a three-state stop condition (ESCALATE/ABANDON/DONE-WITH-CAVEAT), proven on a genuine unrescued run. W08-R3 authors Ritual #7 from sources/controlling/ZEOC04RESEARCHDOSSIER.md - price variance vs. quantity/efficiency variance, a further split of W07-R3's consumption variance, scoped exactly to charter s3b's 'variance decomposition, price x quantity' with the arithmetic check (price + quantity = last week's consumption variance) verified to hold."
  - claim: two-more-gate-invisible-defects-self-caught-verified-with-grep-not-memory
    state: FINDING
    commit: profrodai/zeo@a56788d
    check: "Same discipline held from W06/W07, applied again: (1) a draft closing line in W08-R2 read 'since Tuesday of last week' referencing Ritual #6 (W07-R3) - FALSE, W07-R3 ran on Thursday (R3 is always the Thursday slot); fixed to a day-agnostic 'last week's ritual' before commit. (2) a draft sentence in W08-T1 claimed 'every spec gate and journey gate you have built since week two' - verified with grep -rl 'spec gate' course/W02/ course/W05/ before trusting it: the literal term first appears at W05-T3, not W02. The underlying PRACTICE (verifying an asset against a written spec) does start at W02-R2, confirmed by reading that file directly - so the sentence was rewritten to credit the practice's real W02 origin and the term's real W05 coinage separately, rather than either deleting the W02 reference or leaving a vocabulary claim unverified. Neither defect would fail make verify; both are check: 'none - human reading'."
  - claim: part-b-still-unmerged-per-design-no-change-this-filing
    state: FINDING
    commit: self
    check: "Re-verified before this filing, not assumed stale from SOW-27: org main is still ebbe4a2db0b81132c369d9632dfd78854f228bf2 (matches MERGE-PACKET-PART-B-v2-2026-08-07.sh's pin exactly, confirmed via git rev-parse origin/main), zeo main is 4819212 (Part A, unchanged since SOW-27). Part B packet remains ready, dry-run-verified clean, awaiting --execute. This filing adds no new merge request; W08 authoring continued per RULING-046 s5's execution order and the operator's own ruling that an open question on the push method fences one direction, never the whole seat."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# ZEO-SPARRING SOW-28 — W08 lands, 48/102

## What shipped

Six units, all from charter ground. `sources/modules/ZEOM09RESEARCHDOSSIER.md`
(Trust and Verification) for the concept unit — read in full alongside
`ZEOM07RESEARCHDOSSIER.md` (Managers) before choosing, since the charter named
no specific module this time; M09's core question ("what can you verify, at
what cost, and what do you do about the residual you can't") maps directly
onto this week's build (a stop condition that only trusts a verified receipt,
never a plausible-sounding claim). `sources/controlling/ZEOC04RESEARCHDOSSIER.md`
for Ritual #7 — a third pass on the same dossier, this time the
price/efficiency split Horngren's lineage supplies, completing the charter's
two-week C4 arc (W07 flexed the budget; W08 splits the result).

`make verify` at `zeo@a56788d`: 0 failed, 2 warned (inherited), UNITS 48/102,
RESTAUFWAND 54 — down exactly six, matching the operator's predicted target.

## Read every unit as a student, held again

Two more defects caught before commit, neither visible to the gate, full
detail and `grep` receipts in the ledger above: a day-wrong callback ("Tuesday
of last week" for a ritual that actually ran Thursday) and a vocabulary claim
that imported a term one week earlier than it was actually coined — verified
against the landed W02/W05 units with `grep`, not trusted from memory. The
underlying practice the sentence wanted to credit does start where I first
thought; the specific *word* doesn't, and the fix says so rather than papering
over the gap either direction.

## Branch note

`zeo-sparring/w06-authoring` landed as Part A (SOW-27). W08 branches fresh from
the now-current trunk (`zeo@4819212`) as `zeo-sparring/w08-authoring`, not
appended to the old, now-merged branch name — cleaner history, and avoids
re-creating the kind of stale-branch confusion this session has already paid
for once.

## Inherited, still unruled

`commit: self` and `rev`/`supersedes` conflation, cited per SOW-23 through
SOW-27, not re-argued.

## Resume pointer

`zeo@a56788d` on branch `zeo-sparring/w08-authoring`, pushed. Part B (org
repo, `RULING-046` + this stream's earlier filings) remains unmerged,
unchanged from SOW-27 — the packet is ready, re-verified against the current
trunk pin this same session, awaiting the operator's `--execute`. Next per the
charter: **W09** — retrieval (giving the loop your own corpus) and an
evaluation harness (your own gates, in code), plus Ritual #8. Expect 54/102,
restaufwand 48.

Channel audit: all decisions, corrections, and findings this session are
filed in the SOW chain: yes.

- Agent seat (zeo lane, RELAY, continuing zeo-sparring) — 2026-08-07
