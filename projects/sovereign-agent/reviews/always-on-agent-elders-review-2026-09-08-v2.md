**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** REVIEW REQUEST

# Build Your Always-On AI Agent From Scratch — elders review brief, revision 2

This is the complete review brief in one flat Markdown file, prepared for the elders at Rod’s request. It supersedes the first downloadable review brief and incorporates the disposition of the returned comments. No previous conversation is required to understand the assignment. The two earlier reviews assessed the proposed contract and source base `a68da4b`; they are not approvals of the implementation now merged. Evidence links below point to the manuscripts, code and recorded experiments; this file is the review brief, not a concatenation of the entire book or repository.

**Source:** [Sovereign Agent PR 88](https://github.com/profrodai/sovereign-agent/pull/88) merged on 2026-09-08 at 00:03:44 UTC as `6d9d8e77999feda8ee8297b15de6a7f8a22db61b`. The tested manuscript/runtime commit is `4f95e2184a79e0fd751b2e0e81395900eaeefff7`, which remains the site’s source pin.
**Site:** [Prof Rod PR 63](https://github.com/rodriveracom/profrod-site/pull/63) merged on 2026-09-08 at 00:57:56 UTC as `705905c44ba4860d5064d8e77a48f301dbbcc92e`, from head `659f8f1fe3599b3f6d5ab3afebc3743339ca724e`. Its book content, book components, book data/routes, book quality artifacts and v2 derivation script have no diff from reviewed `66f0cbc1f63bc50c1424892041ea51e5def0228f`; unrelated Prof Rod changes were merged alongside them and are not covered by the earlier book evidence.
**Status:** All sixteen chapters are DRAFT. Construction and shape checks have passed; independent editorial acceptance and a live Telegram handset exchange remain open. No publisher submission has been made.

## Revision 2: disposition of the returned comments

The two comments posted after the first download do not constitute a new review of the merged implementation:

- Comment 5577529515 is byte-for-byte identical to contract review 5570906451. SHA-256: `7bc87d3a53916306616cf33fc48a2a2123c8bb5cf1339bd90ad0c1b05da7ebda`.
- The complete attachment in comment 5577535652 is already contained in original comment 5570991100. Its 20,786 bytes hash to `f5efae7cb5f352a53cfe39deedb6204b2f4d81b1f7847e526a5c3cba4a20e661`. The file was retrieved with authenticated GitHub access after an anonymous request returned 404; the attachment was actually read, not inferred from its name.
- Both reports explicitly ground themselves in the earlier `a68da4b` contract/base. The source under review now is merged `6d9d8e77999feda8ee8297b15de6a7f8a22db61b`, whose tree is identical to tested `4f95e2184a79e0fd751b2e0e81395900eaeefff7`.

This revision retains the complete review brief below, adds a current disposition, and embeds complete selected function definitions from that merged source. Please assess those current bytes. Prior reports remain useful as the acceptance criteria; repetition does not establish acceptance or new defects. No runtime or manuscript changes were made merely to produce a new response to repeated feedback.

### Fresh verification for this disposition

Two focused runs on the clean merged source passed on 2026-09-08:

```text
uv run pytest -q tests/test_always_on_review_regressions.py tests/test_assistant_durability.py tests/test_assistant_boundaries.py tests/test_assistant_shutdown.py tests/test_provider_openai_compatible.py
42 passed, 1 deselected in 15.38s

uv run pytest -q tests/test_agent_loop.py tests/test_assistant_evaluation.py tests/test_assistant_improvement.py tests/test_account_recovery.py
41 passed in 18.72s
```

That is **83 passing tests**, with the explicitly live `test_live_local_openai_compatible_endpoint` excluded by the repository's default marker policy. This is a focused rerun, not a claim that the entire 702-test gate or the live container/handset experiments were rerun today. The preceding complete-gate and live receipts remain historical evidence at their recorded commits. No live Telegram message was sent.

### Contract review C1–C9: current disposition

| Finding | Current implementation and evidence | Limits of the disposition |
| --- | --- | --- |
| C1: effect identity across replacement | `assistant_orders.propose` stores the order identity/digest; `execute` looks up that same identity before retransmission. Lost-response/restart and real process-kill tests passed. | External idempotency remains an adapter contract. |
| C2: atomic spending authority | Approval reserves in a transaction; the dispatch transaction rechecks current authority, reservation, ownership, expiry and policy, then commits SENDING. Concurrent £70 approvals against £100 admit one; stale worker/changed destination tests passed. | Reservation and dispatch are distinct transactions with revalidation. The local authorization point cannot recall a request afterward. |
| C3: unresolved exposure | UNKNOWN retains reservation. Discovery precedes another send; absent trustworthy idempotency/discovery, the runtime retains uncertainty. Unavailable discovery, lost response and revocation/reconciliation tests passed. | A missing discovery row alone does not prove a purchase cannot occur. |
| C4: restored authority/effects | Restore is paused and fences old authority; account recovery imports post-snapshot effects and requires a fresh plan. The account-recovery suite passed, including late old requests, incomplete plans and repeated recovery. | Supplier account history/fencing is a declared contract; transparent automatic restore is not promised. |
| C5: durable intake | Telegram commits executable work and the account-scoped cursor in the same transaction. Conflict, batch rollback, namespace and duplicate tests passed. | Handset observation remains open. |
| C6: schedule identity/policy | `assistant_work.tick` creates occurrence-identified work and advances the schedule atomically, coalescing missed intervals. Concurrent outage and clock rollback tests passed. | Fixed UTC intervals, not a local-calendar/DST scheduler. The legacy callback API is discussed separately below. |
| C7: tool identity/authority | Inspected frozen `ExecutableTool` values, immutable dispatcher map, duplicate-name refusal and a fixed MCP process/client per pass. Typed dispatch and authority tests passed. | No hot-reload contract is claimed. An operator-approved MCP executable has host rights; a remote description is not permission. Not every hypothetical implementation swap was independently exercised in this rerun. |
| C8: resource accounting | The old HTTP provider and new clients use the killable bounded transport. Slow-drip/oversize/deadline tests and retained estimated model exposure passed. | Local bounds and estimated exposure are not provider invoice guarantees. |
| C9: untrusted content | Runtime authority is checked outside the model. The hostile-tool-request evaluation and unauthorized-dispatch tests passed. | The model may follow hostile wording; containment means it cannot grant itself runtime authority. No claim that prompt injection is solved. |

### Inspected/inferred review F1–F13: current disposition

| Finding | Disposition at the merged source |
| --- | --- |
| F1: expiry reset and implicit commit | Repaired in the shared `relay.sweep_claims` conditional UPDATE, used by both inbox and supervisor. `Database.immediate` refuses a pending transaction before changing connection mode. Forced-interleaving and pending-transaction tests passed. |
| F2: unbounded existing HTTP provider | The legacy provider's `_chat` now calls `bounded_request`; it no longer uses an unbounded `json.load(response)`. Provider tests and hostile HTTP tests passed. |
| F3: legacy automation catch-up/pre-claim condition | **Not globally closed.** `automation.run_due` still evaluates its callback before claiming, advances by one interval and writes success state after payload completion. Those remain limitations of the retained original curriculum API. The new always-on book uses `assistant_work.schedule/tick` and durable work instead; its coalescing/atomicity tests passed. Do not treat new-path evidence as proof that the old API changed. |
| F4: identity, uncertainty and NOT_SENT | Stable identity and retained exposure are implemented and tested. **The high-level order path conservatively records UNKNOWN after transport errors; it does not certify a distinct byte-level NOT_SENT outcome.** This sacrifices convenient retry classification rather than guessing that nothing was sent. Idempotency/reconciliation govern subsequent action. |
| F5: ownership expires before send | `execute` checks ownership within authorization and refuses a supplier timeout longer than remaining ownership. The stale-owner/changed-destination zero-send test passed. The current teaching loop does not depend on the old actor TTL cited in the report. |
| F6: Telegram token leakage/polling | An account-scoped polling lease refuses a second poller before network access; adapter failures are sanitized. The sentinel token and competing-poller tests passed. These do not stand in for the outstanding real handset exchange. |
| F7: offset versus commit | Work insertion and cursor advancement are atomic for the accepted batch. Bad-batch rollback, executable intake and duplicate conflict tests passed. The cursor is read from durable account-scoped state. |
| F8: sessions, controls and backlog | Durable work claims serialize sessions; backlog and daily model limits survive reopening; exact approval controls have their own intake capacity. The corresponding tests passed. Unqualified “yes” is not an exact-proposal approval. |
| F9: skill/context provenance | Staged skill versions are immutable; activation is explicit; context carries skill digests and the run records the assembled-context hash. Immutable-skill and evaluated activation/rollback tests passed. This changes external guidance, not model weights. |
| F10: MCP environment | `MCPClient` requires an explicit environment and uses it in Popen. A fixture child confirms the token is absent; initialization/cleanup tests passed. Environment isolation is not process sandboxing. |
| F11: shutdown/recovery | SIGTERM/SIGKILL supplier-commit tests passed, along with stopping before the next tool/effect. Recovery processes existing effects before model work. The account-recovery suite addresses restore with post-snapshot purchases. The complete backup-copy teaching experiment was not rerun here. |
| F12: clocks | The new work/schedule path uses finite numeric epoch times; Chapter 7 explicitly distinguishes fixed UTC intervals from local-calendar times. **This is not a global retrofit or proof of timestamp canonicalization across the retained legacy APIs.** |
| F13: reproducibility wording | The current brief and chapter contract distinguish executable fixtures from live model observations. This report makes no deterministic-live-model claim. The reported historical phrase is not evidence that every current manuscript passage has undergone fresh editorial review. |

The proposed single-work-queue direction is used by the new teaching path: scheduled work and Telegram intake enter `assistant_work`, then use its ownership claim. The original mailbox/execution/automation APIs remain for their existing labs. Their continued existence should not be confused with three competing claims for a single new-path work item.

### What still needs the elders' current review

Please challenge the actual Chapter 1/3 construction sequence, Chapter 9 protocol and explanations, the embedded current functions, and the existing Prof Rod pages. Prior findings are neither discarded nor counted as new acceptance. Explicit open limits include the retained legacy APIs, conservative transport uncertainty, provider accounting assumptions, live handset acceptance, and independent manuscript/render quality. The technical and editorial questions at the end of the full brief still apply.

## Publication home and review scope

**The book is published inside the existing Prof Rod site at https://www.profrod.ai/book, implemented by the `profrod-site` repository. It is not getting a separate website, domain, renderer or rendering location.** Review its existing book pages, shared site components and navigation in that context. Sovereign Agent owns the versioned manuscript and teaching code; Prof Rod derives and renders those manuscripts within the existing website. Zeocore is the optional operational integration path. None of those roles creates a second book publication surface.

On 2026-09-08, direct HTTPS checks returned 200 for the existing book contents and Chapter 9 URLs, with the new book title and Chapter 9 title in their HTML. That proves those pages serve the new content; it is not a human visual verdict. The ordinary `profrod-site` Vercel deployment check, full verify job and exact-source book-contract job now pass on merged PR 63. The earlier preview access failure described in the preceding issue comment is historical, not a current blocker for this review. Do not request a separate book deployment.

Reader entry points:

- Book contents: https://www.profrod.ai/book
- Preface: https://www.profrod.ai/book/always-on-preface
- Chapter 1: https://www.profrod.ai/book/ch01-first-model-call
- Chapter 3: https://www.profrod.ai/book/ch03-agent-loop
- Chapter 9, primary proposed sample: https://www.profrod.ai/book/ch09-ambiguous-order
- Chapter 16: https://www.profrod.ai/book/ch16-acceptance
- Original edition: https://www.profrod.ai/book/original-edition

The decision requested from the elders is whether the constructed book and implementation honestly fulfill the “from scratch” and “always-on” promises, and what still prevents a Manning-quality sample and publication-ready manuscript. Merged code and passing tests do not settle those editorial judgments. We need concrete defects and justified editorial changes, not a new framework survey or an alternative hosting architecture.

## What the reader now builds

*Build Your Always-On AI Agent From Scratch: Tools, memory, permissions, and reliable operation in Python.* Lucy owns an ice cream shop; the reader can write Python functions/classes, use a terminal and understand JSON. The cumulative implementation owns the HTTP model/tool loop, dispatch, SQLite memory and work records, local skills, a private Telegram adapter, schedules and stock conditions, exact approvals, uncertain-effect reconciliation, worker fencing, a bounded container tool, evaluation, controlled updates, one bounded delegation and Linux service operation. It requires no finished agent framework or private ZEO runtime. MCP and Telegram are implemented in Sovereign Agent; Zeocore is an optional, separately installed integration path.

The four parts are: first useful agent (1–3); continuity and initiative (4–7); authority, recovery and isolation (8–11); evaluation, improvement, delegation, operation and integrated acceptance (12–16). Several products exist from the beginning. The original thirteen-chapter curriculum and lab identities remain intact.

Start with the [preface](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/PREFACE.md), then sample [Chapter 1](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/ch01_first_model_call/README.md), [Chapter 3](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/ch03_agent_loop/README.md) and [Chapter 9](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/ch09_ambiguous_order/README.md). The [checkpoint index](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/CHECKPOINTS.md) gives the reproducible path. Chapter 9 is the proposed primary publisher sample.

## Current sixteen-chapter construction sequence

Titles below are read from the committed manuscript headings, rather than an earlier proposed table of contents.

| Chapter | Manuscript title |
| --- | --- |
| 1 | Chapter 1 — Make the first model call for Lucy |
| 2 | Chapter 2 — Give the agent reliable shop tools |
| 3 | Chapter 3 — Build the model and tool loop |
| 4 | Chapter 4 — Remember across conversations |
| 5 | Chapter 5 — Reuse a tested opening procedure |
| 6 | Chapter 6 — Talk to the agent from your phone |
| 7 | Chapter 7 — Wake up for schedules and stock events |
| 8 | Chapter 8 — Ask permission before spending |
| 9 | Chapter 9 — Survive the ambiguous supplier order |
| 10 | Chapter 10 — Recover work after a process crash |
| 11 | Chapter 11 — Isolate tools and untrusted content |
| 12 | Chapter 12 — Measure whether the agent helps |
| 13 | Chapter 13 — Improve behavior with evaluated changes |
| 14 | Chapter 14 — Delegate one bounded task |
| 15 | Chapter 15 — Deploy and maintain the agent |
| 16 | Chapter 16 — Lucy leaves the shop for a day |

## Acceptance boundaries to challenge

- Committing SENDING is the local authorization point. The write path checks the exact supplier/proposal, current authority, approval basis and expiry, ownership and aggregate reservation immediately beforehand. Revocation after that point cannot recall a transmitted request. UNKNOWN retains reserved spending and is reconciled before another attempt. No local exactly-once HTTP guarantee is claimed.
- Restore remains paused, changes the authority epoch/account, reconciles post-snapshot external orders and requires renewed authorization. Old owners and clients cannot regain authority through restored rows. Physical stock is entered separately from supplier acceptance.
- Telegram intake is account-scoped, authenticated, durable and duplicate-aware, with separate control capacity and an exclusive polling claim. Ambiguous outbound delivery is retained rather than blindly retransmitted. The live phone exchange is still pending; fixture traffic is labelled as such.
- Generated report code is bounded by both the host and a trusted container PID 1 deadline. A host SIGKILL originally left a container alive; the repaired live experiment shows deadline cleanup even without host cleanup. Generated code runs as an unprivileged child and cannot signal PID 1. This is a specific container boundary, not a prompt-injection or kernel-security guarantee.
- Evaluation reports distinguish failed checks, passed named checks needing review, and activation authority. A deliberately wrong monetary explanation can evade otherwise correct tool-result checks; that blind spot is recorded. A score is not a general quality certificate.
- Pinned project comparisons distinguish documented rationale from interpretation. Earlier claims that reference projects lack fencing or recovery were withdrawn: OpenClaw has delivery/session fencing, and NanoClaw has session adoption and rescan behavior. No uniqueness or security-superiority claim depends on absence inferred from a README.

The installed source budget counts the integrations as well as the core: 66 installed modules and 13,193 nonblank source lines, including 48 core modules / 9,971 lines. The small-runtime promise does not hide required adapters in an uncounted package.

## Evidence and practical limits

The source full gate passes **702 tests**; clean-checkout proof passes 697 with five Git-only skips and eighteen explicitly live cases deselected. The chapter construction gate runs **139 Python examples and 131 paired outputs** across all sixteen chapters. Live model, Linux and container experiments have separate versioned receipts.

[Chapter 16](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/book/always_on/ch16_acceptance/README.md) runs a separate supplier database and real worker processes through failed inference, duplicate/unauthorized messages, exact approvals, lost supplier replies, SIGKILL, replacement and receiving. Authored final expectations require two supplier orders totaling 2,600 pence. Physical stock, pending replenishment and spending reconcile independently. Model and Telegram transports in that accelerated day are fixtures, not live service claims.

The recorded Linux installation experiment used immutable `5dc4ed16e2e50893c60abee122a100e62e7c7983`; the later source commit changes publication prose/evidence only. A report bug discovered against retained Linux state mislabelled local UNKNOWN markers as uncertain outbound Telegram delivery. It is repaired without deleting those markers or removing the incomplete-usage warning. The [installed-release receipt](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/docs/evidence/always-on/linux-report-repaired-release-v1.json) records the observed report. There is no month-of-uptime claim.

The existing Prof Rod site derives both editions from the exact source pin. It preserves all 21 original Markdown surfaces apart from the pin, checks 49 distinct routes and parses 91 diagrams. Full site verification passes **544 tests**, build and final payload checks on all 29 chapter pages. Chrome inspection covers eleven routes at 375/1280 pixels, hydrated diagrams, navigation and overflow. Screenshots are retained for human review. Shape scores meet the 90 threshold in all sixteen chapters (minimum 99), while the report explicitly remains **ready=false / DRAFT**.

Two publication-instrument failures were discovered and repaired: date-boundary fixtures left synthetic Chapter 99 in the built artifact; inherited Git hook settings caused fixture commits to land on the local site branch. The final artifact is rebuilt normally and checked. The nine accidental commits were local only, preserved in a recovery bundle, and removed from the session branch by returning to the verified remote commit. Foreign-repository regressions now pass; the subsequent real pre-push passed with HEAD, index bytes and worktree unchanged. Neither remote main nor existing implementation was rolled back. The [incident receipt](https://github.com/rodriveracom/profrod-site/blob/10370f053c4bed5d0086be735e0213d067adb504/quality/books/sovereign-agent/git-fixture-isolation-v1.md) retains the failure and repair.

The [internal proposal](https://github.com/profrodai/sovereign-agent/blob/4f95e2184a79e0fd751b2e0e81395900eaeefff7/docs/publisher/always-on-proposal-v1.md) includes the audience, outcome, differentiation and sample package. The main-text measurement is about 59,543 prose words, 5,223 code/output lines, 52 figures and 97 selected listings. The 320–380 page target is provisional; no typeset page count or Manning acquisition likelihood is asserted.

## Rendered review inputs

[Six unedited browser captures with provenance](https://github.com/rodriveracom/profrod-site/tree/66f0cbc1f63bc50c1424892041ea51e5def0228f/quality/books/sovereign-agent/reader-review-v1) are committed for review. Start with the [phone opening](https://github.com/rodriveracom/profrod-site/blob/66f0cbc1f63bc50c1424892041ea51e5def0228f/quality/books/sovereign-agent/reader-review-v1/375-book-ch09-ambiguous-order.png), [phone figure](https://github.com/rodriveracom/profrod-site/blob/66f0cbc1f63bc50c1424892041ea51e5def0228f/quality/books/sovereign-agent/reader-review-v1/375-book-ch09-ambiguous-order-figure.png), [desktop figure](https://github.com/rodriveracom/profrod-site/blob/66f0cbc1f63bc50c1424892041ea51e5def0228f/quality/books/sovereign-agent/reader-review-v1/1280-book-ch09-ambiguous-order-figure.png) and the two contents drawers in that directory. These are actual Chrome outputs from the recorded local build, not mockups or visual approval.

The source PR's Python/ZEO checks passed. On merged site PR 63, the book-contract job passed in 43 seconds, full verify passed in 3 minutes 4 seconds, and Vercel reports a completed deployment. The screenshots remain reproducible historical review inputs; use the existing Prof Rod book pages for current reading and report which commit or visible page version you assessed. No new renderer or separate book preview location is part of this request.

## Requested review

1. Can a Python-capable cold reader construct Chapters 1–3 from the explanations and checkpoints? Name any unintroduced concept or step that requires undocumented runtime knowledge.
2. In Chapter 9, does the explanation match the actual authorization point, uncertain outcome and recovery behavior? Identify any sentence promising more than the protocol proves.
3. Challenge one end-to-end path: exact approval followed by a lost reply and crash; restored state with post-snapshot purchases; or a killed sandbox host. Cite the pinned file/function and an input or interleaving that falsifies the invariant.
4. Inspect the current site and original-edition navigation. Identify a broken link, unreadable diagram, cramped phone layout or example that the reader cannot follow. Mechanical browser checks do not settle those judgments.
5. Is Chapter 9 a strong publisher sample, and does the proposal accurately describe the built artifact? Distinguish a necessary correction from optional expansion.

## Requested response format

For each finding, provide:

1. Severity: P0 critical, P1 blocks the promise or reader task, P2 material improvement, or P3 optional polish.
2. The exact claim and pinned file/function/section or existing Prof Rod page.
3. Reproduction steps, an input/interleaving, or the editorial reasoning that falsifies the claim.
4. The smallest correction and an observable acceptance test.
5. Whether the finding blocks technical correctness, reader comprehension, or publisher submission.

Separate verified defects from hypotheses and preferences. If you could not run code or inspect a rendered page, say so. Do not present a shape score, a fluent model response, an approved merge, or the presence of a function as proof of the whole goal. Return an overall verdict on the technical promise and on Chapters 1, 3 and 9 as a publisher sample package, with the most important three changes first.

Rod will summon the elders and return their responses in https://github.com/rodriveracom/org-zeroemployeeorg/issues/603. The principal will incorporate findings before claiming editorial readiness. Live Telegram handset acceptance remains open; tests using fixture transports remain labelled as such. No publisher proposal has been submitted.



## Appendix: selected current source, embedded in this same file

Each excerpt is a complete function definition copied from merged source `6d9d8e77999feda8ee8297b15de6a7f8a22db61b`. These excerpts are not a standalone program; imports, schemas and collaborators remain at the linked module. They are included so the returned review can inspect the current implementation without relying only on this principal’s summary. No source lines within the selected definitions are elided.

### src/sovereign_agent/relay.py: sweep_claims

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/src/sovereign_agent/relay.py#L54)

```python
def sweep_claims(db: Database, now: datetime, recipient: str | None = None) -> list[str]:
    """Expiry is rechecked in the mutation itself; never overwrite a fresh owner."""
    with db.immediate() as connection:
        rows = connection.execute(
            "UPDATE messages SET state = 'NEW', claim_owner = NULL, "
            "record = json_set(record, '$.state', 'NEW', '$.claim_owner', NULL) "
            "WHERE state = 'CLAIMED' AND claim_expires_at <= ? "
            "AND (? IS NULL OR recipient = ?) RETURNING id",
            (now.isoformat(), recipient, recipient),
        ).fetchall()
        identifiers = sorted(str(row["id"]) for row in rows)
        for identifier in identifiers:
            append_event(db, "message.claim_swept", {"id": identifier})
    return identifiers
```

### src/sovereign_agent/database.py: immediate

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/src/sovereign_agent/database.py#L953)

```python
    @contextmanager
    def immediate(self) -> Iterator[sqlite3.Connection]:
        """A write transaction that takes its lock UP FRONT.

        `BEGIN IMMEDIATE` acquires the reserved lock before any statement runs,
        so two connections cannot both read a row, both decide to act, and both
        write. Deferred transactions -- SQLite's default -- allow exactly that.
        """
        if self.connection.in_transaction:
            raise RuntimeError(
                "immediate requires no pending transaction; commit or rollback explicitly"
            )
        previous = self.connection.isolation_level
        self.connection.isolation_level = None
        try:
            self.connection.execute("BEGIN IMMEDIATE")
            yield self.connection
            self.connection.execute("COMMIT")
        except Exception:
            self.connection.execute("ROLLBACK")
            raise
        finally:
            self.connection.isolation_level = previous
```

### src/sovereign_agent/providers/openai_compatible.py: _chat

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/src/sovereign_agent/providers/openai_compatible.py#L103)

```python
def _chat(
    base: str, model: str, api_key: str, messages: list[dict[str, str]], timeout: float
) -> str:
    body = {"model": model, "messages": messages, "stream": False, "temperature": 0}
    headers = {"Content-Type": "application/json"}
    if api_key:
        headers["Authorization"] = f"Bearer {api_key}"
    response = bounded_request(
        f"{base}/chat/completions", data=json.dumps(body).encode(), headers=headers, timeout=timeout
    )
    if response.status != 200:
        raise OSError("model HTTP request failed")
    return str(json.loads(response.body)["choices"][0]["message"]["content"])
```

### src/sovereign_agent/assistant_work.py: tick

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/src/sovereign_agent/assistant_work.py#L227)

```python
def tick(db: Database, *, now: float | None = None, maximum: int = 100) -> list[str]:
    now = time.time() if now is None else now
    if not math.isfinite(now) or type(maximum) is not int or not 1 <= maximum <= 1000:
        raise ValueError("invalid scheduler pass")
    created = []
    with db.immediate() as connection:
        if connection.execute("SELECT paused FROM assistant_control WHERE id=1").fetchone()[0]:
            return []
        rows = connection.execute(
            "SELECT * FROM assistant_jobs WHERE enabled=1 AND next_due<=? "
            "ORDER BY next_due,id LIMIT ?",
            (now, maximum),
        ).fetchall()
        for row in rows:
            identifier = _enqueue(
                connection,
                f"job:{row['id']}:{row['next_due']!r}",
                row["session"],
                row["prompt"],
                now,
                row["channel"],
                row["recipient"],
            )
            created.append(identifier)
            skipped = math.floor((now - row["next_due"]) / row["interval_seconds"])
            next_due = row["next_due"] + (skipped + 1) * row["interval_seconds"]
            connection.execute(
                "UPDATE assistant_jobs SET next_due=? WHERE id=?", (next_due, row["id"])
            )
            append_event(
                db,
                "assistant.job.enqueued",
                {"job": row["id"], "work": identifier, "coalesced": skipped},
            )
    return created
```

### src/sovereign_agent/assistant_orders.py: execute

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/src/sovereign_agent/assistant_orders.py#L235)

```python
def execute(
    db: Database, work: Claim, identifier: str, supplier: Supplier, *, policy: SpendingPolicy
) -> dict[str, Any]:
    """A recovered uncertain intent is discovered before any possible retransmission.

    Supplier idempotency is an explicit adapter contract, not a property inferred
    from HTTP or a local transaction. Fence admission; cannot recall a sent request.
    """
    row = db.connection.execute(
        "SELECT * FROM assistant_orders WHERE id=? AND work_id=?", (identifier, work.id)
    ).fetchone()
    if row is None:
        raise PermissionError("order belongs to another work item")
    assert_current(db.connection, work)
    if row["target"] != supplier.identity:
        raise PermissionError("supplier destination differs from the approved proposal")
    if row["status"] in {"CONFIRMED", "DELIVERED", "REJECTED"}:
        return dict(json.loads(row["receipt"]))
    if row["status"] in {"SENDING", "UNKNOWN"}:
        try:
            receipt = supplier.lookup(identifier)
            if receipt is not None:
                return _record(db, work, identifier, receipt)
        except OSError, ValueError:
            return {"status": "UNKNOWN", "operation": identifier}
        if not supplier.idempotent:
            return {"status": "UNKNOWN", "operation": identifier, "needs_operator": True}
    with db.immediate() as connection:
        assert_current(connection, work)
        current = connection.execute(
            "SELECT * FROM assistant_orders WHERE id=?", (identifier,)
        ).fetchone()
        assert current
        budget = connection.execute("SELECT * FROM assistant_spending WHERE id=1").fetchone()
        held = connection.execute(
            "SELECT coalesce(sum(amount),0) FROM assistant_orders "
            "WHERE status IN ('APPROVED','SENDING','UNKNOWN')"
        ).fetchone()[0]
        if (
            budget is None
            or budget["reserved_pence"] < held
            or budget["spent_pence"] + budget["reserved_pence"]
            > min(budget["limit_pence"], policy.total_pence)
            or current["approved_by"] not in policy.operators
            or current["approval_basis"] == "UNKNOWN"
            or (
                current["approval_basis"] == "AUTOMATIC"
                and current["amount"] > policy.automatic_order_pence
            )
        ):
            raise PermissionError("current spending authority or reservation is insufficient")
        expires = connection.execute(
            "SELECT expires FROM assistant_work WHERE id=? AND cancelled=0", (work.id,)
        ).fetchone()
        if expires is None:
            raise PermissionError("cancelled work cannot authorize a new send")
        expires = expires[0]
        if (
            not math.isfinite(supplier.timeout)
            or supplier.timeout <= 0
            or expires - time.time() <= supplier.timeout
        ):
            raise PermissionError("supplier wait would exceed current ownership")
        if (
            current["status"] not in {"APPROVED", "SENDING", "UNKNOWN"}
            or current["revoked"]
            or (current["approved_until"] or 0) <= time.time()
        ):
            raise PermissionError("current exact-order approval required")
        connection.execute("UPDATE assistant_orders SET status='SENDING' WHERE id=?", (identifier,))
        append_event(
            db, "assistant.order.intent", {"order": identifier, "generation": work.generation}
        )
    try:
        receipt = supplier.order(identifier, json.loads(row["proposal"]))
        return _record(db, work, identifier, receipt)
    except OSError, ValueError:
        with db.immediate() as connection:
            assert_current(connection, work)
            connection.execute(
                "UPDATE assistant_orders SET status='UNKNOWN' WHERE id=? AND status='SENDING'",
                (identifier,),
            )
        return {"status": "UNKNOWN", "operation": identifier}
```

### src/sovereign_agent/telegram_channel.py: _poll_owned

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/src/sovereign_agent/telegram_channel.py#L80)

```python
def _poll_owned(
    db: Database, bot: Bot, operators: frozenset[int], channel: str, owner: str
) -> list[str]:
    cursor = db.connection.execute(
        "SELECT offset FROM assistant_channel_cursor WHERE channel=?", (channel,)
    ).fetchone()
    offset = cursor[0] if cursor else 0
    updates = bot.call(
        "getUpdates",
        {"offset": offset, "limit": 100, "timeout": 20, "allowed_updates": ["message"]},
    )
    if not isinstance(updates, list) or len(updates) > 100:
        raise ValueError("invalid Telegram update batch")
    identifiers = []
    with db.immediate() as connection:
        current = connection.execute(
            "SELECT 1 FROM assistant_channel_leases WHERE channel=? AND owner=? AND expires>?",
            (channel, owner, time.time()),
        ).fetchone()
        if not current:
            raise PermissionError("poller claim expired")
        highest = offset - 1
        for update in updates:
            if not isinstance(update, dict):
                raise ValueError("invalid Telegram update object")
            update_id = update.get("update_id")
            if type(update_id) is not int or update_id < 0:
                raise ValueError("invalid update identity")
            # Do not discard an earlier member of an unordered batch. The cursor
            # is published only after every accepted payload is durable.
            highest = max(highest, update_id)
            message = update.get("message", {})
            if not isinstance(message, dict):
                raise ValueError("invalid Telegram message object")
            sender = message.get("from", {})
            chat = message.get("chat", {})
            if not isinstance(sender, dict) or not isinstance(chat, dict):
                raise ValueError("invalid Telegram sender or chat object")
            actor = sender.get("id")
            text = message.get("text")
            if (
                type(actor) is int
                and actor in operators
                and chat.get("type") == "private"
                and type(chat.get("id")) is int
                and chat.get("id") == actor
                and not sender.get("is_bot")
                and isinstance(text, str)
                and text.strip()
                and len(text.encode()) <= 16_384
            ):
                origin = f"{channel}:{update_id}"
                existed = connection.execute(
                    "SELECT id FROM assistant_work WHERE origin=?", (origin,)
                ).fetchone()
                identifier = _enqueue(
                    connection, origin, f"{channel}:{actor}", text, time.time(), channel, str(actor)
                )
                if not existed:
                    identifiers.append(identifier)
        connection.execute(
            "INSERT INTO assistant_channel_cursor(channel,offset) VALUES (?,?) "
            "ON CONFLICT(channel) DO UPDATE SET offset=excluded.offset",
            (channel, max(offset, highest + 1)),
        )
    return identifiers
```

### src/sovereign_agent/assistant_service.py: restore

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/src/sovereign_agent/assistant_service.py#L65)

```python
def restore(db: Database, source: Path) -> None:
    """Pause the active database, invalidate old holders, then copy a checked snapshot.

    Keep the same database inode: replacing the path would strand old connections
    on an independently writable database. SQLite backup replaces its contents
    under SQLite's locks. A process already admitted to the supplier may still
    complete remotely; restoring never claims to recall it.
    """
    if source.resolve() == db.path.resolve() or not source.is_file():
        raise ValueError("a separate existing backup is required")
    with sqlite3.connect(f"{source.resolve().as_uri()}?mode=ro", uri=True) as snapshot:
        if snapshot.execute("PRAGMA integrity_check").fetchone()[0] != "ok":
            raise ValueError("restore source is corrupt")
        versions = {row[0] for row in snapshot.execute("SELECT version FROM schema_migrations")}
        if versions != db.applied_versions():
            raise ValueError("restore requires the same schema version; migrate a copy first")
        # Prepare the restored image before disturbing active state.
        with tempfile.TemporaryDirectory(prefix="sovereign-restore-") as temporary:
            image = Path(temporary) / "restored.sqlite"
            epoch = uuid.uuid4().hex
            with sqlite3.connect(image) as prepared:
                snapshot.backup(prepared)
                prepared.execute(
                    "UPDATE assistant_control SET epoch=?,paused=1 WHERE id=1", (epoch,)
                )
                prepared.execute(
                    "UPDATE assistant_work SET generation=generation+1,owner=NULL,expires=NULL,"
                    "status=CASE WHEN status='RUNNING' THEN 'READY' ELSE status END"
                )
                # Old approvals can be reconciled, but cannot authorize a new send.
                prepared.execute("UPDATE assistant_orders SET revoked=1,approved_until=0")
                prepared.commit()
                with db.immediate() as connection:
                    connection.execute("UPDATE assistant_control SET paused=1 WHERE id=1")
                marker = db.path.with_suffix(".authority")
                replacement = marker.with_name(marker.name + "." + epoch)
                with replacement.open("x") as stream:
                    stream.write(epoch)
                    stream.flush()
                    os.fsync(stream.fileno())
                os.replace(replacement, marker)
                prepared.backup(db.connection)
```

### tests/test_always_on_review_regressions.py: test_expiry_sweep_cannot_overwrite_fresh_claim_from_stale_read

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/tests/test_always_on_review_regressions.py#L28)

```python
@pytest.mark.parametrize("reader", ["inbox", "supervisor"])
def test_expiry_sweep_cannot_overwrite_fresh_claim_from_stale_read(tmp_path, reader):
    db = Database(tmp_path / "state.sqlite")
    message = relay.send(db, "sender", "recipient", "stock", "brief")
    relay.claim(db, message.id, "recipient")
    expired = (utc_now() - timedelta(hours=1)).isoformat()
    with db.transaction():
        db.connection.execute(
            "UPDATE messages SET claim_expires_at=?,"
            "record=json_set(record,'$.claim_expires_at',?) WHERE id=?",
            (expired, expired, message.id),
        )
    stale_record = db.connection.execute(
        "SELECT record FROM messages WHERE id=?", (message.id,)
    ).fetchall()
    stale_id = db.connection.execute("SELECT id FROM messages WHERE id=?", (message.id,)).fetchall()
    second = Database(db.path)
    fresh = relay.claim(second, message.id, "recipient")
    actual = db.connection

    class Cursor:
        def __init__(self, rows):
            self.rows = rows

        def fetchall(self):
            return self.rows

    class Connection:
        def __getattr__(self, name):
            return getattr(actual, name)

        def __setattr__(self, name, value):
            if name == "isolation_level":
                actual.isolation_level = value
            else:
                object.__setattr__(self, name, value)

        def execute(self, sql, args=()):
            if sql == "SELECT record FROM messages WHERE recipient = ?":
                return Cursor(stale_record)
            if sql.startswith("SELECT id FROM messages WHERE state"):
                return Cursor(stale_id)
            return actual.execute(sql, args)

    db.connection = Connection()
    try:
        if reader == "inbox":
            relay.inbox(db, "recipient")
        else:
            assert supervisor.sweep_expired_mailbox_claims(db) == []
        row = actual.execute("SELECT * FROM messages WHERE id=?", (message.id,)).fetchone()
        assert row["state"] == "CLAIMED" and row["fencing_token"] == fresh.fencing_token
        assert (
            actual.execute(
                "SELECT count(*) FROM events WHERE kind='message.claim_swept'"
            ).fetchone()[0]
            == 0
        )
    finally:
        db.connection = actual
```

### tests/test_always_on_review_regressions.py: test_concurrent_reservations_cannot_overspend

[Complete module at the merged commit](https://github.com/profrodai/sovereign-agent/blob/6d9d8e77999feda8ee8297b15de6a7f8a22db61b/tests/test_always_on_review_regressions.py#L203)

```python
def test_concurrent_reservations_cannot_overspend(tmp_path):
    db = Database(tmp_path / "state.sqlite")
    seed_lucy(db)
    orders = []
    for i in range(2):
        enqueue(db, f"order:{i}", f"session:{i}", "buy")
        work = claim(db, f"worker:{i}")
        identifier = propose(db, work, "SKU-VANILLA", 28)  # £70 each against £100 total.
        digest = db.connection.execute(
            "SELECT digest FROM assistant_orders WHERE id=?", (identifier,)
        ).fetchone()[0]
        orders.append((identifier, digest))
    policy = SpendingPolicy(frozenset({"lucy"}), total_pence=10000)
    barrier = Barrier(2)

    def contender(order):
        other = Database(db.path)
        barrier.wait(timeout=5)
        try:
            approve(other, *order, actor="lucy", policy=policy, expires=time.time() + 60)
            return True
        except PermissionError:
            return False

    with ThreadPoolExecutor(max_workers=2) as pool:
        assert sorted(pool.map(contender, orders)) == [False, True]
    assert (
        db.connection.execute("SELECT reserved_pence FROM assistant_spending").fetchone()[0] == 7000
    )
```
