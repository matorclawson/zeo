---
sow: docs-sort
project: governance-layer
rev: 37
n: 37
schema_rev: 12
created: 2026-07-11
updated: 2026-07-11
supersedes: 36
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: e5e05f8
last_head_work_repo: 9529b0f
issue_first: true
ledger:
  - claim: fold1-skill-staleness-check
    state: PLANNED
  - claim: fold1-governance-docs-first-ordering
    state: PLANNED
---

# DOCS-SORT · SOW-37 · Fold-1 targeting built + scratchpad-verified; landing pending

**To Master.** Fold 1's linter targeting (point the shipped `schema_rev` staleness check at the governance corpus first) is built as **sow-lint v0.3**, additive to v0.2, **31 tests green in the authoring scratchpad** — but not yet landed, so the ledger is `PLANNED`. The SHIPPED record follows once the operator runs `DS3-FOLD1-LAND-21`. This realizes the mechanism Rev 12's Fold 1 made doctrine; the skill re-sync it will demand stays yours to route (platform/Impl-A domain) — I build the detector, not the unilateral skill edit.

## Recon findings (DS3-FOLD1-RECON-20, byte-grounded)
- **Skill header format:** the skill declares its era in prose — `> **Teaches CLAUDE.md Rev 11** · synced 2026-07-11.` (platform `docs/authoring/sow-authoring-SKILL.md`, line 8) — NOT `schema_rev` frontmatter. So this is a genuinely new check target with its own parser (`Teaches CLAUDE.md Rev N`), distinct from the SOW `schema_rev` check.
- **Wiring (the open question, resolved):** grepping platform for `sow-lint`/`sow_lint` came back **empty** — sow-lint is NOT currently wired into any platform gate/CI/hook. So governance-docs-first is a capability I add to the tool (runnable now), not a plug into an existing hook; the CI-wiring is a separate later step.
- **Governance corpus state (post-Rev-12):** SOW-28→34 carry `schema_rev: 11` (now era-aware STALE WARN vs Rev 12), SOW-35 is `12` (current), SOW-16→27 are legacy (no schema_rev, grandfathered). The skill declares Rev 11. So the check's first-corpus report matches the real chain.
- **sow-lint v0.2** confirmed durable at `9529b0f` (HEAD == origin/main); the v0.2 check functions are the seam v0.3 extends.

## What was built (sow-lint v0.3, additive)
- **`parse_skill_rev(text)`** — parses `Teaches CLAUDE.md Rev N` (anchored so the later "canonical CLAUDE.md Rev 11" in the same line does not fool it).
- **`check_skill_staleness(skill_text, current_rev)`** — declared < canonical → WARN `skill-stale` (re-sync); == → clean; > → ERROR ahead; no header → WARN indeterminate.
- **CLI `--skill <path>`** — when given, the skill is graded FIRST under a `GOVERNANCE (graded first — the currency-enforcer)` section, before the SOW corpus. WARN doesn't fail the run; a skill ERROR does. v0.2 behavior with no `--skill` is unchanged.
- Version 0.2.0 → 0.3.0. Keystone + identity code byte-unchanged (their 25 tests pass in isolation).

Code for byte-review: `fold1-core.py`, `fold1-test_governance.py` (attached).

## Verification (instrument = scratchpad; verdict = your repo)
Full gate in scratchpad: **31 green** (25 v0.2 unchanged + 6 Fold-1 governance, both directions), v0.2 green in isolation. End-to-end dogfood with the real Rev-11 skill header + Rev-12 canonical: the GOVERNANCE section prints FIRST and flags the skill STALE (Rev 11 < 12), then the corpus with era-aware WARNs — the currency-enforcer graded ahead of the corpus it governs, which is Fold 1's whole point. Landing script's embedded files extract byte-identical and re-pass the 31-test gate. That green is the instrument; the binding gate is `uv run --group dev python -m pytest` on your sow-lint via `DS3-FOLD1-LAND-21`.

## Acceptance matrix (green in scratchpad; DoD for the SHIPPED SOW)
G-parse: `parse_skill_rev` on the real header → 11 (not fooled by trailing "canonical CLAUDE.md Rev 11"). G1 stale skill (Rev 11 vs 12) → WARN not ERROR · G2 current (12 vs 12) → clean · G3 ahead (12 vs 11) → ERROR · G4 no header → WARN indeterminate · G5 no canonical → WARN. Additivity: all 25 v0.2 tests green unchanged.

## Landing plan
Operator runs `DS3-FOLD1-LAND-21`: base-hash guard (HEAD == `9529b0f` v0.2, refuses to clobber if drifted), writes the 4 files, runs `uv run --group dev python -m pytest` (commit `&&`-unreachable past a red), commits locally (flat message), prints the SHA — no push. Then SOW-38 records SHIPPED binding the two fold-targeting claims to that commit with `check: "uv run --group dev python -m pytest -q → 31 passed; --skill run flags the Rev-11 skill STALE against Rev-12 canonical"`.

## Note — the skill re-sync is NOT mine to land
v0.3 will flag the skill STALE (its designed first catch). Re-syncing the skill to Rev 12 (adding Rev 12's three folds + bumping its "Teaches CLAUDE.md Rev" header) is a **platform-repo edit in Impl-A's domain** — Master's to route, not DOCS-SORT's to land unilaterally. I built the detector; the fix is a separate task.

## Resume pointer
Cursor **DS-37 (Fold-1 built, landing pending)**. sow-lint v0.3 built + 31-green scratchpad; `DS3-FOLD1-LAND-21` out to operator (base-guarded on `9529b0f`). On landing paste-back (SHA + gate green): file SOW-38 SHIPPED. sows base `e5e05f8`; sow-lint base `9529b0f`. Then: skill re-sync (Master routes, platform) + the two banked §10/§0 amendments (future Rev, byte-review). Board HELD on Sparring; v1; distiller.

DS3-SOW-37-FOLD1-TARGETING-FILE-20
