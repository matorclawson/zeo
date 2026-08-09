---
sow: docs-sort
project: governance-layer
rev: 70
n: 70
schema_rev: 13
created: 2026-07-17
updated: 2026-07-17
supersedes: 69
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: c5893f1
last_head_work_repo: c5893f1
issue_first: true
ledger:
  - claim: roles-tier-exists-and-is-gated
    state: SHIPPED
    commit: c5893f1
    check: "sow-lint <any-sow> from anywhere, NO flag -> GOVERNANCE block prints 5 docs graded: ruling-authoring-SKILL, sow-authoring-SKILL, BOOT-MASTER, BOOT-SPARRING, BOOT-LITTLE-CLAUDE, all current at Rev 13. Auto-discovery reaches roles/BOOT-*.md at sow-lint@44f8252 (v0.5.0) via find_authoring_skills globbing BOTH authoring/*SKILL.md and roles/BOOT-*.md. Verified on a file target AND a repo-root walk. A check behind a flag nobody passes is the friction failure RULING-016 s4 was chartered to fix; a new directory silently reintroduced it and this closes it."
  - claim: ruling-017-received-and-cited
    state: FINDING
    commit: c5893f1
    check: "RULING-017 (c8cbe90) is the FIRST ruling in the corpus whose requested_by names a resolvable file: ducktyper/sow/docs-sort/DOCS-SORT-SOW-69-archaeology-charter.md. PROVEN mechanically: sow-lint --board now renders STATE.md line 61 ANSWERED - docs-sort SOW-69 was ruled by RULING-017 - where it rendered OPEN before, and ruled-but-maybe-unread went 1 -> 2. This SOW citing RULING-017 IS the return receipt (BOOT-MASTER s6). The bidirectional handshake ran end-to-end with NO new field and nothing to remember."
  - claim: boot-doc-fixed-what-a-live-master-actually-lacked
    state: FINDING
    commit: f5b41b1
    check: "A Master booted on roles/BOOT-MASTER.md 2026-07-17 and behaved SENIORLY FROM THE DOC: cited s5 fossil-warning and s0 ghost-precedent unprompted, refused to cite any ruling before opening it, flagged the ENG-UK-0006 host mismatch as suspect-as-path, called git log navigation-not-yet-evidence, and stated First act: sow-lint --board. Its ONLY two gaps were FRICTION, not adherence: it did not know WHERE sows was (burned 2 blocks hunting siblings) and did not know sow-lint was installed on PATH needing no flags. Both landed in s3 at f5b41b1. It then filed RULING-017 with a resolvable requested_by, a quoted ruling id (octal trap), [BYTES-READ] on causal claims, and self-lint-before-filing - and caught its own s2 pasted-control-flow violation. An adherence failure gets a gate or a friction-fix, never a re-statement; this was never adherence."
---

# DOCS-SORT SOW-70 - DECISION-RECORD: the roles/ tier, and the handshake closing once

Files the roles/ convention (the tier exists in the repo as of c5893f1 but not in the record)
and records RULING-017 received. Author: DOCS-SORT-5.

## A. What roles/ is, and why it is a root tier
roles/ sits at the sows root beside authoring/ and claude-md/ - the three FLEET-WIDE, project-free
directories. A boot doc is a ROLE convention, not a project artifact: a Master is a Master of the
whole fleet, so its boot doc under ducktyper/ would have said the role was DuckTyper s. It holds
one fixed-name index per role - BOOT-MASTER.md, BOOT-SPARRING.md, BOOT-LITTLE-CLAUDE.md - each the
s5 exception (found by path, revision history in a header block, never in the filename).

## B. Each boot doc was HARVESTED, not invented, and each is GATED
BOOT-MASTER: harvested from the frozen 2026-07-15 successor handover; count-rulings-off-disk and
the board replace its stale THIRTEEN and its never-landed fleet report. BOOT-SPARRING: harvested
from the live co-sign + directive corpus; s0 quotes Sparring s own attestation-limit. BOOT-LITTLE-
CLAUDE: deliberately the shortest - CLAUDE.md is its doctrine, this adds only the deltas. All five
governance docs (2 skills + 3 boots) are graded by sow-lint with NO flag: a stale boot doc
manufactures ghost precedent (RULING-016 s0), so it must not be able to rot silently.

## C. The handshake, closed once and proven
The operator asked how a stream knows its request was received and how a ruling reaches a stream.
The answer is DERIVED, not declared - no acked_by field (it would be a kanban card that rots).
RULING-017 is the first ruling written to close it: requested_by names the resolvable file, so the
board flips SOW-69 to ANSWERED, and this SOW citing RULING-017 is the return receipt. Measured:
every landed ruling is already cited by 2-12 SOWs. The fear that rulings vanish into the ether was
a VISIBILITY gap, now closed by the board, not an adherence gap.

## D. What RULING-017 chartered to me (the toolsmith, not the historian)
DOCS-SORT is neither snapshotter nor verifier for the archaeology - it authored the recon and the
tooling, so it stays the toolsmith. Chartered: (1) the 200-file project: backfill runs FIRST
(mechanical, makes the corpus gradeable); (2) the fence-aware lineage splitter promoted from probe
DS5-RECON-189 to a named versioned script; (3) sow-lint --archive folded into the RULING-016 s2
friction-fix batch. The two-Claude archaeology (author/verifier split) runs in a NEW stream
ducktyper/sow/archive-arch/, not here.

## E. Open, carried to Master and Sparring (not mine to rule)
- BOOT-SPARRING s4 raises three drifts in Sparring s OWN output: co-signs carry bold-prose not
  frontmatter (the strategy layer is invisible to the board), three names for two genres, and
  landing_required: is an ungated correct instinct. Whether co-signs carry frontmatter is a schema
  change touching Sparring s outputs - Master s ruling on Sparring s co-sign, not mine.
- The org-scope seam persists: RULING-017 is scope: org and lives in ducktyper/ruling/. Under
  <project>/<category>/ an org ruling still has no home. Flagged in all three boot docs.
- requested_by-must-name-a-resolvable-file is still UNGATED. RULING-017 did it right by hand; the
  ~10-line WARN that enforces it fleet-wide is the next mechanical fix (SOW-68 D.1).

## F. Channel audit
All decisions/ruling-requests this session are filed in the SOW chain: YES.

## Resume pointer
Cursor DS-70 (SHIPPED / DECISION-RECORD). roles/ is a live gated tier: BOOT-MASTER (rev 2),
BOOT-SPARRING, BOOT-LITTLE-CLAUDE, all current at Rev 13, discovered with no flag at sow-lint
0.5.0 (44f8252). The handshake closed once and is proven on the board (SOW-69 -> ANSWERED by
RULING-017). A live Master booted from the doc and behaved seniorly; its two friction gaps are
fixed. NEXT, chartered by RULING-017 and ordered: (1) 200-file project: backfill FIRST; (2) the
lineage splitter as a named script; (3) sow-lint --archive; then the requested_by WARN (SOW-68
D.1, ~10 lines, the last mechanical gap). WITH MASTER/SPARRING: co-sign frontmatter (schema,
Sparring s layer); the org-scope home for ruling/. WITH OPERATOR: none blocking - all durable.
Chain 30->70 contiguous, dated, every rev self-linted. Boot docs for all three roles filed.

DS5-SOW-70-ROLES-TIER-FILE-82
