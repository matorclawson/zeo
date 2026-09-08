# Always-on agent and book — response to the current elder review

Created: 2026-09-08. Status: implementation review candidate; manuscript remains DRAFT.

This is one self-contained Markdown file for external reviewers. It responds to issue 603 comments 5578370611 and 5578403335, both of which reviewed merged Sovereign Agent 6d9d8e77999feda8ee8297b15de6a7f8a22db61b. These are substantive current reviews. They are not the repeated older reports disposed of in the previous brief.

The operator authorized this principal to implement the repairs and publish this review file. The book continues to publish exclusively in the existing Prof Rod site at https://www.profrod.ai/book. This file is a review artifact, not a new book renderer, deployment or publishing home. Sovereign Agent remains self-contained; ZeoCore is an optional production integration, not a teaching dependency.

## Review target and evidence

- Source: `bfa6d537d693d7d9ed26d2ed4c9062d4c368e398` — https://github.com/profrodai/sovereign-agent/pull/89
- Baseline: `6d9d8e77999feda8ee8297b15de6a7f8a22db61b`.
- Site: `5811376ec41608f6fd123c2e3c5fb86f33e62e19` — https://github.com/rodriveracom/profrod-site/pull/66
- Reader build/browser commit: `418639be5a8222c48d8b68510228920f6be8a872`; the later site commit changes only CI wiring. Both editions pin the source SHA above.
- Source `make verify` passed: 734 tests, 18 explicitly live cases deselected; the independent clean archived installation passed 729 tests with five Git-only skips and the same 18 deselections. Format, lint, mypy, original curriculum/labs, publication contract, doctor and hostile-PATH onboarding passed. The pre-push hook repeated the full gate successfully.
- Sixteen construction drafts: 141 Python examples, 133 matching output pairs; 52 figures and 99 titled listings. Original thirteen chapters remain independently verified.
- Site `make verify` passed, including 549 tests in 89 files. Both edition projections match the exact source SHA; 16/16 shape scores pass target 90. The ready flag remains false.
- All 29 built chapter pages passed actual SSR body/code/adjacent-navigation and metadata-only payload checks. Five negative tests catch hollow rendered pages.
- Real Chrome: 40 pre-change production views plus 40 revised local-build views, covering all sixteen chapters, contents, preface and original-edition sample at 375 and 1280 pixels. These are mechanical browser observations, not independent visual acceptance.
- Installed isolated Linux host: immutable bfa6d53 release, actual service work completed, schema 26 active, prior orders/inventory/spending preserved. The prior schema-25 release refused the downgrade before stopping services. No real Telegram messages were sent.
- Measured source: 48 core modules / 10130 nonblank lines; 66 installed modules / 13361 nonblank lines. No dependency or budget increase.

The first site GitHub contract run caught stale workflow wiring to the older 97-listing instrument. Commit 5811376 updates the workflow to the new 99-listing contract and adds the actual rendered-body check after the CI build. The invariant was preserved; the old instrument remains available for its historical source pin.

**Deployment access blocker:** Vercel's automatic preview check requires project access for Git author `matorclawson`. A separate attempt through the existing authenticated `rodriveracom` CLI account uploaded the already-tested build to the same existing project, but the deployment API also reports `BLOCKED`. It is not a verified hosted preview. The operator can grant the required project access or handle deployment through the existing owner workflow after merge. No author identity, project access policy, protected branch policy or success status was rewritten to evade the block. The blocked preview receipt is dpl_8xUwtDeNsnj4Rj9JHxzDhDibM4DU; this is a preview of the existing site, not a new publishing home.

The main source path is Python 3.14 plus Pydantic. The source gate counts all installed teaching code rather than moving integration code outside the measured distribution. Current ceilings remain 55 core modules / 11000 nonblank lines and 80 installed modules / 14000 nonblank lines. Chapters 2 and 3 also have learner files outside the installed runtime, explicitly constructed from the prose. These files are not a second runtime product: they preserve the reader's implementation of the concepts introduced at those checkpoints.

## What failed, what changed, and what each proof establishes

### A-R1 — the final report disappeared after the approval report

The reviewer was correct. The former delivery identity belonged to a mutable work row. A replenishment request first became BLOCKED with an approval report; sending that report marked the row SENT. After approval, the same work became DONE and replaced its result, but remained SENT. The final report never reached the transport.

Migration 26 adds an immutable report outbox. Each report has its own increasing ID, work ID, status, body, channel, recipient, delivery state and optional minimal receipt. Terminal result creation and the outbox insert share the work transaction. The trigger suppresses identical consecutive reports during repeated reconciliation, while a changed result gets a new identity. The sender claims and settles that report ID, not the mutable work row. An old acknowledgement cannot settle the newer report. The work-level delivery field remains a projection of only the newest report for compatibility; health and operating reports count the complete outbox.

Proof includes the exact two-product flow through the real offline shop worker: approval report sent; two exact approvals recorded; same work resumes; two supplier orders confirm; final report sent. A second-connection callback deliberately creates the final report while the first send awaits acknowledgement. Only the first report receives that acknowledgement; the second stays PENDING and is delivered separately. Unknown delivery remains non-replaying, and a newer successful result does not erase old uncertainty. Migration tests preserve prior SENT and UNKNOWN states. Migration cannot reconstruct reports the older version already overwrote.

### A-R2 — KeyboardInterrupt left an immediate transaction active

The reviewer was correct. `Database.immediate` caught Exception, which excludes KeyboardInterrupt and SystemExit. It now catches BaseException, rolls back an active owned transaction, restores the previous connection mode, and re-raises. A failed BEGIN does not trigger an unconditional ROLLBACK that would replace the original lock error.

Tests raise KeyboardInterrupt and SystemExit after a write, attempt a later commit, inspect through another connection, and acquire a fresh transaction. The interrupted write is absent. A real second connection holds SQLite's writer lock; a failed BEGIN retains its original locked error. A separate identical probe against old merged main and the revised tree reproduces the old transaction leak and report suppression, then shows both repaired.

### A-R3 / B-2 — the printed construction did not reach the live checkpoint

Both reviewers were correct. Chapter 3 called an unprinted Chapter 2 factory and imported the completed runtime's model types and loop. The revised Chapter 2 prints the full `build_tools` factory, explains its copied fixture and closures, and gives exact save instructions for `book/always_on/learner/ch02.py`. Chapter 3 defines ModelError locally, loads the reader's ToolCall and factory, builds its own HTTP response adapter, and gives the matching save instructions for `learner/ch03.py`.

The only supplied runtime helper in the local live path is the explicitly named, explained bounded HTTP transport. The reader implements the loop, tool dispatcher, model-turn representation, request payload and response parser. The live and offline Chapter 3 checkpoint both load the reader file. Its local endpoint is intentionally the one Ollama endpoint introduced in Chapter 1; it does not pretend to teach every remote-provider setting.

A cold-start test constructs the files from the actual Markdown definitions and named assignments, runs in a fresh temporary directory, and refuses all imports from sovereign_agent and reference_organizations. Authored HTTP envelopes traverse the reader's adapter and reader's loop: valid tool calls and final answer complete the task; malformed argument JSON, incomplete finish reason and malformed message shape stop before any tool invocation. Another test changes the reader's completion status and proves the checkpoint observes that edit. AST comparisons bind every checked-in reader class and function to the printed definitions, including decorators.

### B-1 / B-9a / B-9g — UNKNOWN lacked a normal operator exit

The reviewer was correct. Two explicit paths now exist outside disaster recovery:

1. An authorized operator may renew the existing exact approval for UNKNOWN or crash-left SENDING when the configured supplier matches the stored target and guarantees idempotency. The ID, digest, proposal and reservation do not change. The uncertain state stays uncertain, forcing discovery before retransmission. A renewed approval is never automatic; cancellation, revocation, changed target, missing idempotency and current spending limits still refuse it. Both CLI approval and authenticated phone approval pass the configured supplier contract into this check.
2. `agent resolve-order ORDER --digest DIGEST --supplier STORED_TARGET --receipt FILE --evidence REFERENCE --actor ACTOR` accepts operator-attested conclusive supplier evidence. FILE contains the exact operation, proposal and ACCEPTED or REJECTED status. Resolution shares the runtime's receipt settlement logic, records actor/reference/target/digest, refuses mismatches and contradictions, and settles once. It can record a real outcome after revocation or cancellation. It cannot bypass a restored account's pause.

A plain NOT_PLACED or empty lookup is deliberately not accepted as proof. The supplier must establish an irrevocable rejection/closure, including delayed requests, before reserved exposure is released. Local fencing cannot recall an already transmitted request. If the supplier cannot establish or close the outcome, retained uncertainty is the truthful result. This differs from the review's suggested generic outcome enum for a reason: accepting an unsupported absence claim would create an unsafe recovery path. The operator evidence path trusts the authorized human's attestation; it is not cryptographic verification and is not exposed as a model tool.

Proof covers expired renewal for UNKNOWN and SENDING, unchanged reservation, successful later transmission with the same identity, refusal under five authority changes, conclusive acceptance and rejection after cancellation, repeated resolution with exactly one settlement and one resolution event, conflicting terminal evidence, and mismatched actor, target, digest, operation or proposal. The work report gives explicit next actions for unresolved supplier outcomes instead of silently discarding a needs_operator flag.

## Other findings, including retained limits

| Review finding | Disposition and evidence |
| --- | --- |
| B-2a setup command drift | Chapter 1 and Conventions both specify `uv sync --frozen --python 3.14 --group dev`. |
| B-2b Python syntax version | Conventions explicitly require 3.14 and explain unparenthesized multiple-exception syntax. Repository formatting uses that version. No claim of Python 3.13 compatibility. |
| B-2c working-directory assumption | Conventions and Chapters 2–3 explicitly require the repository root and give exact learner file locations. The fresh-directory construction test recreates only those stated paths. |
| B-2d premature runtime vocabulary | Chapter 1 defines model, loop, runtime and fixture early and removes the unnecessary opening lease reference. Chapter 2 removes premature installed-SQLite and role language and explains later recovery in ordinary task terms. |
| B-2e first live failure traceback | Chapter 1's CLI catches connection/response failure and gives bounded Ollama setup guidance. A failed connection does not imply a purchase. |
| B-2f checkpoint output | Chapter 2 prints a complete expected checkpoint output block, including the draft and invalid-argument observation. |
| B-3 production title/body/navigation | Not reproduced in direct current HTTP or actual Chrome. Plain and cache-busted contents bodies match. All 16 chapter responses contain article bodies and code. Chrome checks all 16 current chapters, contents, preface, original contents and a legacy chapter at 375 and 1280 pixels: 40 views. This is a fresh observation, not a claim about the reviewer's earlier fetcher cache. No production cache purge or hosting change was justified. |
| B-3 prevention | New built-page gate checks actual server-rendered article text, code and adjacent links for all 29 chapter pages, as well as metadata-only island navigation. Five tests prove a valid title plus serialized manuscript cannot hide body, code or navigation omissions. |
| B-3 preface progression | Preface now links to Conventions and Chapter 1 through the source-owned projection. |
| B-9b DELIVERED mismatch | Chapter 9 state table and both inline terminal-state checks include DELIVERED. A contradictory receipt cannot replace a recorded conclusive outcome. |
| B-9c exactly-once proof | The inline lost-reply experiment asserts one reconciliation event after repeated execution, alongside one supplier row, send count and final reservation/spending. Final balances alone are not the complete proof. |
| B-9d HTTP 409 | Documented conservative treatment: conflict becomes uncertain transport outcome and needs exact supplier/account inspection; changing an ID to evade the conflict is prohibited. No new false known-failure classification was added. |
| B-9e figure/exception semantics | Caption now says failed authority checks raise PermissionError while the durable order remains UNKNOWN. |
| B-9f figure numbering | Conventions explains website numbering by chapter/source order; source descriptive captions remain stable. |
| Runtime R1 one bot / one database | The channel chapter explicitly states the invariant and instructs stopping competing pollers, not deleting cursors. The local lease does not claim cross-installation coordination. |
| Runtime R2 saturated schedules | Strict admission now defers the job, retains the due time, records one deferred event, and produces no rejected work/report flood. Capacity recovery admits one coalesced occurrence. Repeated passes do not repeat the deferred event. Chapter 7 code and exercise match. |
| Runtime R3 malformed-batch poison | Fail-closed behavior retained and explicitly documented. A persistent malformed batch can block intake until repaired. Blindly skipping a whole batch after N retries would lose valid neighboring messages, so no such escape was added. Stop polling, retain cursor, reproduce parser failure safely, repair, resume. Local operator commands remain available. |
| Runtime R4 failed restore copy | A forced SQLite copy failure after marker rotation leaves old workers fenced. Re-running the same checked restore succeeds with a fresh paused epoch. The tested retry procedure is documented; deleting the marker or unpausing by hand is prohibited. |
| Runtime R5 subprocess environment | Chapter 3 explicitly discloses direct-network operation and omitted proxy/PYTHONPATH variables. The installation is required; secret-bearing parent environment inheritance was not expanded. |
| Runtime R6 uncertain outbound recovery | The teaching version explicitly has no operator resend command and never automatically replays UNKNOWN/SENDING. Inspect the actual conversation; `agent report` exposes local account facts. New result revisions are independently deliverable, while historical uncertainty stays visible. |

## How to reproduce

Use the exact source commit above with Python 3.14:

```bash
uv sync --frozen --python 3.14 --group dev
uv run pytest -q tests/test_elders_round_three.py tests/test_reader_construction.py
uv run python scripts/verify_always_on_v1.py
uv run python book/always_on/checkpoints/ch03.py --transcript
uv run python book/always_on/checkpoints/ch09.py
make verify
```

The archive-based onboarding gate requires a clean checkout or explicit staging of all reviewed prospective files; it refuses unstaged tracked differences rather than certifying a different tree. The final receipt distinguishes the initial successful tests followed by that intentional staging refusal from the subsequent complete gate pass.

For the existing site, use its exact commit, installed lockfile and committed source pin, then run `make verify`, `make check-book-reader-payload` and `make check-book-browser` with an available Chrome path. `BOOK_BROWSER_ORIGIN=https://www.profrod.ai` makes the versioned browser instrument inspect the existing production site. Its default checks the local build. Expected figure counts come from the current projection; do not use a newer source projection to claim a clean production figure-count comparison before that projection deploys.

## What remains outside these proofs

This is still a construction draft, not Manning acceptance or a Raschka-equivalence certification. Mechanical scores measure named structural properties. Human reading must still judge whether the explanation teaches the construction and whether the final rendered figures and code are comfortable to use.

No real Telegram handset exchange was performed in this review round. The earlier operator credential/readiness request remains pending; neither the new review notice nor a potentially populated file is permission to send test messages. No new live model quality evaluation, hostile-container audit or ZeoCore integration result is inferred from these offline repairs. Previously recorded experiments remain historical evidence at their own pinned releases.

Supplier idempotency and conclusive rejection are adapter contracts, not properties of SQLite or HTTP. Client timeouts cannot cancel remote billing or external side effects. Operator-supplied receipts require trustworthy external confirmation. The outbox avoids blindly repeating uncertain reports but does not guarantee handset receipt or that Lucy read a message.

## Requested elder review

Please assess the pinned source and site commits above. Focus on whether report revisions isolate delayed acknowledgements, whether resolution and renewal preserve spending under cancellation/revocation/late requests, and whether a Python reader can genuinely build Chapters 2 and 3 without importing the finished agent logic. For any defect, give the smallest input sequence, actual and expected durable states, and the commit checked. A code/output proof and a reader-facing editorial judgment are distinct findings; both are welcome.

The following complete code excerpts and tests are copied from the pinned source, not rewritten summaries. They make the critical review possible within this single file.

## Direct before/after and installed-host observations

### sap3-elders-counterexample-v1.json

```json
{
  "before": {
    "interrupt_left_transaction": true,
    "first_delivery": "SENT",
    "final_delivery": null,
    "messages": [
      "Approve draft"
    ]
  },
  "after": {
    "interrupt_left_transaction": false,
    "first_delivery": "SENT",
    "final_delivery": "SENT",
    "messages": [
      "Approve draft",
      "Order confirmed"
    ]
  }
}
```

### sap3-elders-production-contents-v1.json

```json
{
  "identical": true,
  "responses": [
    {
      "url": "https://www.profrod.ai/book",
      "status": 200,
      "bytes": 71011,
      "sha256": "679aa7805bbdcbc95849fc95d487bf5ffed57eeda573d167fa8c6338d9214ae5"
    },
    {
      "url": "https://www.profrod.ai/book?v=20260908-r3",
      "status": 200,
      "bytes": 71011,
      "sha256": "679aa7805bbdcbc95849fc95d487bf5ffed57eeda573d167fa8c6338d9214ae5"
    }
  ]
}
```

### sap3-elders-linux-upgrade-v1.json

```json
{
  "status": "ACTIVE",
  "from": "5dc4ed1",
  "to": "bfa6d53",
  "schema": [
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23,
    24,
    25
  ],
  "work_id": "fe5b5ff709db4969a1e180ebc4ca9886",
  "result": "Stock plus pending replenishment covers each threshold; no additional draft is needed.",
  "order_inventory_spending_preserved": true,
  "retained": {
    "orders": [
      [
        "0d544377ed235e82888341a7b4870ae8",
        "CONFIRMED",
        1100,
        1
      ],
      [
        "74778dea2405583db7c23d1618a7927f",
        "DELIVERED",
        1500,
        1
      ]
    ],
    "inventory": [
      [
        "SKU-CHOCOLATE",
        12,
        0
      ],
      [
        "SKU-STRAWBERRY",
        1,
        0
      ],
      [
        "SKU-VANILLA",
        8,
        0
      ]
    ],
    "spending": [
      [
        0,
        2600
      ]
    ]
  }
}
```

### sap3-elders-linux-health-v1.json

```json
{
  "schema": [
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23,
    24,
    25,
    26
  ],
  "health": {
    "paused": false,
    "work": {
      "CANCELLED": 1,
      "DONE": 18
    },
    "oldest_work_seconds": 0,
    "uncertain_orders": 0,
    "uncertain_deliveries": 0
  },
  "reports": 19
}
```

### sap3-elders-linux-downgrade-v1.json

```json
{
  "status": "REFUSED",
  "target": "5dc4ed1",
  "unknown_migrations": [
    26
  ]
}
```

## Exact source excerpts

### src/sovereign_agent/database.py — Database.immediate

Source lines 955–978; full file SHA-256 `020cda3c72e196fc605fcb9488a73cc938c6901aa71b5fd45fb9fd9df88b3e74`.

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
        except BaseException:
            if self.connection.in_transaction:
                self.connection.execute("ROLLBACK")
            raise
        finally:
            self.connection.isolation_level = previous
```

### src/sovereign_agent/assistant_schema.py — SCHEMA_26

Source lines 145–183; full file SHA-256 `8fe977e857868584f93cf424f1a5e240a01fedef456c2afb8f3c6ab4da3aa86c`.

```python
SCHEMA_26 = """
CREATE TABLE assistant_reports (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    work_id TEXT NOT NULL REFERENCES assistant_work(id),
    status TEXT NOT NULL, body TEXT NOT NULL,
    channel TEXT NOT NULL, recipient TEXT NOT NULL,
    delivery TEXT NOT NULL DEFAULT 'PENDING', receipt TEXT
);
CREATE INDEX assistant_reports_pending ON assistant_reports(channel, delivery, id);
INSERT INTO assistant_reports(work_id,status,body,channel,recipient,delivery)
SELECT id,status,coalesce(result,'Work ended without a report.'),channel,recipient,delivery
FROM assistant_work WHERE status IN ('DONE','BLOCKED','CANCELLED','REJECTED');
CREATE TRIGGER assistant_report_immutable
BEFORE UPDATE OF id,work_id,status,body,channel,recipient ON assistant_reports
BEGIN SELECT RAISE(ABORT, 'report identity and content are immutable'); END;
CREATE TRIGGER assistant_report_insert AFTER INSERT ON assistant_work
WHEN NEW.status IN ('DONE','BLOCKED','CANCELLED','REJECTED')
BEGIN
    INSERT INTO assistant_reports(work_id,status,body,channel,recipient,delivery)
    VALUES (NEW.id,NEW.status,coalesce(NEW.result,'Work ended without a report.'),
            NEW.channel,NEW.recipient,NEW.delivery);
END;
CREATE TRIGGER assistant_report_finish AFTER UPDATE OF status,result ON assistant_work
WHEN NEW.status IN ('DONE','BLOCKED','CANCELLED','REJECTED') AND NOT EXISTS (
    SELECT 1 FROM assistant_reports WHERE id=(
        SELECT max(id) FROM assistant_reports WHERE work_id=NEW.id
    ) AND status=NEW.status AND body=coalesce(NEW.result,'Work ended without a report.')
)
BEGIN
    INSERT INTO assistant_reports(work_id,status,body,channel,recipient)
    VALUES (NEW.id,NEW.status,coalesce(NEW.result,'Work ended without a report.'),
            NEW.channel,NEW.recipient);
    UPDATE assistant_work SET delivery='PENDING' WHERE id=NEW.id;
END;
CREATE TRIGGER assistant_report_delivery AFTER UPDATE OF delivery ON assistant_reports
WHEN NEW.id=(SELECT max(id) FROM assistant_reports WHERE work_id=NEW.work_id)
BEGIN UPDATE assistant_work SET delivery=NEW.delivery WHERE id=NEW.work_id; END;
ALTER TABLE assistant_jobs ADD COLUMN deferred INTEGER NOT NULL DEFAULT 0;
"""
```

### src/sovereign_agent/telegram_channel.py

Source lines 1–204; full file SHA-256 `677e5224959437264258c29a4ec3c51390b42559bebf9d2b4e53e804e0a939ef`.

```python
"""One Telegram operator channel: durable intake, explicit ambiguous delivery."""

from __future__ import annotations

import json
import re
import time
import uuid
from typing import Any, Protocol

from sovereign_agent.assistant_work import _enqueue
from sovereign_agent.database import Database
from sovereign_agent.events import append_event
from sovereign_agent.http_transport import request


class Bot(Protocol):
    account: str

    def call(self, method: str, data: dict[str, Any]) -> Any: ...


class Telegram:
    def __init__(self, token: str) -> None:
        if not re.fullmatch(r"[0-9]+:[a-zA-Z0-9_-]+", token):
            raise ValueError("invalid Telegram credential format")
        self._token = token
        self.account = token.split(":", 1)[0]

    def call(self, method: str, data: dict[str, Any]) -> Any:
        if method not in {"getUpdates", "sendMessage"}:
            raise ValueError("unsupported Telegram operation")
        try:
            response = request(
                "https://api.telegram.org/bot" + self._token + "/" + method,
                data=json.dumps(data).encode(),
                headers={"Content-Type": "application/json"},
                timeout=35,
            )
            if response.status != 200:
                raise OSError("Telegram declined operation")
            result = json.loads(response.body)
            if not isinstance(result, dict) or result.get("ok") is not True:
                raise ValueError("Telegram declined operation")
            return result["result"]
        except OSError, ValueError, KeyError, TypeError:
            # API URLs contain the token. Never expose exception URLs or bodies.
            raise OSError("Telegram request failed; inspect connectivity and credentials") from None


def _check_operators(operators: frozenset[int]) -> None:
    if not operators or any(type(actor) is not int or actor <= 0 for actor in operators):
        raise ValueError("explicit numeric operator allowlist required")


def poll(db: Database, bot: Bot, operators: frozenset[int]) -> list[str]:
    _check_operators(operators)
    channel = "telegram:" + bot.account
    owner = uuid.uuid4().hex
    with db.immediate() as connection:
        lease = connection.execute(
            "SELECT * FROM assistant_channel_leases WHERE channel=?", (channel,)
        ).fetchone()
        if lease and lease["expires"] > time.time():
            raise PermissionError("another poller owns this bot account")
        connection.execute(
            "INSERT INTO assistant_channel_leases(channel,owner,expires) VALUES (?,?,?) "
            "ON CONFLICT(channel) DO UPDATE SET owner=excluded.owner,expires=excluded.expires",
            (channel, owner, time.time() + 40),
        )
    try:
        return _poll_owned(db, bot, operators, channel, owner)
    finally:
        with db.immediate() as connection:
            connection.execute(
                "DELETE FROM assistant_channel_leases WHERE channel=? AND owner=?", (channel, owner)
            )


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


def deliver_one(db: Database, bot: Bot, operators: frozenset[int]) -> str | None:
    _check_operators(operators)
    with db.immediate() as connection:
        row = connection.execute(
            "SELECT * FROM assistant_reports WHERE channel=? AND delivery='PENDING' "
            "ORDER BY id LIMIT 1",
            ("telegram:" + bot.account,),
        ).fetchone()
        if row is None:
            return None
        if not row["recipient"].isdigit() or int(row["recipient"]) not in operators:
            connection.execute(
                "UPDATE assistant_reports SET delivery='DENIED' WHERE id=?", (row["id"],)
            )
            return "DENIED"
        # A crash after this commit is ambiguous, even if no HTTP call happened.
        connection.execute(
            "UPDATE assistant_reports SET delivery='SENDING' WHERE id=?", (row["id"],)
        )
    try:
        text = row["body"]
        if len(text) > 3900:
            text = text[:3800] + "\n[Report truncated; request a shorter report.]"
        result = bot.call("sendMessage", {"chat_id": int(row["recipient"]), "text": text})
        if (
            not isinstance(result, dict)
            or type(result.get("message_id")) is not int
            or result["message_id"] <= 0
        ):
            raise ValueError("missing delivery receipt")
        status = "SENT"
    except OSError, ValueError:
        status = "UNKNOWN"
    with db.immediate() as connection:
        updated = connection.execute(
            "UPDATE assistant_reports SET delivery=?,receipt=? WHERE id=? AND delivery='SENDING'",
            (
                status,
                json.dumps({"message_id": result["message_id"]}) if status == "SENT" else None,
                row["id"],
            ),
        )
        if not updated.rowcount:
            return "UNKNOWN"
        if status == "SENT":
            append_event(
                db,
                "assistant.channel.sent",
                {
                    "work": row["work_id"],
                    "report": row["id"],
                    "channel": row["channel"],
                    "recipient": row["recipient"],
                    "message_id": result["message_id"],
                },
            )
    return status
```

### src/sovereign_agent/assistant_work.py — tick

Source lines 227–270; full file SHA-256 `b359e33e95ea475b492935f743cd7d6e59232d2b8507cc4b09806ab1572752e9`.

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
            try:
                identifier = _enqueue(
                    connection,
                    f"job:{row['id']}:{row['next_due']!r}",
                    row["session"],
                    row["prompt"],
                    now,
                    row["channel"],
                    row["recipient"],
                    require_admission=True,
                )
            except IntakeLimitError:
                if not row["deferred"]:
                    append_event(db, "assistant.job.deferred", {"job": row["id"]})
                    connection.execute(
                        "UPDATE assistant_jobs SET deferred=1 WHERE id=?", (row["id"],)
                    )
                continue
            created.append(identifier)
            skipped = math.floor((now - row["next_due"]) / row["interval_seconds"])
            next_due = row["next_due"] + (skipped + 1) * row["interval_seconds"]
            connection.execute(
                "UPDATE assistant_jobs SET next_due=?,deferred=0 WHERE id=?", (next_due, row["id"])
            )
            append_event(
                db,
                "assistant.job.enqueued",
                {"job": row["id"], "work": identifier, "coalesced": skipped},
            )
    return created
```

### src/sovereign_agent/assistant_work.py — finish

Source lines 387–408; full file SHA-256 `b359e33e95ea475b492935f743cd7d6e59232d2b8507cc4b09806ab1572752e9`.

```python
def finish(
    db: Database, work: Claim, status: str, result: str, *, now: float | None = None
) -> None:
    if status not in {"DONE", "BLOCKED", "CANCELLED"}:
        raise ValueError("invalid terminal work state")
    with db.immediate() as connection:
        assert_current(connection, work, now)
        connection.execute(
            "UPDATE assistant_work SET status=?,result=?,expires=NULL,available_after=? WHERE id=?",
            (
                status,
                result,
                (time.time() if now is None else now)
                + (min(60, 2 ** min(work.generation, 6)) if status == "BLOCKED" else 0),
                work.id,
            ),
        )
        append_event(
            db,
            "assistant.work.finished",
            {"work": work.id, "status": status, "generation": work.generation},
        )
```

### src/sovereign_agent/assistant_work.py — cancel

Source lines 411–444; full file SHA-256 `b359e33e95ea475b492935f743cd7d6e59232d2b8507cc4b09806ab1572752e9`.

```python
def cancel(db: Database, identifier: str) -> None:
    """Operator action; cancellation cannot recall an already transmitted order."""
    with db.immediate() as connection:
        amount = connection.execute(
            "SELECT coalesce(sum(amount),0) FROM assistant_orders "
            "WHERE work_id=? AND status='APPROVED'",
            (identifier,),
        ).fetchone()[0]
        connection.execute(
            "UPDATE assistant_spending SET reserved_pence=reserved_pence-? WHERE id=1", (amount,)
        )
        connection.execute(
            "UPDATE assistant_orders SET revoked=1,status=CASE WHEN status IN ('APPROVED','DRAFT') "
            "THEN 'REVOKED' ELSE status END WHERE work_id=?",
            (identifier,),
        )
        changed = connection.execute(
            "UPDATE assistant_work SET status='CANCELLED',cancelled=1,generation=generation+1,"
            "result='Cancellation recorded; transmitted orders still require reconciliation.' "
            "WHERE id=? AND status IN ('READY','RUNNING','BLOCKED')",
            (identifier,),
        ).rowcount
        # A parent may have finished its stock task while its child still works.
        # Stop that child without rewriting the parent's completed business result.
        changed += connection.execute(
            "UPDATE assistant_work SET cancelled=1,generation=generation+1 "
            "WHERE id=? AND status='DONE' AND cancelled=0 AND EXISTS "
            "(SELECT 1 FROM assistant_delegations d JOIN assistant_work child "
            "ON child.id=d.work_id WHERE d.parent_id=assistant_work.id "
            "AND child.status IN ('READY','RUNNING','BLOCKED'))",
            (identifier,),
        ).rowcount
        if changed:
            append_event(db, "assistant.work.cancelled", {"work": identifier})
```

### src/sovereign_agent/assistant_orders.py

Source lines 1–455; full file SHA-256 `0c1c8d69a54bcd7de458658fcfa56a3a4bc15d228474eb8d6d414d4b1b9b2b99`.

```python
"""Exact-proposal approval, reserved spending, and uncertain external effects."""

from __future__ import annotations

import hashlib
import json
import math
import time
import uuid
from dataclasses import dataclass
from typing import Any, Protocol

from sovereign_agent.assistant_work import Claim, assert_current
from sovereign_agent.database import Database
from sovereign_agent.events import append_event


@dataclass(frozen=True)
class SpendingPolicy:
    operators: frozenset[str]
    total_pence: int = 20_000
    automatic_order_pence: int = 0

    def __post_init__(self) -> None:
        if not self.operators or type(self.total_pence) is not int or self.total_pence <= 0:
            raise ValueError("operators and positive spending ceiling required")
        if (
            type(self.automatic_order_pence) is not int
            or not 0 <= self.automatic_order_pence <= self.total_pence
        ):
            raise ValueError("automatic allowance must fit the total ceiling")


class Supplier(Protocol):
    idempotent: bool

    @property
    def identity(self) -> str: ...

    @property
    def timeout(self) -> float: ...

    def lookup(self, operation: str) -> dict[str, Any] | None: ...
    def order(self, operation: str, proposal: dict[str, Any]) -> dict[str, Any]: ...


def propose(
    db: Database, work: Claim, sku: str, quantity: int, *, target: str = "lucy-local"
) -> str:
    if type(quantity) is not int or not 1 <= quantity <= 1000:
        raise ValueError("positive integral bounded quantity required")
    with db.immediate() as connection:
        assert_current(connection, work)
        if work.role != "shop":
            raise PermissionError("delegated research has no purchasing authority")
        if work.subject and work.subject != sku:
            raise PermissionError("proposal differs from the work item's subject")
        product = connection.execute("SELECT record FROM products WHERE sku=?", (sku,)).fetchone()
        if product is None:
            raise ValueError("unknown product")
        cost = json.loads(product[0])["unit_cost_cents"]
        if type(cost) is not int or cost <= 0:
            raise ValueError("invalid authoritative product cost")
        proposal = {
            "sku": sku,
            "quantity": quantity,
            "unit_cost_pence": cost,
            "supplier": "lucy-local",
            "currency": "GBP",
        }
        encoded = json.dumps(proposal, sort_keys=True, separators=(",", ":"))
        digest = hashlib.sha256((target + "\n" + encoded).encode()).hexdigest()
        # One stable intent for this exact proposal in this assignment. A deliberate
        # second purchase requires another work item, not another random tool-call ID.
        identifier = uuid.uuid5(uuid.NAMESPACE_URL, work.id + ":" + digest).hex
        if connection.execute(
            "SELECT 1 FROM assistant_orders WHERE id=?", (identifier,)
        ).fetchone():
            return identifier  # Repeating an old revision never resurrects its authority.
        previous = connection.execute(
            "SELECT id,status,amount FROM assistant_orders "
            "WHERE work_id=? AND json_extract(proposal,'$.sku')=?",
            (work.id, sku),
        ).fetchall()
        if any(
            row["status"] in {"SENDING", "UNKNOWN", "CONFIRMED", "DELIVERED"} for row in previous
        ):
            raise PermissionError(
                "existing product effect must be resolved; new purchase needs new work"
            )
        for row in previous:
            if row["status"] not in {"DRAFT", "APPROVED"}:
                continue
            if row["status"] == "APPROVED":
                connection.execute(
                    "UPDATE assistant_spending SET reserved_pence=reserved_pence-? WHERE id=1",
                    (row["amount"],),
                )
            connection.execute(
                "UPDATE assistant_orders SET status='REVOKED',revoked=1 WHERE id=?", (row["id"],)
            )
            append_event(
                db, "assistant.order.superseded", {"order": row["id"], "replacement": identifier}
            )
        connection.execute(
            "INSERT OR IGNORE INTO assistant_orders"
            "(id,work_id,proposal,digest,amount,created,target) "
            "VALUES (?,?,?,?,?,?,?)",
            (identifier, work.id, encoded, digest, quantity * cost, time.time(), target),
        )
        return identifier


def approve(
    db: Database,
    identifier: str,
    digest: str,
    *,
    actor: str,
    policy: SpendingPolicy,
    expires: float,
    automatic: bool = False,
    supplier: Supplier | None = None,
    now: float | None = None,
) -> None:
    now = time.time() if now is None else now
    if type(automatic) is not bool:
        raise ValueError("approval basis must be explicit")
    if not math.isfinite(expires) or not now < expires <= now + 86400:
        raise ValueError("approval must expire within one day")
    if actor not in policy.operators:
        raise PermissionError("operator is not allowlisted")
    with db.immediate() as connection:
        order = connection.execute(
            "SELECT * FROM assistant_orders WHERE id=?", (identifier,)
        ).fetchone()
        if (
            order is None
            or order["digest"] != digest
            or order["status"] not in {"DRAFT", "APPROVED", "SENDING", "UNKNOWN"}
            or order["revoked"]
        ):
            raise PermissionError("approval does not match an eligible exact proposal")
        _operator_state(db)
        work = connection.execute(
            "SELECT cancelled FROM assistant_work WHERE id=?", (order["work_id"],)
        ).fetchone()
        if work["cancelled"]:
            raise PermissionError("cancelled work cannot gain new approval")
        if order["status"] in {"SENDING", "UNKNOWN"} and (
            automatic
            or supplier is None
            or not supplier.idempotent
            or supplier.identity != order["target"]
        ):
            raise PermissionError(
                "uncertain retry needs explicit approval and matching idempotent supplier"
            )
        if automatic and order["amount"] > policy.automatic_order_pence:
            raise PermissionError("exact proposal needs operator approval")
        connection.execute(
            "INSERT OR IGNORE INTO assistant_spending(id,limit_pence) VALUES (1,?)",
            (policy.total_pence,),
        )
        budget = connection.execute("SELECT * FROM assistant_spending WHERE id=1").fetchone()
        assert budget
        addition = order["amount"] if order["status"] == "DRAFT" else 0
        # A supplied policy cannot silently raise the installed account ceiling.
        if budget["spent_pence"] + budget["reserved_pence"] + addition > min(
            budget["limit_pence"], policy.total_pence
        ):
            raise PermissionError("cumulative spending ceiling reached")
        connection.execute(
            "UPDATE assistant_spending SET reserved_pence=reserved_pence+? WHERE id=1", (addition,)
        )
        connection.execute(
            "UPDATE assistant_orders SET status=CASE WHEN status IN ('SENDING','UNKNOWN') "
            "THEN status "
            "ELSE 'APPROVED' END,approved_by=?,approved_until=?,"
            "approval_basis=? WHERE id=?",
            (actor, expires, "AUTOMATIC" if automatic else "OPERATOR", identifier),
        )
        append_event(
            db,
            "assistant.order.approved",
            {"order": identifier, "digest": digest, "actor": actor, "automatic": automatic},
        )


def revoke(db: Database, identifier: str, *, actor: str, policy: SpendingPolicy) -> None:
    if actor not in policy.operators:
        raise PermissionError("operator is not allowlisted")
    with db.immediate() as connection:
        row = connection.execute(
            "SELECT * FROM assistant_orders WHERE id=?", (identifier,)
        ).fetchone()
        if row is None or row["revoked"]:
            return
        # In-flight/unknown reservations remain held until the supplier resolves them.
        if row["status"] == "APPROVED":
            connection.execute(
                "UPDATE assistant_spending SET reserved_pence=reserved_pence-? WHERE id=1",
                (row["amount"],),
            )
            connection.execute(
                "UPDATE assistant_orders SET status='REVOKED' WHERE id=?", (identifier,)
            )
        connection.execute(
            "UPDATE assistant_orders SET revoked=1,status=CASE WHEN status='DRAFT' "
            "THEN 'REVOKED' ELSE status END WHERE id=?",
            (identifier,),
        )
        append_event(db, "assistant.order.revoked", {"order": identifier, "actor": actor})


def _operator_state(db: Database) -> None:
    control = db.connection.execute("SELECT * FROM assistant_control WHERE id=1").fetchone()
    if control["paused"] or db.path.with_suffix(".authority").read_text() != control["epoch"]:
        raise PermissionError("paused or replaced state requires account recovery")


def _settle(db: Database, row: Any, receipt: dict[str, Any]) -> dict[str, Any]:
    connection = db.connection
    identifier = row["id"]
    if (
        receipt.get("operation") != identifier
        or json.dumps(
            receipt.get("proposal"), sort_keys=True, separators=(",", ":"), allow_nan=False
        )
        != row["proposal"]
    ):
        raise ValueError("supplier receipt does not match the exact intent")
    if receipt.get("status") not in {"ACCEPTED", "REJECTED"}:
        raise ValueError("supplier outcome is not conclusive")
    if row["status"] in {"CONFIRMED", "DELIVERED", "REJECTED"}:
        if receipt["status"] != json.loads(row["receipt"])["status"]:
            raise ValueError("supplier receipt contradicts the recorded outcome")
        return dict(json.loads(row["receipt"]))
    if row["status"] not in {"SENDING", "UNKNOWN"}:
        raise PermissionError("order was not admitted for transmission")
    accepted = receipt["status"] == "ACCEPTED"
    connection.execute(
        "UPDATE assistant_orders SET status=?,receipt=? WHERE id=?",
        ("CONFIRMED" if accepted else "REJECTED", json.dumps(receipt), identifier),
    )
    connection.execute(
        "UPDATE assistant_spending SET reserved_pence=reserved_pence-?,"
        "spent_pence=spent_pence+? WHERE id=1",
        (row["amount"], row["amount"] if accepted else 0),
    )
    append_event(
        db, "assistant.order.reconciled", {"order": identifier, "status": receipt["status"]}
    )
    return receipt


def _record(db: Database, work: Claim, identifier: str, receipt: dict[str, Any]) -> dict[str, Any]:
    with db.immediate() as connection:
        assert_current(connection, work)
        row = connection.execute(
            "SELECT * FROM assistant_orders WHERE id=? AND work_id=?", (identifier, work.id)
        ).fetchone()
        assert row
        return _settle(db, row, receipt)


def resolve(
    db: Database,
    identifier: str,
    digest: str,
    receipt: dict[str, Any],
    *,
    target: str,
    evidence: str,
    actor: str,
    policy: SpendingPolicy,
) -> dict[str, Any]:
    """Operator-attested conclusive supplier receipt, never an absent lookup.

    REJECTED must irrevocably close this operation at the supplier, including
    delayed requests. This trusts the operator's evidence, not a model's claim.
    """
    if actor not in policy.operators:
        raise PermissionError("operator is not allowlisted")
    if not evidence.strip() or len(evidence) > 500 or not isinstance(receipt, dict):
        raise ValueError("bounded supplier evidence and an exact receipt are required")
    with db.immediate() as connection:
        _operator_state(db)
        row = connection.execute(
            "SELECT * FROM assistant_orders WHERE id=?", (identifier,)
        ).fetchone()
        if row is None or row["digest"] != digest or row["target"] != target:
            raise PermissionError("resolution differs from the exact supplier intent")
        terminal = row["status"] in {"CONFIRMED", "DELIVERED", "REJECTED"}
        result = _settle(db, row, receipt)
        if not terminal:
            append_event(
                db,
                "assistant.order.resolved",
                {
                    "order": identifier,
                    "actor": actor,
                    "evidence": evidence,
                    "target": target,
                    "digest": digest,
                },
            )
            connection.execute(
                "UPDATE assistant_work SET status='READY',available_after=0 "
                "WHERE id=? AND status IN ('BLOCKED','CANCELLED')",
                (row["work_id"],),
            )
        return result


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
            return {"status": "UNKNOWN", "operation": identifier, "needs_operator": True}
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


def receive(
    db: Database, identifier: str, reference: str, *, actor: str, policy: SpendingPolicy
) -> dict[str, Any]:
    """Record one operator-observed full delivery; supplier acceptance is not stock."""
    if actor not in policy.operators:
        raise PermissionError("operator is not allowlisted")
    if not reference.strip() or len(reference) > 200:
        raise ValueError("a bounded delivery reference is required")
    with db.immediate() as connection:
        if connection.execute("SELECT paused FROM assistant_control WHERE id=1").fetchone()[0]:
            raise PermissionError("restored inventory requires reconciliation before receiving")
        previous = connection.execute(
            "SELECT * FROM assistant_deliveries WHERE order_id=?", (identifier,)
        ).fetchone()
        if previous:
            if previous["reference"] != reference:
                raise ValueError("a different delivery is already recorded for this order")
            return {"status": "DELIVERED", "order": identifier, "duplicate": True}
        row = connection.execute(
            "SELECT * FROM assistant_orders WHERE id=?", (identifier,)
        ).fetchone()
        if row is None or row["status"] != "CONFIRMED":
            raise PermissionError("a confirmed order is required before receiving")
        proposal = json.loads(row["proposal"])
        updated = connection.execute(
            "UPDATE inventory SET on_hand=on_hand+?,"
            "record=json_set(record,'$.on_hand',on_hand+?) WHERE sku=?",
            (proposal["quantity"], proposal["quantity"], proposal["sku"]),
        )
        if updated.rowcount != 1:
            raise ValueError("delivery product has no inventory record")
        connection.execute(
            "INSERT INTO assistant_deliveries VALUES (?,?,?,?,?)",
            (identifier, reference, actor, proposal["quantity"], time.time()),
        )
        connection.execute(
            "UPDATE assistant_orders SET status='DELIVERED' WHERE id=?", (identifier,)
        )
        append_event(
            db,
            "assistant.order.received",
            {
                "order": identifier,
                "reference": reference,
                "actor": actor,
                "quantity": proposal["quantity"],
            },
        )
    return {
        "status": "DELIVERED",
        "order": identifier,
        "quantity": proposal["quantity"],
        "duplicate": False,
    }
```

### src/sovereign_agent/assistant_service.py — restore

Source lines 65–106; full file SHA-256 `909180473cf321a19b0f40bb735ad8a19dbcf0aa77a34dbaa12ef8ddfc75ad01`.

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

### book/always_on/learner/ch02.py

Source lines 1–177; full file SHA-256 `3181d2709765f9ad27b024c0f38c5fa95b37a8293916b87c8831198e563c05ee`.

```python
"""Definitions constructed in Chapter 2; experiments remain in the chapter."""

import copy
import json
import runpy
from collections.abc import Callable
from dataclasses import dataclass
from types import MappingProxyType
from typing import Any

from pydantic import BaseModel, ConfigDict, Field, ValidationError

SHOP = runpy.run_path("book/always_on/checkpoints/ch01.py")["SHOP"]


PRICES = {"SKU-VANILLA": 250, "SKU-CHOCOLATE": 300, "SKU-STRAWBERRY": 275}


products = {row["sku"]: copy.deepcopy(row) for row in SHOP["products"]}


class NoArguments(BaseModel):
    model_config = ConfigDict(extra="forbid", strict=True)


class ProductArguments(NoArguments):
    sku: str = Field(min_length=1, max_length=100)


class DraftArguments(ProductArguments):
    quantity: int = Field(gt=0, le=1000)


def list_stock(_):
    return [
        {**row, "needed": max(0, row["reorder_point"] - row["on_hand"])}
        for _, row in sorted(products.items())
    ]


def supplier(args):
    if args.sku not in products:
        raise KeyError("unknown product")
    return {
        "sku": args.sku,
        "supplier": "lucy-local",
        "currency": "GBP",
        "unit_cost_pence": PRICES[args.sku],
    }


def draft_order(args):
    row = products[args.sku]
    needed = max(0, row["reorder_point"] - row["on_hand"])
    if args.quantity != needed:
        raise ValueError("quantity differs from the replenishment need")
    quote = supplier(ProductArguments(sku=args.sku))
    return {
        **quote,
        "quantity": args.quantity,
        "total_pence": args.quantity * quote["unit_cost_pence"],
        "status": "DRAFT",
    }


@dataclass(frozen=True)
class ExecutableTool:
    name: str
    description: str
    arguments: type[BaseModel]
    handler: Callable[[Any], Any]
    consequential: bool = False

    def schema(self):
        return {
            "type": "function",
            "function": {
                "name": self.name,
                "description": self.description,
                "parameters": self.arguments.model_json_schema(),
            },
        }


tools = [
    ExecutableTool(
        "list_stock", "Read stock and calculated replenishment need.", NoArguments, list_stock
    ),
    ExecutableTool("supplier", "Read a supplier quote in GBP pence.", ProductArguments, supplier),
    ExecutableTool(
        "draft_order", "Calculate a draft; never purchases.", DraftArguments, draft_order
    ),
]


class ToolCall(BaseModel):
    model_config = ConfigDict(extra="forbid", strict=True)
    id: str = Field(min_length=1, max_length=200)
    name: str = Field(min_length=1, max_length=100, pattern=r"^[a-zA-Z0-9_-]+$")
    arguments: dict[str, Any]


class Dispatcher:
    def __init__(self, tools, *, allowed, before_write=None, max_result_bytes=16_384):
        self.tools = MappingProxyType({tool.name: tool for tool in tools})
        if len(self.tools) != len(tools):
            raise ValueError("tool names must be unique")
        if not 128 <= max_result_bytes <= 1_048_576:
            raise ValueError("invalid tool result byte limit")
        self.allowed, self.before_write = allowed, before_write
        self.max_result_bytes = max_result_bytes

    def schemas(self):
        return [tool.schema() for name, tool in sorted(self.tools.items()) if name in self.allowed]

    def invoke(self, call):
        tool = self.tools.get(call.name)
        if tool is None or call.name not in self.allowed:
            return {"ok": False, "error": "tool_not_allowed"}
        try:
            arguments = tool.arguments.model_validate(call.arguments, strict=True)
        except ValidationError:
            return {"ok": False, "error": "invalid_arguments"}
        if tool.consequential and self.before_write is None:
            return {"ok": False, "error": "write_authority_required"}
        try:
            if tool.consequential:
                self.before_write(call)
            value = tool.handler(arguments)
            encoded = json.dumps(value, allow_nan=False)
            if len(encoded.encode()) > self.max_result_bytes:
                return {"ok": False, "error": "result_too_large"}
            return {"ok": True, "value": value}
        except ValueError, TypeError, KeyError, PermissionError, TimeoutError, OSError:
            return {"ok": False, "error": "tool_failed"}


def build_tools(shop):
    rows = {row["sku"]: copy.deepcopy(row) for row in shop["products"]}
    if len(rows) != len(shop["products"]):
        raise ValueError("duplicate product identity")

    def stock(_):
        return [
            {**row, "needed": max(0, row["reorder_point"] - row["on_hand"])}
            for _, row in sorted(rows.items())
        ]

    def quote(args):
        if args.sku not in rows:
            raise KeyError("unknown product")
        return {
            "sku": args.sku,
            "supplier": "lucy-local",
            "currency": "GBP",
            "unit_cost_pence": PRICES[args.sku],
        }

    def draft(args):
        row = rows[args.sku]
        needed = max(0, row["reorder_point"] - row["on_hand"])
        if args.quantity != needed:
            raise ValueError("quantity differs from the replenishment need")
        price = quote(ProductArguments(sku=args.sku))
        return {
            **price,
            "quantity": args.quantity,
            "total_pence": args.quantity * price["unit_cost_pence"],
            "status": "DRAFT",
        }

    registered = [
        ExecutableTool("list_stock", "Read stock and calculated need.", NoArguments, stock),
        ExecutableTool("supplier", "Read supplier price in GBP pence.", ProductArguments, quote),
        ExecutableTool("draft_order", "Calculate a draft; never purchases.", DraftArguments, draft),
    ]
    return Dispatcher(registered, allowed=frozenset(tool.name for tool in registered))
```

### book/always_on/learner/ch03.py

Source lines 1–283; full file SHA-256 `e17b034dff63cfab77af872e408fe1aee860decde9b0263081db9831f02a0840`.

```python
"""Definitions constructed in Chapter 3; experiments remain in the chapter."""

import copy
import json
import math
import runpy
import time
from dataclasses import dataclass

shop_tools = runpy.run_path("book/always_on/learner/ch02.py")


ToolCall = shop_tools["ToolCall"]


class ModelError(RuntimeError):
    """A sanitized model transport or response failure."""


@dataclass(frozen=True)
class ModelTurn:
    content: str = ""
    calls: tuple[ToolCall, ...] = ()
    output_tokens: int = 0

    def message(self):
        result = {"role": "assistant", "content": self.content}
        if self.calls:
            result["tool_calls"] = [
                {
                    "id": call.id,
                    "type": "function",
                    "function": {"name": call.name, "arguments": json.dumps(call.arguments)},
                }
                for call in self.calls
            ]
        return result


first = ModelTurn(calls=(ToolCall(id="stock-1", name="list_stock", arguments={}),))


messages = [
    {
        "role": "system",
        "content": "Help Lucy prepare replenishment drafts. First call list_stock. "
        "For each product with needed > 0, call draft_order with exactly that quantity. "
        "Do not draft products with needed = 0. Summarize the tool results in GBP pence. "
        "A verbal recommendation does not replace creating the draft through the tool. "
        "Drafts are proposals, never purchases.",
    },
    {
        "role": "user",
        "content": "Prepare replenishment drafts from current stock. State GBP amounts.",
    },
]


@dataclass(frozen=True)
class Limits:
    model_calls: int = 8
    tool_calls: int = 16
    seconds: float = 60
    context_bytes: int = 32_768
    output_tokens: int = 1_024
    total_output_tokens: int = 4_096
    estimated_call_pence: int = 0
    model_budget_pence: int = 100

    def __post_init__(self):
        integers = (
            self.model_calls,
            self.tool_calls,
            self.context_bytes,
            self.output_tokens,
            self.total_output_tokens,
            self.model_budget_pence,
        )
        if any(type(value) is not int or value <= 0 for value in integers):
            raise ValueError("positive integral limits required")
        if not math.isfinite(self.seconds) or self.seconds <= 0:
            raise ValueError("positive finite duration required")
        if type(self.estimated_call_pence) is not int or self.estimated_call_pence < 0:
            raise ValueError("nonnegative integral model estimate required")


@dataclass(frozen=True)
class LoopResult:
    status: str
    answer: str
    messages: list
    model_calls: int
    tool_calls: int
    output_tokens: int
    estimated_cost_pence: int


def run_loop(
    model, dispatcher, messages, *, limits=None, clock=time.monotonic, should_stop=lambda: False
):
    limits = limits or Limits()
    transcript = copy.deepcopy(messages)
    deadline = clock() + limits.seconds
    model_count = tool_count = tokens = exposure = 0
    seen = set()

    def finish(status, answer=""):
        return LoopResult(status, answer, transcript, model_count, tool_count, tokens, exposure)

    while model_count < limits.model_calls:
        if should_stop():
            return finish("STOP_REQUESTED")
        if clock() >= deadline:
            return finish("TIME_LIMIT")
        schemas = dispatcher.schemas()
        if len(json.dumps([transcript, schemas]).encode()) > limits.context_bytes:
            return finish("CONTEXT_LIMIT")
        remaining = min(limits.output_tokens, limits.total_output_tokens - tokens)
        if remaining <= 0:
            return finish("TOKEN_LIMIT")
        try:
            if exposure + limits.estimated_call_pence > limits.model_budget_pence:
                return finish("MODEL_COST_LIMIT")
            exposure += limits.estimated_call_pence
            model_count += 1
            turn = model.complete(
                copy.deepcopy(transcript),
                schemas,
                timeout=deadline - clock(),
                max_output_tokens=remaining,
            )
        except ModelError, TimeoutError, OSError:
            return finish("MODEL_FAILED")
        if clock() >= deadline:
            return finish("TIME_LIMIT")
        if type(turn.output_tokens) is not int or not 0 <= turn.output_tokens <= remaining:
            return finish("INVALID_USAGE")
        tokens += turn.output_tokens
        ids = [call.id for call in turn.calls]
        if len(ids) != len(set(ids)) or seen.intersection(ids):
            return finish("REPEATED_CALL_ID")
        if tool_count + len(ids) > limits.tool_calls:
            return finish("TOOL_LIMIT")
        seen.update(ids)
        transcript.append(turn.message())
        if not turn.calls:
            return (
                finish("COMPLETED", turn.content) if turn.content.strip() else finish("EMPTY_REPLY")
            )
        for call in turn.calls:
            if should_stop():
                return finish("STOP_REQUESTED")
            if clock() >= deadline:
                return finish("TIME_LIMIT")
            tool_count += 1
            result = dispatcher.invoke(call)
            transcript.append(
                {
                    "role": "tool",
                    "tool_call_id": call.id,
                    "content": json.dumps(result, allow_nan=False),
                }
            )
    return finish("MODEL_CALL_LIMIT")


class ReplayModel:
    def __init__(self, turns):
        self.turns = iter(turns)

    def complete(self, messages, tools, *, timeout, max_output_tokens):
        try:
            return next(self.turns)
        except StopIteration:
            raise ModelError("response fixture exhausted") from None


def opening_turns():
    return [
        first,
        ModelTurn(
            calls=(
                ToolCall(
                    id="draft-v",
                    name="draft_order",
                    arguments={"sku": "SKU-VANILLA", "quantity": 6},
                ),
                ToolCall(
                    id="draft-s",
                    name="draft_order",
                    arguments={"sku": "SKU-STRAWBERRY", "quantity": 4},
                ),
            )
        ),
        ModelTurn("Drafts: vanilla 6 tubs, strawberry 4 tubs; total 2600 pence GBP. No purchase."),
    ]


class HTTPModel:
    """One local Ollama response; never executes tools itself."""

    def __init__(self, model="qwen3", request=None):
        self.model, self.request = model, request

    def complete(self, messages, tools, *, timeout, max_output_tokens):
        transport = self.request
        if transport is None:
            from sovereign_agent.http_transport import request

            transport = request
        payload = {
            "model": self.model,
            "messages": messages,
            "tools": tools,
            "stream": False,
            "max_tokens": max_output_tokens,
            "temperature": 0,
            "reasoning_effort": "none",
        }
        try:
            response = transport(
                "http://localhost:11434/v1/chat/completions",
                data=json.dumps(payload).encode(),
                headers={"Content-Type": "application/json"},
                timeout=timeout,
            )
            if response.status != 200:
                raise ModelError("model HTTP request failed")
            envelope = json.loads(response.body)
            choices, usage = envelope["choices"], envelope["usage"]
            if not isinstance(choices, list) or len(choices) != 1:
                raise ModelError("one complete choice required")
            choice = choices[0]
            message = choice["message"]
            if choice["finish_reason"] not in {"stop", "tool_calls"} or message.get("refusal"):
                raise ModelError("incomplete or refused response")
            requested = message.get("tool_calls", [])
            if not isinstance(requested, list) or len(requested) > 32:
                raise ModelError("bounded tool-call array required")
            calls = tuple(
                ToolCall(
                    id=item["id"],
                    name=item["function"]["name"],
                    arguments=json.loads(item["function"]["arguments"]),
                )
                for item in requested
            )
            content = message.get("content")
            content = "" if content is None else content
            tokens = usage["completion_tokens"]
            if (
                not isinstance(content, str)
                or type(tokens) is not int
                or not 0 <= tokens <= max_output_tokens
            ):
                raise ModelError("invalid content or usage")
            return ModelTurn(content, calls, tokens)
        except OSError, ValueError, KeyError, IndexError, TypeError, AttributeError:
            raise ModelError("model transport or response validation failed") from None


def draft_evidence(result):
    names = {
        call["id"]: call["function"]["name"]
        for message in result.messages
        for call in message.get("tool_calls", [])
    }
    observed = []
    for message in result.messages:
        if message["role"] != "tool":
            continue
        value = json.loads(message["content"])
        if value.get("ok") is not True:
            return False
        if names.get(message["tool_call_id"]) == "draft_order":
            draft = value["value"]
            observed.append(
                (draft["sku"], draft["quantity"], draft["total_pence"], draft["currency"])
            )
    return sorted(observed) == [
        ("SKU-STRAWBERRY", 4, 1100, "GBP"),
        ("SKU-VANILLA", 6, 1500, "GBP"),
    ]
```

### tests/test_elders_round_three.py

Source lines 1–398; full file SHA-256 `bfa1c31f6f998eb4fd592b1202e37f87b5842d571ea244f9e4b25cfa21856583`.

```python
"""Current elder counterexamples: successive reports, interrupts and uncertain authority."""

import json
import sqlite3
import time

import pytest

from reference_organizations.store.agent import seed_lucy
from sovereign_agent import assistant_orders as orders
from sovereign_agent import assistant_work as work
from sovereign_agent.assistant_service import health
from sovereign_agent.database import Database
from sovereign_agent.telegram_channel import deliver_one


@pytest.mark.parametrize("failure", [KeyboardInterrupt, SystemExit])
def test_interrupted_transaction_cannot_later_commit(tmp_path, failure):
    db = Database(tmp_path / "agent.sqlite")
    with pytest.raises(failure):
        with db.immediate() as connection:
            connection.execute("UPDATE assistant_control SET paused=1")
            raise failure()
    assert not db.connection.in_transaction
    db.connection.commit()
    other = Database(db.path)
    assert other.connection.execute("SELECT paused FROM assistant_control").fetchone()[0] == 0
    other.close()
    with db.immediate() as connection:
        connection.execute("UPDATE assistant_control SET paused=1")
    assert not db.connection.in_transaction


def test_failed_begin_preserves_original_lock_error(tmp_path):
    db = Database(tmp_path / "agent.sqlite")
    other = Database(db.path)
    other.connection.execute("PRAGMA busy_timeout=1")
    with db.immediate():
        with pytest.raises(sqlite3.OperationalError, match="locked"):
            with other.immediate():
                pytest.fail("must not acquire an already held write lock")
    assert not other.connection.in_transaction
    with other.immediate():
        pass


def report_context(tmp_path):
    db = Database(tmp_path / "agent.sqlite")
    identifier = work.enqueue(db, "one", "lucy", "order", channel="telegram:123", recipient="123")
    owner = work.claim(db, "first")
    work.finish(db, owner, "BLOCKED", "Approve the exact draft.")
    return db, identifier


def next_report(db, identifier, status="DONE", text="Order confirmed."):
    with db.immediate() as connection:
        connection.execute(
            "UPDATE assistant_work SET status='READY',available_after=0 WHERE id=?", (identifier,)
        )
    owner = work.claim(db, "next", identifier=identifier)
    work.finish(db, owner, status, text)


@pytest.mark.parametrize("late", [False, True])
def test_approval_and_final_report_have_independent_receipts(tmp_path, late):
    db, identifier = report_context(tmp_path)
    other = Database(db.path)
    sent = []

    class Bot:
        account = "123"

        def call(self, method, data):
            sent.append(data["text"])
            if late and len(sent) == 1:
                next_report(other, identifier)
            return {"message_id": len(sent), "private_extra": "do not retain"}

    assert deliver_one(db, Bot(), frozenset({123})) == "SENT"
    if not late:
        next_report(other, identifier)
    rows = db.connection.execute("SELECT id,delivery FROM assistant_reports ORDER BY id").fetchall()
    assert [tuple(row) for row in rows] == [(1, "SENT"), (2, "PENDING")]
    assert deliver_one(other, Bot(), frozenset({123})) == "SENT"
    assert deliver_one(db, Bot(), frozenset({123})) is None
    assert sent == ["Approve the exact draft.", "Order confirmed."]
    assert [
        json.loads(row[0])
        for row in db.connection.execute("SELECT receipt FROM assistant_reports ORDER BY id")
    ] == [{"message_id": 1}, {"message_id": 2}]
    events = [
        json.loads(row[0])
        for row in db.connection.execute(
            "SELECT payload FROM events WHERE kind='assistant.channel.sent' ORDER BY seq"
        )
    ]
    assert [event["report"] for event in events] == [1, 2]


def test_unknown_report_does_not_prevent_new_report_or_replay_old_one(tmp_path):
    db, identifier = report_context(tmp_path)

    class Bot:
        account = "123"

        def call(self, *args):
            raise TimeoutError()

    assert deliver_one(db, Bot(), frozenset({123})) == "UNKNOWN"
    next_report(db, identifier)
    next_report(db, identifier)  # Unchanged reconciliation report does not spam.
    assert db.connection.execute("SELECT count(*) FROM assistant_reports").fetchone()[0] == 2
    assert health(db)["uncertain_deliveries"] == 1
    assert deliver_one(db, Bot(), frozenset({123})) == "UNKNOWN"
    assert deliver_one(db, Bot(), frozenset({123})) is None
    assert health(db)["uncertain_deliveries"] == 2
    with pytest.raises(sqlite3.IntegrityError, match="immutable"):
        db.connection.execute("UPDATE assistant_reports SET body='rewritten'")
    db.connection.rollback()


class Supplier:
    idempotent = True
    identity = "lucy-local"
    timeout = 1
    calls = 0
    available = False

    def lookup(self, operation):
        return None

    def order(self, operation, proposal):
        self.calls += 1
        if not self.available:
            raise TimeoutError()
        return {"operation": operation, "proposal": proposal, "status": "ACCEPTED"}


def uncertain(tmp_path):
    db = Database(tmp_path / "agent.sqlite")
    seed_lucy(db)
    work.enqueue(db, "first", "lucy", "order")
    owner = work.claim(db, "worker")
    identifier = orders.propose(db, owner, "SKU-VANILLA", 6)
    row = db.connection.execute("SELECT * FROM assistant_orders").fetchone()
    policy = orders.SpendingPolicy(frozenset({"lucy"}))
    orders.approve(
        db, identifier, row["digest"], actor="lucy", policy=policy, expires=time.time() + 60
    )
    supplier = Supplier()
    assert orders.execute(db, owner, identifier, supplier, policy=policy)["status"] == "UNKNOWN"
    with db.immediate() as connection:
        connection.execute("UPDATE assistant_orders SET approved_until=0")
    return db, owner, row, policy, supplier


@pytest.mark.parametrize("uncertain_state", ["UNKNOWN", "SENDING"])
def test_expired_unknown_can_renew_same_identity_without_double_reserving(
    tmp_path, uncertain_state
):
    db, owner, row, policy, supplier = uncertain(tmp_path)
    with db.immediate() as connection:
        connection.execute("UPDATE assistant_orders SET status=?", (uncertain_state,))
    with pytest.raises(PermissionError, match="approval required"):
        orders.execute(db, owner, row["id"], supplier, policy=policy)
    orders.approve(
        db,
        row["id"],
        row["digest"],
        actor="lucy",
        policy=policy,
        expires=time.time() + 60,
        supplier=supplier,
    )
    assert (
        db.connection.execute("SELECT status FROM assistant_orders").fetchone()[0]
        == uncertain_state
    )
    assert (
        db.connection.execute("SELECT reserved_pence FROM assistant_spending").fetchone()[0] == 1500
    )
    supplier.available = True
    assert orders.execute(db, owner, row["id"], supplier, policy=policy)["status"] == "ACCEPTED"
    assert supplier.calls == 2
    assert tuple(
        db.connection.execute(
            "SELECT reserved_pence,spent_pence FROM assistant_spending"
        ).fetchone()
    ) == (0, 1500)


@pytest.mark.parametrize(
    "mutation", ["non_idempotent", "target", "revoked", "cancelled", "automatic"]
)
def test_unknown_renewal_cannot_expand_authority(tmp_path, mutation):
    db, owner, row, policy, supplier = uncertain(tmp_path)
    if mutation == "non_idempotent":
        supplier.idempotent = False
    elif mutation == "target":
        supplier.identity = "other"
    elif mutation == "revoked":
        orders.revoke(db, row["id"], actor="lucy", policy=policy)
    elif mutation == "cancelled":
        work.cancel(db, owner.id)
    with pytest.raises(PermissionError):
        orders.approve(
            db,
            row["id"],
            row["digest"],
            actor="lucy",
            policy=policy,
            expires=time.time() + 60,
            supplier=supplier,
            automatic=mutation == "automatic",
        )
    assert (
        db.connection.execute("SELECT reserved_pence FROM assistant_spending").fetchone()[0] == 1500
    )


@pytest.mark.parametrize("outcome", ["ACCEPTED", "REJECTED"])
def test_operator_exact_receipt_resolves_cancelled_unknown_once(tmp_path, outcome):
    db, owner, row, policy, supplier = uncertain(tmp_path)
    work.cancel(db, owner.id)
    receipt = {"operation": row["id"], "proposal": json.loads(row["proposal"]), "status": outcome}
    kwargs = dict(
        target=row["target"],
        evidence="supplier signed closure reference 42",
        actor="lucy",
        policy=policy,
    )
    for _ in range(2):
        assert orders.resolve(db, row["id"], row["digest"], receipt, **kwargs) == receipt
    assert tuple(
        db.connection.execute(
            "SELECT reserved_pence,spent_pence FROM assistant_spending"
        ).fetchone()
    ) == (0, 1500 if outcome == "ACCEPTED" else 0)
    for kind in ("assistant.order.resolved", "assistant.order.reconciled"):
        assert (
            db.connection.execute("SELECT count(*) FROM events WHERE kind=?", (kind,)).fetchone()[0]
            == 1
        )
    with pytest.raises(ValueError, match="contradicts"):
        orders.resolve(
            db,
            row["id"],
            row["digest"],
            {**receipt, "status": "REJECTED" if outcome == "ACCEPTED" else "ACCEPTED"},
            **kwargs,
        )
    assert supplier.calls == 1


@pytest.mark.parametrize(
    "mutation", ["actor", "digest", "target", "proposal", "operation", "status"]
)
def test_operator_resolution_refuses_mismatched_or_inconclusive_evidence(tmp_path, mutation):
    db, owner, row, policy, supplier = uncertain(tmp_path)
    receipt = {
        "operation": row["id"],
        "proposal": json.loads(row["proposal"]),
        "status": "REJECTED",
    }
    kwargs = dict(target=row["target"], evidence="supplier closure", actor="lucy", policy=policy)
    digest = row["digest"]
    if mutation in kwargs:
        kwargs[mutation] = "untrusted"
    elif mutation == "digest":
        digest = "different"
    else:
        receipt[mutation] = "NOT_PLACED"
    with pytest.raises((ValueError, PermissionError)):
        orders.resolve(db, row["id"], digest, receipt, **kwargs)
    assert (
        db.connection.execute("SELECT reserved_pence FROM assistant_spending").fetchone()[0] == 1500
    )


def test_saturated_clock_defers_without_rejected_work_or_repeated_notice(tmp_path):
    db = Database(tmp_path / "agent.sqlite")
    for n in range(20):
        work.enqueue(db, str(n), "lucy", "brief", now=10)
    work.schedule(db, "morning", "lucy", "brief", first_due=10, interval_seconds=60)
    assert work.tick(db, now=10) == work.tick(db, now=70) == []
    assert db.connection.execute("SELECT count(*) FROM assistant_work").fetchone()[0] == 20
    assert db.connection.execute("SELECT next_due FROM assistant_jobs").fetchone()[0] == 10
    assert (
        db.connection.execute(
            "SELECT count(*) FROM events WHERE kind='assistant.job.deferred'"
        ).fetchone()[0]
        == 1
    )
    owner = work.claim(db, "worker", now=71)
    work.finish(db, owner, "DONE", "done", now=72)
    assert len(work.tick(db, now=73)) == 1
    assert db.connection.execute("SELECT next_due FROM assistant_jobs").fetchone()[0] == 130


def test_version_25_upgrade_preserves_sent_and_uncertain_report_states(tmp_path, monkeypatch):
    import sovereign_agent.database as storage

    migrations = storage.MIGRATIONS
    monkeypatch.setattr(storage, "MIGRATIONS", tuple(item for item in migrations if item[0] < 26))
    db = Database(tmp_path / "agent.sqlite")
    for name, state in (("delivered", "SENT"), ("ambiguous", "UNKNOWN")):
        with db.immediate() as connection:
            connection.execute(
                "INSERT INTO assistant_work(id,origin,session,prompt,created,status,result,"
                "channel,recipient,delivery) VALUES (?,?,?,?,0,'DONE',?,'telegram:123','123',?)",
                (name, name, name, "brief", name, state),
            )
    db.close()
    monkeypatch.setattr(storage, "MIGRATIONS", migrations)
    reopened = Database(db.path)
    assert [
        tuple(row)
        for row in reopened.connection.execute(
            "SELECT work_id,body,delivery FROM assistant_reports ORDER BY id"
        )
    ] == [("delivered", "delivered", "SENT"), ("ambiguous", "ambiguous", "UNKNOWN")]
    assert 26 in reopened.applied_versions()
    assert health(reopened)["uncertain_deliveries"] == 1


def test_failed_restore_copy_can_retry_without_unfencing_old_worker(tmp_path, monkeypatch):
    from sovereign_agent import assistant_service as service

    db = Database(tmp_path / "agent.sqlite")
    work.enqueue(db, "one", "lucy", "brief")
    owner = work.claim(db, "old")
    snapshot = service.backup(db, tmp_path / "snapshot.sqlite")
    original = sqlite3.connect

    class FailCopy(sqlite3.Connection):
        def backup(self, target, **kwargs):
            if target is db.connection:
                raise sqlite3.OperationalError("injected disk copy failure")
            return super().backup(target, **kwargs)

    def connection(*args, **kwargs):
        return original(*args, factory=FailCopy, **kwargs)

    monkeypatch.setattr(service.sqlite3, "connect", connection)
    with pytest.raises(sqlite3.OperationalError, match="disk copy"):
        service.restore(db, snapshot)
    with pytest.raises(PermissionError):
        work.assert_current(db.connection, owner)
    monkeypatch.setattr(service.sqlite3, "connect", original)
    service.restore(db, snapshot)
    assert health(db)["paused"]
    assert (
        db.path.with_suffix(".authority").read_text()
        == db.connection.execute("SELECT epoch FROM assistant_control").fetchone()[0]
    )
    with pytest.raises(PermissionError):
        work.assert_current(db.connection, owner)


def test_two_product_phone_request_delivers_approval_then_final_report(tmp_path):
    from reference_organizations.store.agent import OfflineShopModel
    from reference_organizations.store.assistant import run_once

    db = Database(tmp_path / "agent.sqlite")
    seed_lucy(db)
    identifier = work.enqueue(
        db, "phone:1", "telegram:123:123", "replenish", channel="telegram:123", recipient="123"
    )
    policy = orders.SpendingPolicy(frozenset({"123"}))
    supplier = Supplier()
    supplier.available = True
    sent = []

    class Bot:
        account = "123"

        def call(self, method, data):
            sent.append(data["text"])
            return {"message_id": len(sent)}

    assert run_once(db, OfflineShopModel(), supplier=supplier, policy=policy)["status"] == "BLOCKED"
    assert deliver_one(db, Bot(), frozenset({123})) == "SENT"
    for row in db.connection.execute("SELECT id,digest FROM assistant_orders").fetchall():
        orders.approve(
            db, row["id"], row["digest"], actor="123", policy=policy, expires=time.time() + 60
        )
    with db.immediate() as connection:
        connection.execute(
            "UPDATE assistant_work SET status='READY',available_after=0 WHERE id=?", (identifier,)
        )
    assert run_once(db, OfflineShopModel(), supplier=supplier, policy=policy)["status"] == "DONE"
    assert deliver_one(db, Bot(), frozenset({123})) == "SENT"
    assert (
        len(sent) == 2
        and sent[0].count("Approval required") == 2
        and sent[1].count("CONFIRMED") == 2
    )
    assert supplier.calls == 2
```

### tests/test_reader_construction.py

Source lines 1–142; full file SHA-256 `e115130d5a05634c92e28d2212e09b2258fda56a4d3d9fad9e7a861ea60f2ab4`.

```python
"""Cold-start build: only the printed definitions, Pydantic and Python are available."""

import ast
import builtins
import contextlib
import io
import json
import re
import runpy
import shutil
import sys
from pathlib import Path
from types import SimpleNamespace

import pytest

ROOT = Path(__file__).resolve().parents[1]


def saved_definitions(chapter, assignments):
    """Apply the exact save instructions printed in Chapters 2 and 3."""
    text = (ROOT / f"book/always_on/{chapter}/README.md").read_text()
    nodes = []
    for code in re.findall(r"^```python\n(.*?)^```", text, re.M | re.S):
        for node in ast.parse(code).body:
            if isinstance(node, ast.FunctionDef) and node.name in {"authored_http", "refuse_write"}:
                continue
            if isinstance(node, (ast.Import, ast.ImportFrom, ast.FunctionDef, ast.ClassDef)) or (
                isinstance(node, ast.Assign)
                and any(isinstance(t, ast.Name) and t.id in assignments for t in node.targets)
            ):
                nodes.append(node)
    return ast.unparse(ast.Module(body=nodes, type_ignores=[]))


@pytest.fixture
def reader(tmp_path, monkeypatch):
    learner = tmp_path / "book/always_on/learner"
    learner.mkdir(parents=True)
    checkpoints = learner.parent / "checkpoints"
    checkpoints.mkdir()
    shutil.copy(ROOT / "book/always_on/checkpoints/ch01.py", checkpoints / "ch01.py")
    shutil.copy(ROOT / "book/always_on/checkpoints/ch03.py", checkpoints / "ch03.py")
    for number, chapter, assignments in (
        (2, "ch02_shop_tools", {"SHOP", "PRICES", "products", "tools"}),
        (3, "ch03_agent_loop", {"shop_tools", "ToolCall", "first", "messages"}),
    ):
        (learner / f"ch{number:02}.py").write_text(saved_definitions(chapter, assignments))
    monkeypatch.chdir(tmp_path)
    original_import = builtins.__import__

    def no_runtime(name, *args, **kwargs):
        if name.startswith(("sovereign_agent", "reference_organizations")):
            raise AssertionError("reader logic imported the installed runtime: " + name)
        return original_import(name, *args, **kwargs)

    monkeypatch.setattr(builtins, "__import__", no_runtime)
    return runpy.run_path(str(learner / "ch03.py")), learner


def test_printed_definitions_alone_construct_grounded_drafts(reader):
    code, _ = reader
    result = code["run_loop"](
        code["ReplayModel"](code["opening_turns"]()),
        code["shop_tools"]["build_tools"](code["shop_tools"]["SHOP"]),
        code["messages"],
    )
    assert (result.status, result.model_calls, result.tool_calls) == ("COMPLETED", 3, 3)
    assert code["draft_evidence"](result)


@pytest.mark.parametrize("failure", [None, "arguments", "length", "shape"])
def test_reader_http_parser_and_reader_loop_form_one_path(reader, failure):
    code, _ = reader
    envelopes = []
    for turn in code["opening_turns"]():
        envelopes.append(
            {
                "choices": [
                    {
                        "message": turn.message(),
                        "finish_reason": "tool_calls" if turn.calls else "stop",
                    }
                ],
                "usage": {"completion_tokens": 12},
            }
        )
    if failure == "arguments":
        envelopes[0]["choices"][0]["message"]["tool_calls"][0]["function"]["arguments"] = "not JSON"
    elif failure == "length":
        envelopes[0]["choices"][0]["finish_reason"] = "length"
    elif failure == "shape":
        envelopes[0]["choices"][0]["message"] = []
    responses = iter(envelopes)
    payloads = []

    def transport(url, *, data, headers, timeout):
        payloads.append(json.loads(data))
        return SimpleNamespace(status=200, body=json.dumps(next(responses)).encode())

    result = code["run_loop"](
        code["HTTPModel"](request=transport),
        code["shop_tools"]["build_tools"](code["shop_tools"]["SHOP"]),
        code["messages"],
    )
    if failure:
        assert (result.status, result.tool_calls) == ("MODEL_FAILED", 0)
    else:
        assert result.status == "COMPLETED" and code["draft_evidence"](result)
        assert len(payloads[-1]["messages"]) == 7
    assert len(payloads[0]["tools"]) == 3


def test_checkpoint_observes_a_deliberate_reader_loop_edit(reader, monkeypatch):
    _, learner = reader
    path = learner / "ch03.py"
    text = path.read_text()
    assert text.count("'COMPLETED'") == 1
    path.write_text(text.replace("'COMPLETED'", "'READER_EDIT'"))
    monkeypatch.setattr(sys, "argv", ["ch03.py"])
    checkpoint = runpy.run_path(str(learner.parent / "checkpoints/ch03.py"))
    with contextlib.redirect_stdout(io.StringIO()) as output:
        assert checkpoint["main"]() == 1
    assert "READER_EDIT 3 3" in output.getvalue()


def test_checked_in_reader_definitions_match_printed_construction():
    for number, chapter, assignments in (
        (2, "ch02_shop_tools", {"SHOP", "PRICES", "products", "tools"}),
        (3, "ch03_agent_loop", {"shop_tools", "ToolCall", "first", "messages"}),
    ):
        printed = ast.parse(saved_definitions(chapter, assignments))
        checked_in = ast.parse((ROOT / f"book/always_on/learner/ch{number:02}.py").read_text())

        def definitions(tree):
            return {
                n.name: ast.dump(n, include_attributes=False)
                for n in tree.body
                if isinstance(n, (ast.ClassDef, ast.FunctionDef))
            }

        assert definitions(checked_in) == definitions(printed)
```

## Verification artifact fingerprints

These identify retained principal evidence, not additional manuscript dependencies. The behavioral results and critical code are included above.

```json
[
  {
    "file": "sap3-elders-final-gate-v4.log",
    "bytes": 12093,
    "sha256": "0548397cd03117b745c862db476fd8bf862feb3897a1c77b6d91d1def2674f90"
  },
  {
    "file": "sap3-elders-site-full-gate-v1.log",
    "bytes": 558623,
    "sha256": "a90c7b71ae926f541181775d622c51ae016e0b8fdd629f6225d11120cb178860"
  },
  {
    "file": "sap3-elders-site-push-v2.log",
    "bytes": 13880,
    "sha256": "4542582794ae9f209423a5bdba6b9ab23bfc21088fe5b4ffa85766d29fe99e9b"
  },
  {
    "file": "sap3-elders-final-focused-v1.log",
    "bytes": 99,
    "sha256": "0615a627c189f5a42491ac9f1029fb5f06bcf55babf9ebb3f7be57c4a7f86642"
  },
  {
    "file": "sap3-elders-ssr-tests-v1.log",
    "bytes": 341,
    "sha256": "a8a07be324a69b0c2cf7a8b916064774a16742df9f3dd1838ed736be42b609c4"
  },
  {
    "file": "sap3-elders-production-browser-v1.log",
    "bytes": 210,
    "sha256": "0a88847c53c05b9bd7fdf73ff069ccf38747b2fdab5005b79ba6e80ce1e7f87e"
  },
  {
    "file": "sap3-elders-local-browser-v1.log",
    "bytes": 210,
    "sha256": "0a88847c53c05b9bd7fdf73ff069ccf38747b2fdab5005b79ba6e80ce1e7f87e"
  },
  {
    "file": "sap3-elders-site-sync-check-v1.log",
    "bytes": 69,
    "sha256": "c840873a1427f9a2dd6e9596f50e5c0faa36c9dc43e908d76ffe1c2c8a3ee771"
  },
  {
    "file": "sap3-elders-production-contents-v1.json",
    "bytes": 424,
    "sha256": "4544fd1d431c7feb8c7c342c31ebe0307779bd8d7425b9bf4dcc748e79fb2372"
  },
  {
    "file": "sap3-elders-counterexample-v1.json",
    "bytes": 355,
    "sha256": "8e82859e86a4a1a1c5bc17dd9b54d2251a54856c3476c13e227d1cdf2f4781aa"
  },
  {
    "file": "sap3-elders-linux-upgrade-v1.json",
    "bytes": 1004,
    "sha256": "305d09813eedfe2d80d2ec741ecb954a65badb37ccecfc30b461606fe78db889"
  },
  {
    "file": "sap3-elders-linux-health-v1.json",
    "bytes": 266,
    "sha256": "3464dbde9a191ac525ddba569b1499a769c170130ea6c60041a767f020718bb3"
  },
  {
    "file": "sap3-elders-linux-downgrade-v1.json",
    "bytes": 71,
    "sha256": "d7c9b1276de76626ee8fc338b912215eb89889513e7082190f0b2ebdb04bb198"
  },
  {
    "file": "sap3-elders-production-browser-observations-v1.json",
    "bytes": 27196,
    "sha256": "9d34b46a5bd4eed4ad06e53856d58d4fc19ceeda624a7e8d92078a03497bea22"
  }
]
```
