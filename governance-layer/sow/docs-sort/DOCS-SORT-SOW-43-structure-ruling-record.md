---
sow: docs-sort
project: governance-layer
rev: 43
n: 43
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 42
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 9d2fa5f
last_head_work_repo: 9d2fa5f
issue_first: true
signoffs_granted:
  - party: Master
    ruling: "Option 1-via-3 (promote project axis; <project>/sow/<task>/ + mandatory project:; phased migrate-on-touch) under bindings B1-B4"
  - party: Sparring
    ref: SP-DS41-COSIGN-02
    ruling: "pre-registered co-sign to Option 1-via-3 under bindings B1-B4; matches Master selection -> two-party gate CLOSED"
ledger:
  - claim: structure-ruling-ratified-two-party
    state: SHIPPED
    commit: 9d2fa5f
    check: "none - decision record; ruling is Master selection + Sparring SP-DS41-COSIGN-02 pre-registered to same option; both cited in prose; no code landed, this SOW IS the durable record"
  - claim: b2-grandfather-manifest-enumerated-dated
    state: SHIPPED
    commit: 9d2fa5f
    check: "find repo-wide -> 9 areas enumerated with dated counts (freeze 2026-07-12); grep '^project:' -> 0 (B1 baseline); manifest byte-grounded not vibes"
---

# DOCS-SORT SOW-43 - RULING RECORD: promote the project axis (Option 1-via-3, B1-B4, two signoffs closed)

**Genre: DECISION-RECORD.** The durable record both signoffs on SOW-41's structure fork attach to (chat is not the channel - Fold 3). Binds: Option 1-via-3 ratified, Master ruling + Sparring pre-registered co-sign both granted for the same option under the same bindings, B1-B4 as the migration contract, and the dated B2 grandfather manifest enumerated from the live corpus. No new signoff required on THIS SOW - it records signoffs already granted. Author: DOCS-SORT-4.

## §1 The ruling (both parties, same option, gate CLOSED)
Master (CTO) selected Option 1 via Option 3 phasing under bindings B1-B4 in full. Sparring pre-registered co-sign SP-DS41-COSIGN-02 to that exact option under those exact bindings; Master selection matched, gate closed in one round-trip.

Canonical shape ruled: `<project>/sow/<task>/` with a mandatory `project:` frontmatter field, reached via phased migrate-on-touch (not big-bang).

Reasoning both parties grounded it in: the filesystem is ground, the linter is an instrument, and CLAUDE.md §6 says structure lives in the ground with the instrument verifying it. Option 1b (project in frontmatter only) REJECTED - structure that exists only in the tool recreates the invisible-misfile green-but-wrong surface the org exists to kill. Option 1 makes the one-work_repo hard rule physical: a SOW project becomes its parent directory, not a claim to trust. The deepest recurring failure class of this epoch - Claudes unsure which project they are in - is answered by construction. Phasing required by the sustainability law: a big-bang move of the whole corpus is the manual-work spike the metric forbids; migrate-on-touch prices cost into streams already in their directories.

Ratified as models (both parties named): the §1 lineage handling (ticket shape retired with dated valid_to, reason preserved) as append-don't-revert done right; and scoping the ruling to ONLY the undisciplined project axis above the settled task axis (§3 assumption-delta).

## §2 The migration contract - bindings B1-B4 (adopted in full)
B1 - Dual declaration with mandatory agreement. `project:` is the checksum on the physical axis, not an alternative. `project:` MANDATORY on all SOWs immediately (schema bump moves no files). For any canonical-shape file, the linter FAILS on directory-vs-frontmatter disagreement. Gives grandfathered files project identity BEFORE bytes move (makes B3 safe). Load-bearing binding.

B2 - The grandfather set is enumerated, dated, frozen (see §3). After the freeze date (2026-07-12), anything NEW filing outside canonical shape is a lint FAIL, not a WARN. Grandfathering covers existing bytes, never new behavior - stops phased from decaying into permanent.

B3 - A chain is never split across locations (hard constraint on migration design). Migrate-on-touch moves the WHOLE task directory at a committed pause, with a tombstone pointer at the old path, or does not move yet. Chain integrity OUTRANKS migration convenience; a half-migrated chain is worse than unmigrated. The migration-design SOW treats this as a constraint, not an option.

B4 - Rule now, while the tool is private (satisfied). Structure migration is a breaking change to the corpus contract; sow-lint transfers to the public org only once the schema survives sprints without breaking changes. Structure change lands BEFORE publication; transfer clock starts clean after.

## §3 The B2 grandfather manifest (FROZEN, dated 2026-07-12, byte-grounded from DS4-RECON-B2-20)
Legacy areas whose EXISTING bytes are grandfathered. After 2026-07-12 any NEW file outside `<project>/sow/<task>/` canonical shape is a lint FAIL (B2). Counts frozen at freeze date:

- sow/ (23 task dirs) - 349 .md - SOW streams, migrate-on-touch to sovereignagents/sow/<task>/
- quackverse/ - 37 .md - SOW streams (already sow:, under track-*), migrate-on-touch
- readme-cards/ - 30 .md - NON-SOW card artifacts (classify in migration-design; likely stays)
- quackresearch/ - 12 .md - SOW streams, migrate-on-touch
- claude-md/ - 12 .md - CONSTITUTION, not a project, stays (fixed-name index home)
- quackverse-cards/ - 11 .md - NON-SOW card artifacts (classify; likely stays)
- openclawdaily/ - 10 .md - SOW streams (mixed w/ specs, kanban), migrate-on-touch
- next-tasks/ - 2 .md - NON-SOW task notes (classify; likely stays)
- cosmovitral/ - 2 .md - SOW streams, migrate-on-touch
- root files - 2 .md - README + card-template, stay at root

The 23 sow/ task dirs (migration worklist for the first project, sovereignagents): arch-sep, d1, d2, "directional facing" (SPACE - F-B, move space-safe), docs-sort, editorial-recon, fx-6, hud, llmals, LS-00, master, materializer-split, notation-text, phase-dg, platform, render-quality, seam, speechbubble, spokenform, T-10, T-5, T-6, worldprops.

B1 baseline (frozen): 0 files currently declare project: - the mandatory bump is a genuine schema addition from zero, verifiable later by the delta.

Classification caveat (flagged, not guessed): which of readme-cards, quackverse-cards, next-tasks are projects-of-SOWs vs non-SOW content that stays put is a classification the migration-design SOW resolves against their bytes - recorded here as OPEN, not silently assumed.

## §4 What this UNBLOCKS and the ordered next work
sow-lint v1 was HELD-not-BLOCKED behind this ruling; now UNBLOCKED. Operator sequenced v1 BEFORE the migration (the migration needs v1 B1 check to verify each move). Ordered:
1. THIS SOW (SOW-43) - the ruling record. (done on file)
2. sow-lint v1 against the decided shape: walks <project>/sow/**; tier classification gains the project axis; n: fresh-increment scopes per-project; the B1 directory-vs-frontmatter disagreement check lands as a v1 rule; F-A (fix -Rev\d false-positive to a true trailing -Rev<N> chain-marker), F-B (space-safe -print0 discovery), F-C (27-file quackverse drift) carry in; the queued CLI-ordering pytest (Fold-1 coverage gap).
3. Migration-design SOW - phased migrate-on-touch honoring B3 (whole-chain-at-a-pause + tombstone), the B1 schema bump, against the B2 frozen manifest. DESIGN, not big-bang.

## §5 Process lessons banked (for the migration execution)
Two block-design failures this session, same root: conditional logic inlined in a long pasted &&-chain. (a) A no-overwrite guard that ECHOED STOP but did not halt. (b) A backfill chain that halted invisibly mid-&& between a successful sed and its commit. The §2 rule already on the books: pastes are inert one-liners; logic belongs in a DOWNLOADED SCRIPT with per-step banners + set -e. Binding on migration execution: the migrate-on-touch move (move whole chain, tombstone, verify integrity, commit at pause - B3) MUST be a script, never a pasted chain.

## §6 Resume pointer
Cursor DS-43 (SHIPPED / DECISION-RECORD - ruling banked, both signoffs closed). Structure ruling COMPLETE: Option 1-via-3, B1-B4, grandfather manifest frozen 2026-07-12. Next (operator-sequenced): sow-lint v1 against the decided shape (walks <project>/sow/**, B1 disagreement check, per-project n:, F-A/F-B/F-C, CLI-ordering pytest), THEN the migration-design SOW (B3 chain-integrity, B1 bump, B2 manifest) with scripted execution per §5. Rev-13 amendment set convergent across SOW-40+42, waiting behind structure execution on Master byte-gate. Chain 30->43 contiguous and dated.

DS4-SOW-43-RULING-RECORD-FILE-21
