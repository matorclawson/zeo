# DOCS-SORT · SOW-02 · CLASSIFICATION TABLE + MOVE PLAN · Rev1
**Created:** 2026-07-09 · **Last-updated:** 2026-07-09 · **Status:** AWAITING-MASTER-RULING (§13)

## CHAIN
Charter DOCS-SORT-Charter-Rev1.md -> SOW-01-Rev1 VOIDED (assumed code repo = sovereignagents/, real = sovereignagents-platform/; also pre-§13, no dated header) -> **SOW-02 (this)**. On ruling -> moves -> SOW-03 (record + docs/README rule + sows .gitignore).

## GROUND (proven this session)
- CODE repo: sovereignagents-platform @ main 86ceb474, CLEAN/idle. Docs at docs/.
- SOWS repo: sovereignagents-sows @ main 9afe567, idle; untracked entries = OTHER streams (never swept; DOCS-SORT adds by explicit path only).
- Volume: /Volumes/RodStorage (one-active-location). Classified from CONTENT; evidence per file.

## THE ONE RULE (arbiter)
Artifact-of-the-code STAYS in docs/; story-of-the-work MOVES to sovereignagents-sows/. Ambiguous test: would a fresh Claude reading ONLY the code need this to understand/safely change it? YES->stay, NO->move, genuinely-mixed->ruled not guessed.

## VERDICTS — 22 STAY
Specs/guides/errors/runbooks/ADRs (charter-named + content-confirmed):
IR_SPEC.md, MOMENT_FORMAT_SPEC.md (specs); COMIC_SCRIPTING_GUIDE.md, HANDBOOK.md (guides); COMPILER_ERRORS.md, DIAGNOSTICS.md (error refs); BRAND-SEAM.md (boundary ADR, active 9 Jul); STUDIO_PREVIEW.md (runbook); decisions/0001-latex-engine.md, 0002-viz-house-style.md, 0003-discovery-and-harness.md (ADRs); runbooks/recording-normalization.md, video-overlay-fixture.md.
agents/ (9) — code-truth: overview.md documents the live v3 layer (TS<->Python bridge whose shape must stay stable, typed bible frontmatter, voiceVersion, memory canonical records); module-1..8 are the data/voice/memory/bridge/agent/orchestrator/convergence/audition contracts. PRESENCE VERIFIED: content/definitions/characters/ exists in-tree, so this is live architecture, not design-ahead.

## VERDICTS — 9 MOVE (homed to EXISTING dirs)
| from (docs/) | to (sow/) | evidence |
|---|---|---|
| sow/SOW-Rev20-AmendmentA-audio-pipeline.md | master/ | SOW-Rev20 amendment; master holds the SOW-Rev chain [FLAG: no audio/voice dir] |
| sow/SOW-Rev20-AmendmentB-t5-acceptance.md | master/ | SOW-Rev20 amendment [FLAG: cross-refs T-5; master vs T-5/] |
| sow/T5-COMPLETE.md | T-5/ | T5 completion; joins SOW-T5-...-CLOSEOUT |
| phase-a-status-2026-05-23.md | platform/ | platform phase-A snapshot [no phase-a dir; platform sensible] |
| V1_COMPARISON.md | platform/ | episode-001 M11 evidence pack, week-3/4 template |
| decisions/0001-sow-revision-6-delta.md | master/ | SOW Revision 6 delta (SOW-doc changelog, not an ADR); resolves the duplicate-0001 |
| phase-df/DF-00-census.md | directional facing/ | DF program census (SOW Rev A), retired arxiv branch -> §13 STALE-tag |
| phase-wp/915-seed-selection.md | worldprops/ | WP seed-selection report (generated) |
| phase-wp/WP-00-CENSUS.md | worldprops/ | WP census, feeds SOW Rev B, retired arxiv branch -> §13 STALE-tag |

## OPEN RULING — 1 (Master decides; DOCS-SORT will not split unilaterally, §7)
phase-wp/README.md is MIXED: carries a LIVE code invariant (draw-neutrality — FOREGROUND_PROP_PROMOTION consumed at placeSuspended's call site because RNG draw count is scene identity; records WP-03 breaking it) wrapped in phase program-notes (915 verdict, WP-04 brief, "every WP cut inherits").
- (a) STAY whole — keeps the invariant in docs/ (safe for a fresh Claude), retains some phase story in-code.
- (b) MOVE whole -> worldprops/ — invariant leaves the code repo [NOT recommended].
- (c) SPLIT-RECOMMENDED — extract draw-neutrality into a docs/decisions/ ADR (STAYS), move program-notes -> worldprops/ [authoring; assign owner; beyond DOCS-SORT relocate-only scope].

## MOVE PROCEDURE (per file; only after ruling; NOTHING before)
0. move-prep cross-ref scan (NOT yet run on real geometry): grep platform for `docs/sow` `docs/phase-df` `docs/phase-wp` + moving filenames -> repair list.
1. provenance: source path + `git -C platform log -1 --format=%H -- <file>` (last code hash) + `git log --follow --format=%ci` first/last dates.
2. ADD to sows: existing dest dir, copy, prepend provenance + §13 header (Created=first-commit, Last-updated=last-commit, Status=MOVED-FROM-CODE / STALE where flagged), `git add <explicit dest>`, commit, CONFIRM present.
3. Only after dest confirmed: REMOVE from code (`git rm`), per F1 target.
4. repair cross-refs from step 0, commit. Never a file in neither/both; never bulk add.

## FLAGS
- F1 (move-safety): platform-main is CLEAN -> recommend removals directly on main as one docs-only commit, unless you want a throwaway docs worktree. Master's call.
- OUT-OF-SCOPE, untouched: umbrella sovereignagents/docs/, arch-sep-recon-*.log x3.
- SOW-03 housekeeping: sows .gitignore (.DS_Store, ._*, Thumbs.db) missing; 3 .DS_Store untrack.
- EXISTING-STATE, already home, not moved: sow/{LS-00,T-5,T-6,T-10,directional facing,fx-6,worldprops,...}.

## ASK OF MASTER
1. Rule phase-wp/README.md: (a)/(b)/(c). 2. Confirm F1 (main vs docs worktree). 3. Confirm the 2 FLAG'd landings (AmendmentA audio, AmendmentB t5). 4. Approve the move procedure. Then DOCS-SORT executes and reports per file.

uid: DS-02-CLASSIFICATION-Rev1
