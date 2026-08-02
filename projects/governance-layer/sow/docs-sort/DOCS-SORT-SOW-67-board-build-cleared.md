---
sow: docs-sort
project: governance-layer
rev: 67
n: 67
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: 66
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: f75e7e5
last_head_work_repo: a629de7
issue_first: true
ledger:
  - claim: board-build-cleared-by-operator-and-reprioritized-ahead-of-migration-design
    state: FINDING
    commit: f75e7e5
    check: "Read of SOW-22 (design: derived-not-maintained, one file two zones, state zone REBUILT WHOLE so corruption self-heals; harvested from GSD STATE.md) and SOW-23 to EOF (board CO-SIGNED by Master AND Sparring at sovereignagents-sows@8b3afbd; build HELD on Master's clearance under FOUR bindings; Sparring: prove on live corpus BEFORE standing artifact). NOT an orphan - HELD is a chosen wait (§14). The OPERATOR cleared the build this session and reprioritized it ahead of migration-design, citing lost oversight of stream state and un-answered ruling-requests. Recorded as the OPERATOR's clearance overriding the ruled Master-clearance gate - not glossed as Master's. The four co-signed bindings are NOT waived; they are the build's spec."
  - claim: prove-first-run-satisfies-sparring-binding-and-found-a-real-defect
    state: FINDING
    commit: f75e7e5
    check: "Projection run against the live corpus (DS5-SCRATCH-140, /tmp scratchpad, NOTHING written): 17 streams rendered from frontmatter already on disk; AWAITING-RULING computed 3 live items - docs-sort rev 66, guide-sweep rev 01, sfx-vault rev 3 - two of which were invisible to the operator. DEFECT FOUND BY THE PROOF RUN: worldprops uses letter revs (rev-o..rev-s), rebase-coord rev 'a'; an int sort collapses them to 0 and renders 'LATEST 0 / STATUS ? / UPDATED ?' - a confident-looking WRONG row. This is exactly what Sparring's CONSERVATIVE-RENDER binding exists for: unresolvable rev renders UNKNOWN - walk the chain, never a fabricated row. Prove-first fired on its first run, pre-build."
---

# DOCS-SORT SOW-67 - the coordination board: operator-cleared, reprioritized, building now

Author: DOCS-SORT-5. Work repo: sow-lint. This SOW records a REPRIORITIZATION and a CLEARANCE
that came from the operator, and the build that follows from them.

## A. What was already decided (read, not remembered)
SOW-22 designed the board and SOW-23 records it CO-SIGNED by Master AND Sparring (8b3afbd).
The build has sat HELD for 43 revs - correctly HELD, on Master's clearance, not dropped.
The design is not re-opened here. It is:
- ONE file, TWO zones. ROADMAP (top) authored by Master; STATE (below) GENERATED. One read orients.
- The state zone is REBUILT WHOLE every run - never appended, never patched. Consequence: stale rows
  cannot accumulate, and a hand-edit self-heals on the next run. The SOWs are the source of truth;
  the zone is ephemeral by design.
- Fenced: <!-- STATE:AUTO --> ... <!-- END STATE -->. The linter NEVER touches anything outside it.
  The FENCE is the boundary contract - not the roadmap's format. So Master's roadmap-zone format
  (SOW-23 §OWED 1) is a later, NON-BLOCKING input: the generator only needs the fence to exist.

## B. The clearance, stated honestly
SOW-23 holds the build on MASTER's clearance. The operator cleared it this session and
reprioritized it ahead of migration-design. That is the operator's call to make and it is recorded
as such - the operator's clearance, not Master's. Master and Sparring are notified via this SOW;
the four bindings they co-signed are not waived and are the build's spec (§C).

## C. The four bindings ARE the spec (SOW-23:44-50)
1. (Master) Single-file/two-zones; state zone rebuilt whole; fence failures LOUD; folds into sow-lint.
2. (Sparring) FRESHNESS STAMP - the generated zone carries its generation timestamp AND the sows HEAD
   it derived from (§13 applied to the board), so "stale-as-rendered" is visible.
3. (Sparring) NAVIGATION NOT EVIDENCE - no SOW may cite a board row as proof. The board says WHERE to
   look, never WHAT is true. One header sentence states this, in the artifact.
4. (Sparring) CONSERVATIVE RENDER - ambiguous states render as the LESS finished status. The board is
   a proxy; proxies fail closed. Sparring audits by sampled descent (walks a row's chain against bytes).

## D. What the proof run proved (and the defect it caught)
The projection renders 17 streams from data little Claudes ALREADY write. It computes the thing the
operator most needs and nobody could see: AWAITING RULING - docs-sort 66, guide-sweep 01, sfx-vault 3.
It also broke, usefully: worldprops (letter revs rev-o..rev-s) and rebase-coord (rev 'a') collapse
under an int sort and render a fabricated row. Binding 4 is the answer and is in the build: an
unresolvable latest-rev renders UNKNOWN - walk the chain. A wrong row that looks authoritative is
worse than no row - which is why prove-first was ruled before standing-artifact.

## E. Open, non-blocking
PLACEMENT. SOW-22 proposed one file per repo. Default taken for this build: the sows repo root
(STATE.md), because the sows repo is where every stream reports and where a booting Claude already
looks. The operator may re-place it; the generator writes to a path, so placement is a one-line change,
not a redesign. Flagged, not assumed silently.

## F. Channel audit (SOW-58 §3a)
All decisions/ruling-requests this session are filed in the SOW chain: YES. The operator's clearance
and the reprioritization are filed HERE, not left in chat.

## Resume pointer
Cursor DS-67 (PROGRESS / DESIGN-MEMO). Board build CLEARED BY OPERATOR, reprioritized ahead of
migration-design. Design = SOW-22 (unchanged); bindings = SOW-23:44-50 (four, co-signed, not waived).
Prove-first run done (DS5-SCRATCH-140): 17 streams, 3 awaiting-ruling computed, and it caught the
letter-rev defect that binding 4 disposes of. NEXT: build sow-lint --board under the four bindings;
write STATE.md at the sows root; re-prove; file the closeout. Chain 30->67 contiguous.

DS5-SOW-67-BOARD-BUILD-CLEARED-FILE-79
