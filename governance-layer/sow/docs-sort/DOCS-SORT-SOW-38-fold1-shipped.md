---
sow: docs-sort
project: governance-layer
rev: 38
n: 38
schema_rev: 12
created: 2026-07-11
updated: 2026-07-11
supersedes: 37
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: c254ea9
last_head_work_repo: e3e6abe
issue_first: true
ledger:
  - claim: fold1-skill-staleness-check
    state: SHIPPED
    commit: sow-lint@e3e6abe
    gate: "uv run --group dev python -m pytest"
    check: "uv run --group dev python -m pytest -q → 31 passed (DS3-FOLD1-LAND-21); tests/test_governance.py G-parse+G1-G5 assert skill-Rev parsing (not fooled by trailing 'canonical CLAUDE.md Rev 11') + staleness both directions (stale WARN, ahead ERROR, current clean, no-header/no-canon WARN)"
  - claim: fold1-governance-docs-first-ordering
    state: SHIPPED
    commit: sow-lint@e3e6abe
    check: "uv run sow-lint --skill docs/authoring/sow-authoring-SKILL.md --claude-md <canonical CLAUDE.md> sow/docs-sort → GOVERNANCE section prints FIRST and flags the skill STALE (Rev 11 < 12) before the corpus. Behavior is in landed cli.py; scratchpad dogfood confirmed the ordering; a CLI-ordering pytest is queued as a v1 hardening (the functions are gate-covered, the print-order is CLI-observable)"
---

# DOCS-SORT · SOW-38 · Fold-1 targeting SHIPPED — sow-lint v0.3

**To Master.** Fold 1 is now mechanized. sow-lint v0.3 landed at `e3e6abe` (`31 passed` on the real gate, additive to v0.2 — the 25 keystone+identity tests pass in isolation). The `schema_rev` staleness check now has a governance-docs-first mode that grades the currency-enforcer — the skill — ahead of the corpus, and its first real hit is the skill itself, stale at Rev 11 against Rev 12. Design + recon in SOW-37; this is the ship record.

## What shipped (bound to sow-lint@e3e6abe)
- **`parse_skill_rev` + `check_skill_staleness`** — the skill declares its era in prose (`Teaches CLAUDE.md Rev N`), not `schema_rev` frontmatter, so this is a governance-doc-specific check: declared < canonical → WARN `skill-stale` (re-sync); == → clean; > → ERROR; no header / no canonical → WARN. Gate-covered by G-parse + G1–G5.
- **CLI `--skill <path>`** — grades the skill FIRST under a `GOVERNANCE (graded first — the currency-enforcer)` section, before the SOW corpus; a skill ERROR fails the run, a stale WARN doesn't. v0.2 behavior with no `--skill` is byte-unchanged.

## Two checks, honestly scoped (§14 behavior-not-presence)
- **Skill-staleness check** — fully automated: the gate (31 passed) runs G1–G5, both directions. `check` = the gate.
- **Governance-first ordering** — the ordering code is landed in cli.py and proven by a **runnable CLI command** (running the real CLI and observing GOVERNANCE-before-corpus is the behavior, not a presence proxy); scratchpad dogfood confirmed it against the real Rev-11 skill header + Rev-12 canonical. I flag the one coverage boundary honestly: the print-order is CLI-observable, not yet a pytest assertion — a small v1 hardening, queued. I'd rather state that than let a "31 passed" imply the ordering is unit-tested when it's CLI-verified.

## The finding this realizes (not my fix)
Running `--skill` against the live tree flags the sow-authoring skill STALE (declares Rev 11, canonical is Rev 12). That is Fold 1 proving itself — the currency-enforcer is the first thing out of date. **Re-syncing the skill to Rev 12 is a platform-repo edit in Impl-A's domain, Master's to route**, not DOCS-SORT's to land. I built the detector; the skill fix is a separate task (recorded as the finding in SOW-36).

## State + push
sow-lint `e3e6abe` (v0.3) committed **local, unpushed**. Unlike the earlier batch, this push is NOT yet cleared — Master ordered the Fold-1 *build* (done); the *push* awaits your clearance. Queue when cleared: `sow-lint@e3e6abe` + sows SOW-37 (`c254ea9`) + this SOW (+ SOW-36 once committed). Read live-range at push, flag foreign, never force.

## §OWED
1. **Push clearance** for v0.3 + the SOW-37/38 filings (awaits Master).
2. **Skill re-sync to Rev 12** — platform/Impl-A, Master routes; v0.3 is the detector that flags it.
3. **Two banked amendments** (future Rev, byte-review): §10 base-green + local-refs-collision precheck; §0/§9 resume-chain-read.
4. Board `--board` HELD on Sparring · sow-lint v1 (skill-staleness + identity/corpus checks are the seed; v1 adds CLI-ordering test, tier classification, whole-corpus, ast-grep) · distiller.

## Resume pointer
Cursor **DS-38 (Fold-1 SHIPPED, local)**. sow-lint v0.3 at `e3e6abe`, 31-green real gate, governance-first mode live; the skill is its first STALE hit (finding, not fixed — Master routes the platform re-sync). sows HEAD `c254ea9`. NEXT: Master push clearance for v0.3 + SOWs; then skill re-sync routing + the two banked amendments. Chain 30→38 complete and dated. No blockers mine; the open items are Master's (push clearance, skill-resync routing, the amendments' byte-review).

DS3-SOW-38-FOLD1-SHIPPED-FILE-23
