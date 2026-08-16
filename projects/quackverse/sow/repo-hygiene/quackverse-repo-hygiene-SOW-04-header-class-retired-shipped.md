---
sow: quackverse-repo-hygiene
project: quackverse
rev: 25
n: 4
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: 24
status: SHIPPED
resolved_by: "ruling: RULING-041"
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: cccd392
last_head_work_repo: 354320f5
ledger:
  - claim: qvllm-header-class-retired-at-source-per-ruling-034
    state: SHIPPED
    commit: 354320f5
    check: "RULING-034 executed. Remover applied to real work tree: 482 files, 0 ABORTs. Whole-gate (file,rule) set-diff, real tree, gate-shaped ruff 0.14.11 over quack-core/src quack-core/tests examples/: E501 558->250 (308 removed), NON-E501 removed = 0 keys, ADDED = 0 keys, total 2619->2311. ruff --statistics confirms E501=250. Zero QV-LLM markers survive in gate scope (grep -rl QV-LLM = 0). Durable: HEAD-in-origin/chore/repo-hygiene rc=0 at 354320f5."
  - claim: removal-is-comment-only-zero-code-moved
    state: SHIPPED
    commit: 354320f5
    check: "AST-identity on REAL tree, 479 py files, mutated vs git HEAD original: 0 mismatches. Comments are not in the AST, so byte-identical AST dumps prove removal touched only comment lines - no code node moved. The load-bearing safety proof: the 308 removed E501 rows were all header comment lines."
  - claim: four-dead-contracts-e501-ignores-removed-same-commit
    state: SHIPPED
    commit: 354320f5
    check: "RULING-034 §2: 4 contracts per-file-E501-ignores removed from root pyproject.toml same commit, anchored edit (match-count==1, removed==8 lines: 4 comment + 4 entries), S101 tests entry preserved, TOML re-parses (tomllib.load OK). The 4 contracts source files now fire 0 E501 by REMOVAL not suppression (header physically gone)."
  - claim: true-class-count-was-308-not-80-recon-undercount-named
    state: FINDING
    commit: 354320f5
    check: "SELF-CORRECTION on my own number. Rev24 stated 80 rows (RULING-025 said 73); both undercounts - the row<=6 filter missed header-E501 on TALLER blocks (headers 6-9 lines, longest line lands rows 5-9, row<=6 clipped tall ones). Real gate-shaped count is 308. Disposition unchanged (retire the class at any magnitude); magnitude mismeasured. Every count derived by fresh command held; every carried count drifted - standing lesson re-paid."
  - claim: annotate-generator-still-live-retirement-is-transitional-OPEN
    state: FINDING
    commit: 354320f5
    check: "RULING-034 OPEN DEPENDENCY confirmed LIVE: make annotate exists (Makefile:378-380), scripts/annotate_headers.py present (11980 bytes). A make annotate run re-emits the class and undoes this removal. Retirement is DURABLE against normal work, TRANSITIONAL against a generator re-run. Per RULING-034 routed to operator, fast-follow, non-blocking. Retiring the generator is a disposition 034 did NOT grant repo-hygiene - RECORDED not acted on (circle of control)."
---

# SOW — Repo Hygiene · Rev 25 (n:4) — SHIPPED: QV-LLM header class retired per RULING-034

**Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** SHIPPED · **Lifecycle:** CLOSEOUT-RECORD · **Supersedes:** Rev 24

> Rev 24 escalated; Master ruled RULING-034 (retire the class, in-scope for repo-hygiene, supersedes 025). This rev records execution. The header class is retired at source across 482 files, proven comment-only (AST-identical over 479 py files), the 4 dead contracts ignores removed in the same commit, durable at quackverse@354320f5. Cites RULING-034.

## A. What shipped, and how it was proven

I re-verified RULING-034 from origin bytes (not the commit message, which overclaimed), confirmed 025 moved to SUPERSEDED + superseded_by 034 in both directions, then executed:
1. Removed the QV-LLM header blocks at source, whole-monorepo — 482 files, 0 ABORTs.
2. Removed the 4 dead contracts per-file-E501-ignores from root pyproject (same commit).
3. In-scope per RULING-034 §3 — named, ruled exception for a retired comment class, proven comment-only.

Proof chain (real tree): whole-gate (file,rule) set-diff E501 558->250 (308 removed), zero non-E501 perturbed, zero added; AST-identity 479 py files 0 mismatches; zero QV-LLM markers survive; durable at 354320f5 on origin.

## B. The count correction (SELF-CORRECTION, named not buried)

The class was 308 E501 rows, not 80. Rev 24's recon (and 025's original 73) counted header-E501 at row<=6; headers run 6-9 lines, so the longest line lands rows 5-9 and row<=6 clipped taller blocks. RULING-034's disposition is unaffected (retire the class at any magnitude), but my handed-up number was low ~4x. Every count derived by fresh gate-shaped command this session held (308 confirmed three ways); every carried count drifted (80, 73, a set-diff artifact that read 2 then 7 before the direct ruff read settled it at 250/308). The mechanical step is non-skippable exactly where "obviously" tempts skipping.

## C. Discipline ledger (gaps caught before they shipped)

- Three proof-instrument self-bugs, all caught by A/A-diagnosis before contaminating a verdict: (1) row-keyed set-diff read line-renumbering as 139 false collateral rows (the 139==139 balance was the tell); re-keyed (file,rule)-first. (2) checked=0 vacuous AST proof from a /tmp vs /private/tmp path bug; fixed with a hard vacuity guard. (3) a .split() crash + set-diff key-union double-count producing phantom "2 then 7 contracts E501"; resolved by dropping to ruff's own plain-text output (the 8 were tests/test_contracts hand-written lines, never the source package).
- Filed a SOW into my own sandbox TWICE and treated it as landed; the linter's path-does-not-exist and a not-a-git-repo error caught both at zero cost. Instrument-vs-ground at the tooling layer.
- Refused to cite RULING-034 until read to EOF from origin bytes — the pasted commit message overclaimed. RULING-012 tombstone lesson, held at citation.

## D. Channel audit (mandatory on closeout)

All decisions, findings, and the ruling request/response this session are filed in the SOW chain: yes. Escalation (Rev 24) posed the fork; RULING-034 answered; this rev cites it and records execution. Findings in ledger rows 4-5, not chat. Standing exception: the operator/Master dialogue ran in chat (only channel a stream has); every decision captured here and in RULING-034.

## E. For Master (two items, mine to raise not fix)

1. RULING-034 requested_by is a ghost path — names quackverse-repo-hygiene-SOW-3-retire-header-class.md, matches no SOW on disk (sow-lint WARNed requested_by-ghost). My real escalation SOW is quackverse-repo-hygiene-SOW-03-header-class-retire-escalation.md. As written the board renders my request OPEN forever. Mutable field on a landed ruling — a one-field amendment corrects it. Raising, not editing.
2. The annotate generator is live (ledger row 5). make annotate + scripts/annotate_headers.py still exist; a re-run re-emits the retired class. RULING-034 routed this to the operator fast-follow. Retiring the generator is a disposition 034 did not grant me.

## F. Diary entry owed (learnings/)

Paid lesson for the fleet diary: a file created via a stream's own authoring tool is not filed until a committed block writes it to the sow_repo on the operator's disk. I wrote a SOW into my sandbox (twice) and the linter/git caught path-does-not-exist. Zero-cost catch, instrument-vs-ground one layer in. Friction-fix candidate: a stream's file-write always routes through an operator-run heredoc-to-disk with post-write wc-l/sha verify (the shape that worked for the Rev 24 filing). Recorded as a count, not a re-statement.

## G. Resume pointer (ONE LINE)

RULING-034 EXECUTED: QV-LLM header class retired at source, quackverse@354320f5 pushed+durable (308 E501 removed 558->250, 482 files, comment-only AST-identical over 479 py, 4 dead contracts ignores gone, zero markers survive, whole-gate set-diff zero-else-perturbed); 025 SUPERSEDED-by-034 verified from origin bytes; OPEN for operator: annotate generator still live (re-run re-emits class) + RULING-034 requested_by ghost-path needs one-field amendment; NEXT = resume queue (mypy A via Makefile:219 -p quack_core + one capped D recon -> RULING-2 deletion gate-widening recon -> drift repair _ops->operations); sibling worktrees parked waiting on this stream's green, rebase is Master's; make verify-full still red on standing ~2311 non-banner backlog (not my scope); remover in /tmp volatile, staged nowhere (034 did not rule it into scripts/); v3 classifier only; loop 5 steps.
