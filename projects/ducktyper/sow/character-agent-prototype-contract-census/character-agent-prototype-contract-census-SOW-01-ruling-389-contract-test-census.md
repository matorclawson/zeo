---
sow: character-agent-prototype-contract-census
rev: a
n: 1
schema_rev: 17
incarnation: 51c150a7
predecessor: none
corpus: zeroemployeeorg
created: 2026-08-27
updated: 2026-08-27
requested_by: "ruling/RULING-389-ducktyper-character-agents-disposition.md"
status: FINDING
lifecycle: RECON
project: ducktyper
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-r389-character-agent-census-20260827
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-r389-character-agent-census-20260827
branch: stream/r389-character-agent-census-20260827
last_host: matormini-01.local
last_head_sow_repo: 743465de52da817e45fc3ab7656029f7fe2dd73a
last_head_work_repo: 5233dfd40ef01a356fdbb8092967098b18714e6c
issue_first: true
ledger:
  - claim: r389-character-agent-prototype-contract-test-census-recorded
    state: FINDING
    commit: self
    check: "rg --files packages/sa-agents services/character-agents apps/studio-web packages/screenwriter; rg -n '@sa/sa-agents|character-agents|WritersRoomWatcher|signOff|max_rounds' packages apps services -> cited source matrix below; no tracked-file changes in DuckTyper worktree"
    gate: "read-only source census"
---

# SOW-01 — RULING-389 character-agent prototype contract and test census

**Created:** 2026-08-27 · **Last-updated:** 2026-08-27 · **Status:** FINDING

## Purpose and boundary

RULING-389 requires a factual harvest census before a TypeScript screenwriter replacement can be built. This record reads `ducktyper@5233dfd40ef01a356fdbb8092967098b18714e6c`; it creates no caller, daemon, filesystem protocol, screenwriter production code, or render change. The ruling is present in this isolated report worktree at `ruling/RULING-389-ducktyper-character-agents-disposition.md:1`.

The replacement boundary remains the ruling's: `@sa/screenwriter` is the public brief-to-frozen-story application boundary; any bounded room is internal to it and uses `@sa/llm` plus `@sa/run-contract`. This census neither adds an `@sa/sa-agents` compatibility facade nor reclassifies the old system as production-ready.

## A. Exact legacy surface matrix

| Surface | Grounded behavior / export | Existing test evidence | R389 disposition |
| --- | --- | --- | --- |
| `@sa/sa-agents` barrel | `packages/sa-agents/src/index.ts:10-12` exports `bridge-protocol`, `escalation-handler`, and `ts-bridge-client`. | **0 test files** under `packages/sa-agents`; `package.json:13` runs `vitest run --passWithNoTests`. | Retire package after replacement proof; `passWithNoTests` is prohibited by R389 retirement evidence. |
| TS/Python bridge protocol | `bridge-protocol.ts:22-76` defines `Objection`, `ReviewRequest`, `ReviewResponse`, including `signOff: boolean`; `:128-146` fixes `inbox/req-*` and `outbox/res-*` filenames. | Python bridge tests validate old cross-language JSON shapes at `services/character-agents/shared/tests/test_bridge_protocol.py:73-191`. | Retire schema and filename protocol. Replace semantic portions only through versioned TypeScript room contracts; no filesystem compatibility layer. |
| TS bridge client | `ts-bridge-client.ts:61-96` writes requests then awaits outbox responses; its module comment `:3-15` specifies file writes, chokidar, and polling fallback. | No `@sa/sa-agents` tests. | Retire entirely. Replacement tests must exercise the internal bounded room without a file inbox/outbox or watcher. |
| Escalation handler | `escalation-handler.ts:104-145` moves a draft, deletes it, or emits a fresh episode request; public decision union at `:30-33`. | No `@sa/sa-agents` tests. | Retire public bridge behavior. Operator acceptance belongs at ProductionRun, not a bridge-side mutator. |
| Python reviewer | `objection_engine.py:94-167` persists a review session, calls an LLM, catches errors, and derives `sign_off` solely from zero objections at `:144-166`. | 62 Python test functions across 4 files, but none names `CharacterReviewer`. | Harvest participation and bounded authority only; retire silent error-to-empty-objection/signoff. Provider failure and invalid output must typed-abstain. |
| Python memory / relationships | `bible_loader.py:101-170` curates canonical, recent, tag-relevant memory; `:207-250` injects bible, relationships, memory into a prompt. | `test_bible_loader.py:130-266` covers curation and prompt inclusion. | Harvest semantic inputs into immutable, hash-addressed typed snapshots with visibility; retire Python loading as application protocol. |
| Python objection / revision policy | `revision_engine.py:57-122` chooses one highest-severity proposal and makes the rest annotations; malformed target leaves text unchanged at `:125-138`. | `test_revision_engine.py:71-200` covers severity ordering and expects unknown-moment objections silently dropped at `:189-197`. | Retire first-objection-wins, annotation-only, and silent-drop behavior. Every objection needs terminal disposition; unchanged edit cannot be addressed. |
| Python convergence | `convergence.py:34-38` carries `max_rounds`; `:81-109` accepts permitted notables, including forced convergence at cap; `:111-124` escalates on stall. | `test_convergence.py:57-179` asserts max-round escalation and forced convergence. | Harvest bounded-round/stall observations only. R389 rejects forced caps: budget/time exhaustion becomes typed abstention and unresolved notable cannot coexist acceptance. |
| Python orchestrator | `orchestrate_episode.py:156-189` writes/polls bridge files; `:228-258` has a synthetic revision limit and proceeds after character timeout; `:243` passes empty memory. | No end-to-end orchestrator test file. | Retire process orchestration and timeout-without-participation. Replacement records participation, non-participation, abstention as receipt facts. |
| Studio watcher / caller | `apps/studio-web/src/server/server.ts:68-83` constructs/starts `WritersRoomWatcher`. It reads and chokidar-watches bridge trees at `writers-room.ts:57-76`; `:223-300` reimplements the decision protocol and writes an orchestrator inbox file. `apps/studio-web/package.json:49` declares `@sa/sa-agents`, yet runtime direct-import census returns 0 imports. | **0 Studio test files** reference `WritersRoomWatcher`, `writers-room`, or `NegotiationSession`. | Retire watcher and APIs only after a common CLI/Studio service replacement is proven; do not create a Studio-only orchestrator. |
| CLI process operators | `packages/cli/src/commands/ops.ts:103-141` exposes `character-agents-up`, `-down`, `-status`; `packages/cli/src/ops/character-agents/*.sh` starts/stops/statuses Python processes. | This census found no behavior tests for these commands. | Retire with Python services after final caller trace is zero. |

## B. Harvest mapping: semantics to replacement test or retirement reason

| Legacy observation | Replacement target / test obligation | Retirement reason if no target |
| --- | --- | --- |
| One reviewer is scoped to one character and may inspect bible, relationship, memory, draft (`objection_engine.py:14-24`, `bible_loader.py:207-250`). | `ParticipationPlanV1` validates eligible characters and permissions; test rejects an out-of-scope objection and records non-participation. | Process/session directory is not a public contract. |
| Curated memory prioritizes canonical, recent, then tags (`bible_loader.py:141-170`). | Typed memory/relationship snapshot tests verify stable hashes, visibility, receipt identity, and one post-operator-accepted-ProductionRun write. | Mutable filesystem reader has no immutable provenance. |
| Objections contain moment, source line, type, bible section, proposal, severity (`bridge-protocol.ts:36-46`). | `RoomObjectionV1` rejects malformed/unknown identifiers; each objection occurs exactly once in a `RevisionDecisionV1` terminal disposition. | TS/Python mirror is not valuable as a two-language bridge. |
| Acceptance is `signOff: boolean` when count is zero (`bridge-protocol.ts:68-76`, `objection_engine.py:155-163`). | `RoomOutcomeV1` proves accepted candidate **or typed abstention**, never Boolean signoff; invalid/missing provider output abstains. | Boolean hides uncertainty and cannot enforce acceptance blockers. |
| Revision selects one objection and annotates the rest (`revision_engine.py:89-113`). | Multi-objection test requires every ID and terminal disposition; byte-identical candidate cannot count as addressed. | First-objection-wins loses semantic objections. |
| Convergence permits notables and force-converges at cap (`convergence.py:81-109`). | Budget/time/stall tests yield typed abstention, no forced round cap, no accepted candidate with unresolved notable/blocker. | Old decision contradicts R389. |
| Timeout is logged then ignored (`orchestrate_episode.py:251-258`). | Receipt records non-response as non-participation/typed abstention under policy, never silent approval. | File polling cannot establish semantic receipt. |
| Studio visualizes and mutates old disk protocol (`writers-room.ts:5-16`, `:223-300`). | One common CLI/Studio service test drives the same typed request/outcome; final caller trace has zero production dependencies on legacy package/service/watcher. | UI mirror preserves retired architecture. |

## C. Current replacement surface and exact gaps

`@sa/screenwriter` exports deterministic catalog, selection, framing, compile, and checks, but no character-room API (`packages/screenwriter/src/index.ts:9-40`). Its `ScreenplayIR` is structural/cited and deliberately contains no authored prose (`packages/screenwriter/src/types.ts:3-9`). Five focused test files exist (`catalog`, `checks`, `citation-gate`, `compile`, `fixture-showcase`); none tests participation, snapshots, objections, revision dispositions, receipts, abstention, or ProductionRun memory commit.

The next implementation SOW must add **new** screenwriter-boundary tests, not repurpose Python tests as replacement proof or install an adapter:

1. invalid `ParticipationPlanV1`, `RoomProposalV1`, `RoomObjectionV1`, and `RevisionDecisionV1` are rejected;
2. a multi-character brief yields frozen `StoryPackage` across the common CLI/Studio service;
3. unresolved notable/blocker prevents acceptance; invalid provider output, missing provider, exhausted budget, and stall typed-abstain;
4. every objection gets one terminal disposition and unchanged content is never addressed;
5. snapshot hashes/visibility are in the receipt; memory persists once only after operator-accepted ProductionRun;
6. exact head runs `make verify` and caller trace reports zero production dependencies on `@sa/sa-agents`, `services/character-agents`, `WritersRoomWatcher`;
7. retirement has explicit archive/disposition receipt, never deletion by implication.

## D. Blocking facts and handoff

- `@sa/sa-agents` has no tests and declares `vitest run --passWithNoTests` (`packages/sa-agents/package.json:7-14`); it cannot satisfy R389 proof.
- Studio has a declared dependency and live filesystem watcher despite zero direct imports; removal requires runtime/API caller trace, not dependency-text deletion.
- Python coverage is uneven: bridge/bible/convergence/revision tests exist, but no reviewer or end-to-end orchestrator test; they are historical evidence, not replacement proof.
- No replacement implementation, runtime-geometry work, media render, or branch push occurred here.

**Next owner:** a R389 implementation stream after R383/R384 sequencing gates. It must cite this census and R389, define versioned TypeScript contracts and a shared CLI/Studio caller boundary, then prove the listed tests before retiring production artifacts.
