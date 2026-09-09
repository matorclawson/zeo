---
design: always-on-book-expansion-20260909-v1
project: sovereign-agent
genre: design
created: 2026-09-09
status: OPEN
---

# A longer book that readers can genuinely build from

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** OPEN PROPOSAL

QUESTION: How should the existing sixteen-chapter always-on book expand so readers construct its essential runtime, complete the Telegram journey and understand the other promised integrations without hidden prerequisites?

APPROACHES:
- name: Keep sixteen chapters and deepen them in place
  evidence: All sixteen manuscripts, checkpoints and thirty-two core student units exist; the latest chapter improvements passed local and hosted gates. Database foundations, durable messaging and MCP/isolation are concentrated inside existing chapters.
  tradeoff: Preserves numbering and minimizes migration, but makes already dense chapters longer and leaves foundations competing with the applications they support.
- name: Expand to nineteen chapters by exposing three missing teaching units
  evidence: The memory chapter imports the database helper; messaging combines durable admission, cursor transactions, worker routing and delivery; isolation combines a complete MCP client with container enforcement. The measured inventory and source traces below identify these seams.
  tradeoff: Requires three additional chapter units, a cumulative learner package, revised notebook handoffs and coordinated edition migration. It gives each foundation a clear construction goal while reusing existing software and experiments.
- name: Expand beyond nineteen into a general agent-platform textbook
  evidence: HTTP transport, deployment, evaluation and delegation could each support further specialization, but the recorded scope authorizes a bounded teaching agent and excludes a general platform.
  tradeoff: Allows more specialization but delays the complete reader journey and risks introducing frameworks, channels and infrastructure that the current promise does not require.

NOT DECIDING HERE: No chapter count is silently changed by this proposal. No publisher submission, live Telegram messages, real purchase, service installation, new dependency, framework adoption or website deployment is authorized by the act of filing it. Existing implementation authorizations remain recorded separately. This proposal does not appoint new agents or revive paused platform work.

## Recommendation and the recovered history

**Recommend the nineteen-chapter option, with approximately 100,000–115,000 main-manuscript prose words as a planning envelope and a single cumulative reader-owned implementation.** The three additional teaching units are:

1. **Build durable state with SQLite**, before conversational memory.
2. **Build the durable work inbox and report outbox**, before Telegram and scheduling.
3. **Connect an external tool with MCP**, separated from container isolation.

The first two expose foundations currently reused through the finished runtime or crowded into an application chapter. The third separates two different concepts and execution environments currently taught together. These are teaching additions and a split, not three claims of missing runtime software.

**Historical finding:** the original September 7 ruling explicitly required a sixteen-chapter always-on sequence while preserving all thirteen older labs. The associated migration plan reorganized the old curriculum rather than merely appending three chapters. That expansion is already implemented. I did **not** recover an approved later nineteen-chapter outline or the names of three further chapters in the searched records. The nineteen-chapter outline above is therefore this recon's recommendation, not a fabricated recovered agreement. An optional request for the operator's remembered titles remains useful if another record exists. [Original scope ruling](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/docs/rulings/2026-09-07-always-on-teaching-scope.md), [original curriculum and migration proposal](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/docs/design/always-on-agent-recon-2026-09-07-v1.md).

Two other references to “three” must not be conflated with additional chapters: the later exercise rollout prioritized **existing Chapters 1, 3 and 9**, and the authoring-substrate proposal contained **three ZeoCore PRs**. The elders explicitly put the book's exercises ahead of that infrastructure. An earlier review of the sixteen-chapter sample also said further expansion was unnecessary for the defects it assessed; this recommendation has a different, explicit basis: making foundational construction visible across the whole learner journey. [Corrected exercise direction](../reviews/exercises-companion-elders-direction-2026-09-09-v4.md), [sequencing review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/603#issuecomment-5593185153), [earlier sample review](https://github.com/rodriveracom/org-zeroemployeeorg/issues/603#issuecomment-5578370611).

“Manning level” means a teaching and editorial standard. The old `docs/publisher/always-on-proposal-v1.md` is a historical internal artifact whose submission plan is no longer the operator's direction. Keep its history, annotate its supersession through a versioned successor and remove acquisition work from the active completion checklist. Do not contact a publisher. [Operator correction and its scope](../sow/always-on-book-recon/always-on-book-recon-SOW-53-teach-pydantic-slowly-and-strengthen.md).

## Recon ground and limits

The product source inspected is `46bf0c3a017ed708367842051a87cbb3dfddcea5`. Fresh `origin/main` is `c72a580c1645042f94a56fa7e143938438a71d20`, which merged PR 98; the two trees have **no content difference**. The inspected product head is one merge commit behind that named remote ref. Product files were not changed in this recon.

The org search began at `fc4677f9`; the recon charter is `a195df11`. Fresh org `origin/main` was `e53a15ba`, with merge-base `821025b3786d609c37d7042dd019daaf9acd61d5` and a measured four-ahead/ten-behind relation at the observation. Differences under `projects/sovereign-agent` were this session chain's recent filings and receipts, not an unseen alternate expansion plan. The precise expansion phrases were also searched directly on that remote tree. These are bounded absence findings, not a claim about every past private conversation.

The review covered the sixteen chapter structures and Python fences; their runtime imports; the original ruling, recon and migration plan; the always-on SOW/review chain; and fetched issue bodies/comments in **603, 207, 377, 374, 524, 595 and 656**. Issue 666 supplies the current course distribution. The product repository has issues disabled, so org issues are the relevant record. The prior ten-item cold-start survey was already complete; its tool returned `ALREADY_COLD_STARTED`, without running a new survey. This recon supplements it with fresh bytes and remote observations.

No model, Telegram, supplier, container or service experiment was executed in this turn. Existing receipts are historical evidence at their recorded source/environment; source tracing is distinguished from a new behavioral run. The just-completed product CI run verifies the inspected chapter changes and the default gates, not a live phone exchange. [Successful exact-head CI](https://github.com/profrodai/sovereign-agent/actions/runs/34400176648), [preceding delivery receipt](../sow/always-on-book-recon/always-on-book-recon-SOW-55-confirm-chapter-2-and-chapter.md).

The retained [recon evidence](../sow/always-on-book-recon/evidence/20260909-expansion-recon-v1.json) records the counting method, per-chapter measurements, source hashes and issue-snapshot digests. Measurement excludes fenced blocks from prose and counts fenced Python lines separately. It does not measure printed pages, comprehension or completeness.

| Current edition observation | Measured result | Interpretation |
| --- | --- | --- |
| Main chapters | 16, all `DRAFT` | Implemented manuscript inventory, not editorial acceptance |
| Prose outside fences | 65,401 words | Markdown text, tables and captions included; front matter, appendices and notebooks excluded |
| Fenced Python | 5,129 lines | Substantial code already exists; more prose alone is not the missing construction proof |
| Database wrapper definition in main Python fences | No `class Database` definition | The helper is explained as supplied infrastructure, but is not constructed in this edition's main sequence |
| Chapter 6 | 4,494 prose words and 501 Python lines | Durable work, identity, Telegram transport, transactions, routing and delivery share one chapter |
| Chapter 11 | 4,144 prose words and 437 Python lines | Protocol transport and OS containment share one chapter |
| Core practicals | 32 student units plus 32 worked counterparts | Two ninety-minute units per chapter; existing releases stay preserved |

The import observation is a warning about what to inspect, not an automatic accusation of hollow code. Chapter 4 constructs memory behavior and explains the wrapper; Chapter 6 prints admission and delivery logic; Chapter 11 prints its MCP client and runner. The problem is **what the reader is expected to understand and own before those mechanisms are assembled**. [Chapter 4, first database use and explanation](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/book/always_on/ch04_memory/README.md#build-a-preference-record-you-can-explain), [Chapter 6](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/book/always_on/ch06_messaging/README.md), [Chapter 11](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/book/always_on/ch11_isolation/README.md).

## Commitment ledger: what already exists and what remains

“Implemented” below means the source exists and its connection is identifiable. Recorded tests and live receipts have their own scope. None of these rows alone establishes human comprehension or readiness for unattended real purchasing.

| Commitment | Current source and teaching home | Evidence and remaining work |
| --- | --- | --- |
| Own the model/tool loop | `agent_loop.py`, `model_turn.py`; Chapters 1–3 | Reader construction and cold-start seams are tested. Explain and construct the bounded HTTP/deadline helper before the cumulative program depends on it; keep complete-assignment CLI providers an explicitly different abstraction. |
| Typed tools and deterministic arithmetic | `tool_dispatch.py`, store agent; Chapter 2 | Pydantic primer and executable examples are now merged. Preserve the distinction between valid arguments, correct business action and permission. |
| Durable state and audit history | `database.py:859`, `events.py`, `assistant_schema.py`; imported from Chapter 4 onward | The wrapper carries historical migrations. Build a minimal reader-owned store, transaction boundary and event append before memory; do not require copying every legacy governance table. |
| Memory, provenance and forgetting | `assistant_context.py`; Chapter 4 | Existing retrieval, correction, context revision and live construction receipts. Add first-use SQL/index/context-manager teaching and trace stored preference → selected context → actual model request. |
| Versioned local skills | `assistant_context.py`, TOML skill files; Chapter 5 | Existing candidate/activation/evaluation path. Teach TOML and content digests before use; guidance must not change authority. No marketplace required. |
| Telegram | `telegram_channel.py`; Chapter 6 | Complete intake-to-work-to-outbox source path and deterministic tests. Live dedicated-bot/handset acceptance remains unresolved in the inspected record. Complete it as a separate bounded field exercise. |
| Durable inbox/outbox and controls | `assistant_work.py`, schema 26, CLI/store worker | Existing transaction, quota, command-priority and report machinery. Give it its own foundation chapter, including the SQL triggers that create reports on terminal work updates. |
| Schedules and stock conditions | `assistant_work.tick`, stock condition scan; Chapter 7 | Existing durable due slots and stock episodes, including actual process evidence. Teach supported UTC interval/coalescing semantics explicitly. A general local-time cron/DST scheduler is not established. |
| Permission and spending | `assistant_orders.py`; Chapter 8 | Exact proposal digest, expiration/revocation, current authority and aggregate reservation tests. Expand the stepwise approval construction rather than begin with one large transactional method. |
| Ambiguous effects and receiving | `assistant_orders.py`, separate teaching supplier; Chapters 9/16 | Separate supplier ledger and lost-response recovery exist. Retain unknown outcomes and independently reconcile physical, incoming and spent quantities. No real supplier purchase is required. |
| Crash recovery and worker fencing | `assistant_work.claim/assert_current`; Chapter 10 | Real killed-worker evidence exists. Introduce basic ownership before phone work, then construct generations and recovery here; do not claim a fence can recall a request already accepted remotely. |
| MCP | `mcp_client.py`, store extra tools; current Chapter 11 | A narrow stdio client and real optional ZeoCore interoperability receipt exist. Promote protocol construction to a separate chapter; pin supported version and refuse unsupported features. |
| Container isolation | `sandbox_tool.py`; current Chapter 11 | Actual contained-tool and host-death receipts exist for specified environments. Separate application permission, MCP trust and OS enforcement; unsupported hosts must refuse honestly. |
| Evaluation | Store evaluator and Chapter 12 | Full-loop checks plus the new 84-attempt language diagnostic exist. Preserve failures, explanation-review limits, strong baselines, fresh-case discipline and measured user-effort work still owed. |
| Controlled improvement | Store improvement and Chapter 13 | Versioned candidate evaluation, explicit activation and rollback are implemented. This is not model-weight training or permission to self-modify unchecked. |
| Bounded delegation | Store delegation and Chapter 14 | Separate process and local-model construction receipts exist. Keep one-agent/plain-function comparisons, deadlines, cancellation, independent claims and budget ownership. |
| Service operation | `assistant_cli.py`, `assistant_service.py`; Chapters 7/15 | Foreground and explicit Linux-supervised operation exist. Teach the service loop and shutdown before installing it; re-prove final-release operation on the supported host. |
| Backup, restore and upgrades | `assistant_service.py`, supplier account recovery; Chapter 15 | Actual isolated Linux maintenance receipts exist. Preserve post-snapshot external effects, invalidate obsolete authority and refuse unsafe schema rollback. Current host state was not revalidated this turn. |
| Integrated day | `checkpoints/ch16.py` and integrated-day receipt | Real supplier/worker processes with fixture model/Telegram; exactly two authored supplier orders totaling 2,600 pence in the recorded experiment. This is not live handset evidence or a long-running uptime observation. |
| Self-contained teaching integrations | Scope ruling and `docs/non-goals.md` | Telegram, MCP, skills, explicit service and optional containment belong in this distribution. ZeoCore remains optional; no new framework is required to author the proposed chapters. |
| Authoring automation | Corrected exercise direction and issue 639 | ZeoCore substrate delivery is recorded; ZeoTutorial adoption was held on classroom and actual release-cost evidence. Do not put its revival ahead of the book. Recheck that separate product before any future adoption. |
| Source, website and downloads | Source manifests, Prof Rod projection, issue 666 | Keep one authoritative manuscript and exact source pins. A coherent nineteen-chapter edition requires manifest, navigation, exercise and website migration together; a working GitHub link is not proof of a deployed site update. |
| Editorial quality | Chapter explanations, exercises, human reading | Gates passed; classroom timing and learning outcomes remain unobserved. Quality equivalence to a named author is not a computable status field. |

The [original architecture plan](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/docs/design/always-on-agent-recon-2026-09-07-v1.md#runtime-architecture-and-the-zeocore-boundary) and [teaching scope/non-goals](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/docs/non-goals.md) are the authority for this inventory. The [Zeocore interoperability receipt](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/docs/evidence/always-on/zeocore-interop-v1.json) proves only the pinned word-count seam, not a current broad integration catalogue. [Linux maintenance evidence](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/docs/evidence/always-on/linux-maintenance-v1.json), [container evidence](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/docs/evidence/always-on/ch11-container-checkpoint-v1.json), [integrated-day evidence](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/docs/evidence/always-on/ch16-integrated-day-v1.json).

## Telegram: close the complete reader journey

The integration is already wired. The actual path is:

```text
assistant_cli.handle / serve
  → telegram_channel.poll / _poll_owned
  → _enqueue + cursor update in one immediate transaction
  → assistant_work.claim
  → store.assistant.run_once
  → authenticated control command OR context + typed tools + run_loop
  → assistant_work.finish
  → schema-26 report trigger inserts assistant_reports in the same transaction
  → telegram_channel.deliver_one
  → sendMessage receipt, or explicit UNKNOWN
```

Concrete anchors are `assistant_cli.py:335–366`, `telegram_channel.py:56–145`, `store/assistant.py:92–145, 228–282`, `assistant_work.py:387–408` and `assistant_schema.py:146–180`. This matters because looking only for a Python outbox insertion would miss the trigger: the report is not a hardcoded empty result, nor is it inserted directly by `finish`. [Service wiring](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/src/sovereign_agent/assistant_cli.py#L335), [intake and delivery](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/src/sovereign_agent/telegram_channel.py#L56), [atomic report trigger](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/src/sovereign_agent/assistant_schema.py#L146).

The deterministic tests cover executable work plus cursor commitment, bad-batch rollback, uncertain sends without blind repetition, account namespacing, competing pollers, token-safe errors and restart/outbox behavior. `tests/test_phone_checkpoint.py` substitutes a bot: its live-entrypoint name does not make it a real Telegram session. [Boundary tests](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/tests/test_assistant_boundaries.py#L115), [phone checkpoint test](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/tests/test_phone_checkpoint.py#L13).

The unfinished reader journey needs an explicit recipe: create a dedicated bot, introduce bot token versus bot account versus numeric operator/chat identity, configure the local environment without printing credentials, prove identity, make a harmless request, receive the answer on the handset, restart, receive a scheduled report and exercise permission controls against the simulated supplier. Teach every command and expected observation; do not assume prior Telegram bot experience. The [official bot tutorial](https://core.telegram.org/bots/tutorial) is supporting reference, not a replacement for our Python walkthrough.

The [Bot API](https://core.telegram.org/bots/api#getupdates) documents mutually exclusive polling/webhooks, a maximum 24-hour upstream update-retention window, and acknowledgment through a higher offset. Our local durability begins after admission; it cannot recover an update Telegram has already discarded. The API also supplies `retry_after` on flood-control errors and caps ordinary message text at 4,096 characters. Explain those limits and keep plain-text output in scope. Do not add webhooks, rich messages or groups merely because the API supports them.

**Concrete implementation follow-up:** the current `Telegram.call` collapses non-200/API failures into a sanitized `OSError`; it does not expose a structured retry delay. The service uses generic bounded backoff. Before claiming rate-limit-aware operation, add typed, credential-safe transient/refusal/ambiguous outcomes and tests honoring `retry_after`. Preserve UNKNOWN for a send whose effect cannot be established; do not turn a timeout into permission to resend. This is a source-level gap and proposed repair, not a newly executed failure reproduction. Scope and malformed/absurd delay bounds must be specified before implementation.

| Acceptance case | Required observable evidence |
| --- | --- |
| Dedicated bot setup | Documented operator review of numeric identity; credential remains outside outputs and notebook artifacts |
| Harmless phone request | One admitted work identity; actual model/tool or clearly labeled offline worker result; matching Telegram receipt; human observes the handset message |
| Wrong sender/chat and duplicate input | Rejected or duplicate disposition; no unauthorized model/tool call; no second work item; local adversarial fixtures suffice for hostile identities |
| Restart after intake and before delivery | Persistent work/report identities survive; already confirmed output is not resent |
| Unknown outbound outcome | UNKNOWN remains inspectable; no automatic duplicate send; operator receives a documented recovery path |
| Rate limiting | Fake API response controls retry timing; bounded parser rejects malformed delay; no credential-bearing error text |
| Scheduled phone brief | One due occurrence enters the same queue and reaches the configured chat; idle periods invoke no model |
| Approval/revoke/cancel | Exact current authority verified against a controlled supplier; uncertain ordinary work does not starve authenticated controls |
| Field closeout | Sanitized source/config/version receipt plus actual handset observation; account access and its test-message authorization are explicit |

Earlier handovers record a pending credential/readiness request. This recon neither reads that file nor treats it as authorization to send. The future field exercise needs the dedicated account and explicit test-message consent, then operator eyes for handset acceptance. Independent chapter and offline work can proceed without either. [Recorded boundary](../sow/always-on-book-recon/always-on-book-recon-SOW-24-review-package-and-remaining-acceptance.md).

## Proposed nineteen-chapter sequence

Numbers below are proposed display order. Existing lesson identities and reader URLs must be migrated explicitly, not overwritten by a search-and-replace.

| New | Chapter and concrete outcome | Current material | Unit A / Unit B, 90 minutes each |
| --- | --- | --- | --- |
| 1 | Make the first model call for Lucy | Current 1 | Construct a measured request / distinguish prompts, roles and enforced policy |
| 2 | Give the agent reliable shop tools | Current 2 | Build Pydantic interfaces and handlers / break, repair and transfer tool rules |
| 3 | Build the model and tool loop | Current 3, expanded transport construction | Build the observation round-trip / stop malformed, repeated and over-budget work |
| **4** | **Build durable state with SQLite** | **New foundation** | Build connection/schema/transaction/event storage / crash, rollback, reopen and migrate |
| 5 | Remember across conversations | Current 4 | Build explicit preferences and context selection / correct, forget and reject resurfacing history |
| 6 | Reuse a tested opening procedure | Current 5 | Load and version local skills / validate candidate activation without widening authority |
| **7** | **Build a durable work inbox and report outbox** | **New foundation; extracts mechanisms from current 6/7/10** | Build admission, identities, state and terminal reports / replay, crash and separate unknown delivery |
| 8 | Talk to the agent from Telegram | Current 6, focused | Build and authenticate the adapter / reconnect, control access and verify delivery semantics |
| 9 | Wake for schedules and stock events | Current 7 | Build due-slot and episode admission / coalesce missed runs and prove idle silence |
| 10 | Ask permission before spending | Current 8 | Build proposal → reservation → grant transitions / expire, revoke and defeat concurrent overspend |
| 11 | Survive the ambiguous supplier order | Current 9 | Persist intent and discover independent receipts / reproduce lost replies and refuse blind repeat |
| 12 | Recover work after a process crash | Current 10 | Build worker generations and takeover / kill a worker and reject stale writes/results |
| **13** | **Connect an external tool with MCP** | **Split from current 11** | Build framed JSON-RPC initialization/discovery/call / reject wrong IDs, oversized frames and unauthorized tools |
| 14 | Isolate tools and untrusted content | Current 11, containment-focused | Distinguish application policy from host enforcement / test configured filesystem, network and cleanup boundaries |
| 15 | Measure whether the agent helps | Current 12, including merged improvements | Build independent graders and baselines / expose blind spots, preserve failures and evaluate transfer |
| 16 | Improve behavior with evaluated changes | Current 13 | Build candidate → evaluation → activation / reject poisoned changes and roll back |
| 17 | Delegate one bounded task | Current 14 | Build a minimal handoff / test deadline, cancellation, duplicate result and whether delegation earns its cost |
| 18 | Deploy, observe and maintain the agent | Current 15 | Build the service/health/backup contract / restore against independent effects and reject incompatible rollback |
| 19 | Lucy leaves the shop for a day | Current 16, expanded acceptance | Assemble the learner's complete system / run adversarial day, reconcile evidence and explain unproved claims |

Retain four parts: useful construction (1–4), continuity and initiative (5–9), permission and external boundaries (10–14), and evaluation/operation (15–19). Keep a short Python/environment primer before Chapter 1 and first-use sidebars for `dataclass`, `Protocol`, context managers, JSON, hashing, TOML, subprocesses and signals. Pydantic stays in Chapter 2 at the slower pace already implemented. A primer does not excuse unexplained helpers at their first real use.

### New Chapter 4: durable state

The reader begins with `sqlite3.connect`, inserts one stock row, closes the connection and reopens it. Explain rows, keys, constraints, parameterized statements and committed versus uncommitted work before presenting a wrapper. Then build a small connection owner, a transaction context manager, a schema-version record and an append-only event operation. Show the multi-write failure before the repair.

The reader-owned output is a minimal `StateStore` and chapter-owned schema migrations used by later lessons. Do not paste all historical production migrations into the first example. Map necessary differences to the reference runtime separately. A banked constructor must not secretly import the finished repository database.

Required transfer: duplicate identities, an empty database, two connections, an exception between writes, attempted event replacement and an unknown schema version. Expected outcomes are independently authored. A checker must reject a wrapper that suppresses exceptions or commits half a transition. Python's [SQLite documentation](https://docs.python.org/3.14/library/sqlite3.html) is the reference for the taught driver; explicitly choose and explain transaction control instead of inheriting a version-dependent default by accident.

### New Chapter 7: durable work and reports

Begin with a Python list and show why a second process cannot resume it. Replace it with one durable work record keyed by source identity. Teach session identity, exact duplicate versus conflicting duplicate, pending/working/terminal states, admission bounds and one basic ownership claim. Derive the report outbox from the counterexample “work finished, process died before sending.” Explain atomic transaction boundaries before introducing any SQL trigger.

The reader owns admission and completion, and both terminal state and report creation must use their implementation. The Telegram adapter and scheduler extend that queue. Chapter 12 later adds leases/generations and takeover; early chapters must label the single-worker assumption rather than borrow the later recovery behavior invisibly.

Required transfer: no work, duplicate requests, same identity with different content, rejected intake, two reports for different terminal generations, crash before commit, crash after commit and uncertain send. “Success means one expected report row” is insufficient if the learner never wired their completion method; an intentionally broken completion must fail the integrated check.

### New Chapter 13: MCP independently of containment

Begin with a JSON request and response, explain request IDs and JSON-RPC, then exchange one newline-framed message with a controlled child process. Add initialization, supported protocol version, tool discovery and one allowed invocation in steps. Explain stdout versus stderr, buffering, deadlines, process cleanup and why advertised tools are not permissions. The candidate must reject malformed and mismatched replies before any result reaches the model.

Keep the current bounded stdio scope and explicitly pinned `2025-06-18` protocol until a separately tested change is chosen. The [pinned transport specification](https://modelcontextprotocol.io/specification/2025-06-18/basic/transports) distinguishes stdio from Streamable HTTP; teaching stdio is not a claim to implement the whole protocol. A controlled local server requires no new runtime SDK. The existing ZeoCore word-count example remains an optional adapter-substitution comparison, with its historical version receipt made clear.

The next chapter addresses executing generated/untrusted code in a configured container. MCP itself does not sandbox its child executable; do not let separating the chapters remove that warning at the protocol boundary.

## What “from scratch” must mean mechanically

Use a single cumulative **learner package** with chapter-sized increments. The finished `sovereign_agent` and `reference_organizations` implementations are comparison material; they cannot silently execute the learner's core path. Keep adapters, tests and fixtures visibly separate from the code the learner is expected to build.

For every chapter, publish an ownership manifest: previous learner definitions consumed, new definitions constructed, standard-library/third-party infrastructure used, and supplied test-only fixtures. Show a data trace from user input to persisted result through the learner's actual functions. A starter string patched into a large supplied runtime can be a useful repair exercise, but it is not by itself proof that the reader built the system.

The build gate should start from an empty learner root with Python and declared dependencies, follow the printed save/import instructions, and run the cumulative acceptance. Refuse accidental imports of the finished reference package. Mutate or remove one essential learner function per chapter and require the relevant behavioral test to fail. Keep small reference comparisons behind an explicit boundary after the student's implementation has passed its independent expectations.

Do not call a long listing self-contained solely because all its bytes are downloadable. Every new concept gets a concrete question, the smallest working example, predicted output, one failure, explanation, repair, then integration. The larger transactional approval, queue, evaluation and restore functions need the same treatment as the new chapters. This is work across the existing sixteen chapters as well as the three additions.

## Notebook, manuscript and length contract

The proposed core contains **38 student notebooks, 38 worked instructor counterparts, 76 matching Markdown files and 19 teaching guides**. Every student notebook plans ninety minutes of dedicated work: **57 core practical hours**, up from 48. Unit A constructs and connects; Unit B diagnoses, repairs and transfers. A learner may start Unit B from a clearly labeled supplied reference, or select their verified Unit A artifact; neither path may silently substitute a different implementation.

Each unit needs specific observable goals, prerequisite checks, first-use library/concept introductions, a worked example, predictions, learner implementation, progressive hints, counterexamples, a changed-constraint task, retrieval questions and a saved result. Instructor-only additional cases must be excluded from the student archive. Published cases become regression/development material once they guide a repair; do not keep describing them as unseen holdouts.

Add three optional **ninety-minute field guides with notebook evidence worksheets** for real Telegram, configured container enforcement and Linux lifecycle/maintenance. These are separate from the 38 core notebooks; doing all three makes 61.5 planned practical hours. Their environment prerequisites and simulated alternatives must be explicit. No unavailable credential or container engine may strand the core classroom exercise. Field success requires the real environment's observation, not the alternate fixture's green output.

Plan **100,000–115,000 main prose words**, a net 34,599–49,599 over the measured current count. Allocate roughly 15,000–21,000 to the new standalone foundations and 20,000–29,000 to expanded explanations, transitions and worked examples elsewhere, adjusting to avoid counting relocated text twice. These are drafting allowances, not minimum-padding targets. Preserve useful existing code rather than rewriting it to meet a line quota.

Do not promise a page count from word count. Typeset the SQLite chapter, the Telegram chapter and the ambiguous-order chapter first; measure code wrapping, figures, exercise/answer separation and legibility, then derive the full extent. Gate word/line inventory only to expose drift; use reader trials and editorial review to decide whether the teaching is adequate.

## Edition and distribution migration

The old thirteen-chapter book, current sixteen-chapter edition and already distributed notebook archives must remain identifiable. Introduce an explicit nineteen-chapter edition manifest and a mapping of stable lesson IDs to new display order. Preserve the current sixteen-chapter edition as a frozen cohort reference. Existing numbered URLs retain their original meaning or redirect through an explicit edition-aware map; they must not silently begin serving a different topic.

Create versioned successors to the current validators/builders rather than editing published scripts under their old names. The current `verify_always_on_v1.py`, `verify_publication_v2.py` and `package_practical_course_v1.py` encode the sixteen-chapter shape. The successor must validate the exact expected lesson IDs, prerequisites, checkpoints and unit coverage, not merely accept any larger count. Keep the old edition's gates and archives valid. [Current construction gate](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/scripts/verify_always_on_v1.py#L24), [publication gate](https://github.com/profrodai/sovereign-agent/blob/46bf0c3a017ed708367842051a87cbb3dfddcea5/scripts/verify_publication_v2.py#L20).

**Fresh site finding:** site `origin/main` at `e244fe588e2d32553a5ba448342f4300a4c8bf1a` still stamps Chapters 2 and 12 with source `3ffe4350ff7330bac43d259874789c3b5bf94dea`. PR 76 is merged. Those generated files therefore predate the newly merged Chapter 2/12 changes and the complete-course release. This is a current repository-projection gap, not a fresh claim about what a deployed browser serves. Add a source re-sync packet before the larger expansion so today's readers can reach the already improved material. The source-pinned links in issue 666 work independently. [Site Chapter 2 source stamp](https://github.com/rodriveracom/profrod-site/blob/e244fe588e2d32553a5ba448342f4300a4c8bf1a/content/book/ch02-shop-tools/README.md#L7), [site Chapter 12 source stamp](https://github.com/rodriveracom/profrod-site/blob/e244fe588e2d32553a5ba448342f4300a4c8bf1a/content/book/ch12-evaluation/README.md#L7).

Synchronize source front matter, part openers, all cross-references, checkpoint names, lab manifests, download labels, course packs and Prof Rod navigation from the same frozen source. Verify the rendered chapter body as well as metadata, old links, downloadable bytes and both screen widths. Record the deployed source pin separately from the merged source and generated site pin. Issue 666 should lead with the selected current edition while keeping earlier classroom packs in a historical section.

## Execution packets and acceptance

| Order | Packet | Exit condition |
| --- | --- | --- |
| 0 | Re-sync the currently improved sixteen-chapter source to Prof Rod | Current source and course links project from one exact commit; rendered and download checks pass; deployed source identity recorded |
| 1 | Freeze the nineteen-chapter design and edition map | Selected outline, explicit learner ownership, prerequisites, scope/exclusions and old/new lesson mapping are reviewable |
| 2 | Build the new SQLite chapter and cumulative handoff | Empty-root construction passes; poisoned transaction/exception/schema implementations fail; two ninety-minute units and worked answers execute |
| 3 | Build durable work, then refocus Telegram and scheduling | The learner's queue/outbox is used by both adapters; independent crash/dedup/control tests pass; no late chapter implementation is silently imported |
| 4 | Separate MCP and containment; expand dense mechanisms | Protocol and host claims have different evidence; approval/restore/delegation prerequisites are explained before full implementations |
| 5 | Complete all nineteen chapter/unit pairs and edition tooling | 38+38 notebooks, parity, independent kernels, reruns, handoffs, additional instructor cases and archives pass; all chapter save instructions reproduce |
| 6 | Prove the phone, host and complete day on the frozen candidate | Dedicated Telegram exchange and handset observation; specified container/host proofs; final learner package reconciles the independent supplier ledger |
| 7 | Reader/print review and source-to-site release | Misconceptions and completion times recorded; findings repaired; exact-source rendered/download checks pass; human readability verdict retained |

A planning allowance is **24–40 authoring/review person-days**, not an AI runtime estimate or a promised calendar deadline: 2–3 for contracts/edition mapping, 5–8 for state, 5–8 for work/Telegram, 3–5 for MCP/isolation, 5–9 for the remaining construction and notebook revisions, and 4–7 for integrated field/editorial/release work. Some activities can overlap after interfaces are fixed. Re-estimate after the first new chapter and its two units; include observed author minutes and learner friction, which previous handovers lacked. No cut in acceptance is implied if the estimate grows.

**Acceptance works backward from the title:** a Python-capable reader can build the cumulative program without a finished agent runtime doing the essential work; the same program receives an authenticated phone request, retains appropriate memory, wakes for work without idle model calls, uses bounded tools, respects exact permission, recovers from process and external-effect uncertainty, and yields a report whose facts reconcile independently. Each clause needs the corresponding code, executed evidence and—where the reader/phone/render is the subject—human observation. Nineteen headings and a green notebook count do not establish that result.

## Decisions ready for review

The actionable recommendation is nineteen chapters, the three teaching additions named above, one cumulative learner package, 38 core ninety-minute student units and a staged Telegram/host acceptance path. The expanded word budget buys explanations and construction, not feature proliferation. The runtime already contains most integrations; the work is chiefly pedagogical restructuring, a few explicitly identified operational repairs, stronger learner-ownership checks and the remaining real-world evidence.

If the operator recovers different names for the remembered three chapters, append a revision that maps those names against this evidence before changing the book. The present proposal is complete enough to accept, amend or turn into implementation packets; it does not pretend that its recommendation was previously approved.
