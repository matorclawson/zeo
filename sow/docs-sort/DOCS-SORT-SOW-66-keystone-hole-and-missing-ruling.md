---
sow: docs-sort
rev: 66
n: 66
schema_rev: 13
created: 2026-07-16
updated: 2026-07-16
supersedes: 65
status: RULING-REQUESTED
lifecycle: SELF-CORRECTION
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sow-lint
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sow-lint
branch: main
last_host: riverar
last_head_sow_repo: 05aa707
last_head_work_repo: 9d78798
issue_first: true
ledger:
  - claim: keystone-hole-in-my-own-check_ruling-found-and-closed
    state: SHIPPED
    commit: sow-lint@9d78798
    check: "REPRODUCED before fixing (DS5-DIAG-119, via uv run python against the REAL RULING-010 frontmatter): status as filed = ACTIVE-AMENDED-SEE-EOF; my shipped check_ruling matched status in (ACTIVE, AMENDED) EXACTLY, so that value hit NO branch; the unlanded variant (landing_commit stripped) returned CLEAN - an in-force ruling with no commit passing the one gate the increment exists for. FIXED by prefix-match (_in_force = startswith ACTIVE or AMENDED; SUPERSEDED likewise). Same probe after: as-filed CLEAN (correct, it IS landed), unlanded variant -> ruling-unlanded. 83 tests green (3 new locking the exact hole + future unknown markers); dogfood 217 passed 0 failed."
  - claim: warn-reword-ratified-by-RULING-014-s2
    state: SHIPPED
    commit: sow-lint@9d78798
    check: "Dogfood output verified: the three ruling-genre-missing WARNs on RULING-001/002/003 now read classification lands in the POINTER artifact, never by editing this landed file - RULING-014 s1. Previously they read Q5 backfill item, instructing the edit the mutable-field spec prohibits. Behavior: a stream complying with the message now performs the legal act."
  - claim: RULING-012-is-cited-as-binding-and-does-not-exist-on-disk
    state: FINDING
    commit: 05aa707
    check: "ls ruling/ -> 13 RULING files, 001-014 with 012 ABSENT. grep -rn RULING-012 -> RULING-013:41 states RULING-012 sequencing holds: parts 1-3 ship first and RULING-013 s3 is titled CO-SIGNED: RULING-012, with three notes. So a ruling that GOVERNED the increment I shipped at 1dcebff is cited as binding, co-signed by Sparring, and is not in the corpus. I built parts 1-3 against a ruling I have never read; it happens to match my SOW-63 lean, which is luck, not verification. SOW-13 failure class at the RULING layer."
---

