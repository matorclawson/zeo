---
sow: sfx-vault
rev: 7
n: 7
schema_rev: 16
project: ducktyper
created: 2026-07-22
updated: 2026-07-22
supersedes: 6
status: HELD
lifecycle: HANDOVER
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sfx-vault-2
branch: feat/sfx-vault-2
last_host: ENG-UK-0006
last_head_sow_repo: 3d476ad
last_head_work_repo: 5cfe8ea4
issue_first: true
cites: [RULING-059, RULING-052, RULING-019]
ledger:
  - claim: RULING-059-RECEIPT-seat-answered-single-seat-omits-and-this-SOW-files-at-schema-rev-16
    state: FINDING
    commit: 3d476ad
    check: "Read org/ruling/RULING-059-seat-definition.md at bytes: status ACTIVE, scope org, landing_commit self, requested_by names ducktyper/sow/sfx-vault/SFX-VAULT-SOW-06-seat-schema-escalation.md by EXACT PATH (loop closed). sec1: seat is the incarnation marker for MULTI-seat streams; SINGLE-SEAT STREAMS OMIT IT. sec2: sfx-vault is single-seat, omit seat, file SOW-07 at schema_rev 16, the citation is the receipt. This SOW conforms: schema_rev 16, no seat field, cites 059."
  - claim: terminal-state-rule-read-and-this-filing-clears-my-own-WORKING-tail
    state: FINDING
    commit: 3d476ad
    check: "Read org/ducktyper/ruling/RULING-052 sec1 at bytes: RESTING = CLOSEOUT|HANDOVER|HELD|BLOCKED|FINDING|SHIPPED|SUPERSEDED|VOIDED|STALE; WORKING = DRAFT|DESIGN|PROGRESS|RULING-REQUESTED, never a chain's last word at a committed pause. My SOW-06 (3d476ad) was RULING-REQUESTED == WORKING and WAS the chain head - grandfathered as a pre-rule tail per 052's migration clause, and cleared by THIS SOW's HELD (RESTING)."
  - claim: the-059-skill-fold-landed-but-left-a-dangling-comment-observation-not-mine-to-fix
    state: FINDING
    commit: 3d476ad
    check: "authoring/sow-authoring-SKILL.md:29 - the anchored insert placed the seat: block after 'schema_rev: 11 # CLAUDE.md Rev authored-against', leaving the original line's tail '- era-aware lint + STALE-SCHEMA flag (Rev 11)' trailing the SEAT line instead of the schema_rev line. YAML-comment only, parses fine, but the example now reads as if seat carries STALE-SCHEMA semantics. RECORDED for the governance seat; not edited by this stream (another seat's doc, circle of control)."
  - claim: increment-one-unchanged-and-still-cleared-no-schema-question-touched-the-work
    state: FINDING
    commit: 5cfe8ea4
    check: "RULING-019 sec1 still governs the ingest unchanged; the plan is SOW-04 secC clause-by-clause. Worktree feat/sfx-vault-2 @ 5cfe8ea4 gate green (make verify-full rc=0, make doctor Git:feat/sfx-vault-2@5cfe8ea4). RULING-059 sec2 RATIFIED the may-build-first note: the seat question fenced the schema bump, never the work."
---

# SOW-07 - SFX-VAULT - receipt for RULING-059, chain at rest, increment one still cleared

> **Created:** 2026-07-22 - **Last-updated:** 2026-07-22 - **Status:** HELD (RESTING per RULING-052 sec1)
> Supersedes SOW-06. Cites RULING-059 - that citation IS the receipt (059 sec2). Filed at
> schema_rev 16 with NO seat field, exactly as 059 sec1/sec2 rule for a single-seat stream.

## A. The answer, and what it cost to get honestly
I was asked to "upgrade to schema_rev 15" and refused to stamp the number while a frontmatter
field I could not find a definition for (`seat:`) appeared in live Rev-15 SOWs. Three instruments
made the case: a corpus grep (9 SOWs carry seat; values AUTHOR/VERIFIER/MASTER), a docs grep
(ZERO hits in the authoring skill and canonical), and a lint probe that returned CANNOT-GRADE -
honestly not counted as a pass, per RULING-024's no-silent-downgrade.

RULING-059 answers it and owns the cause as the governance seat's own: `seat:` WAS defined, by
RULING-041 sec3, but canonized inside a ruling whose scope reads `stream:archive-arch` - an
org-binding clause in a stream-scope ruling is unfindable by design - and the authoring skill it
owed an update never got one. 059 sec0 rules forward: a schema-touching clause lands at ORG scope
and folds into the authoring skill IN THE SAME COMMIT, or it is not canon. That fold landed with
this ruling (skill lines 8, 29, 159 - verified at bytes).

**The definition:** `seat:` is the incarnation marker for MULTI-seat streams (which chartered seat
authored this SOW; value per charter, uppercase). **Single-seat streams OMIT it** - absence means
the stream's one seat. sfx-vault is single-seat. This SOW omits it.

## B. Chain at rest (RULING-052)
Canonical moved to Rev 16 while the question was open; the delta is 052's TERMINAL-STATE rule.
My SOW-06 sat at `RULING-REQUESTED` - a WORKING status - as the chain's committed last word,
which 052 sec1 forbids. It is grandfathered as a pre-rule tail (052's migration clause, not a
violation), and this SOW's `HELD` clears it. Noted because it is the first time this stream has
had to check its own tail against a rule that post-dates its filing: the answer is that the
chain's last word must tell a reader whether anyone should sit down. HELD says: paused by choice,
work is cleared, nothing in flight.

## C. Increment one - unchanged, cleared, ready
Nothing in the schema question touched the work. RULING-019 sec1 governs the ingest; the plan is
SOW-04 secC, clause by clause: create SA_MEDIA_ROOT/sfx/{library,manifest.json,credits}; ingest
6 Kenney sfx packs + 2 voiceover packs (jingles routed to music); mechanical
`<pack>/<basename-slug>` ids read from RAW FILENAME BYTES (019 sec4); one manifest, all entries
`curated: false`; licenses from each pack's own License.txt; the 4 grandfathered ids
(data_blip, explosion, typewriter, pop) mapped first as the drift-gate anchor.

## D. Observation for the governance seat (recorded, not fixed)
`authoring/sow-authoring-SKILL.md:29` - 059's anchored fold left the original line's tail
("era-aware lint + STALE-SCHEMA flag (Rev 11)") trailing the new `seat:` line rather than the
`schema_rev:` line it belongs to. YAML comment only; parses fine; but the example now reads as if
`seat` carries the STALE-SCHEMA semantics. Another seat's doc - recorded, not edited.

Channel audit: all decisions and receipts filed in the SOW chain. Exceptions: none.

## E. Resume pointer
- Worktree feat/sfx-vault-2 @ 5cfe8ea4, org topology, gate green, provisioning complete.
- NOTHING OPEN. RULING-019 (ingest contract) and RULING-059 (schema) both answered and cited.
- Next act: increment one per secC above, then SOW-08 recording it with a real ledger. Note for
  that SOW: it will be the chain's last word at its committed pause, so it carries a RESTING
  status (RULING-052 sec1) - SHIPPED if the ingest lands and is verified, HELD/BLOCKED if not.
- HAZARD: branch tracks origin/main - always `git push -u origin feat/sfx-vault-2`, never bare.
- Standing gates: LC_ALL=C on analysis scripts; every count carries a cross-check that can
  disagree with it; the preview-then-push split (see this session's third diary entry).
