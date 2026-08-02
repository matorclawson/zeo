---
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
branch: main
last_host: riverar
last_head_sow_repo: 6808d34
last_head_work_repo: 6808d34
sow: docs-sort
project: governance-layer
rev: 23
created: 2026-07-11
updated: 2026-07-11
supersedes: 22
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
ledger:
  - claim: rev10-sustainability-reframe-landed-and-durable
    state: SHIPPED
    commit: sovereignagents-sows@6808d34
    check: "grep 'Rev 10, 2026-07-11' origin/main:claude-md/CLAUDE.md → present; canonical==CLAUDE-Rev10.md snapshot (diff IDENTICAL at landing); ed715b3..6808d34 on origin. The one law now: governing metric = sustainable cadence."
  - claim: board-cosigned-by-master-and-sparring-with-four-bindings
    state: SHIPPED
    commit: sovereignagents-sows@8b3afbd
    check: "SOW-22 on origin (8b3afbd); Master ruled single-file-two-zones + derived-rebuilt-whole + fence-fail-loud + folds-into-sow-lint; Sparring co-signed board-as-review-artifact + cadence, added freshness-stamp + navigation-not-evidence + conservative-render bindings. All recorded below."
  - claim: board-generator-NOT-built-awaiting-clearance
    state: HELD
    commit: none
    check: "none — HELD: build --board only on Master's clearance, under 4 bindings, proven on live six-stream corpus first (Sparring). prove-first; not built."
  - claim: owed-charters-tracked-not-lost
    state: SHIPPED
    commit: sovereignagents-sows@6808d34
    check: "this SOW's §OWED enumerates all five owed items (board build, 2 Rev9 split-offs, Sparring guard→Rev11, skill sync, distiller) with their gates — verifiable by reading §OWED below; none dropped."
---

# DOCS-SORT · SOW-23 · Rev 10 landed + board co-signed (Master & Sparring) — CLOSEOUT + owed-ledger

Rev 10 (sustainability reframe) is landed and durable. The board proposal (SOW-22) is co-signed by Master AND Sparring — first DOCS-SORT contact with the Sparring layer, routed correctly (little Claude → Master → Sparring). This SOW records the rulings and, critically, the OWED-CHARTER ledger so nothing the rulings created evaporates.

## RULINGS CAPTURED
**Rev 10 (landed):** the one law's governing metric is now SUSTAINABLE CADENCE (publish daily 365 days without the manual cost that killed prior attempts); issue #1 = end-to-end proof; per-issue-manual-time reduction is ON the critical path.

**Board — co-signed, build-on-clearance, FOUR bindings:**
1. (Master) FENCE-FAIL-LOUD: generator rewrites ONLY between `<!-- STATE:AUTO -->`…`<!-- END STATE -->`, verified present; missing/mangled marker = STOP + escalate, never guess/append/overwrite roadmap. Space-safe, read-only outside fence.
2. (Sparring) FRESHNESS STAMP: generated zone carries its generation timestamp + the sows HEAD it derived from (§13 applied to the board) — makes "stale-as-rendered" visible.
3. (Sparring) NAVIGATION NOT EVIDENCE: no SOW may cite a board row as proof; board says WHERE to look, never WHAT is true. One header sentence states this.
4. (Sparring) CONSERVATIVE RENDER: ambiguous states render as the LESS finished status (Sparring audits by sampled descent — walks a row's chain to verify projection matches bytes; the board is a proxy, proxies fail closed).

**Cadence (Sparring, ruled):** board is the freshly-regenerated HEADER of every Master→Sparring report (not a separate ceremony); any stream flipping BLOCKED brings it up immediately.

## THE SPARRING SUSTAINABILITY GUARD (most important — a check on ME and all tooling)
Sparring ratified the Rev 10 reframe AND attached the guard it needs: "reduces per-issue manual time" qualifies ONLY against a PAID, DEMONSTRATED cost, never a speculative one — else the sustainability law becomes "a license for infinite tooling, the oldest failure mode wearing the sustainability costume." SOW-22 passed because the LLMaLS two-chain archaeology was a REAL paid cost this session. Precedent set: every future tool claiming the sustainability lane clears the same bar. I hold others (and myself) to it. → This guard belongs IN CLAUDE.md beside the Rev 10 law (the law without the guard is exploitable) → Rev 11 candidate (below), NOT silently folded.

## §OWED — the charter ledger (tracked, gated, nothing dropped)
1. **board `--board` build** — on Master's clearance, under the 4 bindings; prove on live six-stream corpus BEFORE it's the standing artifact (Sparring). Master hands the roadmap-zone format so the generator knows its boundary. HELD.
2. **Makefile/hooks engineering program** (Rev 9 split-off) — mandated targets + their behavior + pre-commit/pre-push hooks (preserve the diagnosed-false-red `--no-verify`-once-logged escape). Master: "still owed, track them." CHARTERED, unbuilt.
3. **pydantic-for-B** (Rev 9 split-off) — declarative §14 model as B's validation core (the model = machine-readable spec of §14). Folds into B v1. CHARTERED, unbuilt.
4. **Sparring sustainability-guard → Rev 11** — fold "paid-cost-not-speculative" into CLAUDE.md beside the Rev 10 law. Authored by me (I own CLAUDE.md), byte-reviewed by Master. PROPOSED, not built.
5. **SOW-authoring skill sync** — the skill still lacks the Rev 9 folds (behavior-vs-presence, FINDING, gate:) and the Rev 10 frame. Real: blocks little Claudes from authoring conformant SOWs. NEXT-IN-LANE.
6. **distiller** — collapse rev-chains losing nothing (proven HYBRID in SOW-08). Unbuilt proposal.

## WHAT PROPAGATED (Sparring named it, so it spreads)
Proposed-not-instituted; honest `check: none` with prove-first reason on my own unbuilt work (Rev 9 behavior-not-presence modeled on a claim about MYSELF); grounded design in a PAID cost; rebuild-whole converts drift AND corruption from discipline problems into structural impossibilities.

## THROUGH-LINE (under Rev 10 + Sparring's guard)
The board is a coordination-cost reducer justified by a PAID cost (the LLMaLS archaeology) — on the critical path under the sustainability law, cleared past Sparring's speculative-tooling guard. The honest next move is NOT more proposals: it's clearing §OWED against demonstrated costs — starting with the skill sync (blocks conformant authoring now), then whatever Master clears. I hold my own future proposals to Sparring's paid-cost bar.

## STATE
Canonical CLAUDE.md Rev 10 (6808d34, durable). sow-lint@974fce4 (v0). Board co-signed, unbuilt (HELD on clearance). §OWED has six tracked items. §15 tripwire: last_head_sow_repo=6808d34. Cursor DS-23.

DS-SOW23-106
