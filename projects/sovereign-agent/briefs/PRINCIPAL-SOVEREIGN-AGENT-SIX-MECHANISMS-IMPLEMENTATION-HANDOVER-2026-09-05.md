**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HANDOVER`

# Principal handover — six advanced teaching mechanisms

## Decision and durable state

The Operator directed the Principal to implement all six mechanisms identified in the six-month agent-landscape recon while Master and Sparring are paused. The implementation is filed, not merged, as [Sovereign Agent PR #81](https://github.com/profrodai/sovereign-agent/pull/81):

- base: `6eaf3256f5437c74c20eb018c72f835be993f4ff`
- exact head: `a81211e925e510e178af6c22f2554780933946b2`
- commits: `bc3a5cb6` implementation, `2ab7541e` pedagogy, `a81211e9` measured-budget note
- branch: `principal/sap1/six-teaching-mechanisms-20260905`
- state at filing: OPEN, MERGEABLE, REVIEW_REQUIRED; local protected pre-push gate passed; hosted `zeo` passed and hosted Python CI was still running

No merge, release, version bump, production-readiness claim, or provider-backed evaluation is authorized or claimed by this handover.

The design input is `projects/sovereign-agent/briefs/PRINCIPAL-SOVEREIGN-AGENT-SIX-MONTH-AGENT-LANDSCAPE-RECON-2026-09-05.md`, committed at `c36219e1f972704f39f8f869edccc29342472125` and merged to the org corpus before implementation began.

## Constraints that governed the implementation

The Operator's five constraints were treated as acceptance conditions:

1. avoid code-base bloat;
2. keep each mechanism self-contained;
3. add no runtime dependency beyond the existing Pydantic dependency;
4. optimize for inspectable teaching code before abstraction density;
5. use native Python and SQLite mechanisms while still producing useful real-world behavior.

At the exact head the package has 35/40 modules, 7202/7250 nonblank source lines, and 7/30 root exports. Runtime dependency verification prints only `pydantic`. The implementation adds 673 nonblank package lines, approximately 112 per mechanism, and leaves 48 lines under the explicitly raised ceiling. The mechanisms remain separate modules because their separations are part of the lesson, not accidental duplication.

## What exists at the bytes

### 1. Isolation is an explicit application policy

`src/sovereign_agent/isolation.py` defines `IsolationPolicy`. It separately controls resolved filesystem roots, network hosts, named credentials, allowed tools, and denied tools. Resolved-path checks refuse symlink escapes and deny rules override allow rules. `explain()` reports process isolation as `UNAVAILABLE` unless a caller supplies a behavioral probe; it does not turn an in-process allowlist into a sandbox claim.

### 2. Scheduling persists condition and execution state

`src/sovereign_agent/automation.py` defines durable automation creation and `run_due()`. A false condition advances condition state and next-check time without fabricating a run. A fired due slot is uniquely claimed by `(automation_id, due_at)`, and its durable run identifier is passed into the payload as the idempotency key. Payload failure preserves the preceding condition state and auto-disables after a bounded failure count. Persisted condition state is capped at 16 KiB.

### 3. Context compaction is a recoverable derived view

`src/sovereign_agent/context.py` keeps source transcript rows append-only and writes compaction markers rather than rewriting history. `compact_one()` compacts only eligible assistant/tool exchanges, retains user/system content plus head and tail, advances a cursor, writes nothing on empty output or summarizer failure, and treats a lost uniqueness race as a safe no-op. `render_context()` reconstructs the current derived view while the original bytes remain queryable.

### 4. Session completion is fenced by leases and incarnation

`src/sovereign_agent/coordination.py` provides host registration, session claim/takeover, completion, and delivery-attempt counting. A live foreign claim refuses takeover. An expired claim can be taken over only by incrementing its incarnation. Completion checks host ownership, the exact incarnation, the session lease, and the host lease in one transaction, so a stale or expired worker cannot finish current work. Delivery-attempt counts survive process restarts.

### 5. Tool discovery never grants tool authority

`src/sovereign_agent/tools.py` provides a deterministic catalog with unique tool names, lexical ranking, a caller bound of 1–10 results, total-match count, and an explicit truncation bit. Authorization is a separate call through `IsolationPolicy`; discovering a matching tool is deliberately insufficient to invoke it.

### 6. Memory filters access before it ranks relevance

`src/sovereign_agent/memory.py` stores public or actor-scoped memories and filters visibility in SQL before scoring. Retrieval combines inspectable lexical overlap, optional caller-supplied cosine similarity, recency, and importance, then applies maximal marginal relevance for diversity. Each hit exposes its score components, visibility, and whether semantic scoring was used or unavailable. A row with neither lexical nor positive semantic relevance is excluded rather than rescued by recency or importance.

### Integration surface

`src/sovereign_agent/database.py` adds migration 18 for all six durable mechanisms and append-only triggers for transcript and compaction sources. It also closes SQLite connections in `Database.__del__`: the default macOS 256-descriptor limit exposed delayed collection of connection cycles during the full isolated onboarding suite. This lifecycle repair, rather than raising the process limit, restored the full gate at the ordinary host limit.

`src/reference_organizations/store/advanced_demo.py` connects all six contracts in one small offline store scenario. `sovereign-agent mechanisms --root <path>` runs it without a provider or network. `book/ADVANCED_MECHANISMS.md` supplies boundary diagrams, implementation walkthroughs, break-it mutations, and explain-it-back prompts tied to the adversarial tests.

## Verification receipt

The final protected push ran `make verify` at exact head `a81211e925e510e178af6c22f2554780933946b2` and passed:

- Ruff formatting and lint: PASS
- mypy across 35 source files: PASS
- pytest: 462 passed, 10 deselected
- runtime dependencies: `pydantic`
- source budget: 35/40 modules, 7202/7250 nonblank lines, 7/30 root exports
- curriculum: 13 chapters, 13 exercises, all links resolve
- executable book snippets: 100 Python blocks and 90 output pairs across 13 chapters
- book depth: 12 full-depth chapters plus one tour chapter
- companion labs: 13/13, solutions deterministic twice
- doctor and simulated store demo: PASS
- clean clone-equivalent README onboarding under hostile `PATH`: 457 passed, 5 Git-checkout-only skips, 10 deselected; every documented command exited zero

`tests/test_advanced_mechanisms.py` contains 20 adversarial tests. The important negative proofs cover symlink escape, deny-over-allow, two independent scheduler processes racing one due slot, condition and payload failure, compaction exception/empty/race behavior, immutable source rows, expired and stale-incarnation completion, discovery truncation, authorization refusal after discovery, access filtering before ranking, unrelated-memory exclusion, and honest semantic-unavailable reporting.

## Deliberate boundaries and non-claims

- This is application-level isolation, not an OS process, container, or network sandbox. A behavioral process-isolation probe can report enforcement supplied by a host, but this package does not supply that host mechanism.
- The scheduler is a durable `run_due()` primitive, not a daemon, cron installer, distributed queue, or exactly-once external-effects guarantee. It supplies an idempotency key so the effect boundary can finish that proof.
- Compaction has a caller-supplied summarizer; no model dependency or semantic-faithfulness claim is hidden in the module.
- Session coordination is SQLite lease fencing for teaching and useful local work, not a consensus system.
- Tool discovery is local catalog retrieval, not plugin installation, remote MCP discovery, or permission escalation.
- Memory accepts optional embeddings but does not create them. When none are supplied, the result says semantic scoring was unavailable.

## Review packet for returning Master and Sparring

Review PR #81 only at exact head `a81211e925e510e178af6c22f2554780933946b2`. Start from the hypothesis that a separation collapsed despite the tests. In particular:

1. race two independent connections against the same automation due slot and look for more than one payload effect;
2. let a session lease or its host lease expire immediately before completion and try to make the stale incarnation win;
3. attempt a filesystem escape through a symlink and a denied tool that is also explicitly allowed;
4. throw and return empty text from the compactor, then compare every source transcript byte;
5. discover an unauthorized matching tool and try to treat discovery as permission;
6. place a high-importance private memory outside the requesting actor's visibility and prove it never enters the ranker;
7. compare every statement in `book/ADVANCED_MECHANISMS.md` with the implementation and reject any sandbox, exactly-once, semantic, or production claim that exceeds the bytes.

If hosted CI is green and exact-head adversarial review accepts those contracts, the normal merge authority may decide PR #81. Release/versioning remains a separate decision because the public API is additive but the package version is intentionally unchanged in this implementation PR.
