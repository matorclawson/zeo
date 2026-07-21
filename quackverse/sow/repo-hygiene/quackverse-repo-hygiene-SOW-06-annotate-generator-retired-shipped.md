---
sow: quackverse-repo-hygiene
project: quackverse
rev: 27
n: 6
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: 26
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: 8f98dd0
last_head_work_repo: f6fd5683
ledger:
  - claim: annotate-generator-retired-per-ruling-041
    state: SHIPPED
    commit: f6fd5683
    check: "RULING-041 executed (sole ACTIVE after 042 VOIDED as byte-identical duplicate, verified from origin bytes RH-VERIFY-37). Removed scripts/annotate_headers.py (411 lines, git rm) + the make annotate target and dead ANNOTATE_SCOPE/EXT/MAX_NEIGHBORS vars + section comment (13 lines, anchored edit match-count==1 removed==13) from Makefile, as its OWN commit f6fd5683 (2 files, 424 deletions, not bundled with lint work). Chesterton-fenced before cutting: grep proved zero external callers (only self-refs: the target's own recipe + the script's own DEFAULT_EXCLUDE self-entry), not wired into CI/.github/pre-commit/hygiene-grepbans (RH-VERIFY-38). Fail-closed: make -n verify rc=0, parses clean, no orphaned tab-line, .PHONY: arch-check survives intact. Durable: HEAD-in-origin/chore/repo-hygiene rc=0 at f6fd5683."
  - claim: header-class-now-retired-at-both-output-and-source-durable
    state: SHIPPED
    commit: f6fd5683
    check: "RULING-034's one named OPEN dependency is CLOSED. The QV-LLM header class is retired at OUTPUT (RULING-034, 354320f5: 482 files, 308 E501 removed, comment-only AST-proven) AND at SOURCE (RULING-041, f6fd5683: generator gone). With no generator, a make annotate re-run cannot re-emit the class - the retirement is now DURABLE, not transitional. The transitional-vs-durable gap Rev 25 flagged (a generator re-run reverts all 482 files) is closed: there is no generator to run."
  - claim: duplicate-ruling-defect-resolved-by-master-041-sole-active
    state: FINDING
    commit: f6fd5683
    check: "SOW-05 (Rev 26) escalation resolved. Master voided RULING-042 (byte-identical duplicate, filed in error at 15cdbfe) and confirmed RULING-041 (89bd683, first allocation) as sole ACTIVE, via dedupe commit cfbae9c - verified from origin bytes: 042 status VOIDED with void note, 041 ACTIVE with Amendment A, exactly one ACTIVE generator-retire ruling (RH-VERIFY-37). I held execution on the duplicate and executed only after the record was coherent. Master banked the cause: the flat-counter free-number check prevents number collisions but not disposition duplicates - a pre-file same-title/disposition grep is the fix (Master-layer lesson)."
---

# SOW — Repo Hygiene · Rev 27 (n:6) — SHIPPED: annotate generator retired per RULING-041, header class durable at source

**Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** SHIPPED · **Lifecycle:** CLOSEOUT-RECORD · **Supersedes:** Rev 26

> Rev 26 escalated a duplicate-ruling defect (041==042 both ACTIVE). Master resolved it (voided 042, confirmed 041 sole ACTIVE). This rev records execution of RULING-041: the annotate generator is retired, closing RULING-034's open dependency. The header class is now retired at both output and source - durable, not transitional. Cites RULING-041.

## A. What shipped

RULING-041 (sole ACTIVE after the dedupe, verified from origin bytes) ruled the annotate generator retired so the header class cannot regenerate. Executed as its own commit f6fd5683:
- Removed scripts/annotate_headers.py (411 lines).
- Removed the make annotate target + dead ANNOTATE_* vars + section comment (13 lines) from the Makefile.

Chesterton-fenced before cutting (RULING-041 §2's explicit condition): grep proved zero external callers - the only references were self-references (the target's own recipe invoking the script; the script's own DEFAULT_EXCLUDE naming itself). Not wired into CI, .github, pre-commit, or hygiene-grepbans. Fail-closed proof: make -n verify rc=0, the Makefile parses clean with no orphaned tab-line, .PHONY: arch-check (the next target) survives intact.

## B. The dependency this closes

RULING-034 retired the header class at OUTPUT (482 files, 308 E501 rows, comment-only) but named one OPEN dependency: the generator that emits the class. Rev 25 confirmed it live and recorded it without acting (the disposition was not granted to the stream then). RULING-041 granted it; this rev executes it. The class is now retired at output (354320f5) AND source (f6fd5683). A make annotate re-run - the exact re-emit path Rev 25 flagged - cannot happen: there is no generator. The retirement is durable, not transitional.

## C. The escalation this resolves

Rev 26 (SOW-05) escalated a genuine record defect: RULING-041 and RULING-042 were both ACTIVE, byte-identical, neither superseding the other - two ACTIVE rulings for one act. I held execution rather than pick which binds (guessing which of two identical rulings is authoritative is the walk-the-chain-never-guess failure). Master resolved it cleanly: 042 VOIDED as a duplicate-filed-in-error, 041 confirmed sole ACTIVE (dedupe commit cfbae9c). I verified the coherent single-ACTIVE state from origin bytes before executing. Master banked the cause as a Master-layer lesson: the flat counter's free-number check catches number collisions but not disposition duplicates - a pre-file same-title grep is the fix.

## D. Channel audit (mandatory on closeout)

All decisions and findings this session are filed in the SOW chain: yes. The generator retirement (ledger rows 1-2) and the duplicate-resolution (row 3) are recorded here, not chat. The escalation/ratification dialogue with the operator and Master ran in chat (the only channel a stream has); every decision is captured here and in RULINGS 034/041.

## E. Still open at the ruling layer (Master's, noted not chased)

- RULING-041's requested_by ghost-path is corrected in Amendment A PROSE (the field is frozen, not mutable - editing it would lint-fail; Master recorded the retired-spelled correction as an amendment, the correct move). The durable fix is a corpus-wide requested_by currency sweep, routed to DOCS-SORT (post-migration many rulings carry stale SOW basenames).
- RULING-034/025 requested_by amendments were still pending as of RH-VERIFY-30; part of the same DOCS-SORT sweep.
These do not block my work; they are board-closure hygiene at the ruling layer.

## F. Resume pointer (ONE LINE)

RULING-041 EXECUTED: annotate generator retired (scripts/annotate_headers.py + make annotate target gone, own commit f6fd5683, Chesterton-fenced zero callers, make -n verify parses, durable on origin); the QV-LLM header class is now retired at BOTH output (034/354320f5) and source (041/f6fd5683), cannot regenerate - RULING-034 open dependency CLOSED; duplicate-ruling defect (SOW-05) resolved by Master (042 voided, 041 sole ACTIVE); NEXT = resume the queue (mypy A via Makefile:219 -p quack_core + one capped D recon -> RULING-2 deletion gate-widening recon -> drift repair _ops->operations -> re-enumerate for pandoc-test-repair charter -> remaining Stage-3 lint -> Stage-4 tests -> Stage-5 make verify green from fresh checkout, the DoD); make verify-full still red on the standing ~2311 non-banner backlog (F841/ANN, not my scope, Master to charter); sibling worktrees (quackverse-fixes/fs/linters) parked on this stream's green, rebase onto the now-header-and-generator-retired base is Master's; diary entry owed to learnings/ (sandbox-vs-ground filing slip, counted); loop 5 steps, v3 classifier only, /tmp instruments volatile.
