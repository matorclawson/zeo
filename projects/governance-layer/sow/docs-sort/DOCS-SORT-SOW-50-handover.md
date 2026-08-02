---
sow: docs-sort
project: governance-layer
rev: 50
n: 50
schema_rev: 12
created: 2026-07-12
updated: 2026-07-12
supersedes: 49
status: HANDOVER
lifecycle: HANDOVER
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: aa37019
last_head_work_repo: aa37019
issue_first: true
ledger:
  - claim: v1-shipped-durable-record
    state: SHIPPED
    commit: sow-lint@d566781
    check: "sow-lint v1 SHIPPED (SOW-49): whole 9-area corpus -> 0 FAILs rc 0 (121 passed); 59 unit tests green. Bound to sow-lint@d566781. Behavioral proof, not a green count."
  - claim: structure-ruling-executed-record
    state: SHIPPED
    commit: 9d2fa5f
    check: "SOW-43 ruling record durable: Option 1-via-3, B1-B4, both signoffs (Master + Sparring SP-DS41-COSIGN-02), grandfather manifest frozen 2026-07-12. The taxonomy is ruled; migration is designed-next not executed."
---

# DOCS-SORT SOW-50 - HANDOVER to DOCS-SORT-5

You are the next DOCS-SORT stream. Your lane is the coordination machine: CLAUDE.md (the constitution), the SOW-authoring skill, sow-lint (the linter, now v1), the distiller, the per-repo board, and now the repo TAXONOMY (the project axis just got promoted). Other streams ship content on the machine you keep trustworthy. This SOW is your charter and resume state - read the chain 41->49, not this chat.

## Message-1 handshake (send first, no block)
Stream: docs-sort (DOCS-SORT-5) . SOW: DOCS-SORT-SOW-50-handover (this) . DoD: <your first task's goal - likely V1-C B2 machinery OR the migration-design SOW, see OWED>

## FIRST ACT (before anything - S0/S1 + SHARED-MAIN)
The sows main is a BUSY multi-stream trunk - HEAD moves on nearly every block; other streams' pushes carry your commits up and yours carry theirs (flag foreign commits by owner on every push). So:
1. Boot Block 1 (verbatim, ;-separated read-only). Then cd sow_worktree, git fetch, read git-facts content-addressed, NEVER from memory (SHARED-MAIN - paid for repeatedly). Confirm origin/main contains e70c9f3 (SOW-49 backfill, the durability tripwire); if NOT, the DS4 chain is still local/unpushed (EXPECTED - Master cleared it to ride the next carry), so check local HEAD contains it instead.
2. Read canonical claude-md/CLAUDE.md - Rev 12 - FULLY before acting.
3. Read the SOW chain 41->49 (SOW-49 is the v1-SHIPPED closeout with full decided state; SOW-43 is the structure ruling record; SOW-46 is the arming ruling).
4. The skill is STILL STALE (teaches Rev 11; canonical is Rev 12) - re-sync remains platform/Impl-A's chartered lane, NOT yours. Where the stale skill conflicts with Rev-12 CLAUDE.md, the constitution wins.

## WHERE THINGS STAND (all durable on local main; ride the next carry per Master's clearance)
- sow-lint v1 SHIPPED (sow-lint@d566781, 59 tests, whole-corpus 0 FAILs). Six increments: V1-A project_of (64ec4d2), V1-B B1 checksum (28495de), V1-D per-project n: (1fe4c8d), V1-E F-A fix (aa9aeaa), V1-F CLI-ordering (2d92287), n-pattern arming (d566781). V1-C is the ONE dormant piece not yet built.
- Structure ruling EXECUTED as a record (SOW-43, 9d2fa5f): Option 1-via-3, B1-B4, both signoffs, manifest frozen 2026-07-12. Migration is designed-NEXT, not run - nothing has moved on disk yet; the whole corpus is still flat-legacy.
- Chain 41->49 complete + dated + self-linted. All local on main (DS4 chain, from ba581b2 onward), cleared to ride next carry.

## OWED - YOUR LANE (priority order, Master-sequenced)
1. V1-C B2 machinery (dormant-until-migration) - the ONE remaining v1 piece. Chartered SOW-44 §3, arming ruled SOW-46 (per-project). Build: canonical detection (reuse project_of), manifest-as-DATA (a config file the linter reads, not hardcoded), created:-date parsing, the freeze-undated WARN, and the post-freeze ERROR ARMED PER-PROJECT (fires only when a project's canonical <project>/sow/ exists - Master's ruling). It changes NO current behavior (its ERROR can't fire pre-migration), so it's a clean additive increment. Scratchpad-verify first (the freeze sim is in DS4 history), gate, re-dogfood (still 0 FAILs).
2. Migration-design SOW - makes Option 1-via-3 EXECUTABLE. Phased migrate-on-touch honoring B3 (move the WHOLE task chain at a committed pause + tombstone pointer at the old path, or don't move), the B1 mandatory-project: schema bump, against a FRESHLY-REGENERATED B2 manifest (F-D: the SOW-43 snapshot is already stale - regenerate from live corpus at migration time). Uses v1's B1 checksum to verify each move. DESIGN, then scripted execution (never a pasted &&-chain - see DISCIPLINES).
3. SOW-48 learnings-diary - APPROVED to build (Master/Sparring ruled). Per-project or repo-level learnings/ diary, append-only, feeds the queued distiller. The SOUL.md question is RESEARCH-GATED (Sparring authors a deep-research prompt on how OpenClaw/NanoClaw/Hermes/other Claws use non-CLAUDE.md docs; operator launches with other little Claudes) - NOT yours to run, NOT to design SOUL.md from priors. NOTE: postmortem/ and sow/zeo-ledger/ dirs already appeared untracked in the tree - the diary may already be sprouting; recon before building.
4. Distiller (SOW-08 HYBRID, unbuilt) - collapses rev-chains losing nothing; natural consumer of the learnings-diary.
5. Board --board - HELD on Sparring co-sign, build as a sow-lint mode.

## NOT YOUR LANE (Master routes)
- Skill re-sync to Rev 12 - platform/Impl-A (work_repo: sovereignagents-platform). Now FOUR independent sightings (DOCS-SORT, Stream A2's Master, font-infra, and Fold-1's own STALE-SCHEMA flag) - Master is prioritizing chartering it. Acceptance: sow-lint --skill -> no skill-stale WARN.
- Renaming track-a's pre-canonical files - not your work_repo; their chain is active.

## DECIDED FACTS TO INHERIT (rulings of record - do not re-derive)
- Per-project arming (Master, SOW-46/47): canonical-shape rules (B2 freeze AND n-pattern name-strictness) arm PER-PROJECT on migration-completion. project_of None (unmigrated) -> WARN-to-backfill; canonical -> ERROR. This turned the arch-sep grandfather from an enumerated list into a GENERAL rule ("unmigrated projects WARN"). Bank it: rule beats list.
- F-1 canonical case (RULED): filename prefix matches sow: case-insensitively; filenames UPPERCASE, sow: lowercase, linter bridges. Wrong-stream still ERRORs; case diff accepted silently.
- Grandfather (RULED, now GENERALIZED by the arming rule): unmigrated-project files WARN, not ERROR, on canonical-shape/name strictness. Legacy pre-Rev-11 (no n:) still WARN-to-backfill.
- F-D (finding): the B2 manifest (SOW-43 §3) is a point-in-time SNAPSHOT and already stale (new task-dirs appeared within hours). Regenerate from LIVE corpus at migration time; the frozen COUNTS are a record, the LIVE area list is the enforcement input.
- F-E (finding): not every dated .md is a gradeable SOW (QV-RELAY-*, charters). SKIP/classify first.

## DISCIPLINES THIS SESSION PAID FOR (internalize - each a paid failure or a proven method)
- Scratchpad-verify before you land. Verify new logic against REAL path/corpus shapes in the container BEFORE it touches the repo. Caught 2 real bugs this session (absolute-path project_of misclassification; cross-project false-gap) that green unit tests would have shipped.
- The whole-corpus dogfood catches what unit tests can't. 57 green tests missed the n-pattern grandfather gap; the full-repo run found it. Run the linter against the WHOLE corpus, not just its fixtures and not just the home tree - second-instance-exposes-what-the-first-hid.
- Scripts, not pasted &&-chains, for conditional edit+commit logic. Two silent block-halts this session (an echo-guard that didn't halt; a mid-&&-chain stall). §2: pastes are inert one-liners; logic goes in a heredoc-written script with per-step banners + set -e + REAL guards (if...exit 1, never &&...||echo).
- Count-check the TBD-backfill PER SOW. The TBD count is a function of work_repo shape (same-as-sow_repo -> 3 TBDs; distinct work_repo -> 1-2). Don't reuse a remembered number; the guard catches the wrong assumption.
- APPLY != COMMIT; gate-before-commit. Every increment: edit -> uv run --group dev python -m pytest -q green -> commit. A red gate refuses the commit. (bare uv run pytest fails to spawn.)
- Behavior not presence. A SHIPPED check runs the gate / the live-corpus dogfood, or is an explicit none-reason. Never let a green count overclaim what the real corpus does.
- Refuse to declare SHIPPED over an unresolved FAIL. Five features shipped != v1 shipped; kept distinct until whole-corpus 0 FAILs. Master affirmed this as the core discipline.
- Correct-by-code != correct-by-intent. A linter doing what it was told but not what was meant is a finding, not a defect - name it that way and route the RULING to Master.
- Content-address every git-fact (SHARED-MAIN); commit your own SOWs immediately (SOW-COMMIT); flat commit messages (COMMIT-MSG-HAZARD); append-don't-revert; unique incremented names; self-lint before you file (Fold 2 - you own the linter, you're the first it bites).

## CONCRETE FACTS (confirm live - SHARED-MAIN - don't trust blind)
- Repos: sovereignagents-sows (report + CLAUDE.md + SOWs), sow-lint (the linter, your work_repo for linter builds - now v1 @ d566781), sovereignagents-platform (skill + Impl-A). Paths under /Users/riverar/repos/profrodai/sovereignagents/ (sow-lint + sows there; platform work_worktree is /Users/riverar/repos/profrodai/ducktyper-ai/... for some streams - confirm).
- sow-lint v1 @ d566781. Run: uv run sow-lint [--claude-md <CLAUDE.md>] [--skill <SKILL.md>] <path>. Gate: uv run --group dev python -m pytest -q (bare uv run pytest fails to spawn).
- SOWs: sow/docs-sort/DOCS-SORT-SOW-NN-slug.md (uppercase prefix, no -RevN in name, rev in frontmatter). NOTE: post-migration this becomes <project>/sow/docs-sort/... - but migration has NOT run; still flat today.
- Last-known HEADs (READ LIVE): sows ~e70c9f3 (SOW-49 backfill, maybe local), sow-lint d566781.

## ENV TRAPS (macOS + zsh + iTerm2)
cat may be bat (use /bin/cat or sed -n in chains); find aliased (/usr/bin/find); macOS sed -i ''; export GIT_PAGER=cat first; never ! in double quotes. Delivery: panel .md DOWNLOADS WERE FLAKY all session - the ROBUST path is the inline quoted-heredoc paste (cat > file <<'EOF'), verified byte-identical (head/tail/wc), then a scripted commit. Every block ends with a # STREAM-TAG-SEQ.

## OPEN ITEMS (Master's queue, not DOCS-SORT-blocking)
- DS4 chain (41->49) local/unpushed, cleared to ride next carry; foreign commits to flag on push: font-infra, arch-sep (SEAM-2 conversion revs), track-a (core-fs Rev18-21), llmals-hud.
- Rev-13 amendment set convergent across SOW-40/42 (+ Master's charter-cause-is-instrument + exhaustiveness-at-boundaries + skill-staleness-4th-sighting) - awaits Master's byte-gate.
- SOUL.md deep-research - Sparring authors prompt, operator launches (SOW-48).

## Resume pointer
Cursor DS-50 (HANDOVER). v1 SHIPPED and durable; structure ruled; taxonomy promoted but NOT yet migrated on disk. Your first build is likely V1-C (dormant B2 machinery) or the migration-design SOW - recon first, scratchpad-verify, script the execution. Everything decided is in the chain 41->49; inherit the rulings above, don't re-derive. Chain 30->50 contiguous + dated; resume with nothing to reconstruct.

DS4-SOW-50-HANDOVER-FILE-62
