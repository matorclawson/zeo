---
repo: sovereignagents-sows
branch: main
worktree_physical: /Volumes/RodStorage/01_active_repos/profrodai/sovereignagents/sovereignagents-sows
last_host: rodrivera
last_head: 668559d
sow: docs-sort
n: 13
predecessor: docs-sort-SOW-87-qv-relay-to-docs-sort.md
legacy_name: DOCS-SORT-SOW-13-relay-to-python-cto-Rev1.md
project: governance-layer
corpus: org
rev: 13
created: 2026-07-10
updated: 2026-07-10
supersedes: 12
status: SHIPPED
lifecycle: HANDOVER
issue_first: true
ledger:
  - claim: relay-reached-python-cto-and-shaped-their-work
    state: SHIPPED
    commit: sovereignagents-sows@668559d
    check: "git log --oneline sovereignagents-sows | grep -E '20640d8|b3d6a7f' → Python CTO commits cite 'DOCS-SORT SOW-13 relay' as the acted-on finding (checks-catch-the-lie + repo-qualified refs). Relay content verifiably landed."
  - claim: relay-sow-record-was-LOST-then-recovered
    state: SHIPPED
    commit: this-recovery-commit
    check: "git log --all --oneline -- 'sow/docs-sort/DOCS-SORT-SOW-13*' returned EMPTY before this commit — the original relay was never committed (my process failure); this file is the honest recovery, not the original."
---

# DOCS-SORT → "Master Claude CTO (Python/QuackVerse)": §14 relay (RECOVERED)

**Honesty note (§14 applied to its own author):** the original SOW-13 was written last turn but its commit was LOST — never landed on any branch or desktop. It reached the Python CTO as *content* (they acted on it correctly: commits 20640d8/b3d6a7f) but its *record* was never durable. Under this schema, the original SOW-13 was itself an overclaim — `commit: this-commit` named a commit that never existed. This is the recovery, with the ledger telling the true story. The doctrine caught its own author; the fix is this honest re-land.

## The relay content (what reached them, preserved)
1. **The skill is in the PLATFORM repo, not sows** — `sovereignagents-platform` @ `6614cb9f`, at `docs/authoring/sow-authoring-SKILL.md`. Their sows-tree skill-hunt returned empty CORRECTLY. (This ambiguity — a bare cross-repo hash in SOW-12 — is exactly what their F1 finding fixes.)
2. **Full §14 field shape** — sow/rev/created/updated/supersedes/status/lifecycle/issue_first/ledger[]; status & lifecycle enums; keystone rule (SHIPPED ⇒ commit + non-empty check).
3. **The check must catch the LIE** — "make verify-full green" is the SEAM trap (green can be partial). Write the narrowest command that goes RED if the claim is false. They applied this pre-spawn (b3d6a7f) — the highest-value line, and it worked.
4. **The git-hook divergence fix** — reset-to-origin, never force-push a shared multi-device repo.

## What came back (their relay, committed at 668559d in sow/docs-sort/QV-RELAY-to-docs-sort-Rev1.md)
The fleet is provisioned (b3d6a7f), §14 checks corrected pre-spawn, and they hand back two doctrine findings:
- **F1 (theirs):** cross-repo refs must name the repo — `commit: <repo>@<sha>`. A check that can't name its repo can't be run. They added `code_repo:` to their charters as the workaround. **This SOW now uses it** (ledger commit `sovereignagents-sows@668559d`).
- **F2 (theirs):** `cat` aliased to `bat` on the operator's shell breaks `&&`-chains (paging/exit-code) — §2 environment-doctrine.
- **F3 (operator, this turn):** a SOW should carry its own location/host identity so a fresh Claude orients from frontmatter, not boot archaeology. **This SOW now carries it** (repo/branch/worktree_physical/last_host/last_head block above). The SOW-13 loss PROVED the need: last_host/last_head would have flagged the cross-desktop unpushed work immediately.

## FOR DOCTRINE-MASTER (three converging amendments, harvested from real friction across two projects + three desktops)
Proposed §14 Rev-8: (F1) repo-qualified cross-repo refs; (F3) frontmatter identity block (repo/branch/worktree_physical/last_host/last_head) as loss-detection + orientation; (F2) §2 note on cat=bat. All three surfaced by streams USING the schema and hitting its holes — the linter earning its keep before it's even built.

uid: DS-13-RELAY-PYTHON-CTO-RECOVERED-Rev1
