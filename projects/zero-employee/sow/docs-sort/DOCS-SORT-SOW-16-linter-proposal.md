---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: b05aca1
last_head_work_repo: b05aca1
sow: docs-sort
project: zero-employee   # path-derived correction 2026-08-16: dir renamed governance-layer -> zero-employee after filing; field re-derived from path per --backfill-project doctrine
rev: 16
created: 2026-07-10
updated: 2026-07-10
supersedes: 15
status: SUPERSEDED       # terminal (Rev 16 s5): stale RULING-REQUESTED flag closed per STALE-FLAG-RECON evidence table 2026-08-16 - the ask was answered (see resolved_by), verified at bytes. Sanctioned frontmatter-only write (RULING-020 s7), ducktyper Master (lane ceded by Governance Master in-session)
resolved_by: "commit: sow-lint@974fce4"   # CORRECTED 2026-08-16: prior dd71fd0 was an unrelated 0.7.3 ergonomics commit; 974fce4 is v0 keystone-check first ship, per this SOW own ledger line 23
lifecycle: DESIGN-MEMO
issue_first: true
ledger:
  - claim: linter-census-grounds-this-proposal
    state: SHIPPED
    commit: sovereignagents-sows@b05aca1
    check: "block DS-LINTER-CENSUS-48: 292 SOWs, 15 frontmatter, 5 ledger, 2 identity-block → the non-conforming backlog is ~95%, so B is enumerate-and-classify first, not pass/fail"
  - claim: linter-B-design-proposed-not-built
    state: RULING-REQUESTED
    commit: none
    check: "none — Master rules the design before any code; prove-first gate (no tool built until the proposal is validated)"
---

# DOCS-SORT · SOW-16 · LINTER (B) — design proposal for Master's ruling

The schema (§14/§15) is landed doctrine; the prove-first gate is satisfied; B is unblocked. Per our process, B gets a proposal Master validates BEFORE a line is built. Grounded in the live census (DS-LINTER-CENSUS-48), not my idea of the corpus.

## THE CENSUS SAYS: B is enumerate-and-classify, not pass/fail
292 SOW files. Frontmatter: 15. Ledger: 5. §15 identity block: 2. So ~95% of the corpus predates the schema. B's PRIMARY job is to classify the backlog by conformance tier, NOT to declare 277 files broken (Master's graceful-degradation ruling, now proven necessary by the numbers). A linter that hard-fails 95% of the corpus on day one is useless.

## WHAT B VALIDATES (form only — the checkable rules from §14/§15)
1. Frontmatter present + parses as valid YAML.
2. Required fields present: sow/rev/created/updated/supersedes/status/lifecycle/issue_first/ledger.
3. status ∈ the §14 enum; lifecycle ∈ the §14 enum (non-state genres only).
4. THE KEYSTONE: every ledger entry with state:SHIPPED has a commit AND a non-empty check (runnable string OR "none — <reason>"). Empty check on a SHIPPED claim = FAIL. This is the SEAM-proof, mechanized.
5. Cross-repo ledger refs are repo-qualified (<repo>@<sha>) — a bare hash where the repo differs from sow_repo/work_repo = FAIL (F1).
6. §15 identity block present (sow_repo/work_repo/worktrees/last_head_*).

## WHAT B DOES NOT DO (the boundary that keeps it buildable)
B validates that a check EXISTS and is well-formed. B does NOT RUN the check against repo bytes — that is C (the verifier), a separate tool. Conflating "the check is present" with "the check passes" is the scope-creep that makes B unbuildable and re-imports the SEAM risk (a linter that runs checks would itself need verifying). B is a FORM validator. C is the truth validator. Keep them separate.

## GRACEFUL DEGRADATION (Master's ruling, now census-proven)
Conformance TIERS, not binary:
- TIER 0 pre-§14 (no frontmatter) → backfill-flag, UNKNOWN, never hard-fail. ~277 files.
- TIER 1 §14-conforming (frontmatter+ledger+keystone) but pre-§15 (no identity block) → PASS-with-§15-backfill-flag.
- TIER 2 fully conforming (§14 + §15) → PASS.
B enumerates each tier; a dedicated backfill pass (or each stream on next touch) promotes files upward. Same as the §13 timestamp backfill.

## TEST CORPUS — my own chain is already a graded ladder (no synthetic fixtures needed)
The docs-sort chain spans the schema's evolution, so it IS the test set (DS-LINTER-CENSUS-48):
- SOW-10/11: fm=N → must classify TIER 0 (pre-§14).
- SOW-12/13: fm=Y, ledger=1, sow_repo=0 → must classify TIER 1 (§14 but pre-§15).
- SOW-14/15: fm=Y, ledger=1, sow_repo=1 → must classify TIER 2 (fully conforming, PASS).
B is proven when it tiers these seven correctly. Plus the Python CTO's 3 Track SOWs (their explicit ask: validate before the streams self-grade).

## HARD REQUIREMENTS FROM THIS SESSION'S FRICTION
- MUST handle paths with spaces. The census probe itself miscounted because `directional facing/` (space in dirname) word-split — a linter that trips on a spaced filename is untrustworthy. Null-delimited find, quoted paths.
- MUST be deterministic + read-only (never mutates a SOW; only reports).
- MUST parse YAML properly (a real parser, not grep — grep-parsing frontmatter is the fragile-instrument trap the whole session warned against).

## BUILD SEQUENCE (prove-first, smallest-first — NOT a cathedral)
1. v0: the KEYSTONE check only (SHIPPED ⇒ commit + non-empty check), on the 5 ledger-bearing SOWs. Prove it PASSES SOW-15 and FLAGS a deliberately-broken copy.
2. v1: add tier classification (0/1/2) + the enum checks. Prove against the 7-SOW ladder.
3. v2: add repo-qualified-ref check + full backlog enumeration across all 292.
Each step proven against known-good + known-bad before the next. Language: whatever B lives in (likely a script in the sows repo or platform; Master's call on home — same code-truth-vs-doctrine question as the skill).

## OPEN FOR MASTER (rule before I build)
1. Ratify (or amend) B's validate-list + the FORM-only boundary (B lints, C verifies — separate tools).
2. Where does B live? (sows repo tooling? platform? — the skill went to platform docs/authoring; B is executable, different question.)
3. Confirm the tier model (0/1/2 + backfill-flag) vs any change.
4. Cleared to build v0 (keystone check) on ratification?

## STATE
Schema landed (CLAUDE.md Rev8, sows@820e6cb). This is the design proposal; NO linter code written (prove-first — proposal before build). Cursor DS-16.

DS-SOW16-49
