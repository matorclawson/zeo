# ZEOconnect review packet, revision 6: custody enumeration, reconciliation, idempotent revoke

**Bound to:** `rodriveracom/zeoconnect` PR 12 head `6a3c194a3ff69da572ed0b3a309f226e5bcdc5dc`
**PR 12 is stacked on PR 11**, whose head `6958581a4a8b9ec3a132ca0cb20a96edb48124ab` was delivered as packet revision 5 and **has not yet been independently reviewed**. **Section F is the delta from that head**, i.e. exactly PR 12. Section G is cumulative from `05550cd6` and therefore also contains PR 11's still-unreviewed R1c correction.
**Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b` · **Governing record:** rodriveracom/org-zeroemployeeorg issue 722.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. This file begins at the title line above and ends with one trailing newline; its sha256 is published separately on the issue.

## What this implements

The elders' custody design ruling of 2026-09-21: **A and C approved; B and D approved with conditions.** Atomic `put` was ruled in as a *separate* change and is **not** here.

### D. Pre-existing defect, with the distinction the ruling required
`private.zeoconnect_revoke_dek` returned `false` alike for a missing reference, a wrong binding and an already revoked key; the wrapper treated `false` as failure. `CredentialVault.delete` revokes the key and then deletes the envelope in two transactions, so a process that stopped between them left that envelope undeletable for ever, for every connector. I had proposed treating `false` as success; the ruling rejected that. Implemented instead:
- `private.zeoconnect_revoke_dek_outcome` returns `revoked | already_revoked | not_found | binding_mismatch`, locks the row, and **checks the binding before reporting a prior revocation**.
- `KeyWrapper.revoke` stays success-or-exception. Correctly bound and live, or correctly bound and already revoked: succeeds. Wrong binding or backend failure: `CustodyError`. Missing reference: the distinct `CustodyKeyMissing`, **and the envelope is kept**.
- The Cloud KMS wrapper was reviewed against the same contract: it keeps no per-key state, so it is trivially idempotent and cannot report a wrong binding or missing key. Its docstring now says so; its behaviour is unchanged.

### A. Enumeration, shared and policy-free
`EnumerableCustody.list_references(scope, after=, limit=)` is a separate protocol, so other connectors and their fakes are untouched. `CustodyScope` cannot be built from two strings; it is derived from a connection already loaded under its tenant. Bounded 1-100, keyset-paginated, new index. Returns `secret_ref, credential_kind, version, created_at` and nothing else. Continuation tokens are bound to their scope. Documented and tested as a traversal, not a snapshot.

### B. Lifecycle, with the three guarantees
1. `abandon_candidate`, candidate registration and `promote` all **lock the credential row first** and judge against that current row.
2. Registering a candidate, including `unrecorded → candidate`, requires under that lock the **current claim id, the version seen, `sent`, and an unrevoked, unsuspended row**.
3. A refused registration **raises** `CandidateRefused`; the manager gives up before promotion. An abandoned reference cannot be registered again.
`unknown` is handled as "that attempt has irrevocably lost permission", established by the state machine, never by elapsed time. Reconciliation protects `connection.secret_ref` and, **where no credential state exists, records and deletes nothing**.

### C. Repeatable reconciliation
Runs on every `revoke` and can be run again. Reports examined / deleted / retained-or-pending, or "this scan found no remaining eligible references", and always adds that a later pass may find envelopes written since. It never says complete.

## Questions I would attack if I were reviewing this

1. **`relinquish` does not check entitlement**; it is the writer giving up its own envelope. It refuses to touch a `candidate` registered under another claim id, but it will abandon any `unrecorded` row for the named envelope. Is there an ordering where the wrong party calls it?
2. **`reconcile` reads `recorded` once, before paging.** A reference that gains a cleanup row mid-scan is then passed to `owe_cleanup`, which does not rewrite an existing row. I believe that is safe; it is worth checking.
3. **An `unrecorded` reference is released when the row is `idle` or `claimed`.** My argument: a writer only stores an envelope after `sent`, so no entitled writer can own a reference seen while the row is not `sent`. Does that hold if a writer stores its envelope and the row then moves to `idle` by `release`? (`release` happens only for an `unavailable` token outcome, in which no envelope is stored.)
4. **For a revoked connection with no credential state**, references are deleted directly with no durable obligation, relying on the next pass to retry. Acceptable?
5. `_attempt_is_live` is the single definition used by registration and abandonment; `promote` expresses the same condition in SQL through `_live(state)` plus `sent` and the claim id. **Two expressions of one rule** is a drift risk.

## What is NOT established

| Item | Status |
|---|---|
| A DEK reference created without its envelope | **Open.** Atomic `put` will address it separately. **Complete credential deletion is not proven and not claimed.** |
| Anything against PostgreSQL | **Not run.** The new SQL function, its `for update`, the index, grants and RLS are unexecuted. `FOR UPDATE` is a no-op on SQLite, so the lock-order claim is exercised as logic, not as locking. Database qualification is DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE. |
| PR 11's R1c correction at `6958581a` | **Not yet independently reviewed**, and this PR builds on it. |
| Any request to Revolut; any deployment | None. |

`make verify` at this head: 265 passed, 11 skipped (section H, unedited; it ends by running the ruling's acceptance cases and all six earlier reviewer counterexamples by name: 30 passed). **No credentials and no customer data.**

**Generated:** 2026-09-21T13:43:42Z from a clean worktree at `6a3c194a3ff69da572ed0b3a309f226e5bcdc5dc`.

## Manifest

| Path | Lines | sha256 |
|---|---:|---|
| `app/connectors/revolut_credentials.py` | 1445 | `04ba6a0cafc382581cba5f337015006a81c96e9128298fcb2c36238cf170a3d8` |
| `app/connectors/revolut_auth.py` | 261 | `38028ae4d648f38e8c16d7652e366c1f668d80668403aa8415f7b64c9d96f45e` |
| `app/connections/repository.py` | 171 | `6e33efe33da073f128674da3776b007f90ec343b25396acff721ab4d851b5039` |
| `app/connections/models.py` | 83 | `1180553df8140c60c05bec64b76897c048bfac8c5f683146947789e1b235c7d4` |
| `app/connections/availability.py` | 85 | `4d4103cf6cd158fdfbc6614df9822ff0f4d77ca011f87dd838761a8020ff1213` |
| `app/custody/__init__.py` | 37 | `77dff3ff61ce92702e04bcdc5678ba276a93314c6f60ae886960513a906c299b` |
| `app/custody/envelope.py` | 567 | `a04f95d30e408e82f911703f5b38238a3d49564ef14f0068d554048846602626` |
| `app/custody/repository.py` | 110 | `44c1d7f93574ba8e2ea6885cd3d5209920219749736dc10fa4c049700d6f1f65` |
| `app/custody/supabase.py` | 109 | `82fa8a30434a71822a604a5b27f67a9cf1d6970af95693027fe8ccfa38256910` |
| `app/custody/schema.py` | 25 | `b4bee0d92f48db56d209ec7d16ddd55aac2780b25f38db1df489d1b36dd7eb59` |
| `app/connections/schema.py` | 22 | `08217412dd0da4803dc4e8e3a687512c7028289104432247e54cb81e5e921173` |
| `app/broker/member.py` | 680 | `815d810e993dd3796f65be3fc72690005eebcb62db6f9f3b115b9cc28534916d` |
| `app/identity/browser_store.py` | 352 | `3bc4584bdc9b9c967a78828d7f82583fac442a803bfee7df45907d9d952ccba9` |
| `src/zeo_core/contracts/connections/__init__.py` | 127 | `dcb1b8071b970786ac56d9f8f4771c5e812580e2ef5aa595c0d9be4ba080a2e5` |
| `src/zeo_core/contracts/connections/identity.py` | 265 | `735e869669235c6589019650d4edce093237459f1dec980c983aab2589fc8df2` |
| `src/zeo_core/integrations/revolut/__init__.py` | 37 | `5a1b22498155c69d7876e94ebf395cd4eadc2796eb1dbaee4f3c76a2fca4ee37` |
| `src/zeo_core/integrations/revolut/models.py` | 139 | `e1e4aff94daf386d07390d9f8261193b170bc873a3db3262a9c0ac7f5e6eb254` |
| `src/zeo_core/integrations/revolut/transport.py` | 182 | `c0dba04f11c613b3cc66ba666f154cdff02c2eacb1997d2cc776a77f2f77ef46` |
| `src/zeo_core/integrations/revolut/client.py` | 106 | `49eac9c29af5fb5b1334dcfce1d4f098e4a597f2dceb227c9312a270b26ec38b` |
| `supabase/migrations/20260920190000_connection_credential_state.sql` | 38 | `b1f070ee2f0061473fd50fa932d4f060a9663d91a03d7d2988a5f4da81fa5d3b` |
| `supabase/migrations/20260920203000_credential_refresh_states.sql` | 24 | `f4ef67a4a25d3b7152a6a086f0449abd2931bde9c4dc33e293671f8e962192f1` |
| `supabase/migrations/20260921020000_credential_suspension.sql` | 15 | `e80b8a7f516c37935685d8c890752cbc4aced41d11f7a8e3ca4c308779429a05` |
| `supabase/migrations/20260921033000_credential_cleanup_obligations.sql` | 64 | `c84f8ecb441b8c36e9f2c2406310e068e66e8ba075241fe830179813040d27a8` |
| `supabase/migrations/20260921150000_idempotent_dek_revoke.sql` | 64 | `c0fea5d51222d70aae6523414f44d356425be73ebed02ea5731c0643fee683f4` |
| `supabase/migrations/20260921151000_credential_envelope_enumeration.sql` | 7 | `5d62e9cf4441444ef041609719338af5091e5c929fb290a7dd59b31faa467804` |
| `supabase/migrations/20260906010000_envelope_custody_roles.sql` | 290 | `aa34611adf9eb00c5b3e5cf47ac65e7f85125709e891258a1856504bb0c35016` |
| `tests/test_revolut_credentials.py` | 1442 | `c91550d230b001541ff002b3ad225cbc2d85acefbd3b33592f84df2cd557ecf7` |
| `tests/test_custody.py` | 492 | `494436a52a11c7867db636abf7f8125c9f7e2d4cabd2835c30d31e635743c578` |
| `tests/test_supabase_custody.py` | 199 | `d834eaba202e0ffdb7eefc2134070bc36fb9f2bb15f355d90ea365380e91e9d7` |
| `tests/test_revolut_credentials_postgres.py` | 424 | `58cef5056d113b9b708580a49c6674dd81703450e38730c27f225fcd69e825c7` |

## Commits in the cumulative range

```
6a3c194a3ff69da572ed0b3a309f226e5bcdc5dc 2026-09-21T14:42:45+01:00 Mator Clawson
    Add custody enumeration and reconciliation, and make key revocation idempotent
6958581a4a8b9ec3a132ca0cb20a96edb48124ab 2026-09-21T03:57:04+01:00 Mator Clawson
    Judge a candidate's cleanup entitlement under the lock, not from a snapshot
544be492dc710b913a47d8b3c4c94e0125f423d3 2026-09-21T03:40:58+01:00 Mator Clawson
    Stop cleanup from deleting a live candidate, and record every acceptance
41173fcf9d6532c719fe6e917ab6784de401e902 2026-09-21T03:22:28+01:00 Mator Clawson
    Describe lineage replacement as a procedure requiring qualification
855805ae9d2064a388c2accaecf6fbd2e1f70e17 2026-09-21T02:58:26+01:00 Mator Clawson
    Correct the three defects found by independent review of the credential lifecycle
1686d0e562165fdd7a629030e78194c044d88cc6 2026-09-21T02:24:53+01:00 Mator Clawson
    Keep an unknown refresh outcome blocked instead of recovering on a timer
c500aa18642646061b911f70ecff620884631e25 2026-09-20T19:48:57+01:00 Rod Rivera
    Merge pull request #10 from rodriveracom/principal/revolut-refresh-unknown-outcome-20260920
a54893417e36f8ef2b04f4b892e819ca5f537271 2026-09-20T19:41:25+01:00 Mator Clawson
    Record unknown refresh outcomes instead of trusting lease expiry
ea1d6acfc34754e169188c9b943b6a2f22a01419 2026-09-20T19:29:18+01:00 Rod Rivera
    Merge pull request #9 from rodriveracom/principal/revolut-credential-state-20260920
80ac4036a2070d88d2d70c1ad762a6f17f36f9d7 2026-09-20T19:27:29+01:00 Rod Rivera
    Merge pull request #8 from rodriveracom/principal/revolut-hosted-read-20260920
062bc242ed215f9b878df8b529b74211abcc2f54 2026-09-20T18:35:53+01:00 Mator Clawson
    Hold Revolut tokens behind a versioned pointer with one coordinated refresh
ef6217d3c91261ac4987039e43c49e83896f442f 2026-09-20T18:28:39+01:00 Mator Clawson
    Add Revolut Business and pending-connection vocabulary on merged Core main
```


# A. Refresh and custody implementation

## `app/connectors/revolut_credentials.py`

sha256 `04ba6a0cafc382581cba5f337015006a81c96e9128298fcb2c36238cf170a3d8` · 1445 lines

```python
"""Versioned Revolut token custody with one coordinated refresh per connection.

A connection's ``secret_ref`` is frozen by the broker kernel after first use, so
it always names the immutable client-key envelope. Rotating tokens live behind
this separate pointer: each refresh writes a new candidate envelope and promotes
the pointer only if nothing else moved it.

Revolut invalidates the previous access token on refresh. Database fencing can
stop a stale worker from *writing*, but it cannot stop that worker's request
from reaching Revolut and invalidating a newer token. So the lifecycle records
whether a request could have escaped:

``idle``     nothing in progress.
``claimed``  lease taken, request not yet sent. A stale claim is safe to take
             over, because nothing reached the provider.
``sent``     the request may be at the provider. Lease expiry NEVER authorizes
             another refresh from this state.
``unknown``  the outcome was lost (crash, lost response, late worker). This
             state is BLOCKED: no refresh, lease takeover or retry may clear it
             because time elapsed. Local deadlines bound how long this service
             waits; they say nothing about when the provider stops processing.
             The current token keeps serving reads while the provider accepts
             it. Once a refresh would be needed, access is suspended.

A suspension records why access stopped, never a diagnosis of the grant.

Nothing in this module lifts ``unknown`` or a suspension. The PROPOSED recovery
is to revoke this connection and enroll a new one with a new certificate and
client id. That is a procedure requiring qualification, not a guarantee:

* Revoking here is LOCAL. It destroys this service's credentials and refuses
  further use. It does not remove the old registration at the provider; only
  the member deleting that certificate in Revolut Business does.
* A new certificate and client id give a distinct local binding. That does not
  by itself prove that a late refresh of the old registration cannot affect
  the replacement. Until that isolation is established against the provider,
  recovery must not be described as complete.

Reads served while ``unknown`` use only the existing grant and the current
token: they never refresh implicitly, they honour revocation and suspension,
and they fail safely when the provider rejects the token. They do not
establish that this service and the provider agree about the token.

Envelopes awaiting deletion are durable obligations in ``credential_cleanup``,
one row each, acknowledged only after custody confirms the deletion and never
overwritten. Promotion makes the superseded envelope owed in the same
transaction. Revocation owes the active token and the key before deleting
anything, then drains.

A new envelope is recorded as a live ``candidate`` bound to its refresh attempt.
A candidate is not garbage and is never deleted as one. Promotion deletes its
row and cleanup turns it into ``abandoned``; both act on that single row inside
their own transaction, so exactly one wins. Cleanup only tries once the attempt
can provably never promote, and even then the row transition decides.

Known residual window: custody mints the envelope handle inside ``put()``, so a
process dying between ``put()`` returning and the obligation row committing
leaves one unreferenced ciphertext envelope. Closing that needs a custody
change (a caller-supplied handle, or lookup by connection), which is outside
this module.

No lock is held across the provider call.
"""

from __future__ import annotations

import json
import time
from collections.abc import Callable
from datetime import UTC, datetime, timedelta
from enum import StrEnum
from typing import Protocol

from pydantic import BaseModel, ConfigDict, Field, SecretStr, field_validator
from sqlalchemy import (
    Column,
    DateTime,
    Engine,
    Integer,
    String,
    Table,
    and_,
    delete,
    insert,
    or_,
    select,
    update,
)
from sqlalchemy.engine import Connection, RowMapping
from sqlalchemy.exc import IntegrityError
from sqlalchemy.sql import ColumnElement, Update, text
from zeo_core.contracts.connections import SecretRef
from zeo_core.integrations.revolut import RevolutEnvironment

from app.connections.models import ConnectionStatus, Provider
from app.connections.repository import ConnectionRepository
from app.connections.schema import metadata
from app.connectors.revolut_auth import RevolutTokenGateway, TokenFailure, TokenGrant
from app.custody import CustodyScope, EnumerableCustody
from app.custody.envelope import CustodyError

TOKEN_KIND = "oauth-token"
REFRESH_BEFORE_EXPIRY = timedelta(minutes=5)
# How long a claim may sit unsent before another worker may take it over.
CLAIM_LEASE = timedelta(seconds=60)
# A request lives at most ~60 s (see the gateway's phase and read limits). Past
# this, a worker still marked ``sent`` is presumed lost and its outcome unknown.
SENT_GRACE = timedelta(seconds=120)
# One rejected fresh token can be explained by an overlapping refresh. Several
# consecutive, separately issued tokens all being rejected is grounds to stop
# trying, though still not proof of what the provider or the member did.
REJECTED_VERSIONS_BEFORE_SUSPENSION = 3
_WAIT_ATTEMPTS = 5
_WAIT_SECONDS = 0.5


class RefreshState(StrEnum):
    IDLE = "idle"
    CLAIMED = "claimed"
    SENT = "sent"
    UNKNOWN = "unknown"


class SuspensionReason(StrEnum):
    """What this service observed. None of these establishes revoked consent."""

    GRANT_REFUSED = "grant_refused"
    TOKENS_REJECTED = "tokens_rejected"
    OUTCOME_UNKNOWN = "outcome_unknown"


credential_state = Table(
    "connection_credential_state",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("connection_id", String(220), primary_key=True),
    Column("provider", String(100), nullable=False),
    Column("key_secret_ref", String(300), nullable=False),
    Column("active_version", Integer, nullable=False),
    Column("active_secret_ref", String(300), nullable=False),
    Column("access_expires_at", DateTime(timezone=True), nullable=False),
    Column("refresh_claim_id", String(100), nullable=True),
    Column("refresh_claimed_at", DateTime(timezone=True), nullable=True),
    Column("suspended_at", DateTime(timezone=True), nullable=True),
    Column("suspended_reason", String(40), nullable=True),
    Column("updated_at", DateTime(timezone=True), nullable=False),
    Column("refresh_state", String(20), nullable=False, default="idle"),
    Column("refresh_sent_at", DateTime(timezone=True), nullable=True),
    Column("rejected_versions", Integer, nullable=False, default=0),
    Column("last_rejected_version", Integer, nullable=True),
    Column("revoked_at", DateTime(timezone=True), nullable=True),
)
_c = credential_state.c

# Every envelope awaiting deletion is its own durable row, acknowledged one by
# one. Nothing here is ever overwritten, so a repeated cleanup failure cannot
# lose track of a credential envelope.
credential_cleanup = Table(
    "credential_cleanup",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("secret_ref", String(300), primary_key=True),
    Column("connection_id", String(220), nullable=False, index=True),
    Column("reason", String(20), nullable=False),
    # Set only for ``candidate`` rows: the refresh attempt that may promote it.
    Column("claim_id", String(100), nullable=True),
    Column("created_at", DateTime(timezone=True), nullable=False),
)
_k = credential_cleanup.c

# A ``candidate`` row is NOT garbage: its envelope may still be promoted. It is
# never deleted while it has that reason. Promotion and cleanup contend for the
# same row, so exactly one of them can win:
#   promotion  DELETEs the row WHERE reason = 'candidate'
#   cleanup    UPDATEs it to 'abandoned' WHERE reason = 'candidate'
# Whichever commits first leaves the other matching zero rows.
CANDIDATE = "candidate"
ABANDONED = "abandoned"
# Found by enumeration with no pointer and no record. NOT garbage: it may be a
# candidate whose writer is between put() and registering it.
UNRECORDED = "unrecorded"


class CandidateRefused(RuntimeError):
    """This writer is not currently entitled to register that envelope.

    Raised, never returned, so a caller cannot carry on to promotion by
    ignoring a flag. Possessing an envelope reference entitles nobody.
    """


class CredentialState(BaseModel):
    """Pointers and clocks only; no credential material is ever stored here."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    organization_id: str
    connection_id: str
    provider: str
    key_secret_ref: str
    active_version: int = Field(gt=0)
    active_secret_ref: str
    access_expires_at: datetime
    refresh_claim_id: str | None = None
    refresh_claimed_at: datetime | None = None
    suspended_at: datetime | None = None
    suspended_reason: SuspensionReason | None = None
    updated_at: datetime
    refresh_state: RefreshState = RefreshState.IDLE
    refresh_sent_at: datetime | None = None
    # Consecutive token VERSIONS rejected, not callers: each version counts
    # once, however many workers observe it.
    rejected_versions: int = Field(default=0, ge=0)
    last_rejected_version: int | None = None
    revoked_at: datetime | None = None

    @field_validator(
        "access_expires_at",
        "refresh_claimed_at",
        "suspended_at",
        "updated_at",
        "refresh_sent_at",
        "revoked_at",
    )
    @classmethod
    def _utc(cls, value: datetime | None) -> datetime | None:
        # SQLite returns naive values for timezone-aware columns.
        if value is None or value.tzinfo is not None:
            return value
        return value.replace(tzinfo=UTC)

    @property
    def usable(self) -> bool:
        return self.revoked_at is None and self.suspended_at is None


class ScanReport(BaseModel):
    """What one reconciliation pass did. Never a statement of completeness."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    finished_at: datetime
    examined: int
    deleted: int
    retained: int

    def summary(self) -> str:
        outcome = (
            "this scan found no remaining eligible references"
            if self.retained == 0
            else f"{self.retained} retained or pending"
        )
        return (
            f"Scan finished at {self.finished_at.isoformat()}: {self.examined} "
            f"references examined, {self.deleted} deleted; {outcome}. "
            "A later pass may find envelopes written since."
        )


class CleanupObligation(BaseModel):
    model_config = ConfigDict(frozen=True, extra="forbid")

    secret_ref: str
    reason: str
    claim_id: str | None = None


class CredentialStateRepository(Protocol):
    """Every transition is one compare-and-set; ``True`` means this caller won."""

    def create(self, state: CredentialState) -> None: ...

    def get(
        self, *, organization_id: str, connection_id: str
    ) -> CredentialState | None: ...

    def claim(self, state: CredentialState, *, claim_id: str, now: datetime) -> bool:
        """Take the lease from idle or from a stale claim that was never sent."""
        ...

    def mark_sent(
        self, state: CredentialState, *, claim_id: str, now: datetime
    ) -> bool: ...

    def promote(
        self,
        state: CredentialState,
        *,
        claim_id: str,
        secret_ref: str,
        access_expires_at: datetime,
        now: datetime,
    ) -> bool:
        """Advance the pointer for an unrevoked, unchanged version and own lease."""
        ...

    def release(self, state: CredentialState, *, claim_id: str) -> None: ...

    def mark_unknown(
        self, state: CredentialState, *, claim_id: str | None, now: datetime
    ) -> bool:
        """Own lost outcome (``claim_id``) or another worker's overdue ``sent``."""
        ...

    def owe_cleanup(
        self,
        state: CredentialState,
        *,
        secret_ref: str,
        reason: str,
        now: datetime,
        claim_id: str | None = None,
    ) -> None:
        """Record an envelope's obligation. Idempotent and safe under races.

        ``reason=CANDIDATE`` is a REGISTRATION and is verified: under a lock on
        the credential row it requires the current claim id, the version the
        writer saw, the ``sent`` state and an unrevoked, unsuspended row. It may
        upgrade an ``unrecorded`` row for the same envelope; it can never
        revive an ``abandoned`` one. Otherwise ``CandidateRefused`` is raised.
        """
        ...

    def abandon_candidate(self, *, organization_id: str, secret_ref: str) -> bool:
        """Bar a reference from publication only if no writer is entitled to it.

        Entitlement and the transition are one transaction, serialized against
        registration and promotion by the same credential-row lock, and judged
        against the row as it is NOW, never a caller's snapshot:

        * ``candidate``   refused while its own attempt is ``sent`` and usable;
        * ``unrecorded``  refused while ANY attempt is ``sent`` and usable,
          since that writer could still register it, and refused when the
          credential row is missing: absent state is not evidence of garbage.

        ``unknown`` does not mean the old process is gone. It means that
        attempt has irrevocably lost permission to register or promote, which
        both check the row for ``sent`` under its claim id. That is a local
        fact, established by the state machine and not by elapsed time.
        ``True`` means this call barred it.
        """
        ...

    def relinquish(
        self,
        state: CredentialState,
        *,
        secret_ref: str,
        claim_id: str,
        now: datetime,
    ) -> None:
        """A writer gives up ITS OWN envelope after a refused registration.

        Records it as abandoned whether or not enumeration had seen it. It
        cannot touch a candidate registered under another claim id.
        """
        ...

    def cleanup_owed(
        self, *, organization_id: str, connection_id: str
    ) -> tuple[CleanupObligation, ...]: ...

    def cleanup_done(self, *, organization_id: str, secret_ref: str) -> None:
        """Acknowledge ONE envelope, only after custody confirmed its deletion."""
        ...

    def note_rejected(self, state: CredentialState) -> int:
        """Count ``state.active_version`` once; return the consecutive total.

        An observation of a version no newer than one already counted changes
        nothing, so late or duplicate observers cannot inflate the evidence.
        """
        ...

    def note_accepted(self, state: CredentialState) -> None:
        """Clear the evidence, unless a NEWER version has since been rejected."""
        ...

    def suspend(
        self,
        state: CredentialState,
        *,
        reason: SuspensionReason,
        now: datetime,
        min_rejections: int = 0,
    ) -> None:
        """Record the first observed reason; later ones never overwrite it.

        ``min_rejections`` makes the evidence part of the update, so an
        acceptance that lands after the count was read cancels the suspension.
        """
        ...

    def mark_revoked(
        self, *, organization_id: str, connection_id: str, now: datetime
    ) -> None: ...


class SqlCredentialStateRepository:
    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def create(self, state: CredentialState) -> None:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, state.organization_id)
            transaction.execute(
                insert(credential_state).values(**state.model_dump(mode="python"))
            )

    def get(
        self, *, organization_id: str, connection_id: str
    ) -> CredentialState | None:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            row = (
                transaction.execute(
                    select(credential_state).where(_row(organization_id, connection_id))
                )
                .mappings()
                .one_or_none()
            )
        return None if row is None else CredentialState.model_validate(dict(row))

    def claim(self, state: CredentialState, *, claim_id: str, now: datetime) -> bool:
        # ``sent`` and ``unknown`` are deliberately absent: no amount of elapsed
        # time makes it safe to refresh over a request that may have escaped.
        return self._changed(
            state,
            update(credential_state)
            .where(
                *_live(state),
                or_(
                    _c.refresh_state == RefreshState.IDLE,
                    and_(
                        # Unsent: nothing reached the provider, so takeover is safe.
                        _c.refresh_state == RefreshState.CLAIMED,
                        _c.refresh_claimed_at < now - CLAIM_LEASE,
                    ),
                ),
            )
            .values(
                refresh_state=RefreshState.CLAIMED,
                refresh_claim_id=claim_id,
                refresh_claimed_at=now,
                refresh_sent_at=None,
            ),
        )

    def mark_sent(
        self, state: CredentialState, *, claim_id: str, now: datetime
    ) -> bool:
        return self._changed(
            state,
            update(credential_state)
            .where(
                *_live(state),
                _c.refresh_state == RefreshState.CLAIMED,
                _c.refresh_claim_id == claim_id,
            )
            .values(refresh_state=RefreshState.SENT, refresh_sent_at=now),
        )

    def promote(
        self,
        state: CredentialState,
        *,
        claim_id: str,
        secret_ref: str,
        access_expires_at: datetime,
        now: datetime,
    ) -> bool:
        statement = (
            update(credential_state)
            .where(
                *_live(state),
                _c.refresh_state == RefreshState.SENT,
                _c.refresh_claim_id == claim_id,
            )
            .values(
                active_version=state.active_version + 1,
                active_secret_ref=secret_ref,
                access_expires_at=access_expires_at,
                refresh_state=RefreshState.IDLE,
                refresh_claim_id=None,
                refresh_claimed_at=None,
                refresh_sent_at=None,
                updated_at=now,
            )
        )
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, state.organization_id)
            # Lock order is always credential row, then candidate row, here and
            # in abandon_candidate, so the two can never deadlock or interleave.
            _lock_credential_row(
                transaction, state.organization_id, state.connection_id
            )
            # Win the candidate row first. If a cleanup worker already barred
            # it, this matches nothing and the pointer is never moved onto an
            # envelope that is being, or has been, deleted.
            won_candidate = transaction.execute(
                delete(credential_cleanup).where(
                    _k.organization_id == state.organization_id,
                    _k.secret_ref == secret_ref,
                    _k.reason == CANDIDATE,
                    _k.claim_id == claim_id,
                )
            )
            if won_candidate.rowcount != 1:
                return False
            if transaction.execute(statement).rowcount != 1:
                # Revoked, superseded or declared unknown meanwhile. Undo the
                # delete above so the candidate stays durably findable.
                transaction.rollback()
                return False
            _owe(transaction, state, state.active_secret_ref, "superseded", now)
            return True

    def release(self, state: CredentialState, *, claim_id: str) -> None:
        self._changed(
            state,
            update(credential_state)
            .where(_row_of(state), _c.refresh_claim_id == claim_id)
            .values(
                refresh_state=RefreshState.IDLE,
                refresh_claim_id=None,
                refresh_claimed_at=None,
                refresh_sent_at=None,
            ),
        )

    def mark_unknown(
        self, state: CredentialState, *, claim_id: str | None, now: datetime
    ) -> bool:
        owner = (
            _c.refresh_claim_id == claim_id
            if claim_id is not None
            else _c.refresh_sent_at < now - SENT_GRACE
        )
        return self._changed(
            state,
            update(credential_state)
            .where(_row_of(state), _c.refresh_state == RefreshState.SENT, owner)
            .values(
                refresh_state=RefreshState.UNKNOWN,
                refresh_claim_id=None,
                refresh_claimed_at=None,
                updated_at=now,
            ),
        )

    def owe_cleanup(
        self,
        state: CredentialState,
        *,
        secret_ref: str,
        reason: str,
        now: datetime,
        claim_id: str | None = None,
    ) -> None:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, state.organization_id)
            if reason != CANDIDATE:
                _owe(transaction, state, secret_ref, reason, now)
                return
            owner = _lock_credential_row(
                transaction, state.organization_id, state.connection_id
            )
            if (
                claim_id is None
                or not _attempt_is_live(owner, claim_id)
                or owner is None
                or owner["active_version"] != state.active_version
            ):
                raise CandidateRefused("this attempt may not register a candidate")
            existing = transaction.execute(
                select(_k.reason).where(
                    _k.organization_id == state.organization_id,
                    _k.secret_ref == secret_ref,
                )
            ).scalar_one_or_none()
            if existing is None:
                _owe(transaction, state, secret_ref, CANDIDATE, now, claim_id=claim_id)
            elif existing == UNRECORDED:
                # The rightful writer claims what enumeration had merely seen.
                transaction.execute(
                    update(credential_cleanup)
                    .where(
                        _k.organization_id == state.organization_id,
                        _k.secret_ref == secret_ref,
                        _k.reason == UNRECORDED,
                    )
                    .values(reason=CANDIDATE, claim_id=claim_id)
                )
            elif existing != CANDIDATE:
                # Abandoned, or owed for deletion: it never re-enters publication.
                raise CandidateRefused("this envelope is barred from publication")

    def abandon_candidate(self, *, organization_id: str, secret_ref: str) -> bool:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            pending = (
                transaction.execute(
                    select(_k.connection_id, _k.claim_id, _k.reason).where(
                        _k.organization_id == organization_id,
                        _k.secret_ref == secret_ref,
                        _k.reason.in_((CANDIDATE, UNRECORDED)),
                    )
                )
                .mappings()
                .one_or_none()
            )
            if pending is None:
                return False
            owner = _lock_credential_row(
                transaction, organization_id, pending["connection_id"]
            )
            # Judged against the state as it is NOW, under the lock that
            # registration and promotion also take.
            if pending["reason"] == CANDIDATE:
                if _attempt_is_live(owner, pending["claim_id"]):
                    return False
            elif owner is None or _attempt_is_live(owner, owner["refresh_claim_id"]):
                # No state is not evidence of garbage, and any live writer could
                # still register an envelope enumeration merely happened to see.
                return False
            return (
                transaction.execute(
                    update(credential_cleanup)
                    .where(
                        _k.organization_id == organization_id,
                        _k.secret_ref == secret_ref,
                        _k.reason == pending["reason"],
                    )
                    .values(reason=ABANDONED)
                ).rowcount
                == 1
            )

    def relinquish(
        self,
        state: CredentialState,
        *,
        secret_ref: str,
        claim_id: str,
        now: datetime,
    ) -> None:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, state.organization_id)
            _lock_credential_row(
                transaction, state.organization_id, state.connection_id
            )
            transaction.execute(
                update(credential_cleanup)
                .where(
                    _k.organization_id == state.organization_id,
                    _k.secret_ref == secret_ref,
                    or_(
                        _k.reason == UNRECORDED,
                        and_(_k.reason == CANDIDATE, _k.claim_id == claim_id),
                    ),
                )
                .values(reason=ABANDONED)
            )
            _owe(transaction, state, secret_ref, ABANDONED, now)

    def cleanup_owed(
        self, *, organization_id: str, connection_id: str
    ) -> tuple[CleanupObligation, ...]:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            rows = transaction.execute(
                select(_k.secret_ref, _k.reason, _k.claim_id)
                .where(
                    _k.organization_id == organization_id,
                    _k.connection_id == connection_id,
                )
                .order_by(_k.created_at, _k.secret_ref)
            ).mappings()
            return tuple(CleanupObligation.model_validate(dict(row)) for row in rows)

    def cleanup_done(self, *, organization_id: str, secret_ref: str) -> None:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            transaction.execute(
                delete(credential_cleanup).where(
                    _k.organization_id == organization_id,
                    _k.secret_ref == secret_ref,
                )
            )

    def note_rejected(self, state: CredentialState) -> int:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, state.organization_id)
            transaction.execute(
                update(credential_state)
                .where(
                    _row_of(state),
                    or_(
                        _c.last_rejected_version.is_(None),
                        _c.last_rejected_version < state.active_version,
                    ),
                )
                .values(
                    rejected_versions=_c.rejected_versions + 1,
                    last_rejected_version=state.active_version,
                )
            )
            return int(
                transaction.execute(
                    select(_c.rejected_versions).where(_row_of(state))
                ).scalar_one()
            )

    def note_accepted(self, state: CredentialState) -> None:
        self._changed(
            state,
            update(credential_state)
            .where(
                _row_of(state),
                _c.rejected_versions > 0,
                or_(
                    _c.last_rejected_version.is_(None),
                    _c.last_rejected_version <= state.active_version,
                ),
            )
            .values(rejected_versions=0),
        )

    def suspend(
        self,
        state: CredentialState,
        *,
        reason: SuspensionReason,
        now: datetime,
        min_rejections: int = 0,
    ) -> None:
        self._changed(
            state,
            update(credential_state)
            .where(
                _row_of(state),
                _c.suspended_at.is_(None),
                _c.revoked_at.is_(None),
                _c.rejected_versions >= min_rejections,
            )
            .values(suspended_at=now, suspended_reason=reason, updated_at=now),
        )

    def mark_revoked(
        self, *, organization_id: str, connection_id: str, now: datetime
    ) -> None:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            transaction.execute(
                update(credential_state)
                .where(_row(organization_id, connection_id), _c.revoked_at.is_(None))
                .values(revoked_at=now, updated_at=now)
            )

    def _changed(self, state: CredentialState, statement: Update) -> bool:
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, state.organization_id)
            return transaction.execute(statement).rowcount == 1


def _lock_credential_row(
    transaction: Connection, organization_id: str, connection_id: str
) -> RowMapping | None:
    """Read the credential row FOR UPDATE (a plain read on SQLite)."""

    return (
        transaction.execute(
            select(
                _c.refresh_state,
                _c.refresh_claim_id,
                _c.active_version,
                _c.revoked_at,
                _c.suspended_at,
            )
            .where(_row(organization_id, connection_id))
            .with_for_update()
        )
        .mappings()
        .one_or_none()
    )


def _attempt_is_live(owner: RowMapping | None, claim_id: str | None) -> bool:
    """The one definition of "this attempt may still register or promote"."""

    return (
        owner is not None
        and claim_id is not None
        and owner["revoked_at"] is None
        and owner["suspended_at"] is None
        and owner["refresh_state"] == RefreshState.SENT
        and owner["refresh_claim_id"] == claim_id
    )


def _owe(
    transaction: Connection,
    state: CredentialState,
    secret_ref: str,
    reason: str,
    now: datetime,
    *,
    claim_id: str | None = None,
) -> None:
    # A savepoint, so a competing insert of the same envelope is absorbed
    # without aborting the caller's transaction. An existing row is never
    # rewritten: in particular an abandoned candidate stays abandoned.
    try:
        with transaction.begin_nested():
            transaction.execute(
                insert(credential_cleanup).values(
                    organization_id=state.organization_id,
                    connection_id=state.connection_id,
                    secret_ref=secret_ref,
                    reason=reason,
                    claim_id=claim_id,
                    created_at=now,
                )
            )
    except IntegrityError:
        pass


def _row_of(state: CredentialState) -> ColumnElement[bool]:
    return _row(state.organization_id, state.connection_id)


def _live(state: CredentialState) -> tuple[ColumnElement[bool], ...]:
    """The version this worker saw, still unrevoked and not failed."""

    return (
        _row_of(state),
        _c.active_version == state.active_version,
        _c.revoked_at.is_(None),
        _c.suspended_at.is_(None),
    )


def _row(organization_id: str, connection_id: str) -> ColumnElement[bool]:
    return and_(
        credential_state.c.organization_id == organization_id,
        credential_state.c.connection_id == connection_id,
    )


def _bind_tenant(transaction: Connection, organization_id: str) -> None:
    if transaction.dialect.name != "postgresql":
        return
    transaction.execute(
        text("select set_config('zeoconnect.organization_id', :value, true)"),
        {"value": organization_id},
    )


class CredentialProblem(StrEnum):
    """Why no provider call result exists. None of these is a diagnosis."""

    # This service stopped using the credential. The recorded
    # ``SuspensionReason`` says what it observed, not what the provider or the
    # member did: it never establishes that consent was revoked. Time does not
    # lift a suspension, and neither does anything in this module.
    SUSPENDED = "suspended"
    # The connection was revoked here; its credentials are destroyed.
    REVOKED = "revoked"
    # Nothing is established to be wrong; the same request may be repeated.
    UNAVAILABLE = "unavailable"


def _problem(state: CredentialState | None) -> CredentialProblem | None:
    if state is None or state.revoked_at is not None:
        return CredentialProblem.REVOKED
    if state.suspended_at is not None:
        return CredentialProblem.SUSPENDED
    return None


class _TokenDocument(BaseModel):
    model_config = ConfigDict(frozen=True, extra="forbid")

    access_token: SecretStr
    refresh_token: SecretStr
    client_id: str
    issuer: str
    environment: RevolutEnvironment

    def material(self) -> bytes:
        return json.dumps(
            {
                "access_token": self.access_token.get_secret_value(),
                "refresh_token": self.refresh_token.get_secret_value(),
                "client_id": self.client_id,
                "issuer": self.issuer,
                "environment": self.environment.value,
            }
        ).encode()


class RevolutCredentialManager:
    def __init__(
        self,
        *,
        states: CredentialStateRepository,
        connections: ConnectionRepository,
        vault: EnumerableCustody,
        gateway: RevolutTokenGateway,
        clock: Callable[[], datetime],
        claim_id_factory: Callable[[], str],
        sleep: Callable[[float], None] = time.sleep,
    ) -> None:
        self._states = states
        self._connections = connections
        self._vault = vault
        self._gateway = gateway
        self._clock = clock
        self._claim_id = claim_id_factory
        self._sleep = sleep

    def install(
        self,
        *,
        organization_id: str,
        connection_id: str,
        key_secret_ref: SecretRef,
        grant: TokenGrant,
        client_id: str,
        issuer: str,
        environment: RevolutEnvironment,
    ) -> None:
        """Record the first grant of a connection whose key is already in custody."""

        if grant.refresh_token is None:
            raise ValueError("an initial Revolut grant must carry a refresh token")
        now = self._clock()
        document = _TokenDocument(
            access_token=grant.access_token,
            refresh_token=grant.refresh_token,
            client_id=client_id,
            issuer=issuer,
            environment=environment,
        )
        secret_ref = self._put(organization_id, connection_id, 1, document)
        try:
            self._states.create(
                CredentialState(
                    organization_id=organization_id,
                    connection_id=connection_id,
                    provider=Provider.REVOLUT_BUSINESS.value,
                    key_secret_ref=key_secret_ref.handle,
                    active_version=1,
                    active_secret_ref=secret_ref.handle,
                    access_expires_at=now + timedelta(seconds=grant.expires_in),
                    updated_at=now,
                )
            )
        except Exception:
            self._discard(organization_id, secret_ref.handle)
            raise

    def with_access_token[T](
        self,
        *,
        organization_id: str,
        connection_id: str,
        call: Callable[[SecretStr, RevolutEnvironment], T],
        rejected: Callable[[T], bool],
    ) -> T | CredentialProblem:
        """Run one logical operation with at most ONE refresh and one repeat.

        This is the only place the allowance is spent; callers must not wrap it
        in a retry of their own. A proactive refresh near expiry uses the same
        single allowance.

        ``rejected`` says the provider did not accept the token. That alone
        establishes neither expiry nor revocation, and even a *fresh* token
        being rejected can be explained by an overlapping refresh elsewhere.
        """

        state = self._states.get(
            organization_id=organization_id, connection_id=connection_id
        )
        problem = _problem(state)
        if state is None or problem is not None:
            return problem or CredentialProblem.REVOKED
        refreshed = False
        if state.access_expires_at - self._clock() < REFRESH_BEFORE_EXPIRY:
            outcome = self._refresh(state)
            if isinstance(outcome, CredentialProblem):
                return outcome
            state, refreshed = outcome, True
        # ``used`` is the version the provider actually saw; _call may have
        # moved to a newer one. Evidence is recorded against that version only.
        result, used = self._call(state, call)
        if not isinstance(result, CredentialProblem) and rejected(result):
            if not refreshed:
                outcome = self._refresh(used)
                if isinstance(outcome, CredentialProblem):
                    return outcome
                result, used = self._call(outcome, call)
            if not isinstance(result, CredentialProblem) and rejected(result):
                return self._fresh_token_rejected(used)
        if not isinstance(result, CredentialProblem):
            # Always recorded. A count captured before the provider call cannot
            # say whether a rejection arrived while the call was in flight; the
            # repository applies the version-ordering rule.
            self._states.note_accepted(used)
        return result

    def revoke(self, *, organization_id: str, connection_id: str) -> None:
        """Tombstone first, then destroy tokens and the client key. Idempotent.

        The tombstone is written before anything is read, and the row is kept,
        so a refresh completing afterwards can neither promote its candidate
        nor re-create credentials; it discards its own candidate instead.
        """

        self._states.mark_revoked(
            organization_id=organization_id,
            connection_id=connection_id,
            now=self._clock(),
        )
        state = self._states.get(
            organization_id=organization_id, connection_id=connection_id
        )
        if state is None:
            return
        # Owe first, delete second. If custody is down now, every envelope of
        # this connection is still durably listed and a later revoke drains it.
        now = self._clock()
        for handle in (state.active_secret_ref, state.key_secret_ref):
            self._states.owe_cleanup(
                state, secret_ref=handle, reason="revoked", now=now
            )
        self._drain(state)
        # The pointers name what this service knows about. Enumeration finds
        # what it does not: a candidate whose writer died before recording it.
        self.reconcile(organization_id=organization_id, connection_id=connection_id)

    def reconcile(self, *, organization_id: str, connection_id: str) -> ScanReport:
        """One repeatable pass over this connection's envelopes in custody.

        Enumeration traverses changing data: a writer that received its grant
        before a revocation can still store an envelope afterwards. So a pass
        proves nothing about envelopes that appear later, and this is meant to
        be run again. It never claims that deletion is complete.

        A reference that nothing points to is NOT treated as garbage. It is
        recorded as ``unrecorded`` and becomes deletable only through the same
        locked entitlement check every other reference goes through. Where no
        credential state exists yet (enrollment in progress), nothing is
        recorded or deleted at all: missing state is not evidence of garbage.
        """

        connection = self._connections.get(
            organization_id=organization_id, connection_id=connection_id
        )
        examined = deleted = 0
        if connection is not None:
            # Authority to enumerate comes from the loaded connection, not from
            # the two strings this method was called with.
            scope = CustodyScope.for_connection(connection)
            state = self._states.get(
                organization_id=organization_id, connection_id=connection_id
            )
            revoked = connection.status is ConnectionStatus.REVOKED or (
                state is not None and state.revoked_at is not None
            )
            protected = set() if revoked else {connection.secret_ref.handle}
            if state is not None and not revoked:
                protected |= {state.active_secret_ref, state.key_secret_ref}
            recorded = (
                set()
                if state is None
                else {
                    owed.secret_ref
                    for owed in self._states.cleanup_owed(
                        organization_id=organization_id, connection_id=connection_id
                    )
                }
            )
            now = self._clock()
            continuation: str | None = None
            while True:
                page = self._vault.list_references(scope, after=continuation)
                for reference in page.references:
                    examined += 1
                    if reference.secret_ref in protected | recorded:
                        continue
                    if state is not None:
                        self._states.owe_cleanup(
                            state,
                            secret_ref=reference.secret_ref,
                            reason="revoked" if revoked else UNRECORDED,
                            now=now,
                        )
                    elif revoked:
                        # Enrollment never produced credential state, so there
                        # is nowhere durable to owe this. A later pass retries.
                        deleted += self._discard(organization_id, reference.secret_ref)
                continuation = page.continuation
                if continuation is None:
                    break
            if state is not None:
                deleted += self._drain(state)
        return ScanReport(
            finished_at=self._clock(),
            examined=examined,
            deleted=deleted,
            retained=examined - deleted,
        )

    def _call[T](
        self,
        state: CredentialState,
        call: Callable[[SecretStr, RevolutEnvironment], T],
    ) -> tuple[T | CredentialProblem, CredentialState]:
        """Return the result together with the state whose token was used."""

        def provider_call(material: bytes) -> T:
            document = _TokenDocument.model_validate_json(material)
            return call(document.access_token, document.environment)

        for attempt in range(2):
            try:
                return (
                    self._vault.dispatch(
                        organization_id=state.organization_id,
                        secret_ref=SecretRef(handle=state.active_secret_ref),
                        provider_call=provider_call,
                    ),
                    state,
                )
            except CustodyError:
                # Another worker may have promoted and cleaned up this version.
                current = self._reload(state)
                if (
                    attempt
                    or current is None
                    or not current.usable
                    or current.active_version == state.active_version
                ):
                    break
                state = current
        return CredentialProblem.UNAVAILABLE, state

    def _refresh(self, state: CredentialState) -> CredentialState | CredentialProblem:
        claim_id = self._claim_id()
        if not self._states.claim(state, claim_id=claim_id, now=self._clock()):
            return self._await_other_refresh(state)
        self._drain(state)  # retry whatever earlier refreshes could not delete
        # From here the request may escape; record that before it can.
        if not self._states.mark_sent(state, claim_id=claim_id, now=self._clock()):
            return self._await_other_refresh(state)
        outcome = self._refresh_grant(state)
        if isinstance(outcome, TokenFailure):
            return self._refresh_failed(state, claim_id, outcome)
        document, grant = outcome
        now = self._clock()
        # put() mints a distinct handle per call, so competing or superseded
        # attempts never share a candidate envelope.
        candidate = self._put(
            state.organization_id,
            state.connection_id,
            state.active_version + 1,
            document,
        )
        # Registered as a live CANDIDATE bound to this attempt. Registration
        # verifies, under the credential-row lock, that THIS attempt is still
        # entitled (current claim, same version, ``sent``, unrevoked). The
        # handle is minted inside put(), so the instant between put() returning
        # and this row committing is NOT covered; reconciliation finds it.
        try:
            self._states.owe_cleanup(
                state,
                secret_ref=candidate.handle,
                reason=CANDIDATE,
                now=now,
                claim_id=claim_id,
            )
        except CandidateRefused:
            # put() succeeding entitles nobody. The provider DID refresh, so
            # the outcome is recorded as unknown, and this envelope is given up
            # before promotion can be attempted.
            return self._give_up(state, claim_id, candidate.handle, now)
        if not self._states.promote(
            state,
            claim_id=claim_id,
            secret_ref=candidate.handle,
            access_expires_at=now + timedelta(seconds=grant.expires_in),
            now=now,
        ):
            # Revoked, or declared unknown while this request was in flight.
            # Only this worker's own candidate is removed; the active pointer
            # is never touched. The provider DID refresh, so say so.
            return self._give_up(state, claim_id, candidate.handle, now)
        # The promotion stands whatever happens to cleanup: the superseded
        # envelope became owed in the same transaction.
        self._drain(state)
        return self._reload(state) or CredentialProblem.UNAVAILABLE

    def _give_up(
        self, state: CredentialState, claim_id: str, handle: str, now: datetime
    ) -> CredentialState | CredentialProblem:
        """This attempt lost its entitlement after the provider had refreshed."""

        self._states.mark_unknown(state, claim_id=claim_id, now=now)
        self._states.relinquish(state, secret_ref=handle, claim_id=claim_id, now=now)
        self._drain(state)
        return self._await_other_refresh(state)

    def _refresh_failed(
        self, state: CredentialState, claim_id: str, failure: TokenFailure
    ) -> CredentialProblem:
        if failure.kind == "refused":
            return self._suspend(state, SuspensionReason.GRANT_REFUSED)
        if failure.kind == "unavailable":
            # The provider did not process the grant: safe to try again later.
            self._states.release(state, claim_id=claim_id)
            return CredentialProblem.UNAVAILABLE
        self._states.mark_unknown(state, claim_id=claim_id, now=self._clock())
        return CredentialProblem.UNAVAILABLE

    def _refresh_grant(
        self, state: CredentialState
    ) -> tuple[_TokenDocument, TokenGrant] | TokenFailure:
        def with_key(
            private_key_pem: bytes,
        ) -> tuple[_TokenDocument, TokenGrant] | TokenFailure:
            def with_token(
                material: bytes,
            ) -> tuple[_TokenDocument, TokenGrant] | TokenFailure:
                current = _TokenDocument.model_validate_json(material)
                grant = self._gateway.refresh(
                    environment=current.environment,
                    client_id=current.client_id,
                    issuer=current.issuer,
                    private_key_pem=private_key_pem,
                    refresh_token=current.refresh_token,
                    now=self._clock(),
                )
                if isinstance(grant, TokenFailure):
                    return grant
                return (
                    current.model_copy(
                        update={
                            "access_token": grant.access_token,
                            "refresh_token": grant.refresh_token
                            or current.refresh_token,
                        }
                    ),
                    grant,
                )

            return self._vault.dispatch(
                organization_id=state.organization_id,
                secret_ref=SecretRef(handle=state.active_secret_ref),
                provider_call=with_token,
            )

        try:
            return self._vault.dispatch(
                organization_id=state.organization_id,
                secret_ref=SecretRef(handle=state.key_secret_ref),
                provider_call=with_key,
            )
        except CustodyError:
            # Custody flattens every exception, including one raised after the
            # request left. Without proof it never left, the outcome is unknown.
            return TokenFailure(kind="unknown")

    def _await_other_refresh(
        self, state: CredentialState
    ) -> CredentialState | CredentialProblem:
        for _ in range(_WAIT_ATTEMPTS):
            current = self._reload(state)
            problem = _problem(current)
            if current is None or problem is not None:
                return problem or CredentialProblem.REVOKED
            if current.active_version > state.active_version:
                return current
            if current.refresh_state is RefreshState.SENT:
                # Overdue: that worker is presumed lost. Never refresh over it.
                self._states.mark_unknown(current, claim_id=None, now=self._clock())
            elif current.refresh_state is RefreshState.UNKNOWN:
                # A refresh is needed and none can safely be made. Waiting
                # longer proves nothing about the provider, so stop here.
                return self._suspend(current, SuspensionReason.OUTCOME_UNKNOWN)
            self._sleep(_WAIT_SECONDS)
        return CredentialProblem.UNAVAILABLE

    def _fresh_token_rejected(self, state: CredentialState) -> CredentialProblem:
        if self._states.note_rejected(state) >= REJECTED_VERSIONS_BEFORE_SUSPENSION:
            return self._suspend(
                state,
                SuspensionReason.TOKENS_REJECTED,
                min_rejections=REJECTED_VERSIONS_BEFORE_SUSPENSION,
            )
        return CredentialProblem.UNAVAILABLE

    def _drain(self, state: CredentialState) -> int:
        """Delete every envelope that is garbage, acknowledging each separately.

        Returns how many were deleted and acknowledged in this call.

        A live candidate is not garbage. Whether one may be barred is decided
        by the repository in a single transaction, under a lock on the
        credential row and against the candidate's own attempt. The snapshot
        read below is deliberately NOT used for that: it can predate a
        candidate that a newer attempt records while this drain is running.

        An envelope whose deletion fails stays owed. The live pointer and the
        client key are never deleted unless the connection is revoked.
        """

        current = self._reload(state)
        protected = (
            set()
            if current is None or current.revoked_at is not None
            else {current.active_secret_ref, current.key_secret_ref}
        )
        deleted = 0
        for owed in self._states.cleanup_owed(
            organization_id=state.organization_id, connection_id=state.connection_id
        ):
            if owed.secret_ref in protected:
                continue
            if owed.reason in (
                CANDIDATE,
                UNRECORDED,
            ) and not self._states.abandon_candidate(
                organization_id=state.organization_id, secret_ref=owed.secret_ref
            ):
                continue  # a writer is still entitled to it, or promotion won
            try:
                self._vault.delete(
                    organization_id=state.organization_id,
                    secret_ref=SecretRef(handle=owed.secret_ref),
                )
            except CustodyError:
                continue  # still owed; a later refresh or revoke retries it
            self._states.cleanup_done(
                organization_id=state.organization_id, secret_ref=owed.secret_ref
            )
            deleted += 1
        return deleted

    def _discard(self, organization_id: str, handle: str) -> bool:
        """``True`` if custody confirmed the deletion.

        Unreachable ciphertext is never a reason to fail the caller.
        """

        try:
            self._vault.delete(
                organization_id=organization_id, secret_ref=SecretRef(handle=handle)
            )
        except CustodyError:
            return False
        return True

    def _reload(self, state: CredentialState) -> CredentialState | None:
        return self._states.get(
            organization_id=state.organization_id, connection_id=state.connection_id
        )

    def _suspend(
        self,
        state: CredentialState,
        reason: SuspensionReason,
        *,
        min_rejections: int = 0,
    ) -> CredentialProblem:
        """Stop using the credential and ask the member to act.

        ``REPAIR_REQUIRED`` is the platform's existing status for "member
        action needed"; it asserts nothing about why.
        """

        now = self._clock()
        self._states.suspend(
            state, reason=reason, now=now, min_rejections=min_rejections
        )
        # Act on the durable state that won, not the one this worker wanted:
        # a revocation, or an acceptance that cancelled the evidence, may have.
        problem = _problem(self._reload(state))
        if problem is not CredentialProblem.SUSPENDED:
            return problem or CredentialProblem.UNAVAILABLE
        connection = self._connections.get(
            organization_id=state.organization_id, connection_id=state.connection_id
        )
        if connection is not None and connection.status is ConnectionStatus.ACTIVE:
            # Conditional on the stored status: a revocation that lands after
            # the read above wins, and its record is left intact.
            self._connections.replace_if_status(
                connection.model_copy(
                    update={
                        "status": ConnectionStatus.REPAIR_REQUIRED,
                        "updated_at": now,
                    }
                ),
                expected=ConnectionStatus.ACTIVE,
            )
        return _problem(self._reload(state)) or CredentialProblem.SUSPENDED

    def _put(
        self,
        organization_id: str,
        connection_id: str,
        version: int,
        document: _TokenDocument,
    ) -> SecretRef:
        return self._vault.put(
            organization_id=organization_id,
            connection_id=connection_id,
            provider=Provider.REVOLUT_BUSINESS.value,
            credential_kind=TOKEN_KIND,
            version=version,
            material=document.material(),
        )


__all__ = [
    "ABANDONED",
    "CANDIDATE",
    "CLAIM_LEASE",
    "REJECTED_VERSIONS_BEFORE_SUSPENSION",
    "SENT_GRACE",
    "UNRECORDED",
    "CandidateRefused",
    "CleanupObligation",
    "CredentialProblem",
    "CredentialState",
    "CredentialStateRepository",
    "RefreshState",
    "RevolutCredentialManager",
    "ScanReport",
    "SqlCredentialStateRepository",
    "SuspensionReason",
    "credential_cleanup",
    "credential_state",
]
```

## `app/connectors/revolut_auth.py`

sha256 `38028ae4d648f38e8c16d7652e366c1f668d80668403aa8415f7b64c9d96f45e` · 261 lines

```python
"""Revolut Business client key, certificate, assertion and fixed token endpoint.

Everything that handles the private key runs inside a custody callback, where
any raised exception is flattened to one generic failure. The gateway therefore
reports refusal and unavailability as values, never as exceptions.
"""

from __future__ import annotations

import base64
import json
import time
from collections.abc import Callable
from datetime import datetime, timedelta
from typing import Literal, Protocol

import httpx
from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import padding, rsa
from cryptography.x509.oid import NameOID
from pydantic import BaseModel, ConfigDict, Field, SecretStr, ValidationError
from zeo_core.integrations.revolut import RevolutEnvironment

_TOKEN_URLS = {
    RevolutEnvironment.PRODUCTION: "https://b2b.revolut.com/api/1.0/auth/token",
    RevolutEnvironment.SANDBOX: "https://sandbox-b2b.revolut.com/api/1.0/auth/token",
}
_ASSERTION_TYPE = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer"
_ASSERTION_AUDIENCE = "https://revolut.com"
_ASSERTION_LIFETIME = timedelta(seconds=120)
_CERTIFICATE_LIFETIME = timedelta(days=5 * 365)
_MAX_TOKEN_RESPONSE_BYTES = 64 * 1024
# Per-phase limits plus a total read deadline keep one request well inside the
# window after which its outcome is declared unknown.
_PHASE_TIMEOUT_SECONDS = 10.0
_RESPONSE_DEADLINE_SECONDS = 30.0


class TokenGrant(BaseModel):
    model_config = ConfigDict(frozen=True, extra="ignore")

    access_token: SecretStr = Field(min_length=1)
    # Revolut returns a refresh token on exchange and may omit it on refresh.
    refresh_token: SecretStr | None = None
    expires_in: int = Field(gt=0, le=24 * 60 * 60)


class TokenFailure(BaseModel):
    """Why no grant was obtained. The three kinds are not interchangeable.

    ``refused``      the provider answered and rejected the grant itself.
    ``unavailable``  the provider did not process it: nothing was sent, or it
                     answered with a status that precedes grant processing.
    ``unknown``      the request may have been processed but the answer was
                     lost or unusable. A refresh may have invalidated the
                     current access token, so this must never be retried as if
                     nothing happened.
    """

    model_config = ConfigDict(frozen=True, extra="forbid")

    kind: Literal["refused", "unavailable", "unknown"]


class RevolutTokenGateway(Protocol):
    def exchange(
        self,
        *,
        environment: RevolutEnvironment,
        client_id: str,
        issuer: str,
        private_key_pem: bytes,
        code: SecretStr,
        now: datetime,
    ) -> TokenGrant | TokenFailure: ...

    def refresh(
        self,
        *,
        environment: RevolutEnvironment,
        client_id: str,
        issuer: str,
        private_key_pem: bytes,
        refresh_token: SecretStr,
        now: datetime,
    ) -> TokenGrant | TokenFailure: ...


def generate_client_key() -> bytes:
    key = rsa.generate_private_key(public_exponent=65537, key_size=2048)
    return key.private_bytes(
        serialization.Encoding.PEM,
        serialization.PrivateFormat.PKCS8,
        serialization.NoEncryption(),
    )


def _private_key(private_key_pem: bytes) -> rsa.RSAPrivateKey:
    key = serialization.load_pem_private_key(private_key_pem, password=None)
    if not isinstance(key, rsa.RSAPrivateKey):
        raise ValueError("Revolut client key must be RSA")
    return key


def public_certificate(
    private_key_pem: bytes, *, common_name: str, now: datetime
) -> str:
    """Self-signed certificate the member registers in Revolut Business."""

    key = _private_key(private_key_pem)
    name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, common_name)])
    certificate = (
        x509.CertificateBuilder()
        .subject_name(name)
        .issuer_name(name)
        .public_key(key.public_key())
        .serial_number(x509.random_serial_number())
        .not_valid_before(now - timedelta(minutes=5))
        .not_valid_after(now + _CERTIFICATE_LIFETIME)
        .sign(key, hashes.SHA256())
    )
    return certificate.public_bytes(serialization.Encoding.PEM).decode("ascii")


def _segment(value: bytes) -> bytes:
    return base64.urlsafe_b64encode(value).rstrip(b"=")


def client_assertion(
    private_key_pem: bytes, *, client_id: str, issuer: str, now: datetime
) -> str:
    """RS256 JWT: ``iss`` is the registered redirect domain, ``sub`` the client."""

    claims = {
        "iss": issuer,
        "sub": client_id,
        "aud": _ASSERTION_AUDIENCE,
        "exp": int((now + _ASSERTION_LIFETIME).timestamp()),
    }
    signing_input = b".".join(
        _segment(json.dumps(part, separators=(",", ":"), sort_keys=True).encode())
        for part in ({"alg": "RS256", "typ": "JWT"}, claims)
    )
    signature = _private_key(private_key_pem).sign(
        signing_input, padding.PKCS1v15(), hashes.SHA256()
    )
    return (signing_input + b"." + _segment(signature)).decode("ascii")


class HttpRevolutTokenGateway:
    """A caller may inject an HTTP transport, never a token endpoint URL."""

    def __init__(
        self,
        *,
        transport: httpx.BaseTransport | None = None,
        monotonic: Callable[[], float] = time.monotonic,
    ) -> None:
        self._monotonic = monotonic
        self._http = httpx.Client(
            transport=transport,
            timeout=_PHASE_TIMEOUT_SECONDS,
            trust_env=False,
            follow_redirects=False,
        )

    def close(self) -> None:
        self._http.close()

    def exchange(
        self,
        *,
        environment: RevolutEnvironment,
        client_id: str,
        issuer: str,
        private_key_pem: bytes,
        code: SecretStr,
        now: datetime,
    ) -> TokenGrant | TokenFailure:
        return self._grant(
            environment,
            {"grant_type": "authorization_code", "code": code.get_secret_value()},
            client_assertion(
                private_key_pem, client_id=client_id, issuer=issuer, now=now
            ),
        )

    def refresh(
        self,
        *,
        environment: RevolutEnvironment,
        client_id: str,
        issuer: str,
        private_key_pem: bytes,
        refresh_token: SecretStr,
        now: datetime,
    ) -> TokenGrant | TokenFailure:
        return self._grant(
            environment,
            {
                "grant_type": "refresh_token",
                "refresh_token": refresh_token.get_secret_value(),
            },
            client_assertion(
                private_key_pem, client_id=client_id, issuer=issuer, now=now
            ),
        )

    def _grant(
        self, environment: RevolutEnvironment, form: dict[str, str], assertion: str
    ) -> TokenGrant | TokenFailure:
        content = bytearray()
        started = self._monotonic()
        try:
            with self._http.stream(
                "POST",
                _TOKEN_URLS[RevolutEnvironment(environment)],
                data={
                    **form,
                    "client_assertion_type": _ASSERTION_TYPE,
                    "client_assertion": assertion,
                },
                headers={"Accept": "application/json"},
            ) as response:
                status = response.status_code
                # A refusal body can quote the grant; it is never read.
                if status == 200:
                    for chunk in response.iter_bytes():
                        content += chunk
                        if (
                            len(content) > _MAX_TOKEN_RESPONSE_BYTES
                            or self._monotonic() - started > _RESPONSE_DEADLINE_SECONDS
                        ):
                            # The grant was issued; only its delivery failed.
                            return TokenFailure(kind="unknown")
        except httpx.ConnectError, httpx.ConnectTimeout, httpx.PoolTimeout:
            return TokenFailure(kind="unavailable")  # nothing reached the provider
        except httpx.HTTPError:
            return TokenFailure(kind="unknown")
        if status in {400, 401}:
            return TokenFailure(kind="refused")
        if status >= 500:
            return TokenFailure(kind="unknown")  # may have failed after processing
        if status != 200:
            return TokenFailure(kind="unavailable")
        try:
            return TokenGrant.model_validate_json(bytes(content))
        except ValidationError:
            return TokenFailure(kind="unknown")


__all__ = [
    "HttpRevolutTokenGateway",
    "RevolutTokenGateway",
    "TokenFailure",
    "TokenGrant",
    "client_assertion",
    "generate_client_key",
    "public_certificate",
]
```

## `app/connections/repository.py`

sha256 `6e33efe33da073f128674da3776b007f90ec343b25396acff721ab4d851b5039` · 171 lines

```python
"""Explicit tenant-predicated SQL persistence for hosted connections."""

from __future__ import annotations

from typing import Protocol, runtime_checkable

from sqlalchemy import Engine, and_, insert, select, update
from sqlalchemy.exc import IntegrityError

from app.connections.models import ConnectionRecord, ConnectionStatus
from app.connections.schema import connections


class ConnectionRepositoryError(RuntimeError):
    """Sanitized connection persistence failure."""


@runtime_checkable
class ConnectionRepository(Protocol):
    def create(self, connection: ConnectionRecord) -> None: ...

    def get(
        self, *, organization_id: str, connection_id: str
    ) -> ConnectionRecord | None: ...

    def list_for_account(
        self, *, organization_id: str, account_id: str
    ) -> tuple[ConnectionRecord, ...]: ...

    def replace(self, connection: ConnectionRecord) -> None: ...

    def replace_if_status(
        self, connection: ConnectionRecord, *, expected: ConnectionStatus
    ) -> bool:
        """Replace only while the stored status is still ``expected``.

        The check is part of the update itself, so a writer holding a stale
        read cannot overwrite a transition that already won, such as a
        revocation. ``False`` means another state won; re-read it.
        """
        ...


class SqlConnectionRepository:
    """SQL adapter whose every query includes the trusted organization."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def create(self, connection: ConnectionRecord) -> None:
        try:
            with self._engine.begin() as transaction:
                transaction.execute(insert(connections).values(_values(connection)))
        except IntegrityError:
            raise ConnectionRepositoryError("connection already exists") from None

    def get(
        self, *, organization_id: str, connection_id: str
    ) -> ConnectionRecord | None:
        statement = select(connections.c.document).where(
            and_(
                connections.c.organization_id == organization_id,
                connections.c.connection_id == connection_id,
            )
        )
        with self._engine.connect() as transaction:
            document = transaction.execute(statement).scalar_one_or_none()
        return (
            ConnectionRecord.model_validate(document) if document is not None else None
        )

    def list_for_account(
        self, *, organization_id: str, account_id: str
    ) -> tuple[ConnectionRecord, ...]:
        statement = (
            select(connections.c.document)
            .where(
                and_(
                    connections.c.organization_id == organization_id,
                    connections.c.account_id == account_id,
                )
            )
            .order_by(connections.c.created_at, connections.c.connection_id)
        )
        with self._engine.connect() as transaction:
            documents = transaction.execute(statement).scalars().all()
        return tuple(ConnectionRecord.model_validate(item) for item in documents)

    def replace(self, connection: ConnectionRecord) -> None:
        statement = (
            update(connections)
            .where(
                and_(
                    connections.c.organization_id == connection.organization_id,
                    connections.c.connection_id == connection.connection_id,
                )
            )
            .values(_values(connection))
        )
        with self._engine.begin() as transaction:
            result = transaction.execute(statement)
        if result.rowcount != 1:
            raise ConnectionRepositoryError("connection is unavailable")

    def replace_if_status(
        self, connection: ConnectionRecord, *, expected: ConnectionStatus
    ) -> bool:
        statement = (
            update(connections)
            .where(
                and_(
                    connections.c.organization_id == connection.organization_id,
                    connections.c.connection_id == connection.connection_id,
                    connections.c.status == expected.value,
                )
            )
            .values(_values(connection))
        )
        with self._engine.begin() as transaction:
            return transaction.execute(statement).rowcount == 1


def _values(connection: ConnectionRecord) -> dict[str, object]:
    document = connection.model_dump(mode="json")
    document["secret_ref"] = {"handle": connection.secret_ref.handle}
    return {
        "organization_id": connection.organization_id,
        "connection_id": connection.connection_id,
        "account_id": connection.account_id,
        "provider": connection.provider.value,
        "status": connection.status.value,
        "external_subject": connection.external_subject,
        "external_display": connection.external_display,
        "secret_ref": connection.secret_ref.handle,
        "document": document,
        "created_at": connection.created_at,
        "updated_at": connection.updated_at,
        "revoked_at": connection.revoked_at,
    }


def revoke_connection(
    repository: ConnectionRepository,
    *,
    organization_id: str,
    connection_id: str,
    revoked_at: object,
) -> ConnectionRecord:
    """Mark a connection revoked; repeated revocation returns the same record."""

    current = repository.get(
        organization_id=organization_id, connection_id=connection_id
    )
    if current is None:
        raise ConnectionRepositoryError("connection is unavailable")
    if current.status is ConnectionStatus.REVOKED:
        return current
    replacement = current.model_copy(
        update={
            "status": ConnectionStatus.REVOKED,
            "revoked_at": revoked_at,
            "updated_at": revoked_at,
        }
    )
    # Revalidate state without routing the private custody reference through
    # public serialization, which deliberately replaces its handle with redaction.
    replacement = ConnectionRecord.model_validate(
        {name: getattr(replacement, name) for name in ConnectionRecord.model_fields}
    )
    repository.replace(replacement)
    return replacement
```

## `app/connections/models.py`

sha256 `1180553df8140c60c05bec64b76897c048bfac8c5f683146947789e1b235c7d4` · 83 lines

```python
"""Closed connection and selected-resource records."""

from __future__ import annotations

from datetime import datetime
from enum import StrEnum

from pydantic import BaseModel, ConfigDict, Field, model_validator
from zeo_core.contracts.connections import SecretRef


class Provider(StrEnum):
    GOOGLE_WORKSPACE = "google_workspace"
    BLUESKY = "bluesky"
    HUBSPOT = "hubspot"
    KIT = "kit"
    REVOLUT_BUSINESS = "revolut_business"


class ConnectionStatus(StrEnum):
    # Enrollment has begun but nothing is permitted until verified activation.
    PENDING = "pending"
    ACTIVE = "active"
    REPAIR_REQUIRED = "repair_required"
    REVOKED = "revoked"


class ResourceGrant(BaseModel):
    """One user-selected external resource and its permitted observations."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    external_id: str = Field(..., min_length=1, max_length=500)
    display_name: str = Field(..., min_length=1, max_length=500)
    media_type: str = Field(..., min_length=1, max_length=200)
    operations: tuple[str, ...] = Field(..., min_length=1, max_length=10)


class ConnectionRecord(BaseModel):
    """Organization-scoped connection; provider material is an opaque reference."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    connection_id: str = Field(..., pattern=r"^con_[A-Za-z0-9_-]{8,200}$")
    organization_id: str = Field(..., min_length=1, max_length=200)
    account_id: str = Field(..., min_length=1, max_length=200)
    provider: Provider
    connector_revision: str = Field(..., min_length=1, max_length=200)
    external_subject: str = Field(..., min_length=1, max_length=500)
    external_display: str = Field(..., min_length=1, max_length=500)
    granted_scopes: tuple[str, ...]
    exposed_operations: tuple[str, ...] = Field(..., min_length=1, max_length=20)
    resources: tuple[ResourceGrant, ...] = ()
    secret_ref: SecretRef
    status: ConnectionStatus
    created_at: datetime
    updated_at: datetime
    revoked_at: datetime | None = None

    @model_validator(mode="after")
    def _state_is_consistent(self) -> ConnectionRecord:
        if (self.status is ConnectionStatus.REVOKED) != (self.revoked_at is not None):
            raise ValueError("revoked state and revoked_at must agree")
        if len(self.exposed_operations) != len(set(self.exposed_operations)):
            raise ValueError("exposed operations must be unique")
        resource_ids = [resource.external_id for resource in self.resources]
        if len(resource_ids) != len(set(resource_ids)):
            raise ValueError("selected resources must be unique")
        return self

    def permits(self, *, operation_id: str, resource_id: str | None = None) -> bool:
        """Check the closed operation and selected-resource grant."""

        if self.status is not ConnectionStatus.ACTIVE:
            return False
        if operation_id not in self.exposed_operations:
            return False
        if resource_id is None:
            return True
        return any(
            resource.external_id == resource_id and operation_id in resource.operations
            for resource in self.resources
        )
```

## `app/connections/availability.py`

sha256 `4d4103cf6cd158fdfbc6614df9822ff0f4d77ca011f87dd838761a8020ff1213` · 85 lines

```python
"""Project current private connection facts into shared display-only snapshots."""

from datetime import datetime, timedelta

from zeo_core.integrations.hosted import (
    ExecutionProfile,
    OpaqueConnectionHandle,
    ServiceRequirement,
)
from zeo_core.integrations.hosted.setup import (
    AvailabilityDimension,
    AvailabilityFact,
    AvailabilitySnapshot,
    BlockerCode,
)

from app.connections.models import ConnectionRecord, ConnectionStatus


def connection_availability(
    connection: ConnectionRecord,
    *,
    requirement: ServiceRequirement,
    profile: ExecutionProfile,
    resource_id: str | None,
    now: datetime,
) -> AvailabilitySnapshot:
    """Unimplemented qualification stays unknown, never guessed from a token.

    This projection neither redeems custody nor probes providers. Its caller
    authenticates and restricts the connection by organization and human account.
    Runtime authority, entitlement, health and installation reachability require
    their own future authenticated sources; none is synthesized as satisfied.
    """
    facts: list[AvailabilityFact] = []
    for dimension in AvailabilityDimension:
        blockers: tuple[BlockerCode, ...] = ()
        state = "unknown"
        revision = "qualification-unavailable"
        if dimension is AvailabilityDimension.IMPLEMENTATION:
            state = "blocked"
            blockers = (BlockerCode.UNSUPPORTED,)
            revision = "hosted-admission-unqualified"
        elif dimension is AvailabilityDimension.CONSENT:
            revision = connection.updated_at.isoformat()
            if connection.status is ConnectionStatus.REVOKED:
                blockers = (BlockerCode.REVOKED,)
            elif connection.status is ConnectionStatus.REPAIR_REQUIRED:
                blockers = (BlockerCode.REPAIR_REQUIRED,)
            elif (
                # A pending enrollment lists operations it cannot yet perform.
                connection.status is ConnectionStatus.PENDING
                or not set(requirement.operations).issubset(
                    connection.exposed_operations
                )
            ):
                blockers = (BlockerCode.CONSENT_REQUIRED,)
            state = "blocked" if blockers else "satisfied"
        elif dimension is AvailabilityDimension.RESOURCE and resource_id is not None:
            revision = connection.updated_at.isoformat()
            permitted = all(
                connection.permits(operation_id=operation, resource_id=resource_id)
                for operation in requirement.operations
            )
            state = "satisfied" if permitted else "blocked"
            blockers = () if permitted else (BlockerCode.RESOURCE_REQUIRED,)
        facts.append(
            AvailabilityFact.model_validate(
                {
                    "dimension": dimension,
                    "state": state,
                    "revision": revision,
                    "observed_at": now,
                    "fresh_until": now + timedelta(seconds=10),
                    "blockers": blockers,
                }
            )
        )
    return AvailabilitySnapshot(
        requirement=requirement,
        profile=profile,
        connection=OpaqueConnectionHandle(value=connection.connection_id),
        revision=connection.updated_at.isoformat(),
        facts=tuple(facts),
    )
```


# B. Existing ZEOconnect contracts this code depends on

## `app/custody/__init__.py`

sha256 `77dff3ff61ce92702e04bcdc5678ba276a93314c6f60ae886960513a906c299b` · 37 lines

```python
"""Credential envelope custody; plaintext is usable only inside dispatch."""

from app.custody.envelope import (
    CloudKmsKeyWrapper,
    CredentialCustody,
    CredentialEnvelope,
    CredentialEnvelopeRepository,
    CredentialVault,
    CustodyError,
    CustodyKeyMissing,
    CustodyScope,
    EnumerableCustody,
    EnvelopePage,
    EnvelopeReference,
    InMemoryCredentialEnvelopeRepository,
    KeyWrapper,
)
from app.custody.repository import SqlCredentialEnvelopeRepository
from app.custody.supabase import SupabaseVaultKeyWrapper

__all__ = [
    "CloudKmsKeyWrapper",
    "CredentialCustody",
    "CredentialEnvelope",
    "CredentialEnvelopeRepository",
    "CredentialVault",
    "CustodyError",
    "CustodyKeyMissing",
    "CustodyScope",
    "EnumerableCustody",
    "EnvelopePage",
    "EnvelopeReference",
    "InMemoryCredentialEnvelopeRepository",
    "KeyWrapper",
    "SqlCredentialEnvelopeRepository",
    "SupabaseVaultKeyWrapper",
]
```

## `app/custody/envelope.py`

sha256 `a04f95d30e408e82f911703f5b38238a3d49564ef14f0068d554048846602626` · 567 lines

```python
"""Tenant-bound envelope encryption backed by a KMS key wrapper."""

from __future__ import annotations

import base64
import hashlib
import json
import os
import uuid
from collections.abc import Callable
from datetime import UTC, datetime
from threading import RLock
from typing import Protocol, TypeVar, runtime_checkable

from cryptography.hazmat.primitives.ciphers.aead import AESGCM
from pydantic import BaseModel, ConfigDict, Field
from zeo_core.contracts.connections import SecretRef

T = TypeVar("T")


MAX_REFERENCE_PAGE = 100


class CustodyError(RuntimeError):
    """Sanitized custody failure; never chains a secret-bearing cause."""


class CustodyKeyMissing(CustodyError):
    """The key reference does not exist at all.

    Distinct from "already revoked": a reference that was never there is not
    evidence that a key was destroyed, so nothing is cleaned up on its strength.
    """


class CredentialEnvelope(BaseModel):
    """Encrypted credential version and its tenant/object bindings."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    secret_ref: str = Field(..., pattern=r"^zeoconnect:v1:[0-9a-f-]{36}$")
    organization_id: str = Field(..., min_length=1, max_length=200)
    connection_id: str = Field(..., min_length=1, max_length=200)
    provider: str = Field(..., min_length=1, max_length=100)
    credential_kind: str = Field(..., min_length=1, max_length=100)
    version: int = Field(..., ge=1)
    ciphertext_b64: str
    nonce_b64: str
    wrapped_dek_b64: str
    kms_key_version: str = Field(..., min_length=1, max_length=500)
    associated_data_sha256: str = Field(..., pattern=r"^sha256:[0-9a-f]{64}$")
    created_at: datetime


class EnvelopeReference(BaseModel):
    """What enumeration may reveal: a reference and its lifecycle metadata.

    Deliberately no ciphertext, nonce, wrapped key or key version: listing a
    connection's envelopes must never be a way to obtain key material.
    """

    model_config = ConfigDict(frozen=True, extra="forbid")

    secret_ref: str
    credential_kind: str
    version: int
    created_at: datetime


class EnvelopePage(BaseModel):
    model_config = ConfigDict(frozen=True, extra="forbid")

    references: tuple[EnvelopeReference, ...]
    # Opaque, and bound to the scope it was issued for. ``None``: this
    # traversal reached the end of what it could see.
    continuation: str | None = None


class ScopedConnection(Protocol):
    """Anything already loaded under an authenticated tenant: a connection row."""

    @property
    def organization_id(self) -> str: ...

    @property
    def connection_id(self) -> str: ...


_SCOPE_MINT = object()


class CustodyScope:
    """Authority to enumerate ONE connection's envelopes.

    It cannot be built from two strings. It is derived from a connection the
    caller has already loaded under its authenticated tenant, so naming an
    organization and a connection is not, by itself, authorization. A caller
    with no such record has no scope, and nothing is enumerated.
    """

    __slots__ = ("connection_id", "organization_id")

    def __init__(self, *, organization_id: str, connection_id: str, _mint: object):
        if _mint is not _SCOPE_MINT:
            raise CustodyError("a custody scope is derived from a loaded connection")
        self.organization_id = organization_id
        self.connection_id = connection_id

    @classmethod
    def for_connection(cls, connection: ScopedConnection) -> CustodyScope:
        return cls(
            organization_id=connection.organization_id,
            connection_id=connection.connection_id,
            _mint=_SCOPE_MINT,
        )

    def digest(self) -> str:
        return hashlib.sha256(
            json.dumps([self.organization_id, self.connection_id]).encode()
        ).hexdigest()


@runtime_checkable
class KeyWrapper(Protocol):
    """KMS boundary; plaintext provider credentials never enter this protocol."""

    @property
    def key_version(self) -> str: ...

    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes: ...

    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes: ...

    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
        """Destroy the key, idempotently. Success or an exception; no flag.

        * correctly bound, live key       revoke it and return;
        * correctly bound, already revoked  return: the effect already holds,
          and a retry after a crash must be able to finish;
        * wrong tenant or binding, unauthorized, or a backend failure  raise
          ``CustodyError``;
        * no such reference               raise ``CustodyKeyMissing``.

        An implementation that keeps no per-key state (a DEK wrapped by a
        shared KMS key is destroyed with its envelope) satisfies this trivially
        and must say so; it must not claim a revocation it did not perform.
        """
        ...


class _KmsEncryptResponse(Protocol):
    ciphertext: bytes


class _KmsDecryptResponse(Protocol):
    plaintext: bytes


class _KmsClient(Protocol):
    def encrypt(self, *, request: dict[str, object]) -> _KmsEncryptResponse: ...

    def decrypt(self, *, request: dict[str, object]) -> _KmsDecryptResponse: ...


@runtime_checkable
class CredentialEnvelopeRepository(Protocol):
    """Persistence boundary for ciphertext-only credential records."""

    def put_envelope(self, envelope: CredentialEnvelope) -> None: ...

    def get_envelope(
        self, *, organization_id: str, secret_ref: str
    ) -> CredentialEnvelope | None: ...

    def delete_envelope(self, *, organization_id: str, secret_ref: str) -> None: ...

    def list_references(
        self,
        *,
        organization_id: str,
        connection_id: str,
        after: tuple[datetime, str] | None,
        limit: int,
    ) -> tuple[EnvelopeReference, ...]:
        """Ordered by ``(created_at, secret_ref)``, strictly after ``after``."""
        ...


@runtime_checkable
class CredentialCustody(Protocol):
    """Opaque provider-credential custody used by enrollment and dispatch."""

    def put(
        self,
        *,
        organization_id: str,
        connection_id: str,
        provider: str,
        credential_kind: str,
        version: int,
        material: bytes,
    ) -> SecretRef: ...

    def dispatch(
        self,
        *,
        organization_id: str,
        secret_ref: SecretRef,
        provider_call: Callable[[bytes], T],
    ) -> T: ...

    def delete(self, *, organization_id: str, secret_ref: SecretRef) -> None: ...


@runtime_checkable
class EnumerableCustody(CredentialCustody, Protocol):
    """Custody that can also list one connection's envelope references.

    A separate protocol so existing connectors and their fakes are untouched.
    It carries no cleanup policy: deciding what a reference means belongs to
    the connector, never to shared custody.
    """

    def list_references(
        self, scope: CustodyScope, *, after: str | None = None, limit: int = 100
    ) -> EnvelopePage:
        """One bounded page of a traversal over CHANGING data.

        Not a snapshot and not proof of completeness: envelopes written while
        the traversal runs may or may not appear, so a caller that needs to
        find late writes must traverse again.
        """
        ...


class InMemoryCredentialEnvelopeRepository:
    """Deterministic ciphertext-only test adapter."""

    def __init__(self) -> None:
        self._records: dict[tuple[str, str], CredentialEnvelope] = {}
        self._lock = RLock()

    def put_envelope(self, envelope: CredentialEnvelope) -> None:
        key = (envelope.organization_id, envelope.secret_ref)
        with self._lock:
            if key in self._records:
                raise CustodyError("credential reference already exists")
            self._records[key] = envelope

    def get_envelope(
        self, *, organization_id: str, secret_ref: str
    ) -> CredentialEnvelope | None:
        with self._lock:
            return self._records.get((organization_id, secret_ref))

    def delete_envelope(self, *, organization_id: str, secret_ref: str) -> None:
        with self._lock:
            self._records.pop((organization_id, secret_ref), None)

    def list_references(
        self,
        *,
        organization_id: str,
        connection_id: str,
        after: tuple[datetime, str] | None,
        limit: int,
    ) -> tuple[EnvelopeReference, ...]:
        with self._lock:
            matching = sorted(
                (
                    (envelope.created_at, envelope.secret_ref, envelope)
                    for (organization, _ref), envelope in self._records.items()
                    if organization == organization_id
                    and envelope.connection_id == connection_id
                ),
                key=lambda item: item[:2],
            )
        return tuple(
            _reference_of(envelope)
            for created_at, secret_ref, envelope in matching
            if after is None or (created_at, secret_ref) > after
        )[:limit]


class CredentialVault:
    """Encrypt credentials and redeem them only inside a one-shot callback."""

    def __init__(
        self,
        *,
        repository: CredentialEnvelopeRepository,
        key_wrapper: KeyWrapper,
        uuid_factory: Callable[[], uuid.UUID] = uuid.uuid4,
        clock: Callable[[], datetime] | None = None,
    ) -> None:
        self._repository = repository
        self._key_wrapper = key_wrapper
        self._uuid_factory = uuid_factory
        self._clock = clock or (lambda: datetime.now(UTC))

    def put(
        self,
        *,
        organization_id: str,
        connection_id: str,
        provider: str,
        credential_kind: str,
        version: int,
        material: bytes,
    ) -> SecretRef:
        if not material:
            raise CustodyError("credential material must not be empty")
        secret_ref = f"zeoconnect:v1:{self._uuid_factory()}"
        associated_data = _associated_data(
            organization_id=organization_id,
            connection_id=connection_id,
            provider=provider,
            credential_kind=credential_kind,
            version=version,
        )
        data_key = bytearray(AESGCM.generate_key(bit_length=256))
        nonce = os.urandom(12)
        try:
            ciphertext = AESGCM(bytes(data_key)).encrypt(
                nonce, bytes(material), associated_data
            )
            wrapped = self._key_wrapper.wrap(
                bytes(data_key), associated_data=associated_data
            )
            envelope = CredentialEnvelope(
                secret_ref=secret_ref,
                organization_id=organization_id,
                connection_id=connection_id,
                provider=provider,
                credential_kind=credential_kind,
                version=version,
                ciphertext_b64=_b64(ciphertext),
                nonce_b64=_b64(nonce),
                wrapped_dek_b64=_b64(wrapped),
                kms_key_version=self._key_wrapper.key_version,
                associated_data_sha256=_digest(associated_data),
                created_at=self._clock(),
            )
            self._repository.put_envelope(envelope)
        except Exception:
            raise CustodyError("credential could not be stored safely") from None
        finally:
            _zero(data_key)
        return SecretRef(handle=secret_ref)

    def dispatch(
        self,
        *,
        organization_id: str,
        secret_ref: SecretRef,
        provider_call: Callable[[bytes], T],
    ) -> T:
        envelope = self._repository.get_envelope(
            organization_id=organization_id, secret_ref=secret_ref.handle
        )
        if envelope is None:
            raise CustodyError("credential is unavailable")
        associated_data = _associated_data(
            organization_id=organization_id,
            connection_id=envelope.connection_id,
            provider=envelope.provider,
            credential_kind=envelope.credential_kind,
            version=envelope.version,
        )
        if _digest(associated_data) != envelope.associated_data_sha256:
            raise CustodyError("credential binding is invalid")
        material: bytearray | None = None
        data_key: bytearray | None = None
        try:
            data_key = bytearray(
                self._key_wrapper.unwrap(
                    _unb64(envelope.wrapped_dek_b64),
                    associated_data=associated_data,
                )
            )
            material = bytearray(
                AESGCM(bytes(data_key)).decrypt(
                    _unb64(envelope.nonce_b64),
                    _unb64(envelope.ciphertext_b64),
                    associated_data,
                )
            )
            return provider_call(bytes(material))
        except CustodyError:
            raise
        except Exception:
            raise CustodyError("credential dispatch failed safely") from None
        finally:
            if material is not None:
                _zero(material)
            if data_key is not None:
                _zero(data_key)

    def list_references(
        self, scope: CustodyScope, *, after: str | None = None, limit: int = 100
    ) -> EnvelopePage:
        if not 1 <= limit <= MAX_REFERENCE_PAGE:
            raise CustodyError("enumeration page size is out of bounds")
        position = None if after is None else _position(after, scope)
        # One extra row says whether another page exists without a count.
        found = self._repository.list_references(
            organization_id=scope.organization_id,
            connection_id=scope.connection_id,
            after=position,
            limit=limit + 1,
        )
        page = found[:limit]
        return EnvelopePage(
            references=page,
            continuation=_continuation(page[-1], scope) if len(found) > limit else None,
        )

    def delete(self, *, organization_id: str, secret_ref: SecretRef) -> None:
        """Revoke the key, then remove the envelope. Safe to retry.

        The two steps are separate transactions. If a process stops between
        them, the retry finds the key already revoked, which the wrapper
        reports as success, and completes the removal. A wrong binding or a
        missing key reference raises and the envelope is left in place: neither
        is evidence that the key is gone.
        """

        envelope = self._repository.get_envelope(
            organization_id=organization_id, secret_ref=secret_ref.handle
        )
        if envelope is None:
            return
        associated_data = _associated_data(
            organization_id=organization_id,
            connection_id=envelope.connection_id,
            provider=envelope.provider,
            credential_kind=envelope.credential_kind,
            version=envelope.version,
        )
        self._key_wrapper.revoke(
            _unb64(envelope.wrapped_dek_b64), associated_data=associated_data
        )
        self._repository.delete_envelope(
            organization_id=organization_id, secret_ref=secret_ref.handle
        )


class CloudKmsKeyWrapper:
    """Adapter for the Google Cloud KMS encrypt/decrypt client surface."""

    def __init__(self, *, client: _KmsClient, key_version: str) -> None:
        self._client = client
        self._key_version = key_version

    @property
    def key_version(self) -> str:
        return self._key_version

    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
        try:
            response = self._client.encrypt(
                request={
                    "name": self._key_version,
                    "plaintext": data_key,
                    "additional_authenticated_data": associated_data,
                }
            )
            return bytes(response.ciphertext)
        except Exception:
            raise CustodyError("KMS wrap failed safely") from None

    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
        try:
            response = self._client.decrypt(
                request={
                    "name": self._key_version,
                    "ciphertext": wrapped_data_key,
                    "additional_authenticated_data": associated_data,
                }
            )
            return bytes(response.plaintext)
        except Exception:
            raise CustodyError("KMS unwrap failed safely") from None

    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
        """Nothing to revoke: no per-key state exists for a shared KMS key.

        The wrapped DEK lives only inside the envelope, so deleting the
        envelope is what destroys it. Trivially idempotent. This performs no
        KMS operation and therefore cannot report a wrong binding or a missing
        key; ``CredentialVault.delete`` has already re-derived the binding from
        the tenant-scoped envelope it read.
        """

        del wrapped_data_key, associated_data


def _reference_of(envelope: CredentialEnvelope) -> EnvelopeReference:
    return EnvelopeReference(
        secret_ref=envelope.secret_ref,
        credential_kind=envelope.credential_kind,
        version=envelope.version,
        created_at=envelope.created_at,
    )


def _continuation(last: EnvelopeReference, scope: CustodyScope) -> str:
    return _b64(
        json.dumps(
            {
                "scope": scope.digest(),
                "created_at": last.created_at.isoformat(),
                "secret_ref": last.secret_ref,
            }
        ).encode()
    )


def _position(token: str, scope: CustodyScope) -> tuple[datetime, str]:
    """A token only ever moves a traversal forward within its own scope."""

    try:
        decoded = json.loads(_unb64(token))
        if decoded["scope"] != scope.digest():
            raise ValueError
        return datetime.fromisoformat(decoded["created_at"]), str(decoded["secret_ref"])
    except Exception:
        raise CustodyError("enumeration continuation is not valid here") from None


def _associated_data(
    *,
    organization_id: str,
    connection_id: str,
    provider: str,
    credential_kind: str,
    version: int,
) -> bytes:
    return json.dumps(
        {
            "connection_id": connection_id,
            "credential_kind": credential_kind,
            "custody_schema": 1,
            "organization_id": organization_id,
            "provider": provider,
            "version": version,
        },
        sort_keys=True,
        separators=(",", ":"),
    ).encode("utf-8")


def _digest(value: bytes) -> str:
    return "sha256:" + hashlib.sha256(value).hexdigest()


def _b64(value: bytes) -> str:
    return base64.urlsafe_b64encode(value).decode("ascii")


def _unb64(value: str) -> bytes:
    return base64.urlsafe_b64decode(value.encode("ascii"))


def _zero(value: bytearray) -> None:
    value[:] = b"\x00" * len(value)
```

## `app/custody/repository.py`

sha256 `44c1d7f93574ba8e2ea6885cd3d5209920219749736dc10fa4c049700d6f1f65` · 110 lines

```python
"""Tenant-scoped SQL storage for encrypted credential envelopes."""

from __future__ import annotations

from datetime import datetime

from sqlalchemy import Connection, Engine, and_, delete, insert, or_, select, text
from sqlalchemy.exc import IntegrityError

from app.custody.envelope import (
    CredentialEnvelope,
    CustodyError,
    EnvelopeReference,
)
from app.custody.schema import credential_envelopes


class SqlCredentialEnvelopeRepository:
    """Store envelope metadata and ciphertext; plaintext has no column."""

    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    def put_envelope(self, envelope: CredentialEnvelope) -> None:
        values: dict[str, object] = {
            **envelope.model_dump(mode="json", exclude={"created_at"}),
            "created_at": envelope.created_at,
            "document": envelope.model_dump(mode="json"),
        }
        try:
            with self._engine.begin() as transaction:
                _bind_tenant(transaction, envelope.organization_id)
                transaction.execute(insert(credential_envelopes).values(values))
        except IntegrityError:
            raise CustodyError("credential reference already exists") from None

    def get_envelope(
        self, *, organization_id: str, secret_ref: str
    ) -> CredentialEnvelope | None:
        statement = select(credential_envelopes.c.document).where(
            and_(
                credential_envelopes.c.organization_id == organization_id,
                credential_envelopes.c.secret_ref == secret_ref,
            )
        )
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            document = transaction.execute(statement).scalar_one_or_none()
        return (
            CredentialEnvelope.model_validate(document)
            if document is not None
            else None
        )

    def delete_envelope(self, *, organization_id: str, secret_ref: str) -> None:
        statement = delete(credential_envelopes).where(
            and_(
                credential_envelopes.c.organization_id == organization_id,
                credential_envelopes.c.secret_ref == secret_ref,
            )
        )
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            transaction.execute(statement)

    def list_references(
        self,
        *,
        organization_id: str,
        connection_id: str,
        after: tuple[datetime, str] | None,
        limit: int,
    ) -> tuple[EnvelopeReference, ...]:
        table = credential_envelopes.c
        statement = (
            select(
                table.secret_ref, table.credential_kind, table.version, table.created_at
            )
            .where(
                table.organization_id == organization_id,
                table.connection_id == connection_id,
            )
            .order_by(table.created_at, table.secret_ref)
            .limit(limit)
        )
        if after is not None:
            created_at, secret_ref = after
            # Keyset position, spelled out so every dialect orders it alike.
            statement = statement.where(
                or_(
                    table.created_at > created_at,
                    and_(table.created_at == created_at, table.secret_ref > secret_ref),
                )
            )
        with self._engine.begin() as transaction:
            _bind_tenant(transaction, organization_id)
            rows = transaction.execute(statement).mappings().all()
        return tuple(EnvelopeReference.model_validate(dict(row)) for row in rows)


def _bind_tenant(transaction: Connection, organization_id: str) -> None:
    if transaction.dialect.name != "postgresql":
        return
    transaction.execute(
        text("select set_config('zeoconnect.organization_id', :value, true)"),
        {"value": organization_id},
    )


__all__ = ["SqlCredentialEnvelopeRepository"]
```

## `app/custody/supabase.py`

sha256 `82fa8a30434a71822a604a5b27f67a9cf1d6970af95693027fe8ccfa38256910` · 109 lines

```python
"""Supabase Vault adapter for per-envelope data-encryption keys only."""

from __future__ import annotations

import base64
import uuid

from sqlalchemy import Engine, text

from app.custody.envelope import CustodyError, CustodyKeyMissing


class SupabaseVaultKeyWrapper:
    """Store and redeem one random DEK through the broker-only SQL boundary.

    Provider credentials never enter Supabase Vault. ``CredentialVault`` encrypts
    those credentials with AES-256-GCM first; this adapter sends only the random
    per-envelope DEK and its authenticated metadata to the restricted functions.
    """

    key_version = "supabase-vault-dek-v1"

    def __init__(self, *, broker_engine: Engine) -> None:
        self._broker_engine = broker_engine

    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
        if len(data_key) != 32:
            raise CustodyError("custody key is invalid")
        try:
            with self._broker_engine.begin() as transaction:
                value = transaction.execute(
                    text(
                        "select private.zeoconnect_store_dek("
                        "decode(:data_key, 'base64'), decode(:binding, 'base64'))"
                    ),
                    {
                        "data_key": _b64(data_key),
                        "binding": _b64(associated_data),
                    },
                ).scalar_one()
            return uuid.UUID(str(value)).bytes
        except Exception:
            raise CustodyError("custody wrap failed safely") from None

    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
        reference = _reference(wrapped_data_key)
        try:
            with self._broker_engine.begin() as transaction:
                value = transaction.execute(
                    text(
                        "select private.zeoconnect_unwrap_dek("
                        "cast(:reference as uuid), decode(:binding, 'base64'))"
                    ),
                    {
                        "reference": str(reference),
                        "binding": _b64(associated_data),
                    },
                ).scalar_one_or_none()
            if not isinstance(value, bytes) or len(value) != 32:
                raise CustodyError("custody key is unavailable")
            return value
        except CustodyError:
            raise
        except Exception:
            raise CustodyError("custody unwrap failed safely") from None

    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
        """Idempotent for a correctly bound key; refuses everything else.

        A key this caller is bound to and that is already revoked is a success:
        the effect asked for has happened, and a retry after a crash must be
        able to finish. A missing reference or a binding that does not match is
        NOT evidence that the key is gone, so both refuse.
        """

        reference = _reference(wrapped_data_key)
        try:
            with self._broker_engine.begin() as transaction:
                outcome = transaction.execute(
                    text(
                        "select private.zeoconnect_revoke_dek_outcome("
                        "cast(:reference as uuid), decode(:binding, 'base64'))"
                    ),
                    {
                        "reference": str(reference),
                        "binding": _b64(associated_data),
                    },
                ).scalar_one()
        except Exception:
            raise CustodyError("custody revocation failed safely") from None
        if outcome in {"revoked", "already_revoked"}:
            return
        if outcome == "not_found":
            raise CustodyKeyMissing("custody key reference is missing")
        raise CustodyError("custody key is unavailable")


def _reference(value: bytes) -> uuid.UUID:
    try:
        return uuid.UUID(bytes=value)
    except ValueError, AttributeError:
        raise CustodyError("custody key reference is invalid") from None


def _b64(value: bytes) -> str:
    return base64.b64encode(value).decode("ascii")


__all__ = ["SupabaseVaultKeyWrapper"]
```

## `app/custody/schema.py`

sha256 `b4bee0d92f48db56d209ec7d16ddd55aac2780b25f38db1df489d1b36dd7eb59` · 25 lines

```python
"""Ciphertext-only credential-envelope schema."""

from sqlalchemy import JSON, Column, DateTime, Integer, String, Table, Text

from app.connections.schema import metadata

credential_envelopes = Table(
    "credential_envelopes",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("secret_ref", String(220), primary_key=True),
    Column("connection_id", String(220), nullable=False),
    Column("provider", String(100), nullable=False),
    Column("credential_kind", String(100), nullable=False),
    Column("version", Integer, nullable=False),
    Column("ciphertext_b64", Text, nullable=False),
    Column("nonce_b64", Text, nullable=False),
    Column("wrapped_dek_b64", Text, nullable=False),
    Column("kms_key_version", String(500), nullable=False),
    Column("associated_data_sha256", String(80), nullable=False),
    Column("created_at", DateTime(timezone=True), nullable=False),
    Column("document", JSON, nullable=False),
)

__all__ = ["credential_envelopes"]
```

## `app/connections/schema.py`

sha256 `08217412dd0da4803dc4e8e3a687512c7028289104432247e54cb81e5e921173` · 22 lines

```python
"""SQL schema shared by PostgreSQL production and transactional tests."""

from sqlalchemy import JSON, Column, DateTime, MetaData, String, Table, Text

metadata = MetaData()

connections = Table(
    "connections",
    metadata,
    Column("organization_id", String(200), primary_key=True),
    Column("connection_id", String(220), primary_key=True),
    Column("account_id", String(200), nullable=False),
    Column("provider", String(100), nullable=False),
    Column("status", String(50), nullable=False),
    Column("external_subject", String(500), nullable=False),
    Column("external_display", String(500), nullable=False),
    Column("secret_ref", Text, nullable=False),
    Column("document", JSON, nullable=False),
    Column("created_at", DateTime(timezone=True), nullable=False),
    Column("updated_at", DateTime(timezone=True), nullable=False),
    Column("revoked_at", DateTime(timezone=True)),
)
```

## `app/broker/member.py`

sha256 `815d810e993dd3796f65be3fc72690005eebcb62db6f9f3b115b9cc28534916d` · 680 lines

```python
"""Exact member grants and browser-confirmed effects over ZeoCore's kernel."""

from __future__ import annotations

import hashlib
import hmac
import json
import secrets
import uuid
from collections.abc import Callable, Mapping
from datetime import UTC, datetime, timedelta
from enum import StrEnum
from threading import RLock
from typing import Any, Protocol, runtime_checkable

from pydantic import BaseModel, ConfigDict, Field, HttpUrl, JsonValue
from zeo_core.connections import (
    EffectDispatcher,
    EffectOrchestrator,
    EffectReconciler,
    ExactAuthorizationVerifier,
    ObservationDispatcher,
    ObservationOrchestrator,
    validate_operation_request,
)
from zeo_core.contracts.common.enums import EffectKind
from zeo_core.contracts.connections import (
    AuthorizationId,
    BrokerExecutionStore,
    Connection,
    ConnectionId,
    ConnectorRevision,
    ConnectorRevisionId,
    EffectAuthorization,
    ExecutionId,
    ExecutionState,
    IdempotencyKey,
    ObservationId,
    ObservationState,
    ObservationStore,
    OperationId,
    OrganizationId,
)
from zeo_core.contracts.connections import (
    ConnectionStatus as KernelConnectionStatus,
)
from zeo_core.integrations.hosted import (
    HostedArtifactDescriptor,
    HostedOperationRequest,
    HostedOperationResponse,
    HostedOperationStatus,
)

from app.connections import ConnectionRecord, ConnectionRepository
from app.identity import DeviceGrant


class MemberBrokerError(RuntimeError):
    """Sanitized broker refusal."""


class BoundOperationRequest(HostedOperationRequest):
    """Internal request bound to the authenticated connection revision."""

    connector_revision: str = Field(..., min_length=1, max_length=200)


class ApprovalStatus(StrEnum):
    PENDING = "pending"
    APPROVED = "approved"
    CONSUMED = "consumed"
    REFUSED = "refused"


class ApprovalRecord(BaseModel):
    """Exact, expiring, one-time browser approval for a public effect."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    approval_id: str = Field(..., pattern=r"^apr_[0-9a-f-]{36}$")
    organization_id: str
    account_id: str
    connection_id: str
    connector_revision: str
    operation_id: str
    request_digest: str = Field(..., pattern=r"^sha256:[0-9a-f]{64}$")
    idempotency_key: str
    preview: str = Field(..., min_length=1, max_length=2000)
    status: ApprovalStatus
    issued_at: datetime
    expires_at: datetime
    decided_at: datetime | None = None


@runtime_checkable
class ApprovalRepository(Protocol):
    """Atomic persistence boundary for exact browser approvals."""

    def create_or_get(self, approval: ApprovalRecord) -> ApprovalRecord: ...

    def decide(
        self,
        *,
        approval_id: str,
        organization_id: str,
        account_id: str,
        approve: bool,
        now: datetime,
    ) -> ApprovalRecord: ...

    def for_request(
        self,
        *,
        organization_id: str,
        account_id: str,
        request: HostedOperationRequest,
        now: datetime,
    ) -> ApprovalRecord | None: ...

    def consume(self, approval: ApprovalRecord, *, now: datetime) -> None: ...


class InMemoryApprovalRepository:
    """Atomic approval store with conflicting idempotency refusal."""

    def __init__(self) -> None:
        self._by_id: dict[str, ApprovalRecord] = {}
        self._by_idempotency: dict[tuple[str, str, str, str], str] = {}
        self._lock = RLock()

    def create_or_get(self, approval: ApprovalRecord) -> ApprovalRecord:
        key = (
            approval.organization_id,
            approval.connection_id,
            approval.operation_id,
            approval.idempotency_key,
        )
        with self._lock:
            existing_id = self._by_idempotency.get(key)
            if existing_id is not None:
                existing = self._by_id[existing_id]
                if existing.request_digest != approval.request_digest:
                    raise MemberBrokerError(
                        "idempotency key conflicts with prior request"
                    )
                return existing
            self._by_id[approval.approval_id] = approval
            self._by_idempotency[key] = approval.approval_id
            return approval

    def decide(
        self,
        *,
        approval_id: str,
        organization_id: str,
        account_id: str,
        approve: bool,
        now: datetime,
    ) -> ApprovalRecord:
        with self._lock:
            current = self._by_id.get(approval_id)
            if (
                current is None
                or current.organization_id != organization_id
                or current.account_id != account_id
            ):
                raise MemberBrokerError("approval is unavailable")
            if (
                current.status is not ApprovalStatus.PENDING
                or now >= current.expires_at
            ):
                raise MemberBrokerError("approval is unavailable")
            decided = current.model_copy(
                update={
                    "status": ApprovalStatus.APPROVED
                    if approve
                    else ApprovalStatus.REFUSED,
                    "decided_at": now,
                }
            )
            self._by_id[approval_id] = decided
            return decided

    def for_request(
        self,
        *,
        organization_id: str,
        account_id: str,
        request: HostedOperationRequest,
        now: datetime,
    ) -> ApprovalRecord | None:
        key = (
            organization_id,
            request.connection_id,
            request.operation_id,
            request.idempotency_key,
        )
        with self._lock:
            approval_id = self._by_idempotency.get(key)
            approval = self._by_id.get(approval_id) if approval_id else None
        if approval is None or approval.account_id != account_id:
            return None
        if (
            approval.status
            not in {
                ApprovalStatus.APPROVED,
                ApprovalStatus.CONSUMED,
            }
            or now >= approval.expires_at
        ):
            return None
        return approval

    def consume(self, approval: ApprovalRecord, *, now: datetime) -> None:
        with self._lock:
            current = self._by_id.get(approval.approval_id)
            if current != approval or current.status is not ApprovalStatus.APPROVED:
                raise MemberBrokerError("approval is unavailable")
            self._by_id[approval.approval_id] = current.model_copy(
                update={"status": ApprovalStatus.CONSUMED, "decided_at": now}
            )


class HmacAuthorizationIssuer:
    """Issue and verify alpha member permits in an isolated key namespace."""

    issuer = "zeoconnect-member"
    audience = "zeoconnect-broker"

    def __init__(self, key: bytes) -> None:
        if len(key) < 32:
            raise ValueError("authorization signing key must be at least 256 bits")
        self._key = bytes(key)

    def issue(
        self,
        *,
        organization_id: str,
        device_id: str,
        connection_id: str,
        connector_revision: str,
        operation_id: str,
        request_digest: str,
        idempotency_key: str,
        now: datetime,
        approval_refs: tuple[str, ...] = (),
    ) -> EffectAuthorization:
        authorization = EffectAuthorization(
            authorization_id=AuthorizationId(value=f"auth_{uuid.uuid4()}"),
            organization_id=OrganizationId(value=organization_id),
            seat_id="member",
            runtime_binding_id=device_id,
            packet_id="zeoconnect-member-operation",
            attempt_id=f"attempt_{uuid.uuid4()}",
            connection_id=ConnectionId(value=connection_id),
            connector_revision=ConnectorRevisionId(value=connector_revision),
            operation_id=OperationId(value=operation_id),
            argument_digest=request_digest,
            idempotency_key=IdempotencyKey(value=idempotency_key),
            approval_refs=approval_refs,
            issued_at=now,
            expires_at=now + timedelta(minutes=5),
            nonce=secrets.token_urlsafe(32),
            audience=self.audience,
            issuer=self.issuer,
            signature="pending",
        )
        return authorization.model_copy(
            update={"signature": self._signature(authorization)}
        )

    def verify_signature(self, authorization: EffectAuthorization) -> bool:
        expected = self._signature(authorization)
        return hmac.compare_digest(expected, authorization.signature)

    def _signature(self, authorization: EffectAuthorization) -> str:
        payload = json.dumps(
            authorization.model_dump(mode="json", exclude={"signature"}),
            sort_keys=True,
            separators=(",", ":"),
        ).encode("utf-8")
        return hmac.new(self._key, payload, hashlib.sha256).hexdigest()


@runtime_checkable
class ConfirmedEffectResultReader(Protocol):
    def confirmed_result(
        self,
        *,
        organization_id: str,
        connection_id: str,
        execution_id: str,
        request_digest: str,
    ) -> dict[str, Any]: ...


class MemberBroker:
    """Authenticate grants, narrow requests, and delegate state to ZeoCore."""

    def __init__(
        self,
        *,
        connections: ConnectionRepository,
        store: BrokerExecutionStore,
        revisions: Mapping[str, ConnectorRevision],
        observation_dispatchers: Mapping[str, ObservationDispatcher],
        effect_dispatchers: Mapping[str, EffectDispatcher],
        effect_reconcilers: Mapping[str, EffectReconciler],
        approvals: ApprovalRepository,
        issuer: HmacAuthorizationIssuer,
        approval_base_url: str,
        clock: Callable[[], datetime] | None = None,
    ) -> None:
        if not isinstance(store, ObservationStore):
            raise TypeError("broker store must implement observations")
        self._connections = connections
        self._store = store
        self._revisions = revisions
        self._observation_dispatchers = observation_dispatchers
        self._effect_dispatchers = effect_dispatchers
        self._effect_reconcilers = effect_reconcilers
        self._approvals = approvals
        self._issuer = issuer
        self._approval_base_url = approval_base_url.rstrip("/")
        self._clock = clock or (lambda: datetime.now(UTC))
        verifier = ExactAuthorizationVerifier(
            signature_verifier=issuer,
            expected_audience=issuer.audience,
            trusted_issuers=frozenset({issuer.issuer}),
        )
        self._observations = ObservationOrchestrator(
            store=store, verifier=verifier, clock=self._clock
        )
        self._effects = EffectOrchestrator(
            store=store, verifier=verifier, clock=self._clock
        )

    def invoke(
        self, *, device: DeviceGrant, request: HostedOperationRequest
    ) -> HostedOperationResponse:
        connection = self._load_connection(device=device, request=request)
        if request.connector_revision not in {None, connection.connector_revision}:
            raise MemberBrokerError("operation is unavailable")
        bound = BoundOperationRequest.model_validate(
            {
                **request.model_dump(),
                "connector_revision": connection.connector_revision,
            }
        )
        response = self._invoke_bound(
            device=device, connection=connection, request=bound
        )
        return response.model_copy(
            update={
                "receipt": {
                    **(response.receipt or {}),
                    "connector_revision": connection.connector_revision,
                }
            }
        )

    def _invoke_bound(
        self,
        *,
        device: DeviceGrant,
        connection: ConnectionRecord,
        request: BoundOperationRequest,
    ) -> HostedOperationResponse:
        revision, effect = self._admit_request(connection=connection, request=request)
        request_body = _canonical_json(request.arguments)
        request_digest = _digest(request_body)
        validate_operation_request(
            revision=revision,
            operation_id=OperationId(value=request.operation_id),
            request_body=request_body,
        )
        self._ensure_kernel_surface(connection, revision)
        if effect is EffectKind.READ:
            return self._observe(
                device=device,
                request=request,
                request_body=request_body,
                request_digest=request_digest,
            )
        return self._effect(
            device=device,
            request=request,
            request_body=request_body,
            request_digest=request_digest,
        )

    def decide_approval(
        self,
        *,
        approval_id: str,
        organization_id: str,
        account_id: str,
        approve: bool,
    ) -> ApprovalRecord:
        return self._approvals.decide(
            approval_id=approval_id,
            organization_id=organization_id,
            account_id=account_id,
            approve=approve,
            now=self._clock(),
        )

    def _load_connection(
        self, *, device: DeviceGrant, request: HostedOperationRequest
    ) -> ConnectionRecord:
        connection = self._connections.get(
            organization_id=device.organization_id,
            connection_id=request.connection_id,
        )
        if connection is None or connection.account_id != device.account_id:
            raise MemberBrokerError("connection is unavailable")
        return connection

    def _admit_request(
        self, *, connection: ConnectionRecord, request: BoundOperationRequest
    ) -> tuple[ConnectorRevision, EffectKind]:
        revision = self._revisions.get(request.operation_id)
        if (
            revision is None
            or str(revision.revision_id) != request.connector_revision
            or connection.connector_revision != request.connector_revision
        ):
            raise MemberBrokerError("operation is unavailable")
        operation = next(
            (
                item
                for item in revision.operations
                if str(item.operation_id) == request.operation_id
            ),
            None,
        )
        if operation is None:
            raise MemberBrokerError("operation is unavailable")
        resource_id = (
            request.arguments.get(operation.resource_argument)
            if operation.resource_argument is not None
            else None
        )
        if resource_id is not None and not isinstance(resource_id, str):
            raise MemberBrokerError("resource is unavailable")
        if not connection.permits(
            operation_id=request.operation_id, resource_id=resource_id
        ):
            raise MemberBrokerError("operation is unavailable")
        return revision, operation.effect

    def _ensure_kernel_surface(
        self, connection: ConnectionRecord, revision: ConnectorRevision
    ) -> None:
        organization_id = OrganizationId(value=connection.organization_id)
        self._store.save_connector_revision(
            organization_id=organization_id, revision=revision
        )
        kernel = Connection(
            connection_id=ConnectionId(value=connection.connection_id),
            organization_id=organization_id,
            connector_id=revision.connector_id,
            connector_revision=revision.revision_id,
            provider_application_profile="zeoconnect-alpha",
            verified_external_identity=connection.external_subject,
            selected_business_resources=tuple(
                resource.external_id for resource in connection.resources
            ),
            granted_provider_scopes=connection.granted_scopes,
            exposed_business_operations=tuple(
                OperationId(value=item) for item in connection.exposed_operations
            ),
            secret_handle=connection.secret_ref,
            status=KernelConnectionStatus.ACTIVE,
            created_at=connection.created_at,
        )
        existing = self._store.get_connection(
            organization_id=organization_id, connection_id=kernel.connection_id
        )
        if existing is None:
            self._store.save_connection(
                organization_id=organization_id, connection=kernel
            )
        elif existing != kernel:
            raise MemberBrokerError("kernel connection binding changed")

    def _observe(
        self,
        *,
        device: DeviceGrant,
        request: BoundOperationRequest,
        request_body: bytes,
        request_digest: str,
    ) -> HostedOperationResponse:
        dispatcher = self._observation_dispatchers.get(request.operation_id)
        if dispatcher is None:
            raise MemberBrokerError("operation is unavailable")
        authorization = self._issuer.issue(
            organization_id=device.organization_id,
            device_id=device.device_id,
            connection_id=request.connection_id,
            connector_revision=request.connector_revision,
            operation_id=request.operation_id,
            request_digest=request_digest,
            idempotency_key=request.idempotency_key,
            now=self._clock(),
        )
        result = self._observations.observe(
            organization_id=authorization.organization_id,
            connection_id=authorization.connection_id,
            connector_revision=authorization.connector_revision,
            operation_id=authorization.operation_id,
            authorization=authorization,
            observation_id=ObservationId(value=f"observation-{uuid.uuid4()}"),
            request_body=request_body,
            dispatcher=dispatcher,
        )
        execution_id = str(result.observation_id or "observation-refused")
        if result.state is ObservationState.CONFIRMED and result.receipt is not None:
            if result.receipt.inline_result is not None:
                return HostedOperationResponse(
                    status=HostedOperationStatus.CONFIRMED,
                    execution_id=execution_id,
                    result=result.receipt.inline_result,
                    receipt={"result_digest": result.receipt.result_digest},
                )
            if result.receipt.artifact is not None:
                artifact = result.receipt.artifact
                return HostedOperationResponse(
                    status=HostedOperationStatus.CONFIRMED,
                    execution_id=execution_id,
                    artifact=HostedArtifactDescriptor(
                        artifact_id=(
                            "art_" + str(artifact.artifact_ref).rsplit(":", 1)[-1]
                        ),
                        content_sha256=artifact.content_sha256,
                        size_bytes=artifact.size_bytes,
                        media_type=artifact.media_type,
                        filename="selected-artifact",
                    ),
                    receipt={"result_digest": result.receipt.result_digest},
                )
        return HostedOperationResponse(
            status=HostedOperationStatus.FAILED_SAFE,
            execution_id=execution_id,
            normalized_error=result.receipt.normalized_error
            if result.receipt is not None
            else None,
        )

    def _effect(
        self,
        *,
        device: DeviceGrant,
        request: BoundOperationRequest,
        request_body: bytes,
        request_digest: str,
    ) -> HostedOperationResponse:
        approval = self._approvals.for_request(
            organization_id=device.organization_id,
            account_id=device.account_id,
            request=request,
            now=self._clock(),
        )
        if approval is None:
            pending = self._approvals.create_or_get(
                ApprovalRecord(
                    approval_id=f"apr_{uuid.uuid4()}",
                    organization_id=device.organization_id,
                    account_id=device.account_id,
                    connection_id=request.connection_id,
                    connector_revision=request.connector_revision,
                    operation_id=request.operation_id,
                    request_digest=request_digest,
                    idempotency_key=request.idempotency_key,
                    preview=_preview(request),
                    status=ApprovalStatus.PENDING,
                    issued_at=self._clock(),
                    expires_at=self._clock() + timedelta(minutes=5),
                )
            )
            if pending.status is ApprovalStatus.REFUSED:
                return HostedOperationResponse(
                    status=HostedOperationStatus.REFUSED,
                    execution_id=pending.approval_id,
                )
            return HostedOperationResponse(
                status=HostedOperationStatus.APPROVAL_REQUIRED,
                execution_id=pending.approval_id,
                approval_url=HttpUrl(
                    f"{self._approval_base_url}/approvals/{pending.approval_id}"
                ),
            )
        if (
            approval.organization_id != device.organization_id
            or approval.account_id != device.account_id
            or approval.request_digest != request_digest
            or approval.connector_revision != request.connector_revision
        ):
            raise MemberBrokerError("approval is unavailable")
        dispatcher = self._effect_dispatchers.get(request.operation_id)
        reconciler = self._effect_reconcilers.get(request.operation_id)
        if dispatcher is None or reconciler is None:
            raise MemberBrokerError("operation is unavailable")
        if approval.status is ApprovalStatus.APPROVED:
            self._approvals.consume(approval, now=self._clock())
        authorization = self._issuer.issue(
            organization_id=device.organization_id,
            device_id=device.device_id,
            connection_id=request.connection_id,
            connector_revision=request.connector_revision,
            operation_id=request.operation_id,
            request_digest=request_digest,
            idempotency_key=request.idempotency_key,
            approval_refs=(approval.approval_id,),
            now=self._clock(),
        )
        result = self._effects.execute(
            organization_id=authorization.organization_id,
            connection_id=authorization.connection_id,
            connector_revision=authorization.connector_revision,
            operation_id=authorization.operation_id,
            authorization=authorization,
            execution_id=ExecutionId(value=f"execution-{uuid.uuid4()}"),
            request_body=request_body,
            dispatcher=dispatcher,
            reconciler=reconciler,
        )
        statuses = {
            ExecutionState.SUCCEEDED: HostedOperationStatus.CONFIRMED,
            ExecutionState.REFUSED: HostedOperationStatus.REFUSED,
            ExecutionState.FAILED_SAFE: HostedOperationStatus.FAILED_SAFE,
            ExecutionState.AMBIGUOUS: HostedOperationStatus.AMBIGUOUS,
        }
        status = statuses.get(result.state, HostedOperationStatus.FAILED_SAFE)
        safe_result: dict[str, JsonValue] = {"confirmation": "recorded"}
        if status is HostedOperationStatus.CONFIRMED and isinstance(
            dispatcher, ConfirmedEffectResultReader
        ):
            safe_result = dispatcher.confirmed_result(
                organization_id=device.organization_id,
                connection_id=request.connection_id,
                execution_id=str(result.execution_id),
                request_digest=request_digest,
            )
        return HostedOperationResponse(
            status=status,
            execution_id=str(result.execution_id or "execution-refused"),
            result=safe_result if status is HostedOperationStatus.CONFIRMED else None,
        )


def _canonical_json(arguments: dict[str, JsonValue]) -> bytes:
    return json.dumps(
        arguments, sort_keys=True, separators=(",", ":"), ensure_ascii=False
    ).encode("utf-8")


def _digest(value: bytes) -> str:
    return "sha256:" + hashlib.sha256(value).hexdigest()


def _preview(request: HostedOperationRequest) -> str:
    text = request.arguments.get("text")
    if request.operation_id == "bluesky.post.create" and isinstance(text, str):
        return text
    if request.operation_id in {
        "hubspot.newsletter.create_draft",
        "kit.newsletter.create_draft",
    }:
        draft = request.arguments.get("draft")
        subject = draft.get("subject") if isinstance(draft, dict) else None
        if isinstance(subject, str):
            digest = _digest(_canonical_json(request.arguments))
            return (
                f"Create an unsent newsletter draft: {subject[:200]}. "
                "Review the exact content and audience in Newsroom. "
                f"Request: {digest}"
            )
    raise MemberBrokerError("effect preview is unavailable")
```

## `app/identity/browser_store.py`

sha256 `3bc4584bdc9b9c967a78828d7f82583fac442a803bfee7df45907d9d952ccba9` · 352 lines

```python
"""Digest-only browser flow/session persistence with atomic exchange claims."""

from __future__ import annotations

import hashlib
from collections.abc import Iterator
from contextlib import contextmanager
from datetime import datetime, timedelta
from uuid import UUID

from pydantic import BaseModel, ConfigDict, SecretStr
from sqlalchemy import (
    Column,
    Connection,
    DateTime,
    Engine,
    String,
    Table,
    Uuid,
    func,
    insert,
    select,
    text,
    update,
)
from sqlalchemy.exc import IntegrityError

from app.connections.schema import metadata
from app.identity.browser_auth import HumanTokens, pkce_challenge
from app.identity.human import VerifiedHuman

flows = Table(
    "human_login_flows",
    metadata,
    Column("flow_id", Uuid(as_uuid=False), primary_key=True),
    Column("browser_digest", String(64), nullable=False),
    Column("verifier_digest", String(64), nullable=False),
    Column("issuer", String(300), nullable=False),
    Column("status", String(20), nullable=False),
    Column("expires_at", DateTime(timezone=True), nullable=False),
)
sessions = Table(
    "human_browser_sessions",
    metadata,
    Column("session_digest", String(64), primary_key=True),
    Column("browser_digest", String(64)),
    Column("issuer", String(300), nullable=False),
    Column("subject", Uuid(as_uuid=False), nullable=False),
    Column("access_digest", String(64), nullable=False),
    Column("refresh_digest", String(64), nullable=False),
    Column("status", String(20), nullable=False),
    Column("expires_at", DateTime(timezone=True), nullable=False),
)


class BrowserStateError(RuntimeError):
    """A bounded browser flow cannot continue; never contains credential values."""


def digest(secret: SecretStr) -> str:
    return hashlib.sha256(secret.get_secret_value().encode("utf-8")).hexdigest()


class SessionIdentity(BaseModel):
    model_config = ConfigDict(frozen=True, extra="forbid")
    issuer: str
    subject: UUID

    def verify(self, human: VerifiedHuman) -> None:
        if self.issuer != human.issuer or self.subject != human.subject:
            raise BrowserStateError("verified user differs from browser session")

    def as_human(self) -> VerifiedHuman:
        return VerifiedHuman(
            issuer=self.issuer, subject=self.subject, display_label="Zeo member"
        )


class SqlBrowserStore:
    def __init__(self, engine: Engine) -> None:
        self._engine = engine

    @contextmanager
    def _transaction(
        self, *, browser: str = "", session: str = "", serialize_browser: bool = False
    ) -> Iterator[Connection]:
        with self._engine.begin() as transaction:
            if self._engine.dialect.name == "postgresql":
                transaction.execute(
                    text(
                        "select set_config('zeoconnect.browser_digest', "
                        ":browser, true), "
                        "set_config('zeoconnect.session_digest', :session, true)"
                    ),
                    {"browser": browser, "session": session},
                )
                if serialize_browser:
                    transaction.execute(
                        text(
                            "select pg_advisory_xact_lock("
                            "hashtextextended(:browser, 0))"
                        ),
                        {"browser": browser},
                    )
            elif self._engine.dialect.name == "sqlite" and serialize_browser:
                transaction.exec_driver_sql("BEGIN IMMEDIATE")
            yield transaction

    def start(
        self,
        *,
        flow_id: UUID,
        browser: SecretStr,
        verifier: SecretStr,
        issuer: str,
        now: datetime,
    ) -> None:
        _clock(now)
        pkce_challenge(verifier)
        browser_hash = digest(browser)
        try:
            with self._transaction(
                browser=browser_hash, serialize_browser=True
            ) as transaction:
                count = transaction.scalar(
                    select(func.count())
                    .select_from(flows)
                    .where(
                        flows.c.browser_digest == browser_hash,
                        flows.c.status.in_(("pending", "consumed")),
                        flows.c.expires_at > now,
                    )
                )
                if count is None or count >= 4:
                    raise BrowserStateError(
                        "finish or cancel an existing sign-in first"
                    )
                transaction.execute(
                    insert(flows).values(
                        flow_id=str(flow_id),
                        browser_digest=browser_hash,
                        verifier_digest=digest(verifier),
                        issuer=issuer,
                        status="pending",
                        expires_at=now + timedelta(minutes=10),
                    )
                )
        except IntegrityError:
            raise BrowserStateError("this sign-in has already started") from None

    def claim(
        self,
        *,
        flow_id: UUID,
        browser: SecretStr,
        verifier: SecretStr,
        issuer: str,
        now: datetime,
    ) -> None:
        _clock(now)
        with self._transaction(browser=digest(browser)) as transaction:
            result = transaction.execute(
                update(flows)
                .where(
                    flows.c.flow_id == str(flow_id),
                    flows.c.browser_digest == digest(browser),
                    flows.c.verifier_digest == digest(verifier),
                    flows.c.issuer == issuer,
                    flows.c.status == "pending",
                    flows.c.expires_at > now,
                )
                .values(status="consumed")
            )
            if result.rowcount != 1:
                raise BrowserStateError("sign-in is expired or already claimed")

    def finish(
        self,
        *,
        flow_id: UUID,
        browser: SecretStr,
        session: SecretStr,
        tokens: HumanTokens,
        now: datetime,
    ) -> None:
        _clock(now)
        with self._transaction(
            browser=digest(browser), session=digest(session), serialize_browser=True
        ) as transaction:
            claimed = transaction.execute(
                update(flows)
                .where(
                    flows.c.flow_id == str(flow_id),
                    flows.c.browser_digest == digest(browser),
                    flows.c.issuer == tokens.human.issuer,
                    flows.c.status == "consumed",
                    flows.c.expires_at > now,
                )
                .values(status="completed")
            )
            if claimed.rowcount != 1:
                raise BrowserStateError("sign-in completion is unavailable")
            transaction.execute(
                insert(sessions).values(
                    session_digest=digest(session),
                    browser_digest=digest(browser),
                    issuer=tokens.human.issuer,
                    subject=str(tokens.human.subject),
                    access_digest=digest(tokens.access_token),
                    refresh_digest=digest(tokens.refresh_token),
                    status="active",
                    expires_at=now + timedelta(hours=24),
                )
            )

    def abandon(self, *, flow_id: UUID, browser: SecretStr, uncertain: bool) -> None:
        with self._transaction(browser=digest(browser)) as transaction:
            transaction.execute(
                update(flows)
                .where(
                    flows.c.flow_id == str(flow_id),
                    flows.c.browser_digest == digest(browser),
                    flows.c.status == ("consumed" if uncertain else "pending"),
                )
                .values(status="uncertain" if uncertain else "refused")
            )

    def cancel_pending(self, *, browser: SecretStr) -> None:
        with self._transaction(
            browser=digest(browser), serialize_browser=True
        ) as transaction:
            transaction.execute(
                update(flows)
                .where(
                    flows.c.browser_digest == digest(browser),
                    flows.c.status.in_(("pending", "consumed")),
                )
                .values(status="refused")
            )

    def identity(
        self, *, session: SecretStr, access: SecretStr, now: datetime
    ) -> SessionIdentity:
        _clock(now)
        with self._transaction(session=digest(session)) as transaction:
            row = (
                transaction.execute(
                    select(sessions.c.issuer, sessions.c.subject).where(
                        sessions.c.session_digest == digest(session),
                        sessions.c.access_digest == digest(access),
                        sessions.c.status == "active",
                        sessions.c.expires_at > now,
                    )
                )
                .mappings()
                .one_or_none()
            )
        if row is None:
            raise BrowserStateError("browser sign-in is unavailable")
        return SessionIdentity.model_validate(dict(row))

    def claim_refresh(
        self, *, session: SecretStr, refresh: SecretStr, now: datetime
    ) -> SessionIdentity:
        _clock(now)
        with self._transaction(session=digest(session)) as transaction:
            row = (
                transaction.execute(
                    update(sessions)
                    .where(
                        sessions.c.session_digest == digest(session),
                        sessions.c.refresh_digest == digest(refresh),
                        sessions.c.status == "active",
                        sessions.c.expires_at > now,
                    )
                    .values(status="refreshing")
                    .returning(sessions.c.issuer, sessions.c.subject)
                )
                .mappings()
                .one_or_none()
            )
        if row is None:
            raise BrowserStateError("session refresh is unavailable or already claimed")
        return SessionIdentity.model_validate(dict(row))

    def finish_refresh(
        self,
        *,
        session: SecretStr,
        previous_refresh: SecretStr,
        tokens: HumanTokens,
        now: datetime,
    ) -> None:
        _clock(now)
        with self._transaction(session=digest(session)) as transaction:
            result = transaction.execute(
                update(sessions)
                .where(
                    sessions.c.session_digest == digest(session),
                    sessions.c.refresh_digest == digest(previous_refresh),
                    sessions.c.issuer == tokens.human.issuer,
                    sessions.c.subject == str(tokens.human.subject),
                    sessions.c.status == "refreshing",
                    sessions.c.expires_at > now,
                )
                .values(
                    access_digest=digest(tokens.access_token),
                    refresh_digest=digest(tokens.refresh_token),
                    status="active",
                )
            )
            if result.rowcount != 1:
                raise BrowserStateError("session changed while refresh was in progress")

    def uncertain_refresh(self, *, session: SecretStr, refresh: SecretStr) -> None:
        with self._transaction(session=digest(session)) as transaction:
            transaction.execute(
                update(sessions)
                .where(
                    sessions.c.session_digest == digest(session),
                    sessions.c.refresh_digest == digest(refresh),
                    sessions.c.status == "refreshing",
                )
                .values(status="uncertain")
            )

    def revoke(self, *, session: SecretStr, browser: SecretStr | None = None) -> None:
        browser_hash = digest(browser) if browser is not None else ""
        with self._transaction(
            session=digest(session),
            browser=browser_hash,
            serialize_browser=browser is not None,
        ) as transaction:
            predicate = sessions.c.session_digest == digest(session)
            if browser is not None:
                predicate = predicate | (sessions.c.browser_digest == browser_hash)
                transaction.execute(
                    update(flows)
                    .where(
                        flows.c.browser_digest == browser_hash,
                        flows.c.status.in_(("pending", "consumed")),
                    )
                    .values(status="refused")
                )
            transaction.execute(
                update(sessions).where(predicate).values(status="revoked")
            )


def _clock(now: datetime) -> None:
    if now.tzinfo is None or now.utcoffset() is None:
        raise ValueError("browser persistence requires an aware clock")
```


# C. Imported zeocore contracts at the pinned revision 355810c8

## `src/zeo_core/contracts/connections/__init__.py`

sha256 `dcb1b8071b970786ac56d9f8f4771c5e812580e2ef5aa595c0d9be4ba080a2e5` · 127 lines

```python
"""
Connections domain contracts (Ring A / Kernel), ZC0-KERNEL-SEAM-01 steps 1-2.

Frozen pure contracts for connectors, connections, effect authorization,
executions, normalized errors and receipts, plus the execution state
transition table (step 1); the SecretStore, ConnectionStore and
EffectAuthorizationVerifier protocols and their verdict/result value types
(step 2). No adapter imports. No persistence. No secret material. No
permissive default implementation.

macOS Keychain custody (step 3), SQLite persistence (step 4), connector
admission and the fake provider adapter (step 5), and orchestration
(step 6) are deliberately NOT part of this package -- they belong to
`zeo_core.connections` (not yet built) and later leases of this stream, per
the packet's binding order: each step's proof surface depends on the
previous step landing first and not being reordered.
"""

from zeo_core.contracts.connections.authorization import EffectAuthorization
from zeo_core.contracts.connections.connection import Connection
from zeo_core.contracts.connections.connector import (
    BusinessOperation,
    ConnectorRevision,
)
from zeo_core.contracts.connections.enums import (
    AuthorizationRefusalReason,
    ConnectionHealth,
    ConnectionStatus,
    ExecutionState,
    IdempotencyMode,
    NormalizedErrorCode,
    RiskClass,
)
from zeo_core.contracts.connections.errors import NormalizedError
from zeo_core.contracts.connections.evidence import ConfirmationEvidence
from zeo_core.contracts.connections.execution import Execution
from zeo_core.contracts.connections.identity import (
    AuthorizationId,
    ConfirmationEvidenceRef,
    ConnectionId,
    ConnectorId,
    ConnectorRevisionId,
    ExecutionId,
    IdempotencyKey,
    ObservationArtifactRef,
    ObservationId,
    OperationId,
    OrganizationId,
    SecretRef,
)
from zeo_core.contracts.connections.observation import (
    ObservationArtifact,
    ObservationReceipt,
    ObservationRecord,
    ObservationState,
)
from zeo_core.contracts.connections.protocols import (
    BrokerExecutionStore,
    ConnectionStore,
    EffectAuthorizationVerifier,
    ObservationStore,
    SecretStore,
)
from zeo_core.contracts.connections.receipt import ExecutionReceipt
from zeo_core.contracts.connections.transitions import (
    ALLOWED_TRANSITIONS,
    TERMINAL_STATES,
    is_allowed_transition,
    is_terminal,
)
from zeo_core.contracts.connections.verdicts import (
    AuthorizationVerdict,
    SecretHealth,
    SecretResolution,
)

__all__ = [
    # Identity
    "OrganizationId",
    "ConnectorId",
    "ConnectorRevisionId",
    "ConnectionId",
    "OperationId",
    "AuthorizationId",
    "ExecutionId",
    "ObservationId",
    "ObservationArtifactRef",
    "IdempotencyKey",
    "SecretRef",
    "ConfirmationEvidenceRef",
    # Enums
    "ExecutionState",
    "NormalizedErrorCode",
    "ConnectionStatus",
    "ConnectionHealth",
    "RiskClass",
    "IdempotencyMode",
    "AuthorizationRefusalReason",
    # Transition table
    "ALLOWED_TRANSITIONS",
    "TERMINAL_STATES",
    "is_allowed_transition",
    "is_terminal",
    # Domain models
    "BusinessOperation",
    "ConnectorRevision",
    "Connection",
    "EffectAuthorization",
    "Execution",
    "NormalizedError",
    "ExecutionReceipt",
    "ConfirmationEvidence",
    "ObservationArtifact",
    "ObservationRecord",
    "ObservationReceipt",
    "ObservationState",
    # Step-2 verdict/result value types
    "AuthorizationVerdict",
    "SecretHealth",
    "SecretResolution",
    # Step-2 protocols
    "SecretStore",
    "ConnectionStore",
    "BrokerExecutionStore",
    "ObservationStore",
    "EffectAuthorizationVerifier",
]
```

## `src/zeo_core/contracts/connections/identity.py`

sha256 `735e869669235c6589019650d4edce093237459f1dec980c983aab2589fc8df2` · 265 lines

```python
"""
Frozen identity value objects for the connections domain.

Consumed by: connection, authorization, execution and receipt contracts in
this package; the (not-yet-built) connections domain and its adapters.
Must NOT contain: secret material, adapter imports, mutation.

Every id here is a frozen Pydantic model wrapping a non-empty string, not a
bare `str` alias -- this is deliberate. A bare `str` lets a `connection_id`
and an `organization_id` be swapped at a call site with no type error; a
distinct frozen wrapper makes that swap a mypy failure instead of a runtime
cross-tenant read. See ZC0-KERNEL-SEAM-01 disposition 8: organization
identity is trusted runtime context, never caller JSON, and giving it its
own type is part of making that hold mechanically rather than by convention.

SecretRef is the one type in this module that is not an identity in the
usual sense: it is the opaque, non-redeemable reference every public
connections contract uses in place of credential material (packet section
5.2, disposition 4). It carries a handle string and nothing else -- no
token, no password, no raw credential of any kind. Only a custody adapter
(step 3, out of this step's scope) may resolve a SecretRef to material, and
only inside a short-lived provider dispatch lease.

SecretRef redaction (Principal decision msg_54b0e295, 2026-09-02): a
SecretRef handle is not credential material and is not independently
redeemable outside custody, but it is a sensitive, capability-adjacent
locator, so it is safe-by-default across every ACCIDENTAL disclosure
channel -- repr, str, f-string formatting, percent-s logging, model_dump
and model_dump_json (including when nested inside Connection.secret_handle)
all show a redacted placeholder, never the raw handle. This is NOT a
persistence round-trip: the field shape is retained (a reader always sees
a `handle` key), only its value is redacted by default. `.handle` direct
attribute access is the one DELIBERATE channel and continues to return the
exact raw value -- future trusted ConnectionStore/SecretStore adapter code
reads it there, never by generic model dumping. No general-purpose reveal
method (`reveal()`, `unwrap()`, `get_secret()` or similar) is added; `.handle`
is the only sanctioned deliberate-access path and it already existed.
"""

from __future__ import annotations

import re

from pydantic import BaseModel, ConfigDict, Field, field_serializer, field_validator

#: Canonical shape for a ConfirmationEvidenceRef, per Principal decision
#: msg_54b0e295: `zeo-evidence:v1:<lowercase UUIDv4>`. The UUID group is
#: matched against RFC 4122 version-4 layout (version nibble literally "4",
#: variant nibble one of 8/9/a/b) so a syntactically UUID-shaped but
#: non-v4 value, or an uppercase-hex value, is rejected by the pattern
#: itself rather than by a separate parse step.
#: `\Z` (not `$`) anchors the END strictly: Python's `re` module lets a bare
#: `$` match immediately before a trailing "\n" as well as true end-of-
#: string, which would silently accept a canonical value plus a trailing
#: newline -- exactly the kind of copy-paste-with-newline input a caller
#: could plausibly send. `\A`/`\Z` have no such exception.
_CONFIRMATION_EVIDENCE_REF_PATTERN = re.compile(
    r"\Azeo-evidence:v1:"
    r"[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}\Z"
)
_OBSERVATION_ARTIFACT_REF_PATTERN = re.compile(
    r"\Azeo-observation-artifact:v1:"
    r"[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}\Z"
)


class _NonEmptyIdentity(BaseModel):
    """
    Shared shape for a frozen identity wrapping one non-empty string value.

    Not exported. Concrete id types below inherit this so every id gets the
    same non-empty validation and the same frozen/extra-forbid posture
    without repeating the boilerplate five times.
    """

    model_config = ConfigDict(frozen=True, extra="forbid")

    value: str = Field(..., min_length=1)

    @field_validator("value")
    @classmethod
    def _non_empty(cls, v: str) -> str:
        if not v.strip():
            raise ValueError("identity value must be non-empty")
        return v

    def __str__(self) -> str:
        return self.value


class OrganizationId(_NonEmptyIdentity):
    """
    Identity of the organization that owns a connection and its executions.

    Trusted runtime context only (disposition 8). Nothing in this package
    constructs an OrganizationId from caller-supplied request JSON; that
    wiring, if it exists at all, belongs to an adapter outside contracts.
    """


class ConnectorId(_NonEmptyIdentity):
    """Identity of a connector (a provider integration family, e.g. google.drive)."""


class ConnectorRevisionId(_NonEmptyIdentity):
    """
    Identity of one immutable revision of a connector.

    Distinct from ConnectorId: a connector accumulates revisions over time,
    but a given revision's declared operations, schemas and origins never
    change once minted (disposition 9). Executions pin a ConnectorRevisionId,
    never a bare ConnectorId, so a later revision update cannot change the
    meaning of a historical execution.
    """


class ConnectionId(_NonEmptyIdentity):
    """Identity of one connection (an organization's binding to a connector)."""


class OperationId(_NonEmptyIdentity):
    """Identity of one admitted business operation declared by a connector revision."""


class AuthorizationId(_NonEmptyIdentity):
    """Identity of one ZEO Go EffectAuthorization (packet section 10.2)."""


class ExecutionId(_NonEmptyIdentity):
    """Identity of one durable execution of an admitted business operation."""


class ObservationId(_NonEmptyIdentity):
    """Identity of one durable execution of an admitted read operation."""


class ObservationArtifactRef(_NonEmptyIdentity):
    """Opaque locator for bounded observation bytes held by an artifact store."""

    @field_validator("value")
    @classmethod
    def _matches_canonical_shape(cls, value: str) -> str:
        if not _OBSERVATION_ARTIFACT_REF_PATTERN.match(value):
            raise ValueError(
                "ObservationArtifactRef must be a kernel-shaped UUIDv4 locator"
            )
        return value


class IdempotencyKey(_NonEmptyIdentity):
    """
    Caller-scoped idempotency identity for one attempted effect.

    Scoped by organization, connection, connector revision and operation at
    the persistence layer (disposition 13) -- this type is only the key
    value itself, not the composite uniqueness constraint, which is a
    storage-layer concern outside contracts.
    """


class SecretRef(BaseModel):
    """
    Opaque, non-redeemable reference to secret material held by a custody
    adapter.

    This is the ONLY way secret material may appear anywhere in a public
    connections contract. `handle` is an opaque string minted by a
    SecretStore implementation (step 2, out of this step's scope) -- it is
    not the secret, cannot be exchanged for the secret by anything reading
    this model, and this type deliberately has no other field. Adding a
    second field to this class is the kind of change that should return for
    a ruling under the packet's escalation boundary (domain-contract change),
    not land quietly.

    Must NOT contain: token, password, secret_value, an auth header, or any
    field a resolver could use to reconstruct the secret without going
    through the custody adapter.

    Safe-by-default across every ACCIDENTAL disclosure channel (Principal
    decision msg_54b0e295): repr, str, f-string formatting, percent-s
    logging, model_dump and model_dump_json (including nested inside
    Connection.secret_handle) all show `<redacted>`, never the raw handle.
    `.handle` direct attribute access is the one sanctioned DELIBERATE
    channel and always returns the exact raw value -- it is not a
    persistence round-trip, and no general-purpose reveal method is added.
    """

    model_config = ConfigDict(frozen=True, extra="forbid")

    handle: str = Field(..., min_length=1)

    @field_validator("handle")
    @classmethod
    def _non_empty_handle(cls, v: str) -> str:
        if not v.strip():
            raise ValueError("SecretRef handle must be non-empty")
        return v

    @field_serializer("handle")
    def _redact_handle_on_dump(self, _value: str) -> str:
        # Fires for both model_dump() and model_dump_json(), and for a
        # containing model's dump too (Connection.secret_handle), since
        # pydantic serializes nested models field-by-field through their
        # own serializers. `.handle` attribute access does NOT go through
        # this method -- it reads the stored value directly -- so this is
        # the accidental-channel redaction only, never the deliberate one.
        return "<redacted>"

    def __repr__(self) -> str:
        # A SecretRef's handle is opaque, not secret -- but redacting the
        # repr anyway means a future reader can never mistake this type for
        # one that is safe to relax, and grep for "REDACTED" finds every
        # place in the codebase making that same promise.
        return "SecretRef(handle=<redacted>)"

    def __str__(self) -> str:
        # str(secret_ref) and f"{secret_ref}" both route through __str__;
        # without this override pydantic's BaseModel.__str__ default prints
        # every field's raw value (`handle='<the actual handle>'`), which is
        # exactly the accidental-disclosure channel the ruling closes.
        return "SecretRef(handle=<redacted>)"


class ConfirmationEvidenceRef(BaseModel):
    """
    Typed, kernel-minted locator into the (not-yet-built) evidence store,
    per Principal decision msg_54b0e295.

    Replaces the prior bare `str | None` on
    ExecutionReceipt.confirmation_evidence_ref. The evidence store (a later
    step, out of this step's scope) mints this identifier; provider output
    never supplies it, and this type's ONLY job is to make an ordinary
    provider token or arbitrary payload structurally unrepresentable here --
    it is shape validation, not content classification. It does not and
    cannot prove that no caller encoded a secret as a syntactically valid
    UUID; provenance enforcement (accepting only references minted by and
    found in the authorized evidence store for the same organization and
    execution) is explicitly a LATER step's job, per the ruling's boundary.

    Canonical shape: `zeo-evidence:v1:<lowercase UUIDv4>` -- exactly the
    literal prefix, then a lowercase RFC 4122 version-4 UUID. No other
    prefix, no uppercase hex, no non-v4 UUID version/variant nibble, no
    surrounding whitespace. `value` is the only field: this is a pure
    locator, never a carrier for the sanitized confirmation content itself
    (that content lives behind this reference in the evidence store and is
    never copied here).
    """

    model_config = ConfigDict(frozen=True, extra="forbid")

    value: str = Field(..., min_length=1)

    @field_validator("value")
    @classmethod
    def _matches_canonical_shape(cls, v: str) -> str:
        if not _CONFIRMATION_EVIDENCE_REF_PATTERN.match(v):
            raise ValueError(
                "ConfirmationEvidenceRef value must match the canonical "
                "shape 'zeo-evidence:v1:<lowercase UUIDv4>', got "
                f"{v!r}"
            )
        return v

    def __str__(self) -> str:
        return self.value
```

## `src/zeo_core/integrations/revolut/__init__.py`

sha256 `5a1b22498155c69d7876e94ebf395cd4eadc2796eb1dbaee4f3c76a2fca4ee37` · 37 lines

```python
"""Read-only Revolut Business client; credential custody belongs to the caller."""

from .client import RevolutBusinessClient
from .models import (
    MAX_RESULT_BYTES,
    MAX_TRANSACTION_COUNT,
    NORMALIZATION_VERSION,
    Account,
    CardReference,
    Counterparty,
    Merchant,
    RevolutEnvironment,
    Transaction,
    TransactionLeg,
    TransactionPage,
    TransactionQuery,
)
from .transport import MAX_UPSTREAM_BYTES, RevolutAPIError, RevolutTransport

__all__ = [
    "MAX_RESULT_BYTES",
    "MAX_TRANSACTION_COUNT",
    "MAX_UPSTREAM_BYTES",
    "NORMALIZATION_VERSION",
    "Account",
    "CardReference",
    "Counterparty",
    "Merchant",
    "RevolutAPIError",
    "RevolutBusinessClient",
    "RevolutEnvironment",
    "RevolutTransport",
    "Transaction",
    "TransactionLeg",
    "TransactionPage",
    "TransactionQuery",
]
```

## `src/zeo_core/integrations/revolut/models.py`

sha256 `e1e4aff94daf386d07390d9f8261193b170bc873a3db3262a9c0ac7f5e6eb254` · 139 lines

```python
"""Credential-free Revolut Business read models under one declared normalization.

Provider fields that are not declared here are dropped, never passed through.
The result is normalized application data: it is not raw provider evidence and
must not be labelled as such.
"""

from __future__ import annotations

from datetime import date, datetime
from decimal import Decimal
from enum import StrEnum
from typing import Annotated, Final, Literal
from uuid import UUID

from pydantic import (
    AwareDatetime,
    BaseModel,
    ConfigDict,
    Field,
    StringConstraints,
    model_validator,
)

NORMALIZATION_VERSION: Final = "revolut-business-read-1"
MAX_TRANSACTION_COUNT = 1000
# Below the 1 MiB hosted JSON limit, leaving room for the response envelope.
MAX_RESULT_BYTES = 768 * 1024

Currency = Annotated[str, StringConstraints(pattern=r"^[A-Z]{3}$")]
# Provider enumerations grow; a new value must not fail a whole bank page.
ProviderToken = Annotated[str, StringConstraints(pattern=r"^[a-z][a-z0-9_]{0,63}$")]
ProviderText = Annotated[str, StringConstraints(max_length=2000)]


class RevolutEnvironment(StrEnum):
    """Selects one of two fixed provider origins; never a caller-supplied URL."""

    PRODUCTION = "production"
    SANDBOX = "sandbox"


class _Normalized(BaseModel):
    model_config = ConfigDict(frozen=True, extra="ignore")


class Account(_Normalized):
    id: UUID
    name: ProviderText | None = None
    balance: Decimal
    currency: Currency
    state: ProviderToken
    public: bool
    account_type: ProviderToken | None = None
    created_at: AwareDatetime
    updated_at: AwareDatetime


class Merchant(_Normalized):
    id: UUID | None = None
    name: ProviderText | None = None
    full_name: ProviderText | None = None
    city: ProviderText | None = None
    category_code: ProviderText | None = None
    country: ProviderText | None = None


class Counterparty(_Normalized):
    id: UUID | None = None
    account_id: UUID | None = None
    account_type: ProviderToken | None = None


class CardReference(_Normalized):
    """Card identity only: holder name, phone and card number are dropped."""

    id: UUID | None = None


class TransactionLeg(_Normalized):
    leg_id: UUID
    account_id: UUID
    amount: Decimal
    currency: Currency
    fee: Decimal | None = None
    bill_amount: Decimal | None = None
    bill_currency: Currency | None = None
    balance: Decimal | None = None
    counterparty: Counterparty | None = None
    description: ProviderText | None = None


class Transaction(_Normalized):
    id: Annotated[str, StringConstraints(min_length=1, max_length=100)]
    type: ProviderToken
    state: ProviderToken
    created_at: AwareDatetime
    updated_at: AwareDatetime
    completed_at: AwareDatetime | None = None
    scheduled_for: date | None = None
    request_id: ProviderText | None = None
    reason_code: ProviderText | None = None
    related_transaction_id: UUID | None = None
    reference: ProviderText | None = None
    merchant: Merchant | None = None
    card: CardReference | None = None
    legs: tuple[TransactionLeg, ...]


class TransactionQuery(BaseModel):
    """One bounded page. ``to`` is the cursor returned by the previous page."""

    model_config = ConfigDict(frozen=True, extra="forbid")

    from_: AwareDatetime | None = None
    to: AwareDatetime | None = None
    account_id: UUID | None = None
    type: ProviderToken | None = None
    count: int = Field(default=100, ge=1, le=MAX_TRANSACTION_COUNT)

    @model_validator(mode="after")
    def _window_is_ordered(self) -> TransactionQuery:
        if self.from_ is not None and self.to is not None and self.from_ >= self.to:
            raise ValueError("transaction window must start before it ends")
        return self


class TransactionPage(_Normalized):
    """One observation of provider state, not a stable snapshot.

    Pages may overlap at ``next_to`` and a transaction may change between
    observations. Key by ``id``; the projection with the later ``updated_at``
    replaces the earlier one, and ``observed_at`` dates each observation.
    """

    transactions: tuple[Transaction, ...]
    observed_at: AwareDatetime
    next_to: datetime | None = None
    normalization_version: Literal["revolut-business-read-1"] = NORMALIZATION_VERSION
```

## `src/zeo_core/integrations/revolut/transport.py`

sha256 `c0dba04f11c613b3cc66ba666f154cdff02c2eacb1997d2cc776a77f2f77ef46` · 182 lines

```python
"""Fixed-origin, read-only Revolut Business HTTP boundary with no implicit retries."""

from __future__ import annotations

import json
import logging
from contextvars import ContextVar
from decimal import Decimal
from typing import Any

import httpx
from pydantic import SecretStr

from .models import RevolutEnvironment

_ORIGINS = {
    RevolutEnvironment.PRODUCTION: "https://b2b.revolut.com",
    RevolutEnvironment.SANDBOX: "https://sandbox-b2b.revolut.com",
}
_API = "/api/1.0"
_ROUTES = frozenset({"/accounts", "/transactions"})
MAX_UPSTREAM_BYTES = 8 * 1024 * 1024

_private_request: ContextVar[bool] = ContextVar(
    "revolut_private_request", default=False
)


class _PrivateHTTPLogs(logging.Filter):
    def filter(self, record: logging.LogRecord) -> bool:
        return not _private_request.get()


_private_filter = _PrivateHTTPLogs()


def _protect_http_logs() -> None:
    # Filter only this request's standard library HTTP logs. Other callers and
    # threads retain their logging. Host tracing/injected transports remain a
    # separate redaction responsibility.
    for name in (
        "httpx",
        "httpcore.connection",
        "httpcore.http11",
        "httpcore.http2",
        "httpcore.proxy",
        "httpcore.socks",
    ):
        logging.getLogger(name).addFilter(_private_filter)


class RevolutAPIError(RuntimeError):
    """Safe diagnostic: never retain provider bodies, request URLs or credentials."""

    def __init__(
        self,
        code: str,
        message: str,
        *,
        status_code: int | None = None,
        retry_after_seconds: int | None = None,
    ) -> None:
        super().__init__(message)
        self.code = code
        self.status_code = status_code
        self.retry_after_seconds = retry_after_seconds


class RevolutTransport:
    """A caller may inject an HTTP transport, never a provider base URL.

    The access token is supplied by the caller for the life of this object.
    Signing, exchange, refresh and custody belong to the credential owner.
    """

    def __init__(
        self,
        access_token: SecretStr,
        *,
        environment: RevolutEnvironment,
        transport: httpx.BaseTransport | None = None,
        timeout: float = 30.0,
    ) -> None:
        if not access_token.get_secret_value().strip():
            raise ValueError("Revolut access token is required")
        if not 0 < timeout <= 120:
            raise ValueError("Revolut timeout must be between zero and 120 seconds")
        _protect_http_logs()
        self._token = access_token
        self._origin = _ORIGINS[RevolutEnvironment(environment)]
        self._http = httpx.Client(
            transport=transport,
            timeout=timeout,
            trust_env=False,
            follow_redirects=False,
        )

    def close(self) -> None:
        self._http.close()

    def get(
        self, path: str, *, params: dict[str, str | int] | None = None
    ) -> list[dict[str, Any]]:
        if path not in _ROUTES:
            raise ValueError("Revolut route is outside the read integration")
        status, retry, content = self._fetch(path, params)
        if status != 200:
            raise _refusal(status, retry)
        if len(content) > MAX_UPSTREAM_BYTES:
            raise RevolutAPIError(
                "RESPONSE_TOO_LARGE",
                "Revolut response exceeded the upstream size limit; nothing was kept",
            )
        # Defence in depth for this one credential, not a general secret scan.
        if self._token.get_secret_value().encode() in content:
            raise RevolutAPIError(
                "RESPONSE", "Revolut response repeated the request credential"
            )
        try:
            # Amounts arrive as JSON numbers; binary floats would corrupt money.
            data = json.loads(content, parse_float=Decimal)
        except ValueError:
            raise RevolutAPIError(
                "RESPONSE", "Revolut returned an invalid JSON response"
            ) from None
        if not isinstance(data, list) or not all(isinstance(i, dict) for i in data):
            raise RevolutAPIError(
                "RESPONSE", "Revolut returned an unexpected response shape"
            )
        return data

    def _fetch(
        self, path: str, params: dict[str, str | int] | None
    ) -> tuple[int, str, bytes]:
        content = bytearray()
        private_token = _private_request.set(True)
        try:
            with self._http.stream(
                "GET",
                self._origin + _API + path,
                headers={
                    "Authorization": "Bearer " + self._token.get_secret_value(),
                    "Accept": "application/json",
                },
                params=params,
            ) as response:
                status = response.status_code
                retry = response.headers.get("Retry-After", "")
                # Bound the body before it is buffered or parsed; an error
                # body is never read at all.
                if status == 200:
                    for chunk in response.iter_bytes():
                        content += chunk
                        if len(content) > MAX_UPSTREAM_BYTES:
                            break
        except httpx.HTTPError:
            raise RevolutAPIError("TRANSPORT", "Revolut request failed") from None
        finally:
            _private_request.reset(private_token)
        return status, retry, bytes(content)


def _refusal(status: int, retry: str) -> RevolutAPIError:
    # Categories only. A 401 does not establish expiry and a 403 does not
    # establish revocation; the credential owner decides that.
    code, message = {
        401: ("AUTHENTICATION", "Revolut did not accept the access token"),
        403: ("ACCESS", "Revolut refused access to the requested data"),
        404: ("NOT_FOUND", "Revolut resource was not found"),
        429: (
            "RATE_LIMIT",
            "Revolut rate limit reached; no automatic retry was attempted",
        ),
    }.get(status, ("HTTP", "Revolut rejected the read request"))
    return RevolutAPIError(
        code,
        message,
        status_code=status,
        retry_after_seconds=int(retry)
        if retry.isascii() and retry.isdigit() and len(retry) < 9
        else None,
    )
```

## `src/zeo_core/integrations/revolut/client.py`

sha256 `49eac9c29af5fb5b1334dcfce1d4f098e4a597f2dceb227c9312a270b26ec38b` · 106 lines

```python
"""Revolut Business reads only: accounts and one bounded transaction page."""

from __future__ import annotations

from datetime import UTC, datetime

from pydantic import SecretStr, TypeAdapter, ValidationError

from .models import (
    MAX_RESULT_BYTES,
    Account,
    RevolutEnvironment,
    Transaction,
    TransactionPage,
    TransactionQuery,
)
from .transport import RevolutAPIError, RevolutTransport

_ACCOUNTS = TypeAdapter(tuple[Account, ...])
_TRANSACTIONS = TypeAdapter(tuple[Transaction, ...])
_TOO_LARGE = "Normalized Revolut result exceeded the size limit; nothing was returned"


def _instant(value: datetime) -> str:
    return value.astimezone(UTC).isoformat().replace("+00:00", "Z")


class RevolutBusinessClient:
    """Explicit read operations; credentials never appear in result objects."""

    def __init__(
        self,
        access_token: SecretStr | None = None,
        *,
        environment: RevolutEnvironment = RevolutEnvironment.PRODUCTION,
        transport: RevolutTransport | None = None,
    ) -> None:
        if transport is None:
            if access_token is None:
                raise ValueError("Revolut access token is required")
            transport = RevolutTransport(access_token, environment=environment)
        self._transport = transport

    def close(self) -> None:
        self._transport.close()

    def list_accounts(self) -> tuple[Account, ...]:
        try:
            accounts = _ACCOUNTS.validate_python(self._transport.get("/accounts"))
        except ValidationError:
            raise _unrecognized() from None
        if len(_ACCOUNTS.dump_json(accounts)) > MAX_RESULT_BYTES:
            raise RevolutAPIError("RESPONSE_TOO_LARGE", _TOO_LARGE)
        return accounts

    def list_transactions(
        self, query: TransactionQuery | None = None
    ) -> TransactionPage:
        """Return one observed page and the cursor for the next older page.

        There is no collect-everything form: the caller owns the loop, its
        checkpoint and replacement by transaction ``id``. Any error, including
        ``PAGINATION_STALLED`` and ``RESPONSE_TOO_LARGE``, means the window
        was not fully read: record an incomplete sync, never completion.
        """
        query = query or TransactionQuery()
        params: dict[str, str | int] = {"count": query.count}
        if query.from_ is not None:
            params["from"] = _instant(query.from_)
        if query.to is not None:
            params["to"] = _instant(query.to)
        if query.account_id is not None:
            params["account"] = str(query.account_id)
        if query.type is not None:
            params["type"] = query.type
        try:
            transactions = _TRANSACTIONS.validate_python(
                self._transport.get("/transactions", params=params)
            )
        except ValidationError:
            raise _unrecognized() from None
        observed_at = datetime.now(UTC)
        next_to = None
        if len(transactions) >= query.count:
            next_to = min(item.created_at for item in transactions)
            if query.to is not None and next_to >= query.to:
                raise RevolutAPIError(
                    "PAGINATION_STALLED",
                    "Revolut returned a full page that does not advance the cursor",
                )
        page = TransactionPage(
            transactions=transactions, observed_at=observed_at, next_to=next_to
        )
        # Never truncate: a partial page would silently lose matching evidence.
        if len(page.model_dump_json().encode()) > MAX_RESULT_BYTES:
            raise RevolutAPIError(
                "RESPONSE_TOO_LARGE", _TOO_LARGE + "; lower count or narrow the window"
            )
        return page


def _unrecognized() -> RevolutAPIError:
    # Validation detail can quote provider values; it is deliberately discarded.
    return RevolutAPIError(
        "RESPONSE", "Revolut response did not match the reviewed read contract"
    )
```


# D. Migrations

## `supabase/migrations/20260920190000_connection_credential_state.sql`

sha256 `b1f070ee2f0061473fd50fa932d4f060a9663d91a03d7d2988a5f4da81fa5d3b` · 38 lines

```sql
-- Pointer to a connection's active rotating-credential envelope. It holds
-- custody references and clocks only, never credential material. A refresh
-- takes the lease, writes the next envelope version, then advances
-- active_version by compare-and-set, so no lock spans the provider call.
create table public.connection_credential_state (
  organization_id varchar(200) not null,
  connection_id varchar(220) not null,
  provider varchar(100) not null,
  key_secret_ref varchar(300) not null,
  active_version integer not null check (active_version > 0),
  active_secret_ref varchar(300) not null,
  access_expires_at timestamptz not null,
  refresh_claim_id varchar(100),
  refresh_claimed_at timestamptz,
  auth_failed_at timestamptz,
  updated_at timestamptz not null,
  primary key (organization_id, connection_id),
  check ((refresh_claim_id is null) = (refresh_claimed_at is null))
);
alter table public.connection_credential_state enable row level security;
revoke all on public.connection_credential_state
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert, update, delete on public.connection_credential_state
  to zeoconnect_broker;
grant all on public.connection_credential_state to zeoconnect_migrator;
create policy connection_credential_state_broker_tenant
  on public.connection_credential_state
  for all
  to zeoconnect_broker
  using (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  )
  with check (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  );
create policy connection_credential_state_migrator
  on public.connection_credential_state
  for all to zeoconnect_migrator using (true) with check (true);
```

## `supabase/migrations/20260920203000_credential_refresh_states.sql`

sha256 `f4ef67a4a25d3b7152a6a086f0449abd2931bde9c4dc33e293671f8e962192f1` · 24 lines

```sql
-- A refresh that may have reached the provider is not recoverable by lease
-- expiry: database fencing cannot fence the provider's token endpoint. The
-- lifecycle therefore records whether a request could have escaped.
--   idle     no refresh in progress
--   claimed  lease taken, request NOT yet sent; safe to take over when stale
--   sent     request may be at the provider; never taken over by lease expiry
--   unknown  the outcome was lost; one quarantined recovery, otherwise repair
alter table public.connection_credential_state
  add column refresh_state varchar(20) not null default 'idle'
    check (refresh_state in ('idle', 'claimed', 'sent', 'unknown')),
  add column refresh_sent_at timestamptz,
  add column recovery_used boolean not null default false,
  add column rejected_versions integer not null default 0
    check (rejected_versions >= 0),
  -- Set in the same statement that promotes the pointer, so a crash after
  -- promotion leaves the superseded envelope findable for later cleanup.
  add column superseded_secret_ref varchar(300),
  -- Tombstone. The row is kept so a refresh completing after revocation
  -- cannot promote or re-create credentials.
  add column revoked_at timestamptz,
  -- Exactly the two in-progress states are owned by a claim.
  add constraint connection_credential_state_refresh_owner check (
    (refresh_state in ('claimed', 'sent')) = (refresh_claim_id is not null)
  );
```

## `supabase/migrations/20260921020000_credential_suspension.sql`

sha256 `e80b8a7f516c37935685d8c890752cbc4aced41d11f7a8e3ca4c308779429a05` · 15 lines

```sql
-- ``unknown`` is blocked. Elapsed time is not evidence that the provider
-- stopped processing a lost request, so the one-recovery allowance is removed.
alter table public.connection_credential_state
  drop column recovery_used;
-- A suspension records what this service observed, never a diagnosis: none of
-- these reasons establishes that the member revoked consent.
alter table public.connection_credential_state
  rename column auth_failed_at to suspended_at;
alter table public.connection_credential_state
  add column suspended_reason varchar(40)
    check (suspended_reason in
      ('grant_refused', 'tokens_rejected', 'outcome_unknown')),
  add constraint connection_credential_state_suspension_shape check (
    (suspended_at is null) = (suspended_reason is null)
  );
```

## `supabase/migrations/20260921033000_credential_cleanup_obligations.sql`

sha256 `c84f8ecb441b8c36e9f2c2406310e068e66e8ba075241fe830179813040d27a8` · 64 lines

```sql
-- Independent review R1: a single superseded reference was overwritten when
-- its cleanup had failed, orphaning a credential envelope that revocation
-- then could not find. Every envelope awaiting deletion is now its own row,
-- acknowledged individually and never overwritten.
create table public.credential_cleanup (
  organization_id varchar(200) not null,
  connection_id varchar(220) not null,
  secret_ref varchar(300) not null,
  -- 'candidate' is a LIVE envelope that may still be promoted: never garbage.
  -- 'unrecorded' was found by enumeration with no pointer and no record; it
  -- may be a candidate whose writer has not registered it yet: not garbage.
  -- Promotion deletes that row; cleanup must first turn it into 'abandoned'.
  -- Both act on this one row, so exactly one of them can win.
  reason varchar(20) not null
    check (reason in
      ('candidate', 'unrecorded', 'abandoned', 'superseded', 'revoked')),
  claim_id varchar(100),
  created_at timestamptz not null,
  primary key (organization_id, secret_ref),
  -- A candidate is always bound to the refresh attempt that may promote it.
  check ((reason = 'candidate') <= (claim_id is not null))
);
create index credential_cleanup_connection
  on public.credential_cleanup (organization_id, connection_id);
alter table public.credential_cleanup enable row level security;
revoke all on public.credential_cleanup
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert, delete on public.credential_cleanup to zeoconnect_broker;
-- Updates are limited to a reference's lifecycle: a writer claiming an
-- unrecorded reference as its candidate, and a reference being abandoned. The
-- envelope a row names is never rewritten, so an obligation cannot be
-- redirected or overwritten.
grant update (reason, claim_id) on public.credential_cleanup
  to zeoconnect_broker;
grant all on public.credential_cleanup to zeoconnect_migrator;
create policy credential_cleanup_broker_tenant
  on public.credential_cleanup
  for all
  to zeoconnect_broker
  using (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  )
  with check (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  );
create policy credential_cleanup_migrator
  on public.credential_cleanup
  for all to zeoconnect_migrator using (true) with check (true);

-- Carry every outstanding single-slot obligation into the new table BEFORE the
-- column disappears, so an upgrade over populated state loses nothing.
insert into public.credential_cleanup
  (organization_id, connection_id, secret_ref, reason, created_at)
select organization_id, connection_id, superseded_secret_ref, 'superseded', now()
from public.connection_credential_state
where superseded_secret_ref is not null
on conflict (organization_id, secret_ref) do nothing;
alter table public.connection_credential_state
  drop column superseded_secret_ref;
-- Independent review R2: evidence is bound to the token version observed, so
-- several callers rejecting one version count once.
alter table public.connection_credential_state
  add column last_rejected_version integer
    check (last_rejected_version is null or last_rejected_version > 0);
```

## `supabase/migrations/20260921150000_idempotent_dek_revoke.sql`

sha256 `c0fea5d51222d70aae6523414f44d356425be73ebed02ea5731c0643fee683f4` · 64 lines

```sql
-- zeoconnect_revoke_dek returns false for three different situations: the
-- reference is absent, its binding does not match, or it was ALREADY revoked.
-- The wrapper treats false as failure, so a process that died between revoking
-- a DEK and deleting its envelope left that envelope undeletable for ever.
--
-- This function names the outcome instead. Only a correctly bound reference
-- can be reported as revoked or already revoked; nothing else is evidence that
-- the key is gone.
create or replace function private.zeoconnect_revoke_dek_outcome(
  p_dek_ref uuid,
  p_binding bytea
) returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_binding jsonb;
  v_digest text;
  v_reference private.custody_dek_refs%rowtype;
begin
  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
  select * into v_reference
    from private.custody_dek_refs
   where dek_ref = p_dek_ref
     for update;
  if not found then
    return 'not_found';
  end if;
  if v_reference.associated_data_sha256 is distinct from v_digest
     or v_reference.organization_id is distinct from v_binding->>'organization_id'
     or v_reference.connection_id is distinct from v_binding->>'connection_id'
     or v_reference.provider is distinct from v_binding->>'provider'
     or v_reference.credential_kind is distinct from v_binding->>'credential_kind'
     or v_reference.credential_version
        is distinct from (v_binding->>'version')::integer
     or v_reference.custody_schema
        is distinct from (v_binding->>'custody_schema')::integer then
    return 'binding_mismatch';
  end if;
  if v_reference.revoked_at is not null then
    return 'already_revoked';
  end if;
  update private.custody_dek_refs
     set revoked_at = pg_catalog.now()
   where dek_ref = p_dek_ref;
  delete from vault.secrets where id = v_reference.vault_secret_id;
  insert into private.custody_access_events (
    dek_ref, organization_id, action, associated_data_sha256
  ) values (p_dek_ref, v_binding->>'organization_id', 'revoke', v_digest);
  return 'revoked';
exception
  when invalid_text_representation or numeric_value_out_of_range then
    return 'binding_mismatch';
end;
$$;

alter function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
  owner to zeoconnect_custody_owner;
revoke all on function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
  from public, anon, authenticated, service_role, zeoconnect_web;
grant execute on function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
  to zeoconnect_broker;
```

## `supabase/migrations/20260921151000_credential_envelope_enumeration.sql`

sha256 `5d62e9cf4441444ef041609719338af5091e5c929fb290a7dd59b31faa467804` · 7 lines

```sql
-- Tenant-and-connection-scoped enumeration of envelope references pages in
-- (created_at, secret_ref) order. The existing broker tenant policy on
-- credential_envelopes already confines every row this can return; no grant
-- changes, and enumeration selects metadata columns only.
create index credential_envelopes_connection_order
  on public.credential_envelopes
  (organization_id, connection_id, created_at, secret_ref);
```

## `supabase/migrations/20260906010000_envelope_custody_roles.sql`

sha256 `aa34611adf9eb00c5b3e5cf47ac65e7f85125709e891258a1856504bb0c35016` · 290 lines

```sql
create extension if not exists pgcrypto with schema extensions;

do $$
begin
  if not exists (select 1 from pg_catalog.pg_roles where rolname = 'zeoconnect_web') then
    create role zeoconnect_web nologin noinherit nosuperuser nocreatedb nocreaterole;
  end if;
  if not exists (select 1 from pg_catalog.pg_roles where rolname = 'zeoconnect_broker') then
    create role zeoconnect_broker nologin noinherit nosuperuser nocreatedb nocreaterole;
  end if;
  if not exists (select 1 from pg_catalog.pg_roles where rolname = 'zeoconnect_migrator') then
    create role zeoconnect_migrator nologin noinherit nosuperuser nocreatedb nocreaterole;
  end if;
  if not exists (select 1 from pg_catalog.pg_roles where rolname = 'zeoconnect_custody_owner') then
    create role zeoconnect_custody_owner nologin noinherit nosuperuser nocreatedb nocreaterole;
  end if;
end
$$;

-- Supabase's migration identity is intentionally the only standing member of
-- the non-login owner role; runtime roles never receive this membership.
grant zeoconnect_custody_owner to postgres;
grant zeoconnect_migrator to postgres;

create schema if not exists private;
alter schema private owner to zeoconnect_custody_owner;
revoke all on schema private from public, anon, authenticated, service_role;

create table public.credential_envelopes (
  organization_id text not null,
  secret_ref text not null,
  connection_id text not null,
  provider text not null,
  credential_kind text not null,
  version integer not null check (version > 0),
  ciphertext_b64 text not null,
  nonce_b64 text not null,
  wrapped_dek_b64 text not null,
  kms_key_version text not null check (kms_key_version = 'supabase-vault-dek-v1'),
  associated_data_sha256 text not null check (
    associated_data_sha256 ~ '^sha256:[0-9a-f]{64}$'
  ),
  created_at timestamptz not null,
  document jsonb not null,
  primary key (organization_id, secret_ref)
);

alter table public.credential_envelopes enable row level security;
revoke all on table public.credential_envelopes
  from public, anon, authenticated, service_role, zeoconnect_web;
grant select, insert, update, delete on table public.credential_envelopes
  to zeoconnect_broker;

create policy credential_envelopes_broker_tenant
  on public.credential_envelopes
  for all
  to zeoconnect_broker
  using (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  )
  with check (
    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
  );

create table private.custody_dek_refs (
  dek_ref uuid primary key,
  vault_secret_id uuid not null unique,
  organization_id text not null,
  connection_id text not null,
  provider text not null,
  credential_kind text not null,
  credential_version integer not null check (credential_version > 0),
  custody_schema integer not null check (custody_schema = 1),
  associated_data_sha256 text not null check (
    associated_data_sha256 ~ '^[0-9a-f]{64}$'
  ),
  created_at timestamptz not null default pg_catalog.now(),
  revoked_at timestamptz
);

create table private.custody_access_events (
  sequence bigint generated always as identity primary key,
  dek_ref uuid not null,
  organization_id text not null,
  action text not null check (action in ('store', 'unwrap', 'revoke')),
  associated_data_sha256 text not null check (
    associated_data_sha256 ~ '^[0-9a-f]{64}$'
  ),
  occurred_at timestamptz not null default pg_catalog.now()
);

alter table private.custody_dek_refs enable row level security;
alter table private.custody_access_events enable row level security;
alter table private.custody_dek_refs owner to zeoconnect_custody_owner;
alter table private.custody_access_events owner to zeoconnect_custody_owner;
revoke all on table private.custody_dek_refs
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;
revoke all on table private.custody_access_events
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;

grant usage on schema vault to zeoconnect_custody_owner;
grant usage on schema extensions to zeoconnect_custody_owner;
grant execute on function extensions.digest(bytea, text)
  to zeoconnect_custody_owner;
grant execute on function extensions.gen_random_uuid()
  to zeoconnect_custody_owner;
grant select on table vault.decrypted_secrets to zeoconnect_custody_owner;
grant select, delete on table vault.secrets to zeoconnect_custody_owner;
grant execute on function vault.create_secret(text, text, text, uuid)
  to zeoconnect_custody_owner;
grant execute on function vault._crypto_aead_det_decrypt(
  bytea, bytea, bigint, bytea, bytea
) to zeoconnect_custody_owner;

create or replace function private.zeoconnect_store_dek(
  p_dek bytea,
  p_binding bytea
) returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_binding jsonb;
  v_digest text;
  v_ref uuid;
  v_vault_id uuid;
begin
  if pg_catalog.octet_length(p_dek) <> 32 then
    raise exception using message = 'invalid custody key';
  end if;
  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
  if coalesce(v_binding->>'organization_id', '') = ''
     or coalesce(v_binding->>'connection_id', '') = ''
     or coalesce(v_binding->>'provider', '') = ''
     or coalesce(v_binding->>'credential_kind', '') = ''
     or coalesce(v_binding->>'version', '') !~ '^[1-9][0-9]*$'
     or v_binding->>'custody_schema' <> '1' then
    raise exception using message = 'invalid custody binding';
  end if;
  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
  v_ref := extensions.gen_random_uuid();
  select vault.create_secret(
    pg_catalog.encode(p_dek, 'base64'),
    'zeoconnect-dek-' || v_ref::text,
    'ZEOconnect per-envelope DEK'
  ) into v_vault_id;
  insert into private.custody_dek_refs (
    dek_ref, vault_secret_id, organization_id, connection_id, provider,
    credential_kind, credential_version, custody_schema, associated_data_sha256
  ) values (
    v_ref,
    v_vault_id,
    v_binding->>'organization_id',
    v_binding->>'connection_id',
    v_binding->>'provider',
    v_binding->>'credential_kind',
    (v_binding->>'version')::integer,
    1,
    v_digest
  );
  insert into private.custody_access_events (
    dek_ref, organization_id, action, associated_data_sha256
  ) values (v_ref, v_binding->>'organization_id', 'store', v_digest);
  return v_ref;
end;
$$;

create or replace function private.zeoconnect_unwrap_dek(
  p_dek_ref uuid,
  p_binding bytea
) returns bytea
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_binding jsonb;
  v_digest text;
  v_dek bytea;
begin
  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
  select pg_catalog.decode(secret.decrypted_secret, 'base64')
    into v_dek
    from private.custody_dek_refs as reference
    join vault.decrypted_secrets as secret
      on secret.id = reference.vault_secret_id
   where reference.dek_ref = p_dek_ref
     and reference.revoked_at is null
     and reference.associated_data_sha256 = v_digest
     and reference.organization_id = v_binding->>'organization_id'
     and reference.connection_id = v_binding->>'connection_id'
     and reference.provider = v_binding->>'provider'
     and reference.credential_kind = v_binding->>'credential_kind'
     and reference.credential_version = (v_binding->>'version')::integer
     and reference.custody_schema = (v_binding->>'custody_schema')::integer;
  if v_dek is null or pg_catalog.octet_length(v_dek) <> 32 then
    return null;
  end if;
  insert into private.custody_access_events (
    dek_ref, organization_id, action, associated_data_sha256
  ) values (p_dek_ref, v_binding->>'organization_id', 'unwrap', v_digest);
  return v_dek;
exception
  when invalid_text_representation or numeric_value_out_of_range then
    return null;
end;
$$;

create or replace function private.zeoconnect_revoke_dek(
  p_dek_ref uuid,
  p_binding bytea
) returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_binding jsonb;
  v_digest text;
  v_vault_id uuid;
begin
  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
  update private.custody_dek_refs
     set revoked_at = pg_catalog.now()
   where dek_ref = p_dek_ref
     and revoked_at is null
     and associated_data_sha256 = v_digest
     and organization_id = v_binding->>'organization_id'
     and connection_id = v_binding->>'connection_id'
     and provider = v_binding->>'provider'
     and credential_kind = v_binding->>'credential_kind'
     and credential_version = (v_binding->>'version')::integer
     and custody_schema = (v_binding->>'custody_schema')::integer
  returning vault_secret_id into v_vault_id;
  if v_vault_id is null then
    return false;
  end if;
  delete from vault.secrets where id = v_vault_id;
  insert into private.custody_access_events (
    dek_ref, organization_id, action, associated_data_sha256
  ) values (p_dek_ref, v_binding->>'organization_id', 'revoke', v_digest);
  return true;
exception
  when invalid_text_representation or numeric_value_out_of_range then
    return false;
end;
$$;

alter function private.zeoconnect_store_dek(bytea, bytea)
  owner to zeoconnect_custody_owner;
alter function private.zeoconnect_unwrap_dek(uuid, bytea)
  owner to zeoconnect_custody_owner;
alter function private.zeoconnect_revoke_dek(uuid, bytea)
  owner to zeoconnect_custody_owner;

revoke all on function private.zeoconnect_store_dek(bytea, bytea)
  from public, anon, authenticated, service_role, zeoconnect_web;
revoke all on function private.zeoconnect_unwrap_dek(uuid, bytea)
  from public, anon, authenticated, service_role, zeoconnect_web;
revoke all on function private.zeoconnect_revoke_dek(uuid, bytea)
  from public, anon, authenticated, service_role, zeoconnect_web;
grant usage on schema private to zeoconnect_broker;
grant execute on function private.zeoconnect_store_dek(bytea, bytea)
  to zeoconnect_broker;
grant execute on function private.zeoconnect_unwrap_dek(uuid, bytea)
  to zeoconnect_broker;
grant execute on function private.zeoconnect_revoke_dek(uuid, bytea)
  to zeoconnect_broker;

revoke all on table vault.decrypted_secrets
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;
revoke all on table vault.secrets
  from public, anon, authenticated, service_role, zeoconnect_web, zeoconnect_broker;

-- Refuse migration if the superseded direct-secret path was ever used. No
-- credential has been admitted in the alpha, so an empty table is the only
-- acceptable state; silently orphaning a Vault secret would destroy custody
-- evidence.
do $$
begin
  if exists (select 1 from public.credential_refs) then
    raise exception using message =
      'direct Vault credential references require explicit incident disposition';
  end if;
end
$$;
drop table public.credential_refs;
```


# E. Tests

## `tests/test_revolut_credentials.py`

sha256 `c91550d230b001541ff002b3ad225cbc2d85acefbd3b33592f84df2cd557ecf7` · 1442 lines

```python
"""Revolut token custody: one refresh per connection, no credential at rest."""

from __future__ import annotations

import base64
import hashlib
import json
from collections.abc import Iterator
from datetime import UTC, datetime, timedelta
from itertools import count
from pathlib import Path
from urllib.parse import parse_qs

import httpx
import pytest
from cryptography import x509
from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import padding, rsa
from pydantic import SecretStr
from sqlalchemy import Engine, create_engine, select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.pool import StaticPool
from zeo_core.contracts.connections import SecretRef
from zeo_core.integrations.revolut import RevolutEnvironment

from app.connections.models import ConnectionRecord, ConnectionStatus
from app.connections.repository import SqlConnectionRepository, revoke_connection
from app.connections.schema import metadata
from app.connectors.revolut_auth import (
    HttpRevolutTokenGateway,
    TokenFailure,
    TokenGrant,
    client_assertion,
    generate_client_key,
    public_certificate,
)
from app.connectors.revolut_credentials import (
    ABANDONED,
    CANDIDATE,
    UNRECORDED,
    CandidateRefused,
    CleanupObligation,
    CredentialProblem,
    CredentialState,
    RefreshState,
    RevolutCredentialManager,
    SqlCredentialStateRepository,
    SuspensionReason,
    credential_cleanup,
    credential_state,
)
from app.custody import CredentialVault, InMemoryCredentialEnvelopeRepository
from app.custody.envelope import CustodyError

NOW = datetime(2026, 9, 20, 12, tzinfo=UTC)
ORG = "org-member"
CONNECTION = "con_revolut_12345678"
ISSUER = "connect.example.test"
CLIENT_ID = "client-id-from-revolut"
CANARY = "token-canary-5d1e"
KEY = generate_client_key()
_ENGINES: list[Engine] = []


@pytest.fixture(autouse=True)
def close_engines() -> Iterator[None]:
    yield
    while _ENGINES:
        _ENGINES.pop().dispose()


class XorWrapper:
    key_version = "kms-test"

    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
        mask = hashlib.sha256(associated_data).digest()
        return bytes(a ^ b for a, b in zip(data_key, mask, strict=True))

    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
        return self.wrap(wrapped_data_key, associated_data=associated_data)

    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
        del wrapped_data_key, associated_data


class FakeGateway:
    """Issues numbered tokens; optionally refuses or fails."""

    def __init__(self) -> None:
        self.refreshes: list[str] = []
        self.outcome: TokenFailure | None = None

    def exchange(self, **_: object) -> TokenGrant | TokenFailure:
        raise AssertionError("exchange is not part of credential rotation")

    def refresh(
        self,
        *,
        environment: RevolutEnvironment,
        client_id: str,
        issuer: str,
        private_key_pem: bytes,
        refresh_token: SecretStr,
        now: datetime,
    ) -> TokenGrant | TokenFailure:
        assert (environment, client_id, issuer) == (
            RevolutEnvironment.SANDBOX,
            CLIENT_ID,
            ISSUER,
        )
        assert private_key_pem == KEY and now.tzinfo is not None
        self.refreshes.append(refresh_token.get_secret_value())
        if self.outcome is not None:
            return self.outcome
        return TokenGrant(
            access_token=SecretStr(f"{CANARY}-access-{len(self.refreshes) + 1}"),
            expires_in=2400,
        )


class Harness:
    def __init__(self) -> None:
        engine = create_engine(
            "sqlite+pysqlite:///:memory:",
            connect_args={"check_same_thread": False},
            poolclass=StaticPool,
        )
        _ENGINES.append(engine)
        metadata.create_all(engine)
        self.engine = engine
        self.now = NOW
        self.envelopes = InMemoryCredentialEnvelopeRepository()
        self.vault = CredentialVault(
            repository=self.envelopes, key_wrapper=XorWrapper()
        )
        self.states = SqlCredentialStateRepository(engine)
        self.connections = SqlConnectionRepository(engine)
        self.gateway = FakeGateway()
        self.sleeps: list[float] = []
        claims = count(1)
        self.manager = RevolutCredentialManager(
            states=self.states,
            connections=self.connections,
            vault=self.vault,
            gateway=self.gateway,
            clock=lambda: self.now,
            claim_id_factory=lambda: f"claim-{next(claims)}",
            sleep=self.sleeps.append,
        )
        self.key_ref = self.vault.put(
            organization_id=ORG,
            connection_id=CONNECTION,
            provider="revolut_business",
            credential_kind="client-private-key",
            version=1,
            material=KEY,
        )
        self.connections.create(
            ConnectionRecord.model_validate(
                {
                    "connection_id": CONNECTION,
                    "organization_id": ORG,
                    "account_id": "member-one",
                    "provider": "revolut_business",
                    "connector_revision": "revolut-business-read@1",
                    "external_subject": "revolut:business",
                    "external_display": "Example Ltd",
                    "granted_scopes": ["READ"],
                    "exposed_operations": ["revolut.business.accounts.list"],
                    "secret_ref": {"handle": self.key_ref.handle},
                    "status": "active",
                    "created_at": NOW,
                    "updated_at": NOW,
                }
            )
        )
        self.manager.install(
            organization_id=ORG,
            connection_id=CONNECTION,
            key_secret_ref=self.key_ref,
            grant=TokenGrant(
                access_token=SecretStr(f"{CANARY}-access-1"),
                refresh_token=SecretStr(f"{CANARY}-refresh"),
                expires_in=2400,
            ),
            client_id=CLIENT_ID,
            issuer=ISSUER,
            environment=RevolutEnvironment.SANDBOX,
        )

    def use(self, *, reject: set[str] | None = None) -> str | CredentialProblem:
        def call(token: SecretStr, environment: RevolutEnvironment) -> str:
            assert environment is RevolutEnvironment.SANDBOX
            return token.get_secret_value()

        return self.manager.with_access_token(
            organization_id=ORG,
            connection_id=CONNECTION,
            call=call,
            rejected=lambda value: value in (reject or set()),
        )

    def state_row(self) -> dict[str, object]:
        with self.engine.begin() as transaction:
            return dict(transaction.execute(select(credential_state)).mappings().one())

    def status(self) -> ConnectionStatus:
        record = self.connections.get(organization_id=ORG, connection_id=CONNECTION)
        assert record is not None
        return record.status


def test_fresh_token_is_used_without_refresh_and_nothing_secret_is_at_rest() -> None:
    harness = Harness()
    assert harness.use() == f"{CANARY}-access-1"
    assert harness.gateway.refreshes == []
    row = harness.state_row()
    assert (
        row["active_version"] == 1 and row["key_secret_ref"] == harness.key_ref.handle
    )
    assert CANARY not in json.dumps(row, default=str)
    for envelope in harness.envelopes._records.values():
        assert CANARY.encode() not in envelope.model_dump_json().encode()


def _envelope_refs(harness: Harness) -> set[str]:
    return {ref for _org, ref in harness.envelopes._records}


def _owed(harness: Harness) -> set[str]:
    with harness.engine.begin() as transaction:
        return set(
            transaction.execute(select(credential_cleanup.c.secret_ref)).scalars()
        )


def test_near_expiry_refresh_promotes_the_pointer_and_cleans_the_old_version() -> None:
    harness = Harness()
    before = str(harness.state_row()["active_secret_ref"])
    harness.now = NOW + timedelta(minutes=36)
    assert harness.use() == f"{CANARY}-access-2"
    assert harness.gateway.refreshes == [f"{CANARY}-refresh"]
    row = harness.state_row()
    assert (row["active_version"], row["refresh_state"]) == (2, "idle")
    assert row["refresh_claim_id"] is None and _owed(harness) == set()
    assert _envelope_refs(harness) == {
        harness.key_ref.handle,
        str(row["active_secret_ref"]),
    }
    assert before not in _envelope_refs(harness)
    # Revolut kept the refresh token; the next refresh still presents it.
    harness.now += timedelta(minutes=36)
    assert harness.use() == f"{CANARY}-access-3"
    assert harness.gateway.refreshes == [f"{CANARY}-refresh"] * 2


def test_overlapping_caller_never_refreshes_while_a_request_is_in_flight() -> None:
    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    overlapped: list[str | CredentialProblem] = []
    refresh = harness.gateway.refresh

    def refresh_with_overlap(**kwargs: object) -> TokenGrant | TokenFailure:
        if not overlapped:
            assert harness.state_row()["refresh_state"] == "sent"
            overlapped.append(harness.use())
        return refresh(**kwargs)  # type: ignore[arg-type]

    harness.gateway.refresh = refresh_with_overlap  # type: ignore[method-assign]
    assert harness.use() == f"{CANARY}-access-2"
    assert overlapped == [CredentialProblem.UNAVAILABLE]
    assert len(harness.sleeps) == 5 and len(harness.gateway.refreshes) == 1


def test_expired_lease_never_authorizes_a_refresh_over_a_sent_request() -> None:
    """The ordering the elders described: A is slow, B must never take over."""

    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    before = harness.state_row()["active_secret_ref"]
    during: list[object] = []
    refresh = harness.gateway.refresh

    def slow_refresh(**kwargs: object) -> TokenGrant | TokenFailure:
        assert not during, "a second refresh reached the provider"
        # Far past any lease. A's request may still be processed by Revolut, and
        # no amount of waiting here can prove otherwise.
        for minutes in (3, 60, 24 * 60):
            harness.now += timedelta(minutes=minutes)
            during.append(harness.use())
        during.append(harness.state_row()["refresh_state"])
        return refresh(**kwargs)  # type: ignore[arg-type]

    harness.gateway.refresh = slow_refresh  # type: ignore[method-assign]
    late = harness.use()  # A's request finally completes here

    assert during == [CredentialProblem.SUSPENDED] * 3 + ["unknown"]
    assert len(harness.gateway.refreshes) == 1  # only A ever reached Revolut
    # A lost: it removed only its own candidate and left the pointer alone.
    row = harness.state_row()
    assert (row["active_secret_ref"], row["active_version"]) == (before, 1)
    assert _envelope_refs(harness) == {harness.key_ref.handle, str(before)}
    assert late is CredentialProblem.SUSPENDED
    assert row["suspended_reason"] == "outcome_unknown"
    assert harness.status() is ConnectionStatus.REPAIR_REQUIRED


def test_unknown_outcome_stays_blocked_but_an_accepted_token_keeps_serving() -> None:
    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    harness.gateway.outcome = TokenFailure(kind="unknown")
    assert harness.use() is CredentialProblem.UNAVAILABLE
    row = harness.state_row()
    assert (row["refresh_state"], row["suspended_at"]) == ("unknown", None)
    assert harness.status() == "active"

    # The provider may still accept the current token; reading changes nothing.
    harness.now = NOW + timedelta(minutes=30)
    assert harness.use() == f"{CANARY}-access-1"

    # The moment a refresh would be needed, access is suspended. Neither time
    # nor repeated requests clear it, and nothing more is sent to the provider.
    harness.gateway.outcome = None
    for minutes in (36, 60 * 24 * 30):
        harness.now = NOW + timedelta(minutes=minutes)
        assert harness.use() is CredentialProblem.SUSPENDED
    assert len(harness.gateway.refreshes) == 1
    row = harness.state_row()
    assert row["refresh_state"] == "unknown"
    assert row["suspended_reason"] == "outcome_unknown"
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    assert not harness.states.claim(state, claim_id="later", now=harness.now)


def test_suspension_records_the_first_observation_not_a_diagnosis() -> None:
    harness = Harness()
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    harness.states.suspend(state, reason=SuspensionReason.TOKENS_REJECTED, now=NOW)
    harness.states.suspend(state, reason=SuspensionReason.GRANT_REFUSED, now=NOW)
    assert harness.state_row()["suspended_reason"] == "tokens_rejected"
    assert {reason.value for reason in SuspensionReason} == {
        "grant_refused",
        "tokens_rejected",
        "outcome_unknown",
    }
    assert not any("revok" in reason.value for reason in SuspensionReason)


def test_unsent_stale_claim_is_safe_to_take_over() -> None:
    harness = Harness()
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    assert harness.states.claim(state, claim_id="crashed-before-send", now=NOW)
    assert not harness.states.claim(state, claim_id="second", now=NOW)
    harness.states.release(state, claim_id="someone-else")  # only the holder may
    assert harness.state_row()["refresh_claim_id"] == "crashed-before-send"

    harness.now = NOW + timedelta(minutes=36)
    assert harness.use() == f"{CANARY}-access-2"  # nothing had reached Revolut
    assert len(harness.gateway.refreshes) == 1
    assert not harness.states.mark_sent(state, claim_id="crashed-before-send", now=NOW)


def test_refresh_completing_after_revocation_cannot_reactivate_credentials() -> None:
    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    refresh = harness.gateway.refresh

    def revoked_meanwhile(**kwargs: object) -> TokenGrant | TokenFailure:
        harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
        return refresh(**kwargs)  # type: ignore[arg-type]

    harness.gateway.refresh = revoked_meanwhile  # type: ignore[method-assign]
    assert harness.use() is CredentialProblem.REVOKED
    assert _envelope_refs(harness) == set()  # key, tokens and the candidate
    row = harness.state_row()
    assert row["revoked_at"] is not None and row["active_version"] == 1
    assert harness.use() is CredentialProblem.REVOKED
    assert len(harness.gateway.refreshes) == 1
    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)


def test_crash_after_promotion_keeps_the_promotion_and_cleans_up_later() -> None:
    harness = Harness()
    old = str(harness.state_row()["active_secret_ref"])
    harness.now = NOW + timedelta(minutes=36)
    delete = harness.vault.delete
    failures = [CustodyError("custody unavailable")]

    def flaky_delete(*, organization_id: str, secret_ref: SecretRef) -> None:
        if failures:
            raise failures.pop()
        delete(organization_id=organization_id, secret_ref=secret_ref)

    harness.vault.delete = flaky_delete  # type: ignore[method-assign]
    assert harness.use() == f"{CANARY}-access-2"  # not reported as a failure
    row = harness.state_row()
    assert row["active_version"] == 2 and _owed(harness) == {old}
    assert old in _envelope_refs(harness)  # inaccessible, awaiting cleanup

    harness.now += timedelta(minutes=36)
    assert harness.use() == f"{CANARY}-access-3"
    assert old not in _envelope_refs(harness)
    assert _owed(harness) == set()
    assert len(_envelope_refs(harness)) == 2


def test_one_refresh_per_operation_and_repair_only_on_repeated_evidence() -> None:
    harness = Harness()
    everything = {f"{CANARY}-access-{n}" for n in range(1, 12)}

    # The proactive refresh spends the operation's single allowance.
    harness.now = NOW + timedelta(minutes=36)
    assert harness.use(reject=everything) is CredentialProblem.UNAVAILABLE
    assert len(harness.gateway.refreshes) == 1
    assert harness.state_row()["rejected_versions"] == 1
    assert harness.status() == "active"

    # An accepted read clears the evidence.
    assert harness.use() == f"{CANARY}-access-2"
    assert harness.state_row()["rejected_versions"] == 0

    # Separately issued tokens, each rejected, with nothing accepted between.
    for expected in (1, 2):
        assert harness.use(reject=everything) is CredentialProblem.UNAVAILABLE
        assert harness.state_row()["rejected_versions"] == expected
        assert harness.status() == "active"
    assert harness.use(reject=everything) is CredentialProblem.SUSPENDED
    assert len(harness.gateway.refreshes) == 4  # one per operation, never more
    assert harness.state_row()["suspended_reason"] == "tokens_rejected"
    assert harness.status() is ConnectionStatus.REPAIR_REQUIRED
    assert harness.use() is CredentialProblem.SUSPENDED
    assert len(harness.gateway.refreshes) == 4


def test_evidence_is_per_version_and_stale_observations_change_nothing() -> None:
    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    assert harness.use() == f"{CANARY}-access-2"
    v1 = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert v1 is not None and v1.active_version == 2
    older = v1.model_copy(update={"active_version": 1})
    newer = v1.model_copy(update={"active_version": 3})

    assert harness.states.note_rejected(v1) == 1
    assert harness.states.note_rejected(v1) == 1  # same version, counted once
    assert harness.states.note_rejected(older) == 1  # late observation of v1
    assert harness.states.note_rejected(newer) == 2
    # Accepting an OLDER version says nothing about the newer rejected one.
    harness.states.note_accepted(v1)
    assert harness.state_row()["rejected_versions"] == 2
    harness.states.note_accepted(newer)
    assert harness.state_row()["rejected_versions"] == 0
    # A version already counted is never counted again, even after a reset.
    assert harness.states.note_rejected(newer) == 0


def test_candidate_is_owed_until_promoted_and_a_loser_removes_only_its_own() -> None:
    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    active = str(harness.state_row()["active_secret_ref"])
    seen: list[set[str]] = []
    promote = harness.states.promote

    def observing_promote(*args: object, **kwargs: object) -> bool:
        seen.append(_owed(harness))  # the candidate is already durably owed
        with harness.engine.begin() as transaction:  # lease declared unknown
            transaction.execute(
                credential_state.update().values(
                    refresh_state="unknown", refresh_claim_id=None
                )
            )
        return promote(*args, **kwargs)  # type: ignore[arg-type]

    harness.states.promote = observing_promote  # type: ignore[method-assign]
    harness.use()
    assert len(seen) == 1 and len(seen[0]) == 1 and active not in seen[0]
    assert _owed(harness) == set()
    assert _envelope_refs(harness) == {harness.key_ref.handle, active}


def test_revocation_during_a_custody_outage_loses_nothing() -> None:
    harness = Harness()
    delete = harness.vault.delete

    def outage(*, organization_id: str, secret_ref: SecretRef) -> None:
        raise CustodyError("custody unavailable")

    harness.vault.delete = outage  # type: ignore[method-assign]
    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
    assert harness.use() is CredentialProblem.REVOKED  # refused immediately
    assert _owed(harness) == _envelope_refs(harness) != set()

    harness.vault.delete = delete  # type: ignore[method-assign]
    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
    assert _envelope_refs(harness) == set() and _owed(harness) == set()


def test_drain_never_deletes_the_live_pointer_or_key_of_an_unrevoked_connection() -> (
    None
):
    harness = Harness()
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    for handle in (state.active_secret_ref, state.key_secret_ref):
        harness.states.owe_cleanup(state, secret_ref=handle, reason="revoked", now=NOW)
        harness.states.owe_cleanup(state, secret_ref=handle, reason="revoked", now=NOW)
    harness.manager._drain(state)
    assert harness.use() == f"{CANARY}-access-1"
    assert len(_envelope_refs(harness)) == 2


def test_refused_grant_requires_repair_but_an_unprocessed_request_changes_nothing() -> (
    None
):
    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    harness.gateway.outcome = TokenFailure(kind="unavailable")
    assert harness.use() is CredentialProblem.UNAVAILABLE
    row = harness.state_row()
    assert (row["active_version"], row["refresh_state"]) == (1, "idle")
    assert row["suspended_at"] is None and harness.status() == "active"
    harness.gateway.outcome = None
    assert harness.use() == f"{CANARY}-access-3"  # immediately retryable

    harness.now += timedelta(minutes=36)
    harness.gateway.outcome = TokenFailure(kind="refused")
    assert harness.use() is CredentialProblem.SUSPENDED
    assert harness.state_row()["suspended_reason"] == "grant_refused"
    assert harness.status() is ConnectionStatus.REPAIR_REQUIRED


def test_reader_retries_once_when_its_version_was_promoted_away() -> None:
    harness = Harness()
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    harness.now = NOW + timedelta(minutes=36)
    assert harness.use() == f"{CANARY}-access-2"
    result, used = harness.manager._call(
        state, lambda token, _: token.get_secret_value()
    )
    # The caller is told which version the provider actually saw.
    assert (result, used.active_version) == (f"{CANARY}-access-2", 2)
    harness.vault.delete(
        organization_id=ORG,
        secret_ref=SecretRef(handle=str(harness.state_row()["active_secret_ref"])),
    )
    harness.now = NOW
    assert harness.use() is CredentialProblem.UNAVAILABLE


def test_revoke_destroys_tokens_and_key_keeps_a_tombstone_and_is_idempotent() -> None:
    harness = Harness()
    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
    assert _envelope_refs(harness) == set()
    assert harness.state_row()["revoked_at"] is not None
    assert harness.use() is CredentialProblem.REVOKED
    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
    harness.manager.revoke(organization_id=ORG, connection_id="con_never_existed")
    assert harness.gateway.refreshes == []
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    assert not harness.states.claim(state, claim_id="after-revoke", now=NOW)


def test_other_tenant_cannot_see_use_or_revoke_the_credential() -> None:
    harness = Harness()
    assert (
        harness.states.get(organization_id="org-other", connection_id=CONNECTION)
        is None
    )
    assert (
        harness.manager.with_access_token(
            organization_id="org-other",
            connection_id=CONNECTION,
            call=lambda token, _: token.get_secret_value(),
            rejected=lambda _: False,
        )
        is CredentialProblem.REVOKED
    )
    harness.manager.revoke(organization_id="org-other", connection_id=CONNECTION)
    assert harness.use() == f"{CANARY}-access-1"


def test_install_requires_a_refresh_token_and_cleans_up_on_failure() -> None:
    harness = Harness()
    with pytest.raises(ValueError, match="refresh token"):
        harness.manager.install(
            organization_id=ORG,
            connection_id="con_other",
            key_secret_ref=harness.key_ref,
            grant=TokenGrant(access_token=SecretStr("a"), expires_in=60),
            client_id=CLIENT_ID,
            issuer=ISSUER,
            environment=RevolutEnvironment.SANDBOX,
        )
    before = _envelope_refs(harness)
    with pytest.raises(IntegrityError):
        harness.manager.install(
            organization_id=ORG,
            connection_id=CONNECTION,
            key_secret_ref=harness.key_ref,
            grant=TokenGrant(
                access_token=SecretStr("a"),
                refresh_token=SecretStr("r"),
                expires_in=60,
            ),
            client_id=CLIENT_ID,
            issuer=ISSUER,
            environment=RevolutEnvironment.SANDBOX,
        )
    assert _envelope_refs(harness) == before


# ---------------------------------------------------------------------------
# Counterexamples from the independent review of PR 11 (findings R1-R3).
#
# Source: rodriveracom/org-zeroemployeeorg issue 722, review dated 2026-09-21
# against head 1686d0e5. Each asserts the desired invariant and FAILED at that
# head. The scheduling, failure injection and final assertions are the
# reviewer's. Differences from the reviewer's text, all mechanical except one:
#
# * they live in this module, with type annotations and formatting, because
#   ``tests`` is not a package and this repository's gate type-checks tests;
# * R1 only: the intermediate assertion read ``superseded_secret_ref``. That
#   single overwritable column WAS the defect and no longer exists, so the line
#   reads the durable obligations table instead. The final assertion, that the
#   old envelope does not survive a healthy revocation, is unchanged.
# ---------------------------------------------------------------------------


def test_repeated_cleanup_failure_must_not_orphan_superseded_credential() -> None:
    h = Harness()
    old = str(h.state_row()["active_secret_ref"])
    delete = h.vault.delete

    def fail_old(*, organization_id: str, secret_ref: SecretRef) -> None:
        if secret_ref.handle == old:
            raise CustodyError("synthetic cleanup outage")
        delete(organization_id=organization_id, secret_ref=secret_ref)

    h.vault.delete = fail_old  # type: ignore[method-assign]
    h.now = NOW + timedelta(minutes=36)
    h.use()  # v2 promoted; old v1 recorded for cleanup
    assert _owed(h) == {old}  # was: state_row()["superseded_secret_ref"] == old
    h.now += timedelta(minutes=36)
    h.use()  # v1 cleanup still fails; v3 must not lose the v1 obligation
    assert old in _owed(h)
    h.vault.delete = delete  # type: ignore[method-assign]  # outage has ended
    h.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
    assert old not in _envelope_refs(h), (
        "old token envelope survives healthy revocation"
    )
    assert _envelope_refs(h) == set() and _owed(h) == set()


def test_three_callers_rejecting_one_new_token_must_not_count_three_versions() -> None:
    h = Harness()
    before = h.states.get(organization_id=ORG, connection_id=CONNECTION)
    h.now = NOW + timedelta(minutes=36)
    rejected = {f"{CANARY}-access-{i}" for i in range(1, 10)}
    assert h.use(reject=rejected) == CredentialProblem.UNAVAILABLE
    assert len(h.gateway.refreshes) == 1
    real_get = h.states.get
    # These callers read v1 before the first caller refreshed. Their pending
    # manager calls now resume; subsequent reloads see the real committed v2.
    outcomes = []
    for _ in range(2):
        first = True

        def pending_read(
            *, organization_id: str, connection_id: str
        ) -> CredentialState | None:
            nonlocal first
            if first:
                first = False
                return before
            return real_get(
                organization_id=organization_id, connection_id=connection_id
            )

        h.states.get = pending_read  # type: ignore[method-assign]
        outcomes.append(h.use(reject=rejected))
        h.states.get = real_get  # type: ignore[method-assign]
    assert len(h.gateway.refreshes) == 1
    assert h.state_row()["rejected_versions"] == 1, (
        outcomes,
        h.state_row()["rejected_versions"],
    )


def test_suspend_must_not_overwrite_a_concurrent_revocation() -> None:
    h = Harness()
    h.gateway.outcome = TokenFailure(kind="refused")
    h.now = NOW + timedelta(minutes=36)
    get = h.connections.get
    injected = False

    def read_then_revoke(
        *, organization_id: str, connection_id: str
    ) -> ConnectionRecord | None:
        nonlocal injected
        value = get(organization_id=organization_id, connection_id=connection_id)
        if not injected:
            injected = True
            h.connections.get = get  # type: ignore[method-assign]
            h.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
            revoke_connection(
                h.connections,
                organization_id=ORG,
                connection_id=CONNECTION,
                revoked_at=h.now,
            )
        return value

    h.connections.get = read_then_revoke  # type: ignore[method-assign]
    assert h.use() is CredentialProblem.REVOKED  # the state that won is reported
    assert h.state_row()["revoked_at"] is not None
    final = h.connections.get(organization_id=ORG, connection_id=CONNECTION)
    assert final is not None and final.status == ConnectionStatus.REVOKED
    assert final.revoked_at is not None


# ---------------------------------------------------------------------------
# Counterexamples from the independent FOLLOW-UP review at 855805ae (R1b, R2b).
# Transplanted into this module as the reviewer allowed, with type annotations;
# scheduling and assertions are the reviewer's. Both FAILED at that head.
# ---------------------------------------------------------------------------


def test_older_drainer_must_not_delete_a_candidate_still_being_promoted() -> None:
    h = Harness()
    h.now = NOW + timedelta(minutes=36)
    h.use()  # v2 committed; an older worker can still be in post-promotion drain
    older = h.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert older is not None and older.active_version == 2
    owe = h.states.owe_cleanup

    def owe_then_resume_older_drainer(state: CredentialState, **kwargs: object) -> None:
        owe(state, **kwargs)  # type: ignore[arg-type]
        if kwargs["reason"] == "candidate":
            h.manager._drain(older)

    h.states.owe_cleanup = owe_then_resume_older_drainer  # type: ignore[method-assign]
    h.now += timedelta(minutes=36)
    h.use()  # v3 is owed, must survive the older drainer, then be promoted
    row = h.state_row()
    assert row["active_version"] == 3
    assert row["active_secret_ref"] in _envelope_refs(h), (
        "active pointer names a deleted envelope"
    )


def test_success_must_clear_a_rejection_recorded_while_the_call_was_in_flight() -> None:
    h = Harness()
    h.now = NOW + timedelta(minutes=36)
    h.use()
    state = h.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    assert state.active_version == 2 and state.rejected_versions == 0

    def accepted_after_other_rejection(
        token: SecretStr, environment: RevolutEnvironment
    ) -> str:
        # Another caller reports rejection of the same v2 before this success.
        assert h.states.note_rejected(state) == 1
        return "accepted"

    assert (
        h.manager.with_access_token(
            organization_id=ORG,
            connection_id=CONNECTION,
            call=accepted_after_other_rejection,
            rejected=lambda _: False,
        )
        == "accepted"
    )
    assert h.state_row()["rejected_versions"] == 0, (
        "successful read left stale rejection evidence"
    )


# ---------------------------------------------------------------------------
# Counterexample from the independent revision-4 review at 544be492 (R1c).
# Transplanted with type annotations; scheduling and assertions are the
# reviewer's. FAILED at that head.
# ---------------------------------------------------------------------------


def test_drain_snapshot_must_not_precede_the_candidate_it_classifies() -> None:
    h = Harness()
    h.now = NOW + timedelta(minutes=36)
    h.use()  # v2 active; an earlier successful worker may still be draining
    state = h.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    assert state.active_version == 2 and state.refresh_state == "idle"
    owed = h.states.cleanup_owed
    candidates: list[str] = []

    def start_new_attempt_between_snapshot_and_listing(
        *, organization_id: str, connection_id: str
    ) -> tuple[CleanupObligation, ...]:
        # _drain has already read the idle v2 snapshot. Another worker now
        # claims, sends, receives a new grant, stores it and records its
        # candidate.
        assert h.states.claim(state, claim_id="new-attempt", now=h.now)
        assert h.states.mark_sent(state, claim_id="new-attempt", now=h.now)
        candidate = h.vault.put(
            organization_id=ORG,
            connection_id=CONNECTION,
            provider="revolut_business",
            credential_kind="oauth-token",
            version=3,
            material=b"synthetic-new-grant",
        )
        candidates.append(candidate.handle)
        h.states.owe_cleanup(
            state,
            secret_ref=candidate.handle,
            reason=CANDIDATE,
            now=h.now,
            claim_id="new-attempt",
        )
        return owed(organization_id=organization_id, connection_id=connection_id)

    h.states.cleanup_owed = start_new_attempt_between_snapshot_and_listing  # type: ignore[method-assign]
    h.manager._drain(state)
    current = h.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert current is not None
    assert current.refresh_state == "sent"
    assert current.refresh_claim_id == "new-attempt"
    candidate = candidates[0]
    won = h.states.promote(
        state,
        claim_id="new-attempt",
        secret_ref=candidate,
        access_expires_at=h.now + timedelta(minutes=40),
        now=h.now,
    )
    assert candidate in _envelope_refs(h) and won, (
        "live candidate deleted and its valid promotion barred"
    )


def test_cleanup_wins_only_after_the_candidate_is_barred_from_promotion() -> None:
    """The other ordering: the owner is lost, so cleanup may take its candidate."""

    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    active = str(harness.state_row()["active_secret_ref"])
    promote = harness.states.promote
    outcomes: list[object] = []

    def lost_owner_then_late_promote(*args: object, **kwargs: object) -> bool:
        candidate = str(kwargs["secret_ref"])
        before = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
        assert before is not None
        # While the attempt is live, no drainer may touch its candidate.
        harness.manager._drain(before)
        outcomes.append(candidate in _envelope_refs(harness))
        # The owner is now presumed lost: its outcome is declared unknown.
        harness.now += timedelta(minutes=10)
        assert harness.states.mark_unknown(before, claim_id=None, now=harness.now)
        harness.manager._drain(before)  # bars the candidate, then deletes it
        outcomes.append(candidate in _envelope_refs(harness))
        # The owner wakes up and tries to promote what is already gone.
        won = promote(*args, **kwargs)  # type: ignore[arg-type]
        outcomes.append(won)
        return won

    harness.states.promote = lost_owner_then_late_promote  # type: ignore[method-assign]
    harness.use()
    assert outcomes == [True, False, False]
    row = harness.state_row()
    # The pointer never moved onto the deleted envelope.
    assert (row["active_version"], row["active_secret_ref"]) == (1, active)
    assert active in _envelope_refs(harness) and _owed(harness) == set()


def _sent_attempt(harness: Harness, claim: str = "attempt") -> CredentialState:
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    assert harness.states.claim(state, claim_id=claim, now=NOW)
    assert harness.states.mark_sent(state, claim_id=claim, now=NOW)
    return state


def _promote(harness: Harness, state: CredentialState, ref: str, claim: str) -> bool:
    return harness.states.promote(
        state,
        claim_id=claim,
        secret_ref=ref,
        access_expires_at=NOW + timedelta(minutes=40),
        now=NOW,
    )


def test_nobody_may_compete_for_a_candidate_while_its_attempt_is_live() -> None:
    harness = Harness()
    state = _sent_attempt(harness)
    harness.states.owe_cleanup(
        state, secret_ref="ref-a", reason=CANDIDATE, now=NOW, claim_id="attempt"
    )
    # Entitlement is judged against the candidate's own attempt, as it is now.
    for _ in range(3):
        assert not harness.states.abandon_candidate(
            organization_id=ORG, secret_ref="ref-a"
        )
    # A candidate never recorded, or owned by another attempt, cannot promote.
    assert not _promote(harness, state, "ref-never-owed", "attempt")
    assert not _promote(harness, state, "ref-a", "someone-else")
    # Promotion wins, and cleanup can no longer claim that envelope.
    assert _promote(harness, state, "ref-a", "attempt")
    assert not harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
    assert harness.state_row()["active_secret_ref"] == "ref-a"


@pytest.mark.parametrize("ending", ["unknown", "revoked", "suspended", "released"])
def test_cleanup_may_bar_a_candidate_only_once_its_attempt_has_ended(
    ending: str,
) -> None:
    harness = Harness()
    state = _sent_attempt(harness)
    harness.states.owe_cleanup(
        state, secret_ref="ref-a", reason=CANDIDATE, now=NOW, claim_id="attempt"
    )
    assert not harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
    if ending == "unknown":
        assert harness.states.mark_unknown(state, claim_id="attempt", now=NOW)
    elif ending == "revoked":
        harness.states.mark_revoked(
            organization_id=ORG, connection_id=CONNECTION, now=NOW
        )
    elif ending == "suspended":
        harness.states.suspend(state, reason=SuspensionReason.GRANT_REFUSED, now=NOW)
    else:
        harness.states.release(state, claim_id="attempt")

    assert harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
    assert not harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
    # Barred for good. Its owner cannot promote it, and nobody can register it
    # again: an abandoned reference never re-enters publication.
    assert not _promote(harness, state, "ref-a", "attempt")
    with pytest.raises(CandidateRefused):
        harness.states.owe_cleanup(
            state, secret_ref="ref-a", reason=CANDIDATE, now=NOW, claim_id="attempt"
        )
    assert not _promote(harness, state, "ref-a", "attempt")
    assert harness.state_row()["active_version"] == 1


def test_a_later_attempt_does_not_make_an_earlier_live_candidate_garbage() -> None:
    """A newer claim id on the row is not evidence that THIS attempt ended."""

    harness = Harness()
    state = _sent_attempt(harness, "first")
    harness.states.owe_cleanup(
        state, secret_ref="ref-first", reason=CANDIDATE, now=NOW, claim_id="first"
    )
    assert _promote(harness, state, "ref-first", "first")
    second = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert second is not None
    assert harness.states.claim(second, claim_id="second", now=NOW)
    assert harness.states.mark_sent(second, claim_id="second", now=NOW)
    harness.states.owe_cleanup(
        second, secret_ref="ref-second", reason=CANDIDATE, now=NOW, claim_id="second"
    )
    # A drainer holding the pre-"second" snapshot must leave ref-second alone.
    harness.manager._drain(state)
    assert "ref-second" in _owed(harness)
    assert _promote(harness, second, "ref-second", "second")


def test_failed_pointer_move_keeps_the_candidate_durably_recorded() -> None:
    harness = Harness()
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    assert harness.states.claim(state, claim_id="attempt", now=NOW)
    assert harness.states.mark_sent(state, claim_id="attempt", now=NOW)
    harness.states.owe_cleanup(
        state, secret_ref="ref-c", reason=CANDIDATE, now=NOW, claim_id="attempt"
    )
    harness.states.mark_revoked(organization_id=ORG, connection_id=CONNECTION, now=NOW)
    assert not harness.states.promote(
        state,
        claim_id="attempt",
        secret_ref="ref-c",
        access_expires_at=NOW,
        now=NOW,
    )
    # The candidate delete was rolled back with the refused pointer move.
    assert "ref-c" in _owed(harness)


def test_acceptance_landing_before_suspension_commits_cancels_it() -> None:
    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    everything = {f"{CANARY}-access-{n}" for n in range(1, 12)}
    for _ in range(2):
        assert harness.use(reject=everything) is CredentialProblem.UNAVAILABLE
    assert harness.state_row()["rejected_versions"] == 2
    suspend = harness.states.suspend

    def accepted_meanwhile(state: CredentialState, **kwargs: object) -> None:
        # Another caller's read is accepted between the count and the write.
        harness.states.note_accepted(state)
        suspend(state, **kwargs)  # type: ignore[arg-type]

    harness.states.suspend = accepted_meanwhile  # type: ignore[method-assign]
    assert harness.use(reject=everything) is CredentialProblem.UNAVAILABLE
    row = harness.state_row()
    assert (row["rejected_versions"], row["suspended_at"]) == (0, None)
    assert harness.status() == "active"


# ---------------------------------------------------------------------------
# Acceptance cases from the elders' custody design ruling (2026-09-21).
# ---------------------------------------------------------------------------


def _stray(harness: Harness, version: int = 9) -> str:
    """An envelope in custody that no pointer names and nothing recorded."""

    return harness.vault.put(
        organization_id=ORG,
        connection_id=CONNECTION,
        provider="revolut_business",
        credential_kind="oauth-token",
        version=version,
        material=b"synthetic-grant",
    ).handle


def test_writer_upgrades_a_reference_enumeration_saw_first_and_promotes_it() -> None:
    """Cleanup overlaps registration, ordering one: the scan gets there first."""

    harness = Harness()
    state = _sent_attempt(harness)
    candidate = _stray(harness, version=2)  # put() done, not yet registered

    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
    assert (report.examined, report.deleted, report.retained) == (3, 0, 3)
    owed = {
        item.secret_ref: item.reason
        for item in harness.states.cleanup_owed(
            organization_id=ORG, connection_id=CONNECTION
        )
    }
    assert owed == {candidate: UNRECORDED}
    assert candidate in _envelope_refs(harness)  # a live writer could own it

    # The rightful writer claims it, atomically verifying its entitlement.
    harness.states.owe_cleanup(
        state, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="attempt"
    )
    assert _promote(harness, state, candidate, "attempt")
    assert harness.state_row()["active_secret_ref"] == candidate
    assert candidate in _envelope_refs(harness)


def test_cleanup_that_wins_first_stops_the_writer_before_promotion() -> None:
    """Ordering two: the attempt ended, cleanup barred it, the writer is late."""

    harness = Harness()
    state = _sent_attempt(harness)
    candidate = _stray(harness, version=2)
    harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
    assert candidate in _envelope_refs(harness)

    assert harness.states.mark_unknown(state, claim_id="attempt", now=NOW)
    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
    assert report.deleted == 1 and candidate not in _envelope_refs(harness)

    with pytest.raises(CandidateRefused):
        harness.states.owe_cleanup(
            state, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="attempt"
        )
    assert not _promote(harness, state, candidate, "attempt")
    assert harness.state_row()["active_version"] == 1


@pytest.mark.parametrize(
    "stale", ["unknown", "other_claim", "older_version", "revoked", "never_sent"]
)
def test_a_stale_or_unknown_attempt_can_neither_register_nor_promote(
    stale: str,
) -> None:
    harness = Harness()
    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    assert harness.states.claim(state, claim_id="attempt", now=NOW)
    if stale != "never_sent":
        assert harness.states.mark_sent(state, claim_id="attempt", now=NOW)
    claim, seen = "attempt", state
    if stale == "unknown":
        assert harness.states.mark_unknown(state, claim_id="attempt", now=NOW)
    elif stale == "other_claim":
        claim = "someone-else"
    elif stale == "older_version":
        seen = state.model_copy(update={"active_version": 7})
    elif stale == "revoked":
        harness.states.mark_revoked(
            organization_id=ORG, connection_id=CONNECTION, now=NOW
        )
    candidate = _stray(harness, version=2)
    with pytest.raises(CandidateRefused):
        harness.states.owe_cleanup(
            seen, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id=claim
        )
    assert not _promote(harness, seen, candidate, claim)
    assert harness.state_row()["active_version"] == 1


def test_refused_registration_makes_the_manager_give_up_before_promoting() -> None:
    harness = Harness()
    harness.now = NOW + timedelta(minutes=36)
    refresh = harness.gateway.refresh
    promoted: list[object] = []
    promote = harness.states.promote

    def declared_unknown_meanwhile(**kwargs: object) -> TokenGrant | TokenFailure:
        grant = refresh(**kwargs)  # type: ignore[arg-type]
        current = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
        assert current is not None
        harness.now += timedelta(minutes=10)
        assert harness.states.mark_unknown(current, claim_id=None, now=harness.now)
        return grant

    def watched(*args: object, **kwargs: object) -> bool:
        promoted.append(kwargs["secret_ref"])
        return promote(*args, **kwargs)  # type: ignore[arg-type]

    harness.gateway.refresh = declared_unknown_meanwhile  # type: ignore[method-assign]
    harness.states.promote = watched  # type: ignore[method-assign]
    assert harness.use() is CredentialProblem.SUSPENDED
    # put() succeeded, registration was refused, promotion was never tried.
    assert promoted == []
    assert len(_envelope_refs(harness)) == 2 and _owed(harness) == set()
    assert harness.state_row()["active_version"] == 1


def test_enrollment_client_key_survives_reconciliation_without_any_state() -> None:
    """Missing credential state must not imply garbage."""

    harness = Harness()
    pending = "con_revolut_pending"
    key_ref = harness.vault.put(
        organization_id=ORG,
        connection_id=pending,
        provider="revolut_business",
        credential_kind="client-private-key",
        version=1,
        material=KEY,
    )
    # Before the connection row exists there is no scope, so nothing is listed.
    nothing = harness.manager.reconcile(organization_id=ORG, connection_id=pending)
    assert (nothing.examined, nothing.deleted) == (0, 0)

    harness.connections.create(
        ConnectionRecord.model_validate(
            {
                "connection_id": pending,
                "organization_id": ORG,
                "account_id": "member-one",
                "provider": "revolut_business",
                "connector_revision": "revolut-business-read@1",
                "external_subject": f"pending:{pending}",
                "external_display": "Revolut Business (pending)",
                "granted_scopes": [],
                "exposed_operations": ["revolut.business.accounts.list"],
                "secret_ref": {"handle": key_ref.handle},
                "status": "pending",
                "created_at": NOW,
                "updated_at": NOW,
            }
        )
    )
    # The first token envelope is written before its credential state row.
    token_ref = harness.vault.put(
        organization_id=ORG,
        connection_id=pending,
        provider="revolut_business",
        credential_kind="oauth-token",
        version=1,
        material=b"synthetic-first-grant",
    )
    for _ in range(2):
        report = harness.manager.reconcile(organization_id=ORG, connection_id=pending)
        assert (report.examined, report.deleted, report.retained) == (2, 0, 2)
    assert {key_ref.handle, token_ref.handle} <= _envelope_refs(harness)
    assert _owed(harness) == set()  # nothing was even recorded against it


def test_a_late_write_after_revocation_is_found_by_a_later_pass() -> None:
    harness = Harness()
    revoke_connection(
        harness.connections,
        organization_id=ORG,
        connection_id=CONNECTION,
        revoked_at=NOW,
    )
    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
    assert _envelope_refs(harness) == set()

    # A writer that got its grant before the tombstone stores it afterwards,
    # then dies before recording or discarding it.
    late = _stray(harness, version=2)
    assert late in _envelope_refs(harness)  # the earlier pass could not see it

    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
    assert (report.examined, report.deleted, report.retained) == (1, 1, 0)
    assert _envelope_refs(harness) == set() and _owed(harness) == set()
    assert "no remaining eligible references" in report.summary()
    assert "A later pass may find" in report.summary()
    assert "complete" not in report.summary().lower()


def test_reconciliation_never_crosses_tenants_or_connections() -> None:
    harness = Harness()
    before = _envelope_refs(harness)
    for organization, connection in (
        ("org-other", CONNECTION),
        (ORG, "con_someone_elses"),
    ):
        report = harness.manager.reconcile(
            organization_id=organization, connection_id=connection
        )
        assert (report.examined, report.deleted) == (0, 0)
    assert _envelope_refs(harness) == before and _owed(harness) == set()


def test_active_connection_keeps_its_pointer_and_key_and_loses_only_strays() -> None:
    harness = Harness()
    stray = _stray(harness)
    live = _envelope_refs(harness) - {stray}
    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
    # Idle: no writer is entitled to it, so the locked check lets it go.
    assert (report.examined, report.deleted, report.retained) == (3, 1, 2)
    assert _envelope_refs(harness) == live
    assert harness.use() == f"{CANARY}-access-1"


def _decode(segment: str) -> dict[str, object]:
    padded = segment + "=" * (-len(segment) % 4)
    decoded: dict[str, object] = json.loads(base64.urlsafe_b64decode(padded))
    return decoded


def test_certificate_and_assertion_verify_against_each_other() -> None:
    certificate = x509.load_pem_x509_certificate(
        public_certificate(KEY, common_name=ISSUER, now=NOW).encode()
    )
    assert certificate.subject == certificate.issuer
    assert certificate.not_valid_after_utc > NOW + timedelta(days=365)
    assertion = client_assertion(KEY, client_id=CLIENT_ID, issuer=ISSUER, now=NOW)
    header, claims, signature = assertion.split(".")
    assert _decode(header) == {"alg": "RS256", "typ": "JWT"}
    assert _decode(claims) == {
        "iss": ISSUER,
        "sub": CLIENT_ID,
        "aud": "https://revolut.com",
        "exp": int((NOW + timedelta(seconds=120)).timestamp()),
    }
    public_key = certificate.public_key()
    assert isinstance(public_key, rsa.RSAPublicKey)
    public_key.verify(
        base64.urlsafe_b64decode(signature + "=" * (-len(signature) % 4)),
        f"{header}.{claims}".encode(),
        padding.PKCS1v15(),
        hashes.SHA256(),
    )
    assert b"PRIVATE" not in certificate.public_bytes(serialization.Encoding.PEM)
    with pytest.raises(ValueError):
        client_assertion(b"not a key", client_id=CLIENT_ID, issuer=ISSUER, now=NOW)


def test_http_gateway_uses_fixed_origins_and_reports_failures_as_values() -> None:
    seen: list[httpx.Request] = []
    responses: list[httpx.Response] = []

    def handler(request: httpx.Request) -> httpx.Response:
        seen.append(request)
        return responses.pop(0)

    gateway = HttpRevolutTokenGateway(transport=httpx.MockTransport(handler))

    def refresh(
        target: HttpRevolutTokenGateway, environment: RevolutEnvironment
    ) -> TokenGrant | TokenFailure:
        return target.refresh(
            environment=environment,
            client_id=CLIENT_ID,
            issuer=ISSUER,
            private_key_pem=KEY,
            refresh_token=SecretStr("refresh"),
            now=NOW,
        )

    responses.append(
        httpx.Response(
            200,
            json={
                "access_token": CANARY,
                "refresh_token": "refresh",
                "expires_in": 2399,
                "token_type": "bearer",
            },
        )
    )
    grant = gateway.exchange(
        environment=RevolutEnvironment.SANDBOX,
        client_id=CLIENT_ID,
        issuer=ISSUER,
        private_key_pem=KEY,
        code=SecretStr("auth-code"),
        now=NOW,
    )
    assert isinstance(grant, TokenGrant) and grant.expires_in == 2399
    assert CANARY not in repr(grant)
    assert str(seen[0].url) == "https://sandbox-b2b.revolut.com/api/1.0/auth/token"
    form = parse_qs(seen[0].content.decode())
    assert form["grant_type"] == ["authorization_code"] and form["code"] == [
        "auth-code"
    ]
    assert form["client_assertion_type"] == [
        "urn:ietf:params:oauth:client-assertion-type:jwt-bearer"
    ]
    assert form["client_assertion"][0].count(".") == 2 and "code_verifier" not in form

    def refuse_to_read() -> Iterator[bytes]:
        raise AssertionError("a refusal body was read")
        yield b""

    def endless() -> Iterator[bytes]:
        while True:
            yield b" " * 4096

    def unreachable(request: httpx.Request) -> httpx.Response:
        raise httpx.ConnectError("refused", request=request)

    for response, kind in (
        (httpx.Response(400, content=refuse_to_read()), "refused"),
        (httpx.Response(401, json={"error": "invalid_grant"}), "refused"),
        (httpx.Response(503), "unknown"),
        (
            httpx.Response(302, headers={"Location": "https://evil.invalid"}),
            "unavailable",
        ),
        (httpx.Response(200, content=b"not json"), "unknown"),
        (httpx.Response(200, content=endless()), "unknown"),
    ):
        responses.append(response)
        outcome = refresh(gateway, RevolutEnvironment.PRODUCTION)
        assert isinstance(outcome, TokenFailure) and outcome.kind == kind
    assert str(seen[-1].url) == "https://b2b.revolut.com/api/1.0/auth/token"
    assert parse_qs(seen[-1].content.decode())["grant_type"] == ["refresh_token"]
    gateway.close()

    def answer_lost(request: httpx.Request) -> httpx.Response:
        raise httpx.ReadTimeout("no answer", request=request)

    # The request left; whether the provider refreshed cannot be established.
    lost = HttpRevolutTokenGateway(transport=httpx.MockTransport(answer_lost))
    assert refresh(lost, RevolutEnvironment.SANDBOX) == TokenFailure(kind="unknown")

    ticks = iter([0.0, 31.0])
    slow = HttpRevolutTokenGateway(
        transport=httpx.MockTransport(
            lambda request: httpx.Response(200, content=b'{"access_token":')
        ),
        monotonic=lambda: next(ticks),
    )
    assert refresh(slow, RevolutEnvironment.SANDBOX) == TokenFailure(kind="unknown")

    offline = HttpRevolutTokenGateway(transport=httpx.MockTransport(unreachable))
    assert refresh(offline, RevolutEnvironment.SANDBOX) == TokenFailure(
        kind="unavailable"
    )


def test_migrations_are_broker_only_tenant_scoped_and_hold_no_credential() -> None:
    migrations = Path(__file__).resolve().parents[1] / "supabase/migrations"
    created = (
        migrations / "20260920190000_connection_credential_state.sql"
    ).read_text()
    altered = (migrations / "20260920203000_credential_refresh_states.sql").read_text()
    suspension = (migrations / "20260921020000_credential_suspension.sql").read_text()
    cleanup = (
        migrations / "20260921033000_credential_cleanup_obligations.sql"
    ).read_text()
    assert "enable row level security" in created
    assert "service_role, zeoconnect_web" in created
    assert "to zeoconnect_broker" in created
    assert created.count("current_setting('zeoconnect.organization_id', true)") == 2
    declared = {
        line.split()[0]
        for line in created.split("(", 1)[1].split("primary key")[0].splitlines()
        if line.strip() and not line.strip().startswith("--")
    } | {
        line.split()[2]
        for line in altered.splitlines()
        if line.strip().startswith("add column")
    }
    declared -= {"recovery_used", "auth_failed_at"}
    assert "drop column recovery_used" in suspension
    assert "rename column auth_failed_at to suspended_at" in suspension
    declared |= {"suspended_at", "suspended_reason"}
    assert "drop column superseded_secret_ref" in cleanup
    declared -= {"superseded_secret_ref"}
    declared |= {"last_rejected_version"}
    # The obligations table is broker-only, tenant-scoped and holds references.
    assert "create table public.credential_cleanup" in cleanup
    assert "service_role, zeoconnect_web" in cleanup
    assert cleanup.count("current_setting('zeoconnect.organization_id', true)") == 2
    # Nothing may be rewritten except the candidate-to-abandoned transition.
    assert "update" not in cleanup.split("grant select", 1)[1].split(";", 1)[0]
    assert "grant update (reason, claim_id) on public.credential_cleanup" in cleanup
    assert {column.name for column in credential_cleanup.columns} == {
        "organization_id",
        "connection_id",
        "secret_ref",
        "reason",
        "claim_id",
        "created_at",
    }
    for reason in (CANDIDATE, UNRECORDED, ABANDONED, "superseded", "revoked"):
        assert f"'{reason}'" in cleanup
    # Outstanding single-slot obligations are carried over before the drop.
    assert cleanup.index("insert into public.credential_cleanup") < cleanup.index(
        "drop column superseded_secret_ref"
    )
    assert "where superseded_secret_ref is not null" in cleanup
    assert declared == {column.name for column in credential_state.columns}
    for reason in SuspensionReason:
        assert f"'{reason.value}'" in suspension
    assert "grant" not in suspension.lower().replace("grant_refused", "")
    assert not {name for name in declared if "token" in name or "private" in name}
    for state in RefreshState:
        assert f"'{state.value}'" in altered
    assert "grant" not in altered.lower()  # no privilege is widened
```

## `tests/test_custody.py`

sha256 `494436a52a11c7867db636abf7f8125c9f7e2d4cabd2835c30d31e635743c578` · 492 lines

```python
"""Behavioral and must-NOT proofs for envelope custody."""

from __future__ import annotations

import hashlib
import uuid
from collections.abc import Iterator
from datetime import UTC, datetime, timedelta
from types import SimpleNamespace

import pytest
from sqlalchemy import create_engine
from sqlalchemy.pool import StaticPool

from app.connections import metadata
from app.custody import (
    CloudKmsKeyWrapper,
    CredentialEnvelope,
    CredentialVault,
    CustodyScope,
    InMemoryCredentialEnvelopeRepository,
    SqlCredentialEnvelopeRepository,
)
from app.custody.envelope import CustodyError, CustodyKeyMissing

CANARY = b"CANARY-ZEOCONNECT-CREDENTIAL-DO-NOT-LEAK"


class TestKeyWrapper:
    key_version = "projects/test/locations/europe/keyRings/test/cryptoKeys/test/1"

    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
        return bytes(
            left ^ right
            for left, right in zip(data_key, _mask(associated_data), strict=True)
        )

    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
        return bytes(
            left ^ right
            for left, right in zip(
                wrapped_data_key, _mask(associated_data), strict=True
            )
        )

    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
        del wrapped_data_key, associated_data


def _mask(associated_data: bytes) -> bytes:
    return hashlib.sha256(associated_data).digest()


def _vault() -> tuple[CredentialVault, InMemoryCredentialEnvelopeRepository]:
    repository = InMemoryCredentialEnvelopeRepository()
    vault = CredentialVault(
        repository=repository,
        key_wrapper=TestKeyWrapper(),
        uuid_factory=lambda: uuid.UUID("12345678-1234-4234-9234-123456789abc"),
    )
    return vault, repository


def test_put_persists_only_ciphertext_and_returns_opaque_ref() -> None:
    vault, repository = _vault()
    secret_ref = vault.put(
        organization_id="org-a",
        connection_id="connection-google",
        provider="google",
        credential_kind="oauth-refresh",
        version=1,
        material=CANARY,
    )

    envelope = repository.get_envelope(
        organization_id="org-a", secret_ref=secret_ref.handle
    )
    assert envelope is not None
    assert CANARY not in envelope.model_dump_json().encode()
    assert CANARY not in repr(vault).encode()
    assert secret_ref.handle == "zeoconnect:v1:12345678-1234-4234-9234-123456789abc"


def test_dispatch_resolves_only_inside_callback_and_delete_revokes() -> None:
    vault, _repository = _vault()
    secret_ref = vault.put(
        organization_id="org-a",
        connection_id="connection-bluesky",
        provider="bluesky",
        credential_kind="app-password",
        version=1,
        material=CANARY,
    )
    observed: list[bytes] = []

    def provider_call(material: bytes) -> str:
        observed.append(material)
        return "provider-ok"

    result = vault.dispatch(
        organization_id="org-a",
        secret_ref=secret_ref,
        provider_call=provider_call,
    )

    assert result == "provider-ok"
    assert observed == [CANARY]
    vault.delete(organization_id="org-a", secret_ref=secret_ref)
    with pytest.raises(CustodyError, match="unavailable"):
        vault.dispatch(
            organization_id="org-a",
            secret_ref=secret_ref,
            provider_call=lambda _material: "must-not-run",
        )
    vault.delete(organization_id="org-a", secret_ref=secret_ref)


def test_cross_tenant_dispatch_refuses_without_existence_disclosure() -> None:
    vault, _repository = _vault()
    secret_ref = vault.put(
        organization_id="org-a",
        connection_id="connection-google",
        provider="google",
        credential_kind="oauth-refresh",
        version=1,
        material=CANARY,
    )
    with pytest.raises(CustodyError, match="unavailable") as error:
        vault.dispatch(
            organization_id="org-b",
            secret_ref=secret_ref,
            provider_call=lambda _material: "must-not-run",
        )
    assert CANARY.decode() not in str(error.value)


def test_authenticated_binding_tamper_fails_before_provider() -> None:
    vault, repository = _vault()
    secret_ref = vault.put(
        organization_id="org-a",
        connection_id="connection-google",
        provider="google",
        credential_kind="oauth-refresh",
        version=1,
        material=CANARY,
    )
    original = repository.get_envelope(
        organization_id="org-a", secret_ref=secret_ref.handle
    )
    assert original is not None
    repository._records[("org-a", secret_ref.handle)] = original.model_copy(
        update={"connection_id": "connection-attacker"}
    )
    called = False

    def provider(_material: bytes) -> str:
        nonlocal called
        called = True
        return "unsafe"

    with pytest.raises(CustodyError, match="binding"):
        vault.dispatch(
            organization_id="org-a", secret_ref=secret_ref, provider_call=provider
        )
    assert not called


def test_kms_adapter_passes_aad_and_sanitizes_failures() -> None:
    requests: list[dict[str, object]] = []

    class Client:
        def encrypt(self, *, request: dict[str, object]) -> SimpleNamespace:
            requests.append(request)
            return SimpleNamespace(ciphertext=b"wrapped")

        def decrypt(self, *, request: dict[str, object]) -> SimpleNamespace:
            requests.append(request)
            return SimpleNamespace(plaintext=b"data-key")

    wrapper = CloudKmsKeyWrapper(client=Client(), key_version="kms-version")
    assert wrapper.wrap(b"data-key", associated_data=b"aad") == b"wrapped"
    assert wrapper.unwrap(b"wrapped", associated_data=b"aad") == b"data-key"
    wrapper.revoke(b"wrapped", associated_data=b"aad")
    assert requests[0]["additional_authenticated_data"] == b"aad"

    class BrokenClient:
        def encrypt(self, *, request: dict[str, object]) -> SimpleNamespace:
            del request
            raise RuntimeError(CANARY.decode())

        def decrypt(self, *, request: dict[str, object]) -> SimpleNamespace:
            del request
            raise RuntimeError(CANARY.decode())

    broken = CloudKmsKeyWrapper(client=BrokenClient(), key_version="kms-version")
    with pytest.raises(CustodyError, match="failed safely") as error:
        broken.wrap(b"data-key", associated_data=b"aad")
    assert CANARY.decode() not in str(error.value)


def test_no_general_purpose_reveal_method_exists() -> None:
    forbidden = {"get", "read", "resolve", "reveal", "decrypt", "export"}
    public = {name for name in dir(CredentialVault) if not name.startswith("_")}
    assert forbidden.isdisjoint(public)
    assert set(CredentialEnvelope.model_fields).isdisjoint(
        {"token", "password", "secret", "plaintext", "data_key"}
    )


@pytest.fixture
def sql_repository() -> Iterator[SqlCredentialEnvelopeRepository]:
    engine = create_engine(
        "sqlite+pysqlite:///:memory:",
        connect_args={"check_same_thread": False},
        poolclass=StaticPool,
    )
    metadata.create_all(engine)
    yield SqlCredentialEnvelopeRepository(engine)
    engine.dispose()


def test_sql_envelope_survives_restart_and_contains_no_plaintext_column(
    sql_repository: SqlCredentialEnvelopeRepository,
) -> None:
    vault = CredentialVault(
        repository=sql_repository,
        key_wrapper=TestKeyWrapper(),
        uuid_factory=lambda: uuid.UUID("32345678-1234-4234-9234-123456789abc"),
    )
    secret_ref = vault.put(
        organization_id="org-a",
        connection_id="connection-google",
        provider="google",
        credential_kind="oauth-credential",
        version=1,
        material=CANARY,
    )

    restarted = CredentialVault(
        repository=sql_repository,
        key_wrapper=TestKeyWrapper(),
    )
    assert restarted.dispatch(
        organization_id="org-a",
        secret_ref=secret_ref,
        provider_call=lambda material: material == CANARY,
    )
    envelope = sql_repository.get_envelope(
        organization_id="org-a", secret_ref=secret_ref.handle
    )
    assert envelope is not None
    assert CANARY not in envelope.model_dump_json().encode()
    assert set(CredentialEnvelope.model_fields).isdisjoint(
        {"plaintext", "material", "data_key"}
    )
    assert (
        sql_repository.get_envelope(
            organization_id="org-attacker", secret_ref=secret_ref.handle
        )
        is None
    )


class StatefulKeyWrapper:
    """Models the per-key state of the Supabase wrapper's revoke contract."""

    key_version = "kms-stateful-test"

    def __init__(self) -> None:
        self.live: dict[bytes, bytes] = {}
        self.revoked: dict[bytes, bytes] = {}
        self.revocations = 0
        self._keys: dict[bytes, bytes] = {}

    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
        reference = uuid.uuid4().bytes
        self.live[reference] = associated_data
        self._keys[reference] = data_key
        return reference

    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
        if self.live.get(wrapped_data_key) != associated_data:
            raise CustodyError("custody key is unavailable")
        return self._keys[wrapped_data_key]

    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
        known = {**self.live, **self.revoked}
        if wrapped_data_key not in known:
            raise CustodyKeyMissing("custody key reference is missing")
        if known[wrapped_data_key] != associated_data:
            raise CustodyError("custody key is unavailable")
        if wrapped_data_key in self.live:
            self.revoked[wrapped_data_key] = self.live.pop(wrapped_data_key)
            self.revocations += 1


def _stateful_vault() -> tuple[
    CredentialVault, InMemoryCredentialEnvelopeRepository, StatefulKeyWrapper
]:
    repository = InMemoryCredentialEnvelopeRepository()
    wrapper = StatefulKeyWrapper()
    return (
        CredentialVault(repository=repository, key_wrapper=wrapper),
        repository,
        wrapper,
    )


def test_retried_delete_completes_after_an_earlier_successful_revoke() -> None:
    vault, repository, wrapper = _stateful_vault()
    secret_ref = vault.put(
        organization_id="org-a",
        connection_id="con_a",
        provider="provider",
        credential_kind="credential",
        version=1,
        material=b"credential",
    )
    delete_envelope = repository.delete_envelope
    failures = [RuntimeError("process stopped after the key was revoked")]

    def stop_once(*, organization_id: str, secret_ref: str) -> None:
        if failures:
            raise failures.pop()
        delete_envelope(organization_id=organization_id, secret_ref=secret_ref)

    repository.delete_envelope = stop_once  # type: ignore[method-assign]
    with pytest.raises(RuntimeError):
        vault.delete(organization_id="org-a", secret_ref=secret_ref)
    # The key is gone and the ciphertext row is still there.
    assert wrapper.revocations == 1 and len(repository._records) == 1

    vault.delete(organization_id="org-a", secret_ref=secret_ref)
    assert repository._records == {}
    assert wrapper.revocations == 1  # the effect was not repeated
    vault.delete(organization_id="org-a", secret_ref=secret_ref)  # and again


def test_delete_refuses_a_wrong_binding_or_a_missing_key_and_keeps_the_envelope() -> (
    None
):
    vault, repository, wrapper = _stateful_vault()
    secret_ref = vault.put(
        organization_id="org-a",
        connection_id="con_a",
        provider="provider",
        credential_kind="credential",
        version=1,
        material=b"credential",
    )
    # Another tenant cannot see the envelope, so nothing is revoked for it.
    vault.delete(organization_id="org-b", secret_ref=secret_ref)
    assert wrapper.revocations == 0 and len(repository._records) == 1

    (reference,) = wrapper.live
    binding = wrapper.live[reference]
    wrapper.live[reference] = b"another-binding"
    with pytest.raises(CustodyError, match="unavailable"):
        vault.delete(organization_id="org-a", secret_ref=secret_ref)
    assert len(repository._records) == 1

    # A reference that was never there is not evidence the key was destroyed.
    del wrapper.live[reference]
    with pytest.raises(CustodyKeyMissing):
        vault.delete(organization_id="org-a", secret_ref=secret_ref)
    assert len(repository._records) == 1
    wrapper.revoked[reference] = binding
    vault.delete(organization_id="org-a", secret_ref=secret_ref)
    assert repository._records == {}


START = datetime(2026, 9, 21, tzinfo=UTC)


class _Loaded:
    """Stands in for a connection row already loaded under its tenant."""

    def __init__(self, organization_id: str, connection_id: str) -> None:
        self.organization_id = organization_id
        self.connection_id = connection_id


def _populated(
    repository: InMemoryCredentialEnvelopeRepository | SqlCredentialEnvelopeRepository,
) -> CredentialVault:
    ticks = iter(range(1000))
    vault = CredentialVault(
        repository=repository,
        key_wrapper=TestKeyWrapper(),
        clock=lambda: (
            datetime(2026, 9, 21, tzinfo=UTC) + timedelta(seconds=next(ticks))
        ),
    )
    for organization, connection, count in (
        ("org-a", "con_one", 5),
        ("org-a", "con_two", 2),
        ("org-b", "con_one", 3),
    ):
        for version in range(1, count + 1):
            vault.put(
                organization_id=organization,
                connection_id=connection,
                provider="provider",
                credential_kind="oauth-token",
                version=version,
                material=CANARY,
            )
    return vault


@pytest.mark.parametrize("durable", [False, True])
def test_enumeration_is_scoped_bounded_paginated_and_metadata_only(
    durable: bool, sql_repository: SqlCredentialEnvelopeRepository
) -> None:
    repository = sql_repository if durable else InMemoryCredentialEnvelopeRepository()
    vault = _populated(repository)
    scope = CustodyScope.for_connection(_Loaded("org-a", "con_one"))

    seen: list[int] = []
    continuation: str | None = None
    pages = 0
    while True:
        page = vault.list_references(scope, after=continuation, limit=2)
        pages += 1
        assert len(page.references) <= 2
        seen += [reference.version for reference in page.references]
        for reference in page.references:
            # References and lifecycle metadata only: nothing that opens a key.
            assert set(reference.model_dump()) == {
                "secret_ref",
                "credential_kind",
                "version",
                "created_at",
            }
            assert CANARY.decode() not in reference.model_dump_json()
        continuation = page.continuation
        if continuation is None:
            break
    # Only this tenant's, only this connection's, in order, none twice.
    assert (seen, pages) == ([1, 2, 3, 4, 5], 3)

    for limit in (0, 101, -1):
        with pytest.raises(CustodyError, match="out of bounds"):
            vault.list_references(scope, limit=limit)
    empty = vault.list_references(
        CustodyScope.for_connection(_Loaded("org-a", "con_none"))
    )
    assert empty.references == () and empty.continuation is None


def test_scope_needs_a_loaded_connection_and_tokens_do_not_travel() -> None:
    vault = _populated(InMemoryCredentialEnvelopeRepository())
    # Naming an organization and a connection is not authorization.
    with pytest.raises(CustodyError, match="derived from a loaded connection"):
        CustodyScope(organization_id="org-a", connection_id="con_one", _mint=object())
    with pytest.raises(TypeError):
        CustodyScope("org-a", "con_one")  # type: ignore[call-arg]

    one = CustodyScope.for_connection(_Loaded("org-a", "con_one"))
    token = vault.list_references(one, limit=2).continuation
    assert token is not None
    for other in (("org-a", "con_two"), ("org-b", "con_one")):
        with pytest.raises(CustodyError, match="not valid here"):
            vault.list_references(
                CustodyScope.for_connection(_Loaded(*other)), after=token
            )
    for forged in ("", "not-base64!", token[:-4] + "AAAA"):
        with pytest.raises(CustodyError, match="not valid here"):
            vault.list_references(one, after=forged)


def test_enumeration_is_a_traversal_not_a_snapshot() -> None:
    repository = InMemoryCredentialEnvelopeRepository()
    vault = _populated(repository)
    scope = CustodyScope.for_connection(_Loaded("org-a", "con_two"))
    first = vault.list_references(scope, limit=1)
    assert first.continuation is not None
    # A writer lands a new envelope while the traversal is under way.
    vault.put(
        organization_id="org-a",
        connection_id="con_two",
        provider="provider",
        credential_kind="oauth-token",
        version=3,
        material=CANARY,
    )
    rest = vault.list_references(scope, after=first.continuation)
    # Seen here only because it sorts later; a traversal that had already
    # finished would not have seen it. Finding late writes needs another pass.
    assert [reference.version for reference in rest.references] == [2, 3]
    again = vault.list_references(scope)
    assert [reference.version for reference in again.references] == [1, 2, 3]
```

## `tests/test_supabase_custody.py`

sha256 `d834eaba202e0ffdb7eefc2134070bc36fb9f2bb15f355d90ea365380e91e9d7` · 199 lines

```python
"""Supabase custody uses Vault for per-envelope DEKs, never provider material."""

from __future__ import annotations

import base64
import uuid
from pathlib import Path
from typing import cast
from unittest.mock import MagicMock

import pytest
from sqlalchemy import Engine

from app.custody import (
    CredentialVault,
    InMemoryCredentialEnvelopeRepository,
    SupabaseVaultKeyWrapper,
)
from app.custody.envelope import CustodyError, CustodyKeyMissing

CANARY = b"CANARY-PROVIDER-CREDENTIAL-MUST-NOT-ENTER-VAULT"
DEK = b"d" * 32
DEK_REF = uuid.UUID("aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa")


class ScalarResult:
    def __init__(self, value: object) -> None:
        self.value = value

    def scalar_one(self) -> object:
        return self.value

    def scalar_one_or_none(self) -> object:
        return self.value


def _wrapper(result: object) -> tuple[SupabaseVaultKeyWrapper, MagicMock]:
    engine = MagicMock(spec=Engine)
    transaction = engine.begin.return_value.__enter__.return_value
    transaction.execute.return_value = ScalarResult(result)
    return SupabaseVaultKeyWrapper(broker_engine=cast(Engine, engine)), transaction


def test_wrap_stores_only_a_32_byte_dek_and_binding() -> None:
    wrapper, transaction = _wrapper(DEK_REF)

    reference = wrapper.wrap(DEK, associated_data=b'{"organization_id":"org-a"}')

    assert reference == DEK_REF.bytes
    statement, parameters = transaction.execute.call_args.args
    assert "private.zeoconnect_store_dek" in str(statement)
    assert base64.b64decode(parameters["data_key"]) == DEK
    assert CANARY not in repr(transaction.execute.call_args).encode()


def test_unwrap_and_revoke_use_only_the_opaque_dek_reference() -> None:
    wrapper, transaction = _wrapper(DEK)
    binding = b'{"organization_id":"org-a"}'

    assert wrapper.unwrap(DEK_REF.bytes, associated_data=binding) == DEK
    statement, parameters = transaction.execute.call_args.args
    assert "private.zeoconnect_unwrap_dek" in str(statement)
    assert parameters["reference"] == str(DEK_REF)
    assert base64.b64decode(parameters["binding"]) == binding

    transaction.execute.return_value = ScalarResult("revoked")
    wrapper.revoke(DEK_REF.bytes, associated_data=binding)
    assert "private.zeoconnect_revoke_dek_outcome" in str(
        transaction.execute.call_args.args[0]
    )


def test_provider_credential_is_encrypted_before_supabase_wrap() -> None:
    wrapper, transaction = _wrapper(DEK_REF)
    vault = CredentialVault(
        repository=InMemoryCredentialEnvelopeRepository(),
        key_wrapper=wrapper,
        uuid_factory=lambda: uuid.UUID("bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb"),
    )

    vault.put(
        organization_id="org-a",
        connection_id="con-a",
        provider="google",
        credential_kind="oauth",
        version=1,
        material=CANARY,
    )

    assert CANARY not in repr(transaction.execute.call_args_list).encode()


def test_invalid_reference_and_sql_failures_are_sanitized() -> None:
    wrapper, transaction = _wrapper(None)
    transaction.execute.side_effect = RuntimeError(CANARY.decode())

    with pytest.raises(CustodyError, match="failed safely") as error:
        wrapper.wrap(DEK, associated_data=b"binding")
    assert error.value.__cause__ is None
    assert CANARY.decode() not in str(error.value)

    with pytest.raises(CustodyError, match="key is invalid"):
        wrapper.wrap(b"short", associated_data=b"binding")

    with pytest.raises(CustodyError, match="reference is invalid"):
        wrapper.unwrap(b"short", associated_data=b"binding")


def test_unwrap_refuses_missing_or_malformed_dek() -> None:
    wrapper, _transaction = _wrapper(None)
    with pytest.raises(CustodyError, match="unavailable"):
        wrapper.unwrap(DEK_REF.bytes, associated_data=b"binding")

    wrapper, _transaction = _wrapper(b"too-short")
    with pytest.raises(CustodyError, match="unavailable"):
        wrapper.unwrap(DEK_REF.bytes, associated_data=b"binding")


def test_unwrap_and_revoke_sql_failures_are_sanitized() -> None:
    wrapper, transaction = _wrapper(None)
    transaction.execute.side_effect = RuntimeError(CANARY.decode())
    with pytest.raises(CustodyError, match="unwrap failed safely") as unwrap_error:
        wrapper.unwrap(DEK_REF.bytes, associated_data=b"binding")
    assert CANARY.decode() not in str(unwrap_error.value)

    with pytest.raises(CustodyError, match="revocation failed safely") as revoke_error:
        wrapper.revoke(DEK_REF.bytes, associated_data=b"binding")
    assert CANARY.decode() not in str(revoke_error.value)


@pytest.mark.parametrize("outcome", ["revoked", "already_revoked"])
def test_revoke_is_idempotent_for_a_correctly_bound_key(outcome: str) -> None:
    wrapper, transaction = _wrapper(outcome)
    wrapper.revoke(DEK_REF.bytes, associated_data=b"binding")
    statement = str(transaction.execute.call_args.args[0])
    assert "private.zeoconnect_revoke_dek_outcome" in statement


@pytest.mark.parametrize(
    ("outcome", "error", "message"),
    [
        ("not_found", CustodyKeyMissing, "missing"),
        ("binding_mismatch", CustodyError, "unavailable"),
        ("something_new", CustodyError, "unavailable"),
        (False, CustodyError, "unavailable"),
        (None, CustodyError, "unavailable"),
    ],
)
def test_revoke_refuses_everything_that_is_not_evidence_the_key_is_gone(
    outcome: object, error: type[CustodyError], message: str
) -> None:
    wrapper, _transaction = _wrapper(outcome)
    with pytest.raises(error, match=message) as refused:
        wrapper.revoke(DEK_REF.bytes, associated_data=b"binding")
    # A missing reference is its own outcome, never "already revoked".
    assert isinstance(refused.value, CustodyKeyMissing) == (outcome == "not_found")


def test_revoke_outcome_function_is_broker_only_and_names_each_outcome() -> None:
    sql = (
        Path(__file__).parents[1]
        / "supabase/migrations/20260921150000_idempotent_dek_revoke.sql"
    ).read_text()
    for outcome in ("revoked", "already_revoked", "not_found", "binding_mismatch"):
        assert f"return '{outcome}'" in sql
    # The binding is checked BEFORE an existing revocation is reported, so a
    # wrong-scope caller never learns that a key was revoked.
    assert sql.index("return 'binding_mismatch'") < sql.index(
        "return 'already_revoked'"
    )
    assert "security definer" in sql and "set search_path = ''" in sql
    assert "for update" in sql
    assert "service_role, zeoconnect_web" in sql
    assert "grant execute" in sql and "to zeoconnect_broker" in sql
    assert "owner to zeoconnect_custody_owner" in sql


def test_only_restricted_sql_functions_touch_the_decrypted_vault_view() -> None:
    root = Path(__file__).parents[1]
    application = "\n".join(
        path.read_text() for path in sorted((root / "app").rglob("*.py"))
    )
    migration = (
        root / "supabase/migrations/20260906010000_envelope_custody_roles.sql"
    ).read_text()

    assert "vault.decrypted_secrets" not in application
    assert "vault.create_secret" not in application
    assert "vault.decrypted_secrets" in migration
    assert migration.count("security definer") == 3
    assert migration.count("set search_path = ''") == 3
    for denied_role in (
        "public",
        "anon",
        "authenticated",
        "service_role",
        "zeoconnect_web",
    ):
        assert denied_role in migration
```

## `tests/test_revolut_credentials_postgres.py`

sha256 `58cef5056d113b9b708580a49c6674dd81703450e38730c27f225fcd69e825c7` · 424 lines

```python
"""Competing workers on independent PostgreSQL connections.

STATUS: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE. These tests have never
been executed. No container, VM or database venue is authorized for this work,
so they are skipped unless ZEOCONNECT_TEST_DATABASE_URL names a LOCAL database.
They may need adjustment on first contact with a real server.

SQLite and deterministic re-entry never run two transactions at once, so the
unit suite cannot establish these guarantees, and nothing here is inferred
from mocks. Each worker below uses its own pooled connection.

This module would qualify the repository's compare-and-set transitions only.
Migrations, role grants and row-level security belong to
`make verify-custody-live`, which is deferred for the same reason. Neither
says anything about the provider's behaviour.
"""

from __future__ import annotations

import os
import threading
from collections.abc import Callable, Iterator
from datetime import UTC, datetime, timedelta

import pytest
from sqlalchemy import Engine, create_engine, delete
from sqlalchemy.engine import make_url

from app.connections.models import ConnectionRecord, ConnectionStatus
from app.connections.repository import SqlConnectionRepository, revoke_connection
from app.connections.schema import connections as connections_table
from app.connectors.revolut_credentials import (
    ABANDONED,
    CANDIDATE,
    SENT_GRACE,
    CredentialState,
    RefreshState,
    SqlCredentialStateRepository,
    SuspensionReason,
    credential_cleanup,
    credential_state,
)

NOW = datetime(2026, 9, 20, 12, tzinfo=UTC)
ORG = "org-postgres-qualification"
CONNECTION = "con_revolut_postgres"
WORKERS = 8
_URL = os.environ.get("ZEOCONNECT_TEST_DATABASE_URL")
pytestmark = pytest.mark.skipif(
    not _URL,
    reason="DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)",
)


@pytest.fixture
def repository() -> Iterator[SqlCredentialStateRepository]:
    assert _URL is not None
    if make_url(_URL).host not in {"127.0.0.1", "localhost"}:
        raise RuntimeError("credential-state test database must be local")
    engine: Engine = create_engine(_URL, pool_size=WORKERS, max_overflow=0)
    for table in (credential_state, credential_cleanup):
        table.create(engine, checkfirst=True)
    with engine.begin() as transaction:
        for table in (credential_cleanup, credential_state):
            transaction.execute(delete(table).where(table.c.organization_id == ORG))
    repo = SqlCredentialStateRepository(engine)
    repo.create(
        CredentialState(
            organization_id=ORG,
            connection_id=CONNECTION,
            provider="revolut_business",
            key_secret_ref="zeoconnect:v1:key",
            active_version=1,
            active_secret_ref="zeoconnect:v1:token-1",
            access_expires_at=NOW,
            updated_at=NOW,
        )
    )
    yield repo
    engine.dispose()


def _race(attempt: Callable[[int], bool]) -> list[bool]:
    barrier = threading.Barrier(WORKERS)
    results: list[bool] = []
    lock = threading.Lock()

    def worker(index: int) -> None:
        barrier.wait(10)
        won = attempt(index)
        with lock:
            results.append(won)

    threads = [threading.Thread(target=worker, args=(i,)) for i in range(WORKERS)]
    for thread in threads:
        thread.start()
    for thread in threads:
        thread.join(30)
    assert len(results) == WORKERS
    return results


def _state(repository: SqlCredentialStateRepository) -> CredentialState:
    state = repository.get(organization_id=ORG, connection_id=CONNECTION)
    assert state is not None
    return state


def test_exactly_one_competing_worker_wins_the_claim(
    repository: SqlCredentialStateRepository,
) -> None:
    seen = _state(repository)
    wins = _race(lambda i: repository.claim(seen, claim_id=f"worker-{i}", now=NOW))
    assert wins.count(True) == 1


def test_a_sent_or_unknown_request_is_never_claimed_however_old(
    repository: SqlCredentialStateRepository,
) -> None:
    seen = _state(repository)
    assert repository.claim(seen, claim_id="a", now=NOW)
    assert repository.mark_sent(seen, claim_id="a", now=NOW)
    much_later = NOW + timedelta(days=30)
    assert not any(
        _race(lambda i: repository.claim(seen, claim_id=f"b-{i}", now=much_later))
    )
    # Overdue: exactly one observer declares the outcome unknown.
    overdue = NOW + SENT_GRACE + timedelta(seconds=1)
    declared = _race(
        lambda i: repository.mark_unknown(seen, claim_id=None, now=overdue)
    )
    assert declared.count(True) == 1
    # Unknown is blocked: elapsed time never makes it claimable again.
    assert not any(
        _race(lambda i: repository.claim(seen, claim_id=f"c-{i}", now=much_later))
    )
    assert _state(repository).refresh_state is RefreshState.UNKNOWN


def test_competing_suspensions_keep_the_first_observed_reason(
    repository: SqlCredentialStateRepository,
) -> None:
    seen = _state(repository)
    reasons = list(SuspensionReason)

    def attempt(index: int) -> bool:
        repository.suspend(seen, reason=reasons[index % len(reasons)], now=NOW)
        return True

    _race(attempt)
    final = _state(repository)
    assert final.suspended_reason in reasons and not final.usable
    assert not repository.claim(final, claim_id="after-suspension", now=NOW)


def test_stale_completion_cannot_promote_over_a_declared_unknown(
    repository: SqlCredentialStateRepository,
) -> None:
    seen = _state(repository)
    assert repository.claim(seen, claim_id="a", now=NOW)
    assert repository.mark_sent(seen, claim_id="a", now=NOW)
    assert repository.mark_unknown(
        seen, claim_id=None, now=NOW + SENT_GRACE + timedelta(seconds=1)
    )
    assert not repository.promote(
        seen,
        claim_id="a",
        secret_ref="zeoconnect:v1:stale-candidate",
        access_expires_at=NOW,
        now=NOW,
    )
    assert _state(repository).active_secret_ref == "zeoconnect:v1:token-1"


def test_promotion_racing_revocation_never_reactivates(
    repository: SqlCredentialStateRepository,
) -> None:
    seen = _state(repository)
    assert repository.claim(seen, claim_id="a", now=NOW)
    assert repository.mark_sent(seen, claim_id="a", now=NOW)

    def attempt(index: int) -> bool:
        if index % 2:
            repository.mark_revoked(
                organization_id=ORG, connection_id=CONNECTION, now=NOW
            )
            return False
        return repository.promote(
            seen,
            claim_id="a",
            secret_ref="zeoconnect:v1:candidate",
            access_expires_at=NOW,
            now=NOW,
        )

    promoted = _race(attempt).count(True)
    final = _state(repository)
    assert final.revoked_at is not None and promoted <= 1
    # Whichever order the database chose, a revoked row is never usable, and a
    # promotion after the tombstone is refused.
    assert not final.usable
    assert not repository.promote(
        final,
        claim_id="a",
        secret_ref="zeoconnect:v1:after-revoke",
        access_expires_at=NOW,
        now=NOW,
    )


def test_only_one_of_two_candidates_is_promoted_for_a_version(
    repository: SqlCredentialStateRepository,
) -> None:
    seen = _state(repository)
    assert repository.claim(seen, claim_id="a", now=NOW)
    assert repository.mark_sent(seen, claim_id="a", now=NOW)
    for i in range(WORKERS):
        repository.owe_cleanup(
            seen,
            secret_ref=f"zeoconnect:v1:candidate-{i}",
            reason=CANDIDATE,
            now=NOW,
            claim_id="a",
        )
    wins = _race(
        lambda i: repository.promote(
            seen,
            claim_id="a",
            secret_ref=f"zeoconnect:v1:candidate-{i}",
            access_expires_at=NOW,
            now=NOW,
        )
    )
    assert wins.count(True) == 1
    final = _state(repository)
    assert final.active_version == 2
    # The superseded envelope became owed in the promoting transaction, once.
    owed = repository.cleanup_owed(organization_id=ORG, connection_id=CONNECTION)
    assert [(item.secret_ref, item.reason) for item in owed] == [
        ("zeoconnect:v1:token-1", "superseded")
    ]


def test_suspension_racing_revocation_never_overwrites_the_revoked_record(
    repository: SqlCredentialStateRepository,
) -> None:
    """Review finding R3, on independent connections."""

    connections = SqlConnectionRepository(repository._engine)
    with repository._engine.begin() as transaction:
        transaction.execute(
            delete(connections_table).where(connections_table.c.organization_id == ORG)
        )
    active = ConnectionRecord.model_validate(
        {
            "connection_id": CONNECTION,
            "organization_id": ORG,
            "account_id": "member-one",
            "provider": "revolut_business",
            "connector_revision": "revolut-business-read@1",
            "external_subject": "revolut:business",
            "external_display": "Example Ltd",
            "granted_scopes": ["READ"],
            "exposed_operations": ["revolut.business.accounts.list"],
            "secret_ref": {"handle": "zeoconnect:v1:key"},
            "status": "active",
            "created_at": NOW,
            "updated_at": NOW,
        }
    )
    connections.create(active)
    suspended = active.model_copy(update={"status": ConnectionStatus.REPAIR_REQUIRED})

    def attempt(index: int) -> bool:
        if index == 0:
            revoke_connection(
                connections,
                organization_id=ORG,
                connection_id=CONNECTION,
                revoked_at=NOW,
            )
            return False
        return connections.replace_if_status(
            suspended, expected=ConnectionStatus.ACTIVE
        )

    _race(attempt)
    # A stale suspender holding the ACTIVE read tries again after revocation.
    assert not connections.replace_if_status(
        suspended, expected=ConnectionStatus.ACTIVE
    )
    final = connections.get(organization_id=ORG, connection_id=CONNECTION)
    assert final is not None
    # revoke_connection itself is read-then-replace in existing platform code,
    # so it may overwrite a suspension that landed first. What must never
    # happen is the reverse: a suspension erasing a completed revocation.
    assert final.status is ConnectionStatus.REVOKED and final.revoked_at is not None


def test_promotion_racing_abandonment_of_one_candidate_has_exactly_one_winner(
    repository: SqlCredentialStateRepository,
) -> None:
    """Review findings R1b and R1c, on independent connections.

    Abandonment is only entitled to compete once the owning attempt has ended,
    so the racing workers end it (declare it unknown) and then try to bar the
    candidate, while the owner tries to promote. Both lock the credential row
    first, then the candidate row.
    """

    seen = _state(repository)
    assert repository.claim(seen, claim_id="a", now=NOW)
    assert repository.mark_sent(seen, claim_id="a", now=NOW)
    candidate = "zeoconnect:v1:contended"
    repository.owe_cleanup(
        seen, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="a"
    )
    overdue = NOW + SENT_GRACE + timedelta(seconds=1)

    def attempt(index: int) -> bool:
        if index % 2:
            repository.mark_unknown(seen, claim_id=None, now=overdue)
            return repository.abandon_candidate(
                organization_id=ORG, secret_ref=candidate
            )
        return repository.promote(
            seen,
            claim_id="a",
            secret_ref=candidate,
            access_expires_at=NOW,
            now=NOW,
        )

    assert _race(attempt).count(True) == 1
    final = _state(repository)
    owed = {
        item.secret_ref: item.reason
        for item in repository.cleanup_owed(
            organization_id=ORG, connection_id=CONNECTION
        )
    }
    if final.active_secret_ref == candidate:
        # Promotion won: the envelope is live and no longer anyone's garbage.
        assert candidate not in owed and final.active_version == 2
    else:
        # The attempt ended first: the pointer never moved onto the barred one.
        assert owed[candidate] == ABANDONED and final.active_version == 1


def test_a_live_candidate_is_never_barred_by_competing_drainers(
    repository: SqlCredentialStateRepository,
) -> None:
    """Review finding R1c: entitlement is judged under the row lock."""

    seen = _state(repository)
    assert repository.claim(seen, claim_id="a", now=NOW)
    assert repository.mark_sent(seen, claim_id="a", now=NOW)
    candidate = "zeoconnect:v1:live"
    repository.owe_cleanup(
        seen, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="a"
    )
    assert not any(
        _race(
            lambda i: repository.abandon_candidate(
                organization_id=ORG, secret_ref=candidate
            )
        )
    )
    assert repository.promote(
        seen, claim_id="a", secret_ref=candidate, access_expires_at=NOW, now=NOW
    )


def test_competing_obligation_inserts_and_acknowledgements_do_not_error(
    repository: SqlCredentialStateRepository,
) -> None:
    seen = _state(repository)

    def owe(index: int) -> bool:
        repository.owe_cleanup(
            seen, secret_ref="zeoconnect:v1:same", reason="superseded", now=NOW
        )
        return True

    assert all(_race(owe))
    owed = repository.cleanup_owed(organization_id=ORG, connection_id=CONNECTION)
    assert [item.secret_ref for item in owed] == ["zeoconnect:v1:same"]

    def acknowledge(index: int) -> bool:
        repository.cleanup_done(organization_id=ORG, secret_ref="zeoconnect:v1:same")
        return True

    assert all(_race(acknowledge))
    assert repository.cleanup_owed(organization_id=ORG, connection_id=CONNECTION) == ()


def test_acceptance_racing_a_rejection_threshold_suspension(
    repository: SqlCredentialStateRepository,
) -> None:
    """Follow-up review R2b: the evidence is part of the suspending update."""

    seen = _state(repository)
    for version in (1, 2, 3):
        repository.note_rejected(seen.model_copy(update={"active_version": version}))
    newest = seen.model_copy(update={"active_version": 3})

    def attempt(index: int) -> bool:
        if index % 2:
            repository.note_accepted(newest)
        else:
            repository.suspend(
                newest,
                reason=SuspensionReason.TOKENS_REJECTED,
                now=NOW,
                min_rejections=3,
            )
        return True

    _race(attempt)
    final = _state(repository)
    # Either order is legitimate; what must never happen is a suspension that
    # committed although the evidence had already been cleared.
    if final.suspended_at is None:
        assert final.rejected_versions == 0
```


# F. Delta since the reviewed head `6958581a4a8b..6a3c194a3ff6`

````diff
 CHANGELOG.md                                       |  32 ++
 app/connectors/revolut_credentials.py              | 343 ++++++++++++++++++---
 app/custody/__init__.py                            |  12 +
 app/custody/envelope.py                            | 221 ++++++++++++-
 app/custody/repository.py                          |  44 ++-
 app/custody/supabase.py                            |  23 +-
 ...260921033000_credential_cleanup_obligations.sql |  14 +-
 .../20260921150000_idempotent_dek_revoke.sql       |  64 ++++
 ...60921151000_credential_envelope_enumeration.sql |   7 +
 tests/test_custody.py                              | 235 +++++++++++++-
 tests/test_revolut_credentials.py                  | 243 ++++++++++++++-
 tests/test_supabase_custody.py                     |  55 +++-
 12 files changed, 1214 insertions(+), 79 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index 9065c85..df176e9 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -12,6 +12,38 @@ or authorize the admission of customer credentials.
 
 ## [Unreleased]
 
+### Custody: enumeration, reconciliation and idempotent revoke
+
+- **Pre-existing defect fixed.** `zeoconnect_revoke_dek` returned `false` alike
+  for a missing reference, a wrong binding and an ALREADY revoked key, and the
+  wrapper treated `false` as failure. A process that stopped between revoking a
+  key and deleting its envelope left that envelope undeletable for ever, for
+  every connector. `zeoconnect_revoke_dek_outcome` names the outcome and checks
+  the binding before reporting a prior revocation. `KeyWrapper.revoke` stays
+  "success or exception": a correctly bound key that is live or already revoked
+  succeeds; a wrong binding or backend failure raises `CustodyError`; a missing
+  reference raises the distinct `CustodyKeyMissing` and the envelope is kept.
+  The Cloud KMS wrapper keeps no per-key state and now says so.
+- **Enumeration** (`EnumerableCustody.list_references`), for every connector
+  and carrying no cleanup policy: bounded pages of references and lifecycle
+  metadata only, never ciphertext or key material. A `CustodyScope` cannot be
+  built from two strings; it is derived from a connection already loaded under
+  its tenant. Continuation tokens are bound to their scope. It is documented as
+  a traversal of changing data, not a snapshot. New index.
+- **Reconciliation** (Revolut): a repeatable pass that never claims deletion is
+  complete and reports "N examined, D deleted, P retained or pending". A
+  reference nothing points to is recorded as `unrecorded`, not deleted, and is
+  barred only under the credential-row lock when no writer is entitled to it.
+  Where no credential state exists (enrollment in progress) nothing is recorded
+  or deleted: missing state is not evidence of garbage.
+- **Candidate registration is verified.** It requires, under that lock, the
+  current claim id, the version seen, `sent` and an unrevoked, unsuspended row;
+  it may claim an `unrecorded` reference and can never revive an abandoned one.
+  A refused registration raises, so the writer gives up before promotion.
+- Not closed: a DEK reference created without its envelope. Atomic `put` is
+  ruled in as a separate custody change. **Complete credential deletion is not
+  proven.** Nothing here has run against PostgreSQL.
+
 ### Revolut Business read path: revision-4 review finding R1c
 
 - **R1c, entitlement under the lock.** The drain read the credential row and
diff --git a/app/connectors/revolut_credentials.py b/app/connectors/revolut_credentials.py
index 8a8af8a..6138212 100644
--- a/app/connectors/revolut_credentials.py
+++ b/app/connectors/revolut_credentials.py
@@ -64,7 +64,6 @@ No lock is held across the provider call.
 
 from __future__ import annotations
 
-import contextlib
 import json
 import time
 from collections.abc import Callable
@@ -97,7 +96,7 @@ from app.connections.models import ConnectionStatus, Provider
 from app.connections.repository import ConnectionRepository
 from app.connections.schema import metadata
 from app.connectors.revolut_auth import RevolutTokenGateway, TokenFailure, TokenGrant
-from app.custody import CredentialCustody
+from app.custody import CustodyScope, EnumerableCustody
 from app.custody.envelope import CustodyError
 
 TOKEN_KIND = "oauth-token"
@@ -177,6 +176,17 @@ _k = credential_cleanup.c
 # Whichever commits first leaves the other matching zero rows.
 CANDIDATE = "candidate"
 ABANDONED = "abandoned"
+# Found by enumeration with no pointer and no record. NOT garbage: it may be a
+# candidate whose writer is between put() and registering it.
+UNRECORDED = "unrecorded"
+
+
+class CandidateRefused(RuntimeError):
+    """This writer is not currently entitled to register that envelope.
+
+    Raised, never returned, so a caller cannot carry on to promotion by
+    ignoring a flag. Possessing an envelope reference entitles nobody.
+    """
 
 
 class CredentialState(BaseModel):
@@ -224,6 +234,29 @@ class CredentialState(BaseModel):
         return self.revoked_at is None and self.suspended_at is None
 
 
+class ScanReport(BaseModel):
+    """What one reconciliation pass did. Never a statement of completeness."""
+
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    finished_at: datetime
+    examined: int
+    deleted: int
+    retained: int
+
+    def summary(self) -> str:
+        outcome = (
+            "this scan found no remaining eligible references"
+            if self.retained == 0
+            else f"{self.retained} retained or pending"
+        )
+        return (
+            f"Scan finished at {self.finished_at.isoformat()}: {self.examined} "
+            f"references examined, {self.deleted} deleted; {outcome}. "
+            "A later pass may find envelopes written since."
+        )
+
+
 class CleanupObligation(BaseModel):
     model_config = ConfigDict(frozen=True, extra="forbid")
 
@@ -278,20 +311,51 @@ class CredentialStateRepository(Protocol):
         now: datetime,
         claim_id: str | None = None,
     ) -> None:
-        """Record an envelope's obligation. Idempotent and safe under races."""
+        """Record an envelope's obligation. Idempotent and safe under races.
+
+        ``reason=CANDIDATE`` is a REGISTRATION and is verified: under a lock on
+        the credential row it requires the current claim id, the version the
+        writer saw, the ``sent`` state and an unrevoked, unsuspended row. It may
+        upgrade an ``unrecorded`` row for the same envelope; it can never
+        revive an ``abandoned`` one. Otherwise ``CandidateRefused`` is raised.
+        """
         ...
 
     def abandon_candidate(self, *, organization_id: str, secret_ref: str) -> bool:
-        """Bar a candidate from promotion if, and only if, its attempt is dead.
+        """Bar a reference from publication only if no writer is entitled to it.
 
-        Entitlement and the transition are one transaction: the credential row
-        is locked, the candidate's OWN attempt is judged against that current
-        state, and only then is the row turned into ``abandoned``. A caller's
-        earlier snapshot plays no part, because it can predate the candidate.
+        Entitlement and the transition are one transaction, serialized against
+        registration and promotion by the same credential-row lock, and judged
+        against the row as it is NOW, never a caller's snapshot:
+
+        * ``candidate``   refused while its own attempt is ``sent`` and usable;
+        * ``unrecorded``  refused while ANY attempt is ``sent`` and usable,
+          since that writer could still register it, and refused when the
+          credential row is missing: absent state is not evidence of garbage.
+
+        ``unknown`` does not mean the old process is gone. It means that
+        attempt has irrevocably lost permission to register or promote, which
+        both check the row for ``sent`` under its claim id. That is a local
+        fact, established by the state machine and not by elapsed time.
         ``True`` means this call barred it.
         """
         ...
 
+    def relinquish(
+        self,
+        state: CredentialState,
+        *,
+        secret_ref: str,
+        claim_id: str,
+        now: datetime,
+    ) -> None:
+        """A writer gives up ITS OWN envelope after a refused registration.
+
+        Records it as abandoned whether or not enumeration had seen it. It
+        cannot touch a candidate registered under another claim id.
+        """
+        ...
+
     def cleanup_owed(
         self, *, organization_id: str, connection_id: str
     ) -> tuple[CleanupObligation, ...]: ...
@@ -495,37 +559,69 @@ class SqlCredentialStateRepository:
     ) -> None:
         with self._engine.begin() as transaction:
             _bind_tenant(transaction, state.organization_id)
-            _owe(transaction, state, secret_ref, reason, now, claim_id=claim_id)
+            if reason != CANDIDATE:
+                _owe(transaction, state, secret_ref, reason, now)
+                return
+            owner = _lock_credential_row(
+                transaction, state.organization_id, state.connection_id
+            )
+            if (
+                claim_id is None
+                or not _attempt_is_live(owner, claim_id)
+                or owner is None
+                or owner["active_version"] != state.active_version
+            ):
+                raise CandidateRefused("this attempt may not register a candidate")
+            existing = transaction.execute(
+                select(_k.reason).where(
+                    _k.organization_id == state.organization_id,
+                    _k.secret_ref == secret_ref,
+                )
+            ).scalar_one_or_none()
+            if existing is None:
+                _owe(transaction, state, secret_ref, CANDIDATE, now, claim_id=claim_id)
+            elif existing == UNRECORDED:
+                # The rightful writer claims what enumeration had merely seen.
+                transaction.execute(
+                    update(credential_cleanup)
+                    .where(
+                        _k.organization_id == state.organization_id,
+                        _k.secret_ref == secret_ref,
+                        _k.reason == UNRECORDED,
+                    )
+                    .values(reason=CANDIDATE, claim_id=claim_id)
+                )
+            elif existing != CANDIDATE:
+                # Abandoned, or owed for deletion: it never re-enters publication.
+                raise CandidateRefused("this envelope is barred from publication")
 
     def abandon_candidate(self, *, organization_id: str, secret_ref: str) -> bool:
         with self._engine.begin() as transaction:
             _bind_tenant(transaction, organization_id)
-            candidate = (
+            pending = (
                 transaction.execute(
-                    select(_k.connection_id, _k.claim_id).where(
+                    select(_k.connection_id, _k.claim_id, _k.reason).where(
                         _k.organization_id == organization_id,
                         _k.secret_ref == secret_ref,
-                        _k.reason == CANDIDATE,
+                        _k.reason.in_((CANDIDATE, UNRECORDED)),
                     )
                 )
                 .mappings()
                 .one_or_none()
             )
-            if candidate is None:
+            if pending is None:
                 return False
             owner = _lock_credential_row(
-                transaction, organization_id, candidate["connection_id"]
+                transaction, organization_id, pending["connection_id"]
             )
-            # Judged against the state as it is NOW, under the lock. While the
-            # owning attempt is still ``sent`` and usable, the candidate is
-            # live and nobody is entitled to compete for it.
-            if (
-                owner is not None
-                and owner["revoked_at"] is None
-                and owner["suspended_at"] is None
-                and owner["refresh_state"] == RefreshState.SENT
-                and owner["refresh_claim_id"] == candidate["claim_id"]
-            ):
+            # Judged against the state as it is NOW, under the lock that
+            # registration and promotion also take.
+            if pending["reason"] == CANDIDATE:
+                if _attempt_is_live(owner, pending["claim_id"]):
+                    return False
+            elif owner is None or _attempt_is_live(owner, owner["refresh_claim_id"]):
+                # No state is not evidence of garbage, and any live writer could
+                # still register an envelope enumeration merely happened to see.
                 return False
             return (
                 transaction.execute(
@@ -533,13 +629,40 @@ class SqlCredentialStateRepository:
                     .where(
                         _k.organization_id == organization_id,
                         _k.secret_ref == secret_ref,
-                        _k.reason == CANDIDATE,
+                        _k.reason == pending["reason"],
                     )
                     .values(reason=ABANDONED)
                 ).rowcount
                 == 1
             )
 
+    def relinquish(
+        self,
+        state: CredentialState,
+        *,
+        secret_ref: str,
+        claim_id: str,
+        now: datetime,
+    ) -> None:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, state.organization_id)
+            _lock_credential_row(
+                transaction, state.organization_id, state.connection_id
+            )
+            transaction.execute(
+                update(credential_cleanup)
+                .where(
+                    _k.organization_id == state.organization_id,
+                    _k.secret_ref == secret_ref,
+                    or_(
+                        _k.reason == UNRECORDED,
+                        and_(_k.reason == CANDIDATE, _k.claim_id == claim_id),
+                    ),
+                )
+                .values(reason=ABANDONED)
+            )
+            _owe(transaction, state, secret_ref, ABANDONED, now)
+
     def cleanup_owed(
         self, *, organization_id: str, connection_id: str
     ) -> tuple[CleanupObligation, ...]:
@@ -650,6 +773,7 @@ def _lock_credential_row(
             select(
                 _c.refresh_state,
                 _c.refresh_claim_id,
+                _c.active_version,
                 _c.revoked_at,
                 _c.suspended_at,
             )
@@ -661,6 +785,19 @@ def _lock_credential_row(
     )
 
 
+def _attempt_is_live(owner: RowMapping | None, claim_id: str | None) -> bool:
+    """The one definition of "this attempt may still register or promote"."""
+
+    return (
+        owner is not None
+        and claim_id is not None
+        and owner["revoked_at"] is None
+        and owner["suspended_at"] is None
+        and owner["refresh_state"] == RefreshState.SENT
+        and owner["refresh_claim_id"] == claim_id
+    )
+
+
 def _owe(
     transaction: Connection,
     state: CredentialState,
@@ -769,7 +906,7 @@ class RevolutCredentialManager:
         *,
         states: CredentialStateRepository,
         connections: ConnectionRepository,
-        vault: CredentialCustody,
+        vault: EnumerableCustody,
         gateway: RevolutTokenGateway,
         clock: Callable[[], datetime],
         claim_id_factory: Callable[[], str],
@@ -899,6 +1036,82 @@ class RevolutCredentialManager:
                 state, secret_ref=handle, reason="revoked", now=now
             )
         self._drain(state)
+        # The pointers name what this service knows about. Enumeration finds
+        # what it does not: a candidate whose writer died before recording it.
+        self.reconcile(organization_id=organization_id, connection_id=connection_id)
+
+    def reconcile(self, *, organization_id: str, connection_id: str) -> ScanReport:
+        """One repeatable pass over this connection's envelopes in custody.
+
+        Enumeration traverses changing data: a writer that received its grant
+        before a revocation can still store an envelope afterwards. So a pass
+        proves nothing about envelopes that appear later, and this is meant to
+        be run again. It never claims that deletion is complete.
+
+        A reference that nothing points to is NOT treated as garbage. It is
+        recorded as ``unrecorded`` and becomes deletable only through the same
+        locked entitlement check every other reference goes through. Where no
+        credential state exists yet (enrollment in progress), nothing is
+        recorded or deleted at all: missing state is not evidence of garbage.
+        """
+
+        connection = self._connections.get(
+            organization_id=organization_id, connection_id=connection_id
+        )
+        examined = deleted = 0
+        if connection is not None:
+            # Authority to enumerate comes from the loaded connection, not from
+            # the two strings this method was called with.
+            scope = CustodyScope.for_connection(connection)
+            state = self._states.get(
+                organization_id=organization_id, connection_id=connection_id
+            )
+            revoked = connection.status is ConnectionStatus.REVOKED or (
+                state is not None and state.revoked_at is not None
+            )
+            protected = set() if revoked else {connection.secret_ref.handle}
+            if state is not None and not revoked:
+                protected |= {state.active_secret_ref, state.key_secret_ref}
+            recorded = (
+                set()
+                if state is None
+                else {
+                    owed.secret_ref
+                    for owed in self._states.cleanup_owed(
+                        organization_id=organization_id, connection_id=connection_id
+                    )
+                }
+            )
+            now = self._clock()
+            continuation: str | None = None
+            while True:
+                page = self._vault.list_references(scope, after=continuation)
+                for reference in page.references:
+                    examined += 1
+                    if reference.secret_ref in protected | recorded:
+                        continue
+                    if state is not None:
+                        self._states.owe_cleanup(
+                            state,
+                            secret_ref=reference.secret_ref,
+                            reason="revoked" if revoked else UNRECORDED,
+                            now=now,
+                        )
+                    elif revoked:
+                        # Enrollment never produced credential state, so there
+                        # is nowhere durable to owe this. A later pass retries.
+                        deleted += self._discard(organization_id, reference.secret_ref)
+                continuation = page.continuation
+                if continuation is None:
+                    break
+            if state is not None:
+                deleted += self._drain(state)
+        return ScanReport(
+            finished_at=self._clock(),
+            examined=examined,
+            deleted=deleted,
+            retained=examined - deleted,
+        )
 
     def _call[T](
         self,
@@ -955,18 +1168,24 @@ class RevolutCredentialManager:
             state.active_version + 1,
             document,
         )
-        # Recorded as a live CANDIDATE bound to this attempt: findable after a
-        # crash, but not garbage, so no cleanup worker may delete it while this
-        # attempt can still promote. The handle is minted inside put(), so the
-        # instant between put() returning and this row committing is NOT
-        # covered; see the module docstring.
-        self._states.owe_cleanup(
-            state,
-            secret_ref=candidate.handle,
-            reason=CANDIDATE,
-            now=now,
-            claim_id=claim_id,
-        )
+        # Registered as a live CANDIDATE bound to this attempt. Registration
+        # verifies, under the credential-row lock, that THIS attempt is still
+        # entitled (current claim, same version, ``sent``, unrevoked). The
+        # handle is minted inside put(), so the instant between put() returning
+        # and this row committing is NOT covered; reconciliation finds it.
+        try:
+            self._states.owe_cleanup(
+                state,
+                secret_ref=candidate.handle,
+                reason=CANDIDATE,
+                now=now,
+                claim_id=claim_id,
+            )
+        except CandidateRefused:
+            # put() succeeding entitles nobody. The provider DID refresh, so
+            # the outcome is recorded as unknown, and this envelope is given up
+            # before promotion can be attempted.
+            return self._give_up(state, claim_id, candidate.handle, now)
         if not self._states.promote(
             state,
             claim_id=claim_id,
@@ -977,18 +1196,22 @@ class RevolutCredentialManager:
             # Revoked, or declared unknown while this request was in flight.
             # Only this worker's own candidate is removed; the active pointer
             # is never touched. The provider DID refresh, so say so.
-            self._states.mark_unknown(state, claim_id=claim_id, now=now)
-            # This attempt can no longer promote, so its candidate is garbage.
-            self._states.abandon_candidate(
-                organization_id=state.organization_id, secret_ref=candidate.handle
-            )
-            self._drain(state)
-            return self._await_other_refresh(state)
+            return self._give_up(state, claim_id, candidate.handle, now)
         # The promotion stands whatever happens to cleanup: the superseded
         # envelope became owed in the same transaction.
         self._drain(state)
         return self._reload(state) or CredentialProblem.UNAVAILABLE
 
+    def _give_up(
+        self, state: CredentialState, claim_id: str, handle: str, now: datetime
+    ) -> CredentialState | CredentialProblem:
+        """This attempt lost its entitlement after the provider had refreshed."""
+
+        self._states.mark_unknown(state, claim_id=claim_id, now=now)
+        self._states.relinquish(state, secret_ref=handle, claim_id=claim_id, now=now)
+        self._drain(state)
+        return self._await_other_refresh(state)
+
     def _refresh_failed(
         self, state: CredentialState, claim_id: str, failure: TokenFailure
     ) -> CredentialProblem:
@@ -1078,9 +1301,11 @@ class RevolutCredentialManager:
             )
         return CredentialProblem.UNAVAILABLE
 
-    def _drain(self, state: CredentialState) -> None:
+    def _drain(self, state: CredentialState) -> int:
         """Delete every envelope that is garbage, acknowledging each separately.
 
+        Returns how many were deleted and acknowledged in this call.
+
         A live candidate is not garbage. Whether one may be barred is decided
         by the repository in a single transaction, under a lock on the
         credential row and against the candidate's own attempt. The snapshot
@@ -1097,15 +1322,19 @@ class RevolutCredentialManager:
             if current is None or current.revoked_at is not None
             else {current.active_secret_ref, current.key_secret_ref}
         )
+        deleted = 0
         for owed in self._states.cleanup_owed(
             organization_id=state.organization_id, connection_id=state.connection_id
         ):
             if owed.secret_ref in protected:
                 continue
-            if owed.reason == CANDIDATE and not self._states.abandon_candidate(
+            if owed.reason in (
+                CANDIDATE,
+                UNRECORDED,
+            ) and not self._states.abandon_candidate(
                 organization_id=state.organization_id, secret_ref=owed.secret_ref
             ):
-                continue  # its attempt is still live, or promotion won the row
+                continue  # a writer is still entitled to it, or promotion won
             try:
                 self._vault.delete(
                     organization_id=state.organization_id,
@@ -1116,13 +1345,22 @@ class RevolutCredentialManager:
             self._states.cleanup_done(
                 organization_id=state.organization_id, secret_ref=owed.secret_ref
             )
+            deleted += 1
+        return deleted
+
+    def _discard(self, organization_id: str, handle: str) -> bool:
+        """``True`` if custody confirmed the deletion.
+
+        Unreachable ciphertext is never a reason to fail the caller.
+        """
 
-    def _discard(self, organization_id: str, handle: str) -> None:
-        # Unreachable ciphertext is never a reason to fail the caller.
-        with contextlib.suppress(CustodyError):
+        try:
             self._vault.delete(
                 organization_id=organization_id, secret_ref=SecretRef(handle=handle)
             )
+        except CustodyError:
+            return False
+        return True
 
     def _reload(self, state: CredentialState) -> CredentialState | None:
         return self._states.get(
@@ -1191,12 +1429,15 @@ __all__ = [
     "CLAIM_LEASE",
     "REJECTED_VERSIONS_BEFORE_SUSPENSION",
     "SENT_GRACE",
+    "UNRECORDED",
+    "CandidateRefused",
     "CleanupObligation",
     "CredentialProblem",
     "CredentialState",
     "CredentialStateRepository",
     "RefreshState",
     "RevolutCredentialManager",
+    "ScanReport",
     "SqlCredentialStateRepository",
     "SuspensionReason",
     "credential_cleanup",
diff --git a/app/custody/__init__.py b/app/custody/__init__.py
index 9219d37..60b15dd 100644
--- a/app/custody/__init__.py
+++ b/app/custody/__init__.py
@@ -6,6 +6,12 @@ from app.custody.envelope import (
     CredentialEnvelope,
     CredentialEnvelopeRepository,
     CredentialVault,
+    CustodyError,
+    CustodyKeyMissing,
+    CustodyScope,
+    EnumerableCustody,
+    EnvelopePage,
+    EnvelopeReference,
     InMemoryCredentialEnvelopeRepository,
     KeyWrapper,
 )
@@ -18,6 +24,12 @@ __all__ = [
     "CredentialEnvelope",
     "CredentialEnvelopeRepository",
     "CredentialVault",
+    "CustodyError",
+    "CustodyKeyMissing",
+    "CustodyScope",
+    "EnumerableCustody",
+    "EnvelopePage",
+    "EnvelopeReference",
     "InMemoryCredentialEnvelopeRepository",
     "KeyWrapper",
     "SqlCredentialEnvelopeRepository",
diff --git a/app/custody/envelope.py b/app/custody/envelope.py
index 7c34307..42f5f93 100644
--- a/app/custody/envelope.py
+++ b/app/custody/envelope.py
@@ -19,10 +19,21 @@ from zeo_core.contracts.connections import SecretRef
 T = TypeVar("T")
 
 
+MAX_REFERENCE_PAGE = 100
+
+
 class CustodyError(RuntimeError):
     """Sanitized custody failure; never chains a secret-bearing cause."""
 
 
+class CustodyKeyMissing(CustodyError):
+    """The key reference does not exist at all.
+
+    Distinct from "already revoked": a reference that was never there is not
+    evidence that a key was destroyed, so nothing is cleaned up on its strength.
+    """
+
+
 class CredentialEnvelope(BaseModel):
     """Encrypted credential version and its tenant/object bindings."""
 
@@ -42,6 +53,74 @@ class CredentialEnvelope(BaseModel):
     created_at: datetime
 
 
+class EnvelopeReference(BaseModel):
+    """What enumeration may reveal: a reference and its lifecycle metadata.
+
+    Deliberately no ciphertext, nonce, wrapped key or key version: listing a
+    connection's envelopes must never be a way to obtain key material.
+    """
+
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    secret_ref: str
+    credential_kind: str
+    version: int
+    created_at: datetime
+
+
+class EnvelopePage(BaseModel):
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    references: tuple[EnvelopeReference, ...]
+    # Opaque, and bound to the scope it was issued for. ``None``: this
+    # traversal reached the end of what it could see.
+    continuation: str | None = None
+
+
+class ScopedConnection(Protocol):
+    """Anything already loaded under an authenticated tenant: a connection row."""
+
+    @property
+    def organization_id(self) -> str: ...
+
+    @property
+    def connection_id(self) -> str: ...
+
+
+_SCOPE_MINT = object()
+
+
+class CustodyScope:
+    """Authority to enumerate ONE connection's envelopes.
+
+    It cannot be built from two strings. It is derived from a connection the
+    caller has already loaded under its authenticated tenant, so naming an
+    organization and a connection is not, by itself, authorization. A caller
+    with no such record has no scope, and nothing is enumerated.
+    """
+
+    __slots__ = ("connection_id", "organization_id")
+
+    def __init__(self, *, organization_id: str, connection_id: str, _mint: object):
+        if _mint is not _SCOPE_MINT:
+            raise CustodyError("a custody scope is derived from a loaded connection")
+        self.organization_id = organization_id
+        self.connection_id = connection_id
+
+    @classmethod
+    def for_connection(cls, connection: ScopedConnection) -> CustodyScope:
+        return cls(
+            organization_id=connection.organization_id,
+            connection_id=connection.connection_id,
+            _mint=_SCOPE_MINT,
+        )
+
+    def digest(self) -> str:
+        return hashlib.sha256(
+            json.dumps([self.organization_id, self.connection_id]).encode()
+        ).hexdigest()
+
+
 @runtime_checkable
 class KeyWrapper(Protocol):
     """KMS boundary; plaintext provider credentials never enter this protocol."""
@@ -53,7 +132,21 @@ class KeyWrapper(Protocol):
 
     def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes: ...
 
-    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None: ...
+    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
+        """Destroy the key, idempotently. Success or an exception; no flag.
+
+        * correctly bound, live key       revoke it and return;
+        * correctly bound, already revoked  return: the effect already holds,
+          and a retry after a crash must be able to finish;
+        * wrong tenant or binding, unauthorized, or a backend failure  raise
+          ``CustodyError``;
+        * no such reference               raise ``CustodyKeyMissing``.
+
+        An implementation that keeps no per-key state (a DEK wrapped by a
+        shared KMS key is destroyed with its envelope) satisfies this trivially
+        and must say so; it must not claim a revocation it did not perform.
+        """
+        ...
 
 
 class _KmsEncryptResponse(Protocol):
@@ -82,6 +175,17 @@ class CredentialEnvelopeRepository(Protocol):
 
     def delete_envelope(self, *, organization_id: str, secret_ref: str) -> None: ...
 
+    def list_references(
+        self,
+        *,
+        organization_id: str,
+        connection_id: str,
+        after: tuple[datetime, str] | None,
+        limit: int,
+    ) -> tuple[EnvelopeReference, ...]:
+        """Ordered by ``(created_at, secret_ref)``, strictly after ``after``."""
+        ...
+
 
 @runtime_checkable
 class CredentialCustody(Protocol):
@@ -109,6 +213,27 @@ class CredentialCustody(Protocol):
     def delete(self, *, organization_id: str, secret_ref: SecretRef) -> None: ...
 
 
+@runtime_checkable
+class EnumerableCustody(CredentialCustody, Protocol):
+    """Custody that can also list one connection's envelope references.
+
+    A separate protocol so existing connectors and their fakes are untouched.
+    It carries no cleanup policy: deciding what a reference means belongs to
+    the connector, never to shared custody.
+    """
+
+    def list_references(
+        self, scope: CustodyScope, *, after: str | None = None, limit: int = 100
+    ) -> EnvelopePage:
+        """One bounded page of a traversal over CHANGING data.
+
+        Not a snapshot and not proof of completeness: envelopes written while
+        the traversal runs may or may not appear, so a caller that needs to
+        find late writes must traverse again.
+        """
+        ...
+
+
 class InMemoryCredentialEnvelopeRepository:
     """Deterministic ciphertext-only test adapter."""
 
@@ -133,6 +258,30 @@ class InMemoryCredentialEnvelopeRepository:
         with self._lock:
             self._records.pop((organization_id, secret_ref), None)
 
+    def list_references(
+        self,
+        *,
+        organization_id: str,
+        connection_id: str,
+        after: tuple[datetime, str] | None,
+        limit: int,
+    ) -> tuple[EnvelopeReference, ...]:
+        with self._lock:
+            matching = sorted(
+                (
+                    (envelope.created_at, envelope.secret_ref, envelope)
+                    for (organization, _ref), envelope in self._records.items()
+                    if organization == organization_id
+                    and envelope.connection_id == connection_id
+                ),
+                key=lambda item: item[:2],
+            )
+        return tuple(
+            _reference_of(envelope)
+            for created_at, secret_ref, envelope in matching
+            if after is None or (created_at, secret_ref) > after
+        )[:limit]
+
 
 class CredentialVault:
     """Encrypt credentials and redeem them only inside a one-shot callback."""
@@ -248,7 +397,35 @@ class CredentialVault:
             if data_key is not None:
                 _zero(data_key)
 
+    def list_references(
+        self, scope: CustodyScope, *, after: str | None = None, limit: int = 100
+    ) -> EnvelopePage:
+        if not 1 <= limit <= MAX_REFERENCE_PAGE:
+            raise CustodyError("enumeration page size is out of bounds")
+        position = None if after is None else _position(after, scope)
+        # One extra row says whether another page exists without a count.
+        found = self._repository.list_references(
+            organization_id=scope.organization_id,
+            connection_id=scope.connection_id,
+            after=position,
+            limit=limit + 1,
+        )
+        page = found[:limit]
+        return EnvelopePage(
+            references=page,
+            continuation=_continuation(page[-1], scope) if len(found) > limit else None,
+        )
+
     def delete(self, *, organization_id: str, secret_ref: SecretRef) -> None:
+        """Revoke the key, then remove the envelope. Safe to retry.
+
+        The two steps are separate transactions. If a process stops between
+        them, the retry finds the key already revoked, which the wrapper
+        reports as success, and completes the removal. A wrong binding or a
+        missing key reference raises and the envelope is left in place: neither
+        is evidence that the key is gone.
+        """
+
         envelope = self._repository.get_envelope(
             organization_id=organization_id, secret_ref=secret_ref.handle
         )
@@ -307,11 +484,51 @@ class CloudKmsKeyWrapper:
             raise CustodyError("KMS unwrap failed safely") from None
 
     def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
-        """Destroying the envelope revokes a DEK wrapped by a shared KMS key."""
+        """Nothing to revoke: no per-key state exists for a shared KMS key.
+
+        The wrapped DEK lives only inside the envelope, so deleting the
+        envelope is what destroys it. Trivially idempotent. This performs no
+        KMS operation and therefore cannot report a wrong binding or a missing
+        key; ``CredentialVault.delete`` has already re-derived the binding from
+        the tenant-scoped envelope it read.
+        """
 
         del wrapped_data_key, associated_data
 
 
+def _reference_of(envelope: CredentialEnvelope) -> EnvelopeReference:
+    return EnvelopeReference(
+        secret_ref=envelope.secret_ref,
+        credential_kind=envelope.credential_kind,
+        version=envelope.version,
+        created_at=envelope.created_at,
+    )
+
+
+def _continuation(last: EnvelopeReference, scope: CustodyScope) -> str:
+    return _b64(
+        json.dumps(
+            {
+                "scope": scope.digest(),
+                "created_at": last.created_at.isoformat(),
+                "secret_ref": last.secret_ref,
+            }
+        ).encode()
+    )
+
+
+def _position(token: str, scope: CustodyScope) -> tuple[datetime, str]:
+    """A token only ever moves a traversal forward within its own scope."""
+
+    try:
+        decoded = json.loads(_unb64(token))
+        if decoded["scope"] != scope.digest():
+            raise ValueError
+        return datetime.fromisoformat(decoded["created_at"]), str(decoded["secret_ref"])
+    except Exception:
+        raise CustodyError("enumeration continuation is not valid here") from None
+
+
 def _associated_data(
     *,
     organization_id: str,
diff --git a/app/custody/repository.py b/app/custody/repository.py
index 70f7b87..2ec3e00 100644
--- a/app/custody/repository.py
+++ b/app/custody/repository.py
@@ -2,10 +2,16 @@
 
 from __future__ import annotations
 
-from sqlalchemy import Connection, Engine, and_, delete, insert, select, text
+from datetime import datetime
+
+from sqlalchemy import Connection, Engine, and_, delete, insert, or_, select, text
 from sqlalchemy.exc import IntegrityError
 
-from app.custody.envelope import CredentialEnvelope, CustodyError
+from app.custody.envelope import (
+    CredentialEnvelope,
+    CustodyError,
+    EnvelopeReference,
+)
 from app.custody.schema import credential_envelopes
 
 
@@ -57,6 +63,40 @@ class SqlCredentialEnvelopeRepository:
             _bind_tenant(transaction, organization_id)
             transaction.execute(statement)
 
+    def list_references(
+        self,
+        *,
+        organization_id: str,
+        connection_id: str,
+        after: tuple[datetime, str] | None,
+        limit: int,
+    ) -> tuple[EnvelopeReference, ...]:
+        table = credential_envelopes.c
+        statement = (
+            select(
+                table.secret_ref, table.credential_kind, table.version, table.created_at
+            )
+            .where(
+                table.organization_id == organization_id,
+                table.connection_id == connection_id,
+            )
+            .order_by(table.created_at, table.secret_ref)
+            .limit(limit)
+        )
+        if after is not None:
+            created_at, secret_ref = after
+            # Keyset position, spelled out so every dialect orders it alike.
+            statement = statement.where(
+                or_(
+                    table.created_at > created_at,
+                    and_(table.created_at == created_at, table.secret_ref > secret_ref),
+                )
+            )
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, organization_id)
+            rows = transaction.execute(statement).mappings().all()
+        return tuple(EnvelopeReference.model_validate(dict(row)) for row in rows)
+
 
 def _bind_tenant(transaction: Connection, organization_id: str) -> None:
     if transaction.dialect.name != "postgresql":
diff --git a/app/custody/supabase.py b/app/custody/supabase.py
index e4c733e..bb18cfa 100644
--- a/app/custody/supabase.py
+++ b/app/custody/supabase.py
@@ -7,7 +7,7 @@ import uuid
 
 from sqlalchemy import Engine, text
 
-from app.custody.envelope import CustodyError
+from app.custody.envelope import CustodyError, CustodyKeyMissing
 
 
 class SupabaseVaultKeyWrapper:
@@ -65,12 +65,20 @@ class SupabaseVaultKeyWrapper:
             raise CustodyError("custody unwrap failed safely") from None
 
     def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
+        """Idempotent for a correctly bound key; refuses everything else.
+
+        A key this caller is bound to and that is already revoked is a success:
+        the effect asked for has happened, and a retry after a crash must be
+        able to finish. A missing reference or a binding that does not match is
+        NOT evidence that the key is gone, so both refuse.
+        """
+
         reference = _reference(wrapped_data_key)
         try:
             with self._broker_engine.begin() as transaction:
-                removed = transaction.execute(
+                outcome = transaction.execute(
                     text(
-                        "select private.zeoconnect_revoke_dek("
+                        "select private.zeoconnect_revoke_dek_outcome("
                         "cast(:reference as uuid), decode(:binding, 'base64'))"
                     ),
                     {
@@ -78,12 +86,13 @@ class SupabaseVaultKeyWrapper:
                         "binding": _b64(associated_data),
                     },
                 ).scalar_one()
-            if removed is not True:
-                raise CustodyError("custody key is unavailable")
-        except CustodyError:
-            raise
         except Exception:
             raise CustodyError("custody revocation failed safely") from None
+        if outcome in {"revoked", "already_revoked"}:
+            return
+        if outcome == "not_found":
+            raise CustodyKeyMissing("custody key reference is missing")
+        raise CustodyError("custody key is unavailable")
 
 
 def _reference(value: bytes) -> uuid.UUID:
diff --git a/supabase/migrations/20260921033000_credential_cleanup_obligations.sql b/supabase/migrations/20260921033000_credential_cleanup_obligations.sql
index 9bc77aa..3e3fbc9 100644
--- a/supabase/migrations/20260921033000_credential_cleanup_obligations.sql
+++ b/supabase/migrations/20260921033000_credential_cleanup_obligations.sql
@@ -7,10 +7,13 @@ create table public.credential_cleanup (
   connection_id varchar(220) not null,
   secret_ref varchar(300) not null,
   -- 'candidate' is a LIVE envelope that may still be promoted: never garbage.
+  -- 'unrecorded' was found by enumeration with no pointer and no record; it
+  -- may be a candidate whose writer has not registered it yet: not garbage.
   -- Promotion deletes that row; cleanup must first turn it into 'abandoned'.
   -- Both act on this one row, so exactly one of them can win.
   reason varchar(20) not null
-    check (reason in ('candidate', 'abandoned', 'superseded', 'revoked')),
+    check (reason in
+      ('candidate', 'unrecorded', 'abandoned', 'superseded', 'revoked')),
   claim_id varchar(100),
   created_at timestamptz not null,
   primary key (organization_id, secret_ref),
@@ -23,9 +26,12 @@ alter table public.credential_cleanup enable row level security;
 revoke all on public.credential_cleanup
   from public, anon, authenticated, service_role, zeoconnect_web;
 grant select, insert, delete on public.credential_cleanup to zeoconnect_broker;
--- Only the candidate-to-abandoned transition is an update; nothing else is
--- ever rewritten, so an obligation cannot be redirected or overwritten.
-grant update (reason) on public.credential_cleanup to zeoconnect_broker;
+-- Updates are limited to a reference's lifecycle: a writer claiming an
+-- unrecorded reference as its candidate, and a reference being abandoned. The
+-- envelope a row names is never rewritten, so an obligation cannot be
+-- redirected or overwritten.
+grant update (reason, claim_id) on public.credential_cleanup
+  to zeoconnect_broker;
 grant all on public.credential_cleanup to zeoconnect_migrator;
 create policy credential_cleanup_broker_tenant
   on public.credential_cleanup
diff --git a/supabase/migrations/20260921150000_idempotent_dek_revoke.sql b/supabase/migrations/20260921150000_idempotent_dek_revoke.sql
new file mode 100644
index 0000000..7207003
--- /dev/null
+++ b/supabase/migrations/20260921150000_idempotent_dek_revoke.sql
@@ -0,0 +1,64 @@
+-- zeoconnect_revoke_dek returns false for three different situations: the
+-- reference is absent, its binding does not match, or it was ALREADY revoked.
+-- The wrapper treats false as failure, so a process that died between revoking
+-- a DEK and deleting its envelope left that envelope undeletable for ever.
+--
+-- This function names the outcome instead. Only a correctly bound reference
+-- can be reported as revoked or already revoked; nothing else is evidence that
+-- the key is gone.
+create or replace function private.zeoconnect_revoke_dek_outcome(
+  p_dek_ref uuid,
+  p_binding bytea
+) returns text
+language plpgsql
+security definer
+set search_path = ''
+as $$
+declare
+  v_binding jsonb;
+  v_digest text;
+  v_reference private.custody_dek_refs%rowtype;
+begin
+  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
+  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
+  select * into v_reference
+    from private.custody_dek_refs
+   where dek_ref = p_dek_ref
+     for update;
+  if not found then
+    return 'not_found';
+  end if;
+  if v_reference.associated_data_sha256 is distinct from v_digest
+     or v_reference.organization_id is distinct from v_binding->>'organization_id'
+     or v_reference.connection_id is distinct from v_binding->>'connection_id'
+     or v_reference.provider is distinct from v_binding->>'provider'
+     or v_reference.credential_kind is distinct from v_binding->>'credential_kind'
+     or v_reference.credential_version
+        is distinct from (v_binding->>'version')::integer
+     or v_reference.custody_schema
+        is distinct from (v_binding->>'custody_schema')::integer then
+    return 'binding_mismatch';
+  end if;
+  if v_reference.revoked_at is not null then
+    return 'already_revoked';
+  end if;
+  update private.custody_dek_refs
+     set revoked_at = pg_catalog.now()
+   where dek_ref = p_dek_ref;
+  delete from vault.secrets where id = v_reference.vault_secret_id;
+  insert into private.custody_access_events (
+    dek_ref, organization_id, action, associated_data_sha256
+  ) values (p_dek_ref, v_binding->>'organization_id', 'revoke', v_digest);
+  return 'revoked';
+exception
+  when invalid_text_representation or numeric_value_out_of_range then
+    return 'binding_mismatch';
+end;
+$$;
+
+alter function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
+  owner to zeoconnect_custody_owner;
+revoke all on function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
+  from public, anon, authenticated, service_role, zeoconnect_web;
+grant execute on function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
+  to zeoconnect_broker;
diff --git a/supabase/migrations/20260921151000_credential_envelope_enumeration.sql b/supabase/migrations/20260921151000_credential_envelope_enumeration.sql
new file mode 100644
index 0000000..497921f
--- /dev/null
+++ b/supabase/migrations/20260921151000_credential_envelope_enumeration.sql
@@ -0,0 +1,7 @@
+-- Tenant-and-connection-scoped enumeration of envelope references pages in
+-- (created_at, secret_ref) order. The existing broker tenant policy on
+-- credential_envelopes already confines every row this can return; no grant
+-- changes, and enumeration selects metadata columns only.
+create index credential_envelopes_connection_order
+  on public.credential_envelopes
+  (organization_id, connection_id, created_at, secret_ref);
diff --git a/tests/test_custody.py b/tests/test_custody.py
index 16acf8c..1236cb4 100644
--- a/tests/test_custody.py
+++ b/tests/test_custody.py
@@ -5,6 +5,7 @@ from __future__ import annotations
 import hashlib
 import uuid
 from collections.abc import Iterator
+from datetime import UTC, datetime, timedelta
 from types import SimpleNamespace
 
 import pytest
@@ -16,10 +17,11 @@ from app.custody import (
     CloudKmsKeyWrapper,
     CredentialEnvelope,
     CredentialVault,
+    CustodyScope,
     InMemoryCredentialEnvelopeRepository,
     SqlCredentialEnvelopeRepository,
 )
-from app.custody.envelope import CustodyError
+from app.custody.envelope import CustodyError, CustodyKeyMissing
 
 CANARY = b"CANARY-ZEOCONNECT-CREDENTIAL-DO-NOT-LEAK"
 
@@ -257,3 +259,234 @@ def test_sql_envelope_survives_restart_and_contains_no_plaintext_column(
         )
         is None
     )
+
+
+class StatefulKeyWrapper:
+    """Models the per-key state of the Supabase wrapper's revoke contract."""
+
+    key_version = "kms-stateful-test"
+
+    def __init__(self) -> None:
+        self.live: dict[bytes, bytes] = {}
+        self.revoked: dict[bytes, bytes] = {}
+        self.revocations = 0
+        self._keys: dict[bytes, bytes] = {}
+
+    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
+        reference = uuid.uuid4().bytes
+        self.live[reference] = associated_data
+        self._keys[reference] = data_key
+        return reference
+
+    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
+        if self.live.get(wrapped_data_key) != associated_data:
+            raise CustodyError("custody key is unavailable")
+        return self._keys[wrapped_data_key]
+
+    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
+        known = {**self.live, **self.revoked}
+        if wrapped_data_key not in known:
+            raise CustodyKeyMissing("custody key reference is missing")
+        if known[wrapped_data_key] != associated_data:
+            raise CustodyError("custody key is unavailable")
+        if wrapped_data_key in self.live:
+            self.revoked[wrapped_data_key] = self.live.pop(wrapped_data_key)
+            self.revocations += 1
+
+
+def _stateful_vault() -> tuple[
+    CredentialVault, InMemoryCredentialEnvelopeRepository, StatefulKeyWrapper
+]:
+    repository = InMemoryCredentialEnvelopeRepository()
+    wrapper = StatefulKeyWrapper()
+    return (
+        CredentialVault(repository=repository, key_wrapper=wrapper),
+        repository,
+        wrapper,
+    )
+
+
+def test_retried_delete_completes_after_an_earlier_successful_revoke() -> None:
+    vault, repository, wrapper = _stateful_vault()
+    secret_ref = vault.put(
+        organization_id="org-a",
+        connection_id="con_a",
+        provider="provider",
+        credential_kind="credential",
+        version=1,
+        material=b"credential",
+    )
+    delete_envelope = repository.delete_envelope
+    failures = [RuntimeError("process stopped after the key was revoked")]
+
+    def stop_once(*, organization_id: str, secret_ref: str) -> None:
+        if failures:
+            raise failures.pop()
+        delete_envelope(organization_id=organization_id, secret_ref=secret_ref)
+
+    repository.delete_envelope = stop_once  # type: ignore[method-assign]
+    with pytest.raises(RuntimeError):
+        vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    # The key is gone and the ciphertext row is still there.
+    assert wrapper.revocations == 1 and len(repository._records) == 1
+
+    vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    assert repository._records == {}
+    assert wrapper.revocations == 1  # the effect was not repeated
+    vault.delete(organization_id="org-a", secret_ref=secret_ref)  # and again
+
+
+def test_delete_refuses_a_wrong_binding_or_a_missing_key_and_keeps_the_envelope() -> (
+    None
+):
+    vault, repository, wrapper = _stateful_vault()
+    secret_ref = vault.put(
+        organization_id="org-a",
+        connection_id="con_a",
+        provider="provider",
+        credential_kind="credential",
+        version=1,
+        material=b"credential",
+    )
+    # Another tenant cannot see the envelope, so nothing is revoked for it.
+    vault.delete(organization_id="org-b", secret_ref=secret_ref)
+    assert wrapper.revocations == 0 and len(repository._records) == 1
+
+    (reference,) = wrapper.live
+    binding = wrapper.live[reference]
+    wrapper.live[reference] = b"another-binding"
+    with pytest.raises(CustodyError, match="unavailable"):
+        vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    assert len(repository._records) == 1
+
+    # A reference that was never there is not evidence the key was destroyed.
+    del wrapper.live[reference]
+    with pytest.raises(CustodyKeyMissing):
+        vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    assert len(repository._records) == 1
+    wrapper.revoked[reference] = binding
+    vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    assert repository._records == {}
+
+
+START = datetime(2026, 9, 21, tzinfo=UTC)
+
+
+class _Loaded:
+    """Stands in for a connection row already loaded under its tenant."""
+
+    def __init__(self, organization_id: str, connection_id: str) -> None:
+        self.organization_id = organization_id
+        self.connection_id = connection_id
+
+
+def _populated(
+    repository: InMemoryCredentialEnvelopeRepository | SqlCredentialEnvelopeRepository,
+) -> CredentialVault:
+    ticks = iter(range(1000))
+    vault = CredentialVault(
+        repository=repository,
+        key_wrapper=TestKeyWrapper(),
+        clock=lambda: (
+            datetime(2026, 9, 21, tzinfo=UTC) + timedelta(seconds=next(ticks))
+        ),
+    )
+    for organization, connection, count in (
+        ("org-a", "con_one", 5),
+        ("org-a", "con_two", 2),
+        ("org-b", "con_one", 3),
+    ):
+        for version in range(1, count + 1):
+            vault.put(
+                organization_id=organization,
+                connection_id=connection,
+                provider="provider",
+                credential_kind="oauth-token",
+                version=version,
+                material=CANARY,
+            )
+    return vault
+
+
+@pytest.mark.parametrize("durable", [False, True])
+def test_enumeration_is_scoped_bounded_paginated_and_metadata_only(
+    durable: bool, sql_repository: SqlCredentialEnvelopeRepository
+) -> None:
+    repository = sql_repository if durable else InMemoryCredentialEnvelopeRepository()
+    vault = _populated(repository)
+    scope = CustodyScope.for_connection(_Loaded("org-a", "con_one"))
+
+    seen: list[int] = []
+    continuation: str | None = None
+    pages = 0
+    while True:
+        page = vault.list_references(scope, after=continuation, limit=2)
+        pages += 1
+        assert len(page.references) <= 2
+        seen += [reference.version for reference in page.references]
+        for reference in page.references:
+            # References and lifecycle metadata only: nothing that opens a key.
+            assert set(reference.model_dump()) == {
+                "secret_ref",
+                "credential_kind",
+                "version",
+                "created_at",
+            }
+            assert CANARY.decode() not in reference.model_dump_json()
+        continuation = page.continuation
+        if continuation is None:
+            break
+    # Only this tenant's, only this connection's, in order, none twice.
+    assert (seen, pages) == ([1, 2, 3, 4, 5], 3)
+
+    for limit in (0, 101, -1):
+        with pytest.raises(CustodyError, match="out of bounds"):
+            vault.list_references(scope, limit=limit)
+    empty = vault.list_references(
+        CustodyScope.for_connection(_Loaded("org-a", "con_none"))
+    )
+    assert empty.references == () and empty.continuation is None
+
+
+def test_scope_needs_a_loaded_connection_and_tokens_do_not_travel() -> None:
+    vault = _populated(InMemoryCredentialEnvelopeRepository())
+    # Naming an organization and a connection is not authorization.
+    with pytest.raises(CustodyError, match="derived from a loaded connection"):
+        CustodyScope(organization_id="org-a", connection_id="con_one", _mint=object())
+    with pytest.raises(TypeError):
+        CustodyScope("org-a", "con_one")  # type: ignore[call-arg]
+
+    one = CustodyScope.for_connection(_Loaded("org-a", "con_one"))
+    token = vault.list_references(one, limit=2).continuation
+    assert token is not None
+    for other in (("org-a", "con_two"), ("org-b", "con_one")):
+        with pytest.raises(CustodyError, match="not valid here"):
+            vault.list_references(
+                CustodyScope.for_connection(_Loaded(*other)), after=token
+            )
+    for forged in ("", "not-base64!", token[:-4] + "AAAA"):
+        with pytest.raises(CustodyError, match="not valid here"):
+            vault.list_references(one, after=forged)
+
+
+def test_enumeration_is_a_traversal_not_a_snapshot() -> None:
+    repository = InMemoryCredentialEnvelopeRepository()
+    vault = _populated(repository)
+    scope = CustodyScope.for_connection(_Loaded("org-a", "con_two"))
+    first = vault.list_references(scope, limit=1)
+    assert first.continuation is not None
+    # A writer lands a new envelope while the traversal is under way.
+    vault.put(
+        organization_id="org-a",
+        connection_id="con_two",
+        provider="provider",
+        credential_kind="oauth-token",
+        version=3,
+        material=CANARY,
+    )
+    rest = vault.list_references(scope, after=first.continuation)
+    # Seen here only because it sorts later; a traversal that had already
+    # finished would not have seen it. Finding late writes needs another pass.
+    assert [reference.version for reference in rest.references] == [2, 3]
+    again = vault.list_references(scope)
+    assert [reference.version for reference in again.references] == [1, 2, 3]
diff --git a/tests/test_revolut_credentials.py b/tests/test_revolut_credentials.py
index 105a61a..2299dbb 100644
--- a/tests/test_revolut_credentials.py
+++ b/tests/test_revolut_credentials.py
@@ -37,6 +37,8 @@ from app.connectors.revolut_auth import (
 from app.connectors.revolut_credentials import (
     ABANDONED,
     CANDIDATE,
+    UNRECORDED,
+    CandidateRefused,
     CleanupObligation,
     CredentialProblem,
     CredentialState,
@@ -938,11 +940,13 @@ def test_cleanup_may_bar_a_candidate_only_once_its_attempt_has_ended(
 
     assert harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
     assert not harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
-    # Barred for good: neither its owner nor a re-recording can promote it.
+    # Barred for good. Its owner cannot promote it, and nobody can register it
+    # again: an abandoned reference never re-enters publication.
     assert not _promote(harness, state, "ref-a", "attempt")
-    harness.states.owe_cleanup(
-        state, secret_ref="ref-a", reason=CANDIDATE, now=NOW, claim_id="attempt"
-    )
+    with pytest.raises(CandidateRefused):
+        harness.states.owe_cleanup(
+            state, secret_ref="ref-a", reason=CANDIDATE, now=NOW, claim_id="attempt"
+        )
     assert not _promote(harness, state, "ref-a", "attempt")
     assert harness.state_row()["active_version"] == 1
 
@@ -1011,6 +1015,233 @@ def test_acceptance_landing_before_suspension_commits_cancels_it() -> None:
     assert harness.status() == "active"
 
 
+# ---------------------------------------------------------------------------
+# Acceptance cases from the elders' custody design ruling (2026-09-21).
+# ---------------------------------------------------------------------------
+
+
+def _stray(harness: Harness, version: int = 9) -> str:
+    """An envelope in custody that no pointer names and nothing recorded."""
+
+    return harness.vault.put(
+        organization_id=ORG,
+        connection_id=CONNECTION,
+        provider="revolut_business",
+        credential_kind="oauth-token",
+        version=version,
+        material=b"synthetic-grant",
+    ).handle
+
+
+def test_writer_upgrades_a_reference_enumeration_saw_first_and_promotes_it() -> None:
+    """Cleanup overlaps registration, ordering one: the scan gets there first."""
+
+    harness = Harness()
+    state = _sent_attempt(harness)
+    candidate = _stray(harness, version=2)  # put() done, not yet registered
+
+    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    assert (report.examined, report.deleted, report.retained) == (3, 0, 3)
+    owed = {
+        item.secret_ref: item.reason
+        for item in harness.states.cleanup_owed(
+            organization_id=ORG, connection_id=CONNECTION
+        )
+    }
+    assert owed == {candidate: UNRECORDED}
+    assert candidate in _envelope_refs(harness)  # a live writer could own it
+
+    # The rightful writer claims it, atomically verifying its entitlement.
+    harness.states.owe_cleanup(
+        state, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="attempt"
+    )
+    assert _promote(harness, state, candidate, "attempt")
+    assert harness.state_row()["active_secret_ref"] == candidate
+    assert candidate in _envelope_refs(harness)
+
+
+def test_cleanup_that_wins_first_stops_the_writer_before_promotion() -> None:
+    """Ordering two: the attempt ended, cleanup barred it, the writer is late."""
+
+    harness = Harness()
+    state = _sent_attempt(harness)
+    candidate = _stray(harness, version=2)
+    harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    assert candidate in _envelope_refs(harness)
+
+    assert harness.states.mark_unknown(state, claim_id="attempt", now=NOW)
+    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    assert report.deleted == 1 and candidate not in _envelope_refs(harness)
+
+    with pytest.raises(CandidateRefused):
+        harness.states.owe_cleanup(
+            state, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="attempt"
+        )
+    assert not _promote(harness, state, candidate, "attempt")
+    assert harness.state_row()["active_version"] == 1
+
+
+@pytest.mark.parametrize(
+    "stale", ["unknown", "other_claim", "older_version", "revoked", "never_sent"]
+)
+def test_a_stale_or_unknown_attempt_can_neither_register_nor_promote(
+    stale: str,
+) -> None:
+    harness = Harness()
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert harness.states.claim(state, claim_id="attempt", now=NOW)
+    if stale != "never_sent":
+        assert harness.states.mark_sent(state, claim_id="attempt", now=NOW)
+    claim, seen = "attempt", state
+    if stale == "unknown":
+        assert harness.states.mark_unknown(state, claim_id="attempt", now=NOW)
+    elif stale == "other_claim":
+        claim = "someone-else"
+    elif stale == "older_version":
+        seen = state.model_copy(update={"active_version": 7})
+    elif stale == "revoked":
+        harness.states.mark_revoked(
+            organization_id=ORG, connection_id=CONNECTION, now=NOW
+        )
+    candidate = _stray(harness, version=2)
+    with pytest.raises(CandidateRefused):
+        harness.states.owe_cleanup(
+            seen, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id=claim
+        )
+    assert not _promote(harness, seen, candidate, claim)
+    assert harness.state_row()["active_version"] == 1
+
+
+def test_refused_registration_makes_the_manager_give_up_before_promoting() -> None:
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    refresh = harness.gateway.refresh
+    promoted: list[object] = []
+    promote = harness.states.promote
+
+    def declared_unknown_meanwhile(**kwargs: object) -> TokenGrant | TokenFailure:
+        grant = refresh(**kwargs)  # type: ignore[arg-type]
+        current = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+        assert current is not None
+        harness.now += timedelta(minutes=10)
+        assert harness.states.mark_unknown(current, claim_id=None, now=harness.now)
+        return grant
+
+    def watched(*args: object, **kwargs: object) -> bool:
+        promoted.append(kwargs["secret_ref"])
+        return promote(*args, **kwargs)  # type: ignore[arg-type]
+
+    harness.gateway.refresh = declared_unknown_meanwhile  # type: ignore[method-assign]
+    harness.states.promote = watched  # type: ignore[method-assign]
+    assert harness.use() is CredentialProblem.SUSPENDED
+    # put() succeeded, registration was refused, promotion was never tried.
+    assert promoted == []
+    assert len(_envelope_refs(harness)) == 2 and _owed(harness) == set()
+    assert harness.state_row()["active_version"] == 1
+
+
+def test_enrollment_client_key_survives_reconciliation_without_any_state() -> None:
+    """Missing credential state must not imply garbage."""
+
+    harness = Harness()
+    pending = "con_revolut_pending"
+    key_ref = harness.vault.put(
+        organization_id=ORG,
+        connection_id=pending,
+        provider="revolut_business",
+        credential_kind="client-private-key",
+        version=1,
+        material=KEY,
+    )
+    # Before the connection row exists there is no scope, so nothing is listed.
+    nothing = harness.manager.reconcile(organization_id=ORG, connection_id=pending)
+    assert (nothing.examined, nothing.deleted) == (0, 0)
+
+    harness.connections.create(
+        ConnectionRecord.model_validate(
+            {
+                "connection_id": pending,
+                "organization_id": ORG,
+                "account_id": "member-one",
+                "provider": "revolut_business",
+                "connector_revision": "revolut-business-read@1",
+                "external_subject": f"pending:{pending}",
+                "external_display": "Revolut Business (pending)",
+                "granted_scopes": [],
+                "exposed_operations": ["revolut.business.accounts.list"],
+                "secret_ref": {"handle": key_ref.handle},
+                "status": "pending",
+                "created_at": NOW,
+                "updated_at": NOW,
+            }
+        )
+    )
+    # The first token envelope is written before its credential state row.
+    token_ref = harness.vault.put(
+        organization_id=ORG,
+        connection_id=pending,
+        provider="revolut_business",
+        credential_kind="oauth-token",
+        version=1,
+        material=b"synthetic-first-grant",
+    )
+    for _ in range(2):
+        report = harness.manager.reconcile(organization_id=ORG, connection_id=pending)
+        assert (report.examined, report.deleted, report.retained) == (2, 0, 2)
+    assert {key_ref.handle, token_ref.handle} <= _envelope_refs(harness)
+    assert _owed(harness) == set()  # nothing was even recorded against it
+
+
+def test_a_late_write_after_revocation_is_found_by_a_later_pass() -> None:
+    harness = Harness()
+    revoke_connection(
+        harness.connections,
+        organization_id=ORG,
+        connection_id=CONNECTION,
+        revoked_at=NOW,
+    )
+    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+    assert _envelope_refs(harness) == set()
+
+    # A writer that got its grant before the tombstone stores it afterwards,
+    # then dies before recording or discarding it.
+    late = _stray(harness, version=2)
+    assert late in _envelope_refs(harness)  # the earlier pass could not see it
+
+    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    assert (report.examined, report.deleted, report.retained) == (1, 1, 0)
+    assert _envelope_refs(harness) == set() and _owed(harness) == set()
+    assert "no remaining eligible references" in report.summary()
+    assert "A later pass may find" in report.summary()
+    assert "complete" not in report.summary().lower()
+
+
+def test_reconciliation_never_crosses_tenants_or_connections() -> None:
+    harness = Harness()
+    before = _envelope_refs(harness)
+    for organization, connection in (
+        ("org-other", CONNECTION),
+        (ORG, "con_someone_elses"),
+    ):
+        report = harness.manager.reconcile(
+            organization_id=organization, connection_id=connection
+        )
+        assert (report.examined, report.deleted) == (0, 0)
+    assert _envelope_refs(harness) == before and _owed(harness) == set()
+
+
+def test_active_connection_keeps_its_pointer_and_key_and_loses_only_strays() -> None:
+    harness = Harness()
+    stray = _stray(harness)
+    live = _envelope_refs(harness) - {stray}
+    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    # Idle: no writer is entitled to it, so the locked check lets it go.
+    assert (report.examined, report.deleted, report.retained) == (3, 1, 2)
+    assert _envelope_refs(harness) == live
+    assert harness.use() == f"{CANARY}-access-1"
+
+
 def _decode(segment: str) -> dict[str, object]:
     padded = segment + "=" * (-len(segment) % 4)
     decoded: dict[str, object] = json.loads(base64.urlsafe_b64decode(padded))
@@ -1185,7 +1416,7 @@ def test_migrations_are_broker_only_tenant_scoped_and_hold_no_credential() -> No
     assert cleanup.count("current_setting('zeoconnect.organization_id', true)") == 2
     # Nothing may be rewritten except the candidate-to-abandoned transition.
     assert "update" not in cleanup.split("grant select", 1)[1].split(";", 1)[0]
-    assert "grant update (reason) on public.credential_cleanup" in cleanup
+    assert "grant update (reason, claim_id) on public.credential_cleanup" in cleanup
     assert {column.name for column in credential_cleanup.columns} == {
         "organization_id",
         "connection_id",
@@ -1194,7 +1425,7 @@ def test_migrations_are_broker_only_tenant_scoped_and_hold_no_credential() -> No
         "claim_id",
         "created_at",
     }
-    for reason in (CANDIDATE, ABANDONED, "superseded", "revoked"):
+    for reason in (CANDIDATE, UNRECORDED, ABANDONED, "superseded", "revoked"):
         assert f"'{reason}'" in cleanup
     # Outstanding single-slot obligations are carried over before the drop.
     assert cleanup.index("insert into public.credential_cleanup") < cleanup.index(
diff --git a/tests/test_supabase_custody.py b/tests/test_supabase_custody.py
index 4e1ea86..831bad7 100644
--- a/tests/test_supabase_custody.py
+++ b/tests/test_supabase_custody.py
@@ -16,7 +16,7 @@ from app.custody import (
     InMemoryCredentialEnvelopeRepository,
     SupabaseVaultKeyWrapper,
 )
-from app.custody.envelope import CustodyError
+from app.custody.envelope import CustodyError, CustodyKeyMissing
 
 CANARY = b"CANARY-PROVIDER-CREDENTIAL-MUST-NOT-ENTER-VAULT"
 DEK = b"d" * 32
@@ -63,9 +63,11 @@ def test_unwrap_and_revoke_use_only_the_opaque_dek_reference() -> None:
     assert parameters["reference"] == str(DEK_REF)
     assert base64.b64decode(parameters["binding"]) == binding
 
-    transaction.execute.return_value = ScalarResult(True)
+    transaction.execute.return_value = ScalarResult("revoked")
     wrapper.revoke(DEK_REF.bytes, associated_data=binding)
-    assert "private.zeoconnect_revoke_dek" in str(transaction.execute.call_args.args[0])
+    assert "private.zeoconnect_revoke_dek_outcome" in str(
+        transaction.execute.call_args.args[0]
+    )
 
 
 def test_provider_credential_is_encrypted_before_supabase_wrap() -> None:
@@ -126,10 +128,51 @@ def test_unwrap_and_revoke_sql_failures_are_sanitized() -> None:
     assert CANARY.decode() not in str(revoke_error.value)
 
 
-def test_revoke_refuses_an_unknown_reference() -> None:
-    wrapper, _transaction = _wrapper(False)
-    with pytest.raises(CustodyError, match="unavailable"):
+@pytest.mark.parametrize("outcome", ["revoked", "already_revoked"])
+def test_revoke_is_idempotent_for_a_correctly_bound_key(outcome: str) -> None:
+    wrapper, transaction = _wrapper(outcome)
+    wrapper.revoke(DEK_REF.bytes, associated_data=b"binding")
+    statement = str(transaction.execute.call_args.args[0])
+    assert "private.zeoconnect_revoke_dek_outcome" in statement
+
+
+@pytest.mark.parametrize(
+    ("outcome", "error", "message"),
+    [
+        ("not_found", CustodyKeyMissing, "missing"),
+        ("binding_mismatch", CustodyError, "unavailable"),
+        ("something_new", CustodyError, "unavailable"),
+        (False, CustodyError, "unavailable"),
+        (None, CustodyError, "unavailable"),
+    ],
+)
+def test_revoke_refuses_everything_that_is_not_evidence_the_key_is_gone(
+    outcome: object, error: type[CustodyError], message: str
+) -> None:
+    wrapper, _transaction = _wrapper(outcome)
+    with pytest.raises(error, match=message) as refused:
         wrapper.revoke(DEK_REF.bytes, associated_data=b"binding")
+    # A missing reference is its own outcome, never "already revoked".
+    assert isinstance(refused.value, CustodyKeyMissing) == (outcome == "not_found")
+
+
+def test_revoke_outcome_function_is_broker_only_and_names_each_outcome() -> None:
+    sql = (
+        Path(__file__).parents[1]
+        / "supabase/migrations/20260921150000_idempotent_dek_revoke.sql"
+    ).read_text()
+    for outcome in ("revoked", "already_revoked", "not_found", "binding_mismatch"):
+        assert f"return '{outcome}'" in sql
+    # The binding is checked BEFORE an existing revocation is reported, so a
+    # wrong-scope caller never learns that a key was revoked.
+    assert sql.index("return 'binding_mismatch'") < sql.index(
+        "return 'already_revoked'"
+    )
+    assert "security definer" in sql and "set search_path = ''" in sql
+    assert "for update" in sql
+    assert "service_role, zeoconnect_web" in sql
+    assert "grant execute" in sql and "to zeoconnect_broker" in sql
+    assert "owner to zeoconnect_custody_owner" in sql
 
 
 def test_only_restricted_sql_functions_touch_the_decrypted_vault_view() -> None:
````


# G. Cumulative diff `05550cd6350d..6a3c194a3ff6`

````diff
 CHANGELOG.md                                       |  173 +++
 README.md                                          |    8 +-
 app/connections/availability.py                    |    8 +-
 app/connections/models.py                          |    3 +
 app/connections/repository.py                      |   28 +
 app/connectors/revolut_auth.py                     |  261 ++++
 app/connectors/revolut_credentials.py              | 1445 ++++++++++++++++++++
 app/custody/__init__.py                            |   12 +
 app/custody/envelope.py                            |  221 ++-
 app/custody/repository.py                          |   44 +-
 app/custody/supabase.py                            |   23 +-
 pyproject.toml                                     |    2 +-
 .../20260920190000_connection_credential_state.sql |   38 +
 .../20260920203000_credential_refresh_states.sql   |   24 +
 .../20260921020000_credential_suspension.sql       |   15 +
 ...260921033000_credential_cleanup_obligations.sql |   64 +
 .../20260921150000_idempotent_dek_revoke.sql       |   64 +
 ...60921151000_credential_envelope_enumeration.sql |    7 +
 tests/test_availability.py                         |    5 +-
 tests/test_connections.py                          |    5 +
 tests/test_custody.py                              |  235 +++-
 tests/test_revolut_credentials.py                  | 1442 +++++++++++++++++++
 tests/test_revolut_credentials_postgres.py         |  424 ++++++
 tests/test_supabase_custody.py                     |   55 +-
 uv.lock                                            |    4 +-
 25 files changed, 4581 insertions(+), 29 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index 457e6b0..df176e9 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -12,6 +12,179 @@ or authorize the admission of customer credentials.
 
 ## [Unreleased]
 
+### Custody: enumeration, reconciliation and idempotent revoke
+
+- **Pre-existing defect fixed.** `zeoconnect_revoke_dek` returned `false` alike
+  for a missing reference, a wrong binding and an ALREADY revoked key, and the
+  wrapper treated `false` as failure. A process that stopped between revoking a
+  key and deleting its envelope left that envelope undeletable for ever, for
+  every connector. `zeoconnect_revoke_dek_outcome` names the outcome and checks
+  the binding before reporting a prior revocation. `KeyWrapper.revoke` stays
+  "success or exception": a correctly bound key that is live or already revoked
+  succeeds; a wrong binding or backend failure raises `CustodyError`; a missing
+  reference raises the distinct `CustodyKeyMissing` and the envelope is kept.
+  The Cloud KMS wrapper keeps no per-key state and now says so.
+- **Enumeration** (`EnumerableCustody.list_references`), for every connector
+  and carrying no cleanup policy: bounded pages of references and lifecycle
+  metadata only, never ciphertext or key material. A `CustodyScope` cannot be
+  built from two strings; it is derived from a connection already loaded under
+  its tenant. Continuation tokens are bound to their scope. It is documented as
+  a traversal of changing data, not a snapshot. New index.
+- **Reconciliation** (Revolut): a repeatable pass that never claims deletion is
+  complete and reports "N examined, D deleted, P retained or pending". A
+  reference nothing points to is recorded as `unrecorded`, not deleted, and is
+  barred only under the credential-row lock when no writer is entitled to it.
+  Where no credential state exists (enrollment in progress) nothing is recorded
+  or deleted: missing state is not evidence of garbage.
+- **Candidate registration is verified.** It requires, under that lock, the
+  current claim id, the version seen, `sent` and an unrevoked, unsuspended row;
+  it may claim an `unrecorded` reference and can never revive an abandoned one.
+  A refused registration raises, so the writer gives up before promotion.
+- Not closed: a DEK reference created without its envelope. Atomic `put` is
+  ruled in as a separate custody change. **Complete credential deletion is not
+  proven.** Nothing here has run against PostgreSQL.
+
+### Revolut Business read path: revision-4 review finding R1c
+
+- **R1c, entitlement under the lock.** The drain read the credential row and
+  only then listed obligations, so it could judge a candidate recorded by a
+  newer attempt against a snapshot that predated it, bar that live candidate
+  and delete the only new grant. Whether a candidate may be barred is now
+  decided in one repository transaction: the credential row is locked, the
+  candidate's **own** attempt is judged against that current state, and only
+  then is the row turned into `abandoned`. A caller's snapshot plays no part.
+  Promotion locks the credential row first as well, so both use one lock order.
+- **Database qualification: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE.** No
+  container, VM or database venue is authorized. The PostgreSQL competing-worker
+  module and `make verify-custody-live` remain unexecuted; nothing about real
+  transactions, roles or row-level security is inferred from the unit suite.
+
+### Revolut Business read path: follow-up review findings R1b and R2b
+
+- **R1b, a live candidate is not garbage.** Candidates were recorded as ordinary
+  cleanup work, so an older worker still draining could delete a newer
+  candidate that was then promoted, leaving the active pointer on a deleted
+  envelope. A candidate row is now bound to its refresh attempt and is never
+  deleted while it is a candidate. Promotion deletes that row and cleanup turns
+  it into `abandoned`; both act on the one row inside their own transaction, so
+  exactly one wins. Cleanup attempts it only once the attempt can provably
+  never promote (left `sent` under that claim, revoked or suspended), and a
+  refused pointer move rolls the candidate delete back so it stays findable.
+- **R2b, every acceptance is recorded.** A successful read skipped recording
+  when the rejection count it had captured *before* the provider call was
+  zero, so a rejection arriving mid-call left stale evidence. The guard is
+  removed; the repository's version-ordering predicate decides. Suspension for
+  rejected tokens now carries the evidence threshold inside its update, so an
+  acceptance landing between the count and the write cancels it.
+- The cleanup migration backfills any outstanding `superseded_secret_ref` into
+  the obligations table before dropping the column, and grants the broker
+  `update (reason)` only, for the candidate-to-abandoned transition.
+- Both follow-up counterexamples are in the suite and pass, with tests for the
+  opposite ordering, row contention, rollback and the threshold race.
+
+### Revolut Business read path: independent review findings R1-R3
+
+- **R1, cleanup obligations.** A single superseded reference was overwritten
+  when its cleanup had failed twice, leaving a credential envelope that a later
+  healthy revocation could not find. Envelopes awaiting deletion are now rows
+  in `credential_cleanup`, one each, acknowledged only after custody confirms
+  deletion and never overwritten. Promotion makes the superseded envelope owed
+  in the same transaction; candidates are owed until promoted; revocation owes
+  the active token and the key *before* deleting anything, then drains, so a
+  revocation during a custody outage loses nothing. The live pointer and key
+  of an unrevoked connection are never drained. Residual, documented: custody
+  mints the handle inside `put()`, so a process dying before the obligation row
+  commits still leaves one unreferenced envelope; closing that needs a custody
+  change.
+- **R2, evidence per version.** Rejections were counted per caller, so three
+  workers rejecting one new token suspended the connection after a single
+  refresh. Evidence is now bound to the token version the provider actually
+  saw (carried out of the call, which can move to a newer version), counted at
+  most once per version; older observations change nothing, and an acceptance
+  clears the evidence only if no newer version has since been rejected.
+- **R3, revocation wins.** Suspension replaced a whole stale connection record
+  and could erase a completed revocation. `ConnectionRepository` gains
+  `replace_if_status`, whose status check is part of the update; suspension
+  uses it, never applies to a tombstoned credential row, and reports the
+  durable state that won.
+- The reviewer's three counterexamples are in the test suite and pass.
+
+### Revolut Business read path: unknown stays blocked
+
+- The five-minute recovery from `unknown` is removed. Local deadlines bound how
+  long this service waits; they are not evidence of when the provider stops
+  processing a lost request. `unknown` is never claimable again: no refresh,
+  lease takeover or repeated request clears it because time elapsed.
+- While the provider still accepts the current token, reads continue. When a
+  refresh would be needed, access is suspended with reason `outcome_unknown`.
+- A suspension records what this service observed (`grant_refused`,
+  `tokens_rejected`, `outcome_unknown`), never a diagnosis; none establishes
+  revoked consent. `CredentialProblem` now separates `SUSPENDED`, `REVOKED` and
+  `UNAVAILABLE`. The first observed reason is kept.
+- Nothing in the credential module lifts `unknown` or a suspension. The
+  **proposed** recovery is to revoke the connection and enroll a new one with a
+  new certificate and client id. It is a procedure requiring qualification, not
+  a provider guarantee: revoking here is local and does not remove the old
+  registration at Revolut (only the member deleting that certificate does), and
+  a distinct local binding does not by itself prove that a late refresh of the
+  old registration cannot affect the replacement. In-place reauthorization is
+  not offered for the same unverified reason.
+- Reads served while `unknown` use only the existing grant and current token:
+  no implicit refresh, revocation and suspension honoured, safe failure on
+  rejection. They do not establish synchronization with the provider.
+
+### Revolut Business read path: unknown provider outcome
+
+- Review found that compare-and-set fences the database, not Revolut: a worker
+  whose lease expired mid-request could still refresh at the provider and
+  invalidate a newer token. A refresh now records whether its request could
+  have escaped (`idle`, `claimed`, `sent`, `unknown`). Lease expiry only takes
+  over an **unsent** claim. A `sent` request is never refreshed over; when
+  overdue it becomes `unknown`, which permits exactly one recovery after a
+  five-minute quarantine, and repair if that outcome is lost too.
+- The token endpoint distinguishes `unavailable` (nothing reached the
+  provider) from `unknown` (timeout after send, 5xx, unusable 200 body) and
+  enforces a total response deadline.
+- Revocation writes a tombstone before reading anything and keeps the row, so
+  a refresh completing afterwards cannot promote or re-create credentials.
+- Promotion records the superseded envelope in the same statement; a cleanup
+  failure leaves it for the next refresh and never undoes the promotion. A
+  losing worker deletes only its own candidate envelope.
+- One refresh per logical operation, including the proactive one. A rejected
+  fresh token is not proof that consent needs repair, since an overlapping
+  refresh can explain it; repair follows a refused grant or three consecutive
+  separately issued tokens rejected with none accepted between.
+- Competing-worker tests on independent PostgreSQL connections are added as
+  opt-in. They have **not been executed**: no local PostgreSQL was available.
+
+### Revolut Business read path: credential custody and coordinated refresh
+
+- A connection's `secret_ref` is frozen by the broker kernel after first use,
+  so it names the immutable client-key envelope and rotating tokens live behind
+  a separate versioned pointer, `connection_credential_state`. The table holds
+  custody references and clocks only, is broker-only and tenant-scoped.
+- Revolut invalidates the previous access token on refresh. One worker takes a
+  60-second lease, refreshes, writes the next envelope version and advances the
+  pointer by compare-and-set; others wait a bounded time for that result. No
+  lock spans the provider call, and a lost swap discards its own token.
+- A token the provider rejects gets exactly one refresh and one repeat. Only a
+  refused grant, or a fresh token being rejected, moves the connection to
+  repair-required. An outage changes nothing.
+- The client key, self-signed certificate and RS256 client assertion use the
+  already-locked `cryptography` package. The token endpoint is one of two fixed
+  origins and reports refusal and unavailability as values, because custody
+  flattens every exception raised inside its callback.
+- Nothing calls this yet: no enrollment, dispatcher or route exists.
+
+### Revolut Business read path: vocabulary
+
+- The Core source override moves to merged `main` (`355810c8`), which carries
+  the read-only Revolut Business client and the hosted service registry.
+- `Provider.REVOLUT_BUSINESS` and `ConnectionStatus.PENDING` are added. A
+  pending connection has a stable identity but permits no operation, and its
+  availability reports consent as required. No enrollment, route or provider
+  call exists yet.
+
 ### Connection setup candidate
 
 - Render shared Core setup metadata through the existing Web profile and Jinja2
diff --git a/README.md b/README.md
index 5bf63f6..21fde0f 100644
--- a/README.md
+++ b/README.md
@@ -55,10 +55,10 @@ explicit broker composition and qualified connections; no live admission or
 final sending is enabled by this code alone.
 
 The package requirement remains `zeocore==0.11.0`, while this integration
-candidate locks the new setup contracts to Core commit
-`1fe8981dc308d848e08971d01897f21eae8b399a` through `tool.uv.sources`.
-That source revision is under independent review in Core PR #68; it is not the
-published 0.11.0 artifact. Replace the source override with its reviewed PyPI
+candidate locks Core commit `355810c8a8b32c056ab6976115bb8869a316940b` through
+`tool.uv.sources`. That revision is merged Core `main` and adds the setup
+contracts, the read-only Revolut Business client and the hosted service
+registry; it is not the published 0.11.0 artifact. Replace the source override with its reviewed PyPI
 release before production. The preceding compatibility change separately passed
 the same service gate against released 0.10.0 and 0.11.0.
 
diff --git a/app/connections/availability.py b/app/connections/availability.py
index 006f8bb..411e93d 100644
--- a/app/connections/availability.py
+++ b/app/connections/availability.py
@@ -47,8 +47,12 @@ def connection_availability(
                 blockers = (BlockerCode.REVOKED,)
             elif connection.status is ConnectionStatus.REPAIR_REQUIRED:
                 blockers = (BlockerCode.REPAIR_REQUIRED,)
-            elif not set(requirement.operations).issubset(
-                connection.exposed_operations
+            elif (
+                # A pending enrollment lists operations it cannot yet perform.
+                connection.status is ConnectionStatus.PENDING
+                or not set(requirement.operations).issubset(
+                    connection.exposed_operations
+                )
             ):
                 blockers = (BlockerCode.CONSENT_REQUIRED,)
             state = "blocked" if blockers else "satisfied"
diff --git a/app/connections/models.py b/app/connections/models.py
index cbf61cd..c15ec3d 100644
--- a/app/connections/models.py
+++ b/app/connections/models.py
@@ -14,9 +14,12 @@ class Provider(StrEnum):
     BLUESKY = "bluesky"
     HUBSPOT = "hubspot"
     KIT = "kit"
+    REVOLUT_BUSINESS = "revolut_business"
 
 
 class ConnectionStatus(StrEnum):
+    # Enrollment has begun but nothing is permitted until verified activation.
+    PENDING = "pending"
     ACTIVE = "active"
     REPAIR_REQUIRED = "repair_required"
     REVOKED = "revoked"
diff --git a/app/connections/repository.py b/app/connections/repository.py
index 39bb550..d44ada5 100644
--- a/app/connections/repository.py
+++ b/app/connections/repository.py
@@ -29,6 +29,17 @@ class ConnectionRepository(Protocol):
 
     def replace(self, connection: ConnectionRecord) -> None: ...
 
+    def replace_if_status(
+        self, connection: ConnectionRecord, *, expected: ConnectionStatus
+    ) -> bool:
+        """Replace only while the stored status is still ``expected``.
+
+        The check is part of the update itself, so a writer holding a stale
+        read cannot overwrite a transition that already won, such as a
+        revocation. ``False`` means another state won; re-read it.
+        """
+        ...
+
 
 class SqlConnectionRepository:
     """SQL adapter whose every query includes the trusted organization."""
@@ -91,6 +102,23 @@ class SqlConnectionRepository:
         if result.rowcount != 1:
             raise ConnectionRepositoryError("connection is unavailable")
 
+    def replace_if_status(
+        self, connection: ConnectionRecord, *, expected: ConnectionStatus
+    ) -> bool:
+        statement = (
+            update(connections)
+            .where(
+                and_(
+                    connections.c.organization_id == connection.organization_id,
+                    connections.c.connection_id == connection.connection_id,
+                    connections.c.status == expected.value,
+                )
+            )
+            .values(_values(connection))
+        )
+        with self._engine.begin() as transaction:
+            return transaction.execute(statement).rowcount == 1
+
 
 def _values(connection: ConnectionRecord) -> dict[str, object]:
     document = connection.model_dump(mode="json")
diff --git a/app/connectors/revolut_auth.py b/app/connectors/revolut_auth.py
new file mode 100644
index 0000000..8d5bd37
--- /dev/null
+++ b/app/connectors/revolut_auth.py
@@ -0,0 +1,261 @@
+"""Revolut Business client key, certificate, assertion and fixed token endpoint.
+
+Everything that handles the private key runs inside a custody callback, where
+any raised exception is flattened to one generic failure. The gateway therefore
+reports refusal and unavailability as values, never as exceptions.
+"""
+
+from __future__ import annotations
+
+import base64
+import json
+import time
+from collections.abc import Callable
+from datetime import datetime, timedelta
+from typing import Literal, Protocol
+
+import httpx
+from cryptography import x509
+from cryptography.hazmat.primitives import hashes, serialization
+from cryptography.hazmat.primitives.asymmetric import padding, rsa
+from cryptography.x509.oid import NameOID
+from pydantic import BaseModel, ConfigDict, Field, SecretStr, ValidationError
+from zeo_core.integrations.revolut import RevolutEnvironment
+
+_TOKEN_URLS = {
+    RevolutEnvironment.PRODUCTION: "https://b2b.revolut.com/api/1.0/auth/token",
+    RevolutEnvironment.SANDBOX: "https://sandbox-b2b.revolut.com/api/1.0/auth/token",
+}
+_ASSERTION_TYPE = "urn:ietf:params:oauth:client-assertion-type:jwt-bearer"
+_ASSERTION_AUDIENCE = "https://revolut.com"
+_ASSERTION_LIFETIME = timedelta(seconds=120)
+_CERTIFICATE_LIFETIME = timedelta(days=5 * 365)
+_MAX_TOKEN_RESPONSE_BYTES = 64 * 1024
+# Per-phase limits plus a total read deadline keep one request well inside the
+# window after which its outcome is declared unknown.
+_PHASE_TIMEOUT_SECONDS = 10.0
+_RESPONSE_DEADLINE_SECONDS = 30.0
+
+
+class TokenGrant(BaseModel):
+    model_config = ConfigDict(frozen=True, extra="ignore")
+
+    access_token: SecretStr = Field(min_length=1)
+    # Revolut returns a refresh token on exchange and may omit it on refresh.
+    refresh_token: SecretStr | None = None
+    expires_in: int = Field(gt=0, le=24 * 60 * 60)
+
+
+class TokenFailure(BaseModel):
+    """Why no grant was obtained. The three kinds are not interchangeable.
+
+    ``refused``      the provider answered and rejected the grant itself.
+    ``unavailable``  the provider did not process it: nothing was sent, or it
+                     answered with a status that precedes grant processing.
+    ``unknown``      the request may have been processed but the answer was
+                     lost or unusable. A refresh may have invalidated the
+                     current access token, so this must never be retried as if
+                     nothing happened.
+    """
+
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    kind: Literal["refused", "unavailable", "unknown"]
+
+
+class RevolutTokenGateway(Protocol):
+    def exchange(
+        self,
+        *,
+        environment: RevolutEnvironment,
+        client_id: str,
+        issuer: str,
+        private_key_pem: bytes,
+        code: SecretStr,
+        now: datetime,
+    ) -> TokenGrant | TokenFailure: ...
+
+    def refresh(
+        self,
+        *,
+        environment: RevolutEnvironment,
+        client_id: str,
+        issuer: str,
+        private_key_pem: bytes,
+        refresh_token: SecretStr,
+        now: datetime,
+    ) -> TokenGrant | TokenFailure: ...
+
+
+def generate_client_key() -> bytes:
+    key = rsa.generate_private_key(public_exponent=65537, key_size=2048)
+    return key.private_bytes(
+        serialization.Encoding.PEM,
+        serialization.PrivateFormat.PKCS8,
+        serialization.NoEncryption(),
+    )
+
+
+def _private_key(private_key_pem: bytes) -> rsa.RSAPrivateKey:
+    key = serialization.load_pem_private_key(private_key_pem, password=None)
+    if not isinstance(key, rsa.RSAPrivateKey):
+        raise ValueError("Revolut client key must be RSA")
+    return key
+
+
+def public_certificate(
+    private_key_pem: bytes, *, common_name: str, now: datetime
+) -> str:
+    """Self-signed certificate the member registers in Revolut Business."""
+
+    key = _private_key(private_key_pem)
+    name = x509.Name([x509.NameAttribute(NameOID.COMMON_NAME, common_name)])
+    certificate = (
+        x509.CertificateBuilder()
+        .subject_name(name)
+        .issuer_name(name)
+        .public_key(key.public_key())
+        .serial_number(x509.random_serial_number())
+        .not_valid_before(now - timedelta(minutes=5))
+        .not_valid_after(now + _CERTIFICATE_LIFETIME)
+        .sign(key, hashes.SHA256())
+    )
+    return certificate.public_bytes(serialization.Encoding.PEM).decode("ascii")
+
+
+def _segment(value: bytes) -> bytes:
+    return base64.urlsafe_b64encode(value).rstrip(b"=")
+
+
+def client_assertion(
+    private_key_pem: bytes, *, client_id: str, issuer: str, now: datetime
+) -> str:
+    """RS256 JWT: ``iss`` is the registered redirect domain, ``sub`` the client."""
+
+    claims = {
+        "iss": issuer,
+        "sub": client_id,
+        "aud": _ASSERTION_AUDIENCE,
+        "exp": int((now + _ASSERTION_LIFETIME).timestamp()),
+    }
+    signing_input = b".".join(
+        _segment(json.dumps(part, separators=(",", ":"), sort_keys=True).encode())
+        for part in ({"alg": "RS256", "typ": "JWT"}, claims)
+    )
+    signature = _private_key(private_key_pem).sign(
+        signing_input, padding.PKCS1v15(), hashes.SHA256()
+    )
+    return (signing_input + b"." + _segment(signature)).decode("ascii")
+
+
+class HttpRevolutTokenGateway:
+    """A caller may inject an HTTP transport, never a token endpoint URL."""
+
+    def __init__(
+        self,
+        *,
+        transport: httpx.BaseTransport | None = None,
+        monotonic: Callable[[], float] = time.monotonic,
+    ) -> None:
+        self._monotonic = monotonic
+        self._http = httpx.Client(
+            transport=transport,
+            timeout=_PHASE_TIMEOUT_SECONDS,
+            trust_env=False,
+            follow_redirects=False,
+        )
+
+    def close(self) -> None:
+        self._http.close()
+
+    def exchange(
+        self,
+        *,
+        environment: RevolutEnvironment,
+        client_id: str,
+        issuer: str,
+        private_key_pem: bytes,
+        code: SecretStr,
+        now: datetime,
+    ) -> TokenGrant | TokenFailure:
+        return self._grant(
+            environment,
+            {"grant_type": "authorization_code", "code": code.get_secret_value()},
+            client_assertion(
+                private_key_pem, client_id=client_id, issuer=issuer, now=now
+            ),
+        )
+
+    def refresh(
+        self,
+        *,
+        environment: RevolutEnvironment,
+        client_id: str,
+        issuer: str,
+        private_key_pem: bytes,
+        refresh_token: SecretStr,
+        now: datetime,
+    ) -> TokenGrant | TokenFailure:
+        return self._grant(
+            environment,
+            {
+                "grant_type": "refresh_token",
+                "refresh_token": refresh_token.get_secret_value(),
+            },
+            client_assertion(
+                private_key_pem, client_id=client_id, issuer=issuer, now=now
+            ),
+        )
+
+    def _grant(
+        self, environment: RevolutEnvironment, form: dict[str, str], assertion: str
+    ) -> TokenGrant | TokenFailure:
+        content = bytearray()
+        started = self._monotonic()
+        try:
+            with self._http.stream(
+                "POST",
+                _TOKEN_URLS[RevolutEnvironment(environment)],
+                data={
+                    **form,
+                    "client_assertion_type": _ASSERTION_TYPE,
+                    "client_assertion": assertion,
+                },
+                headers={"Accept": "application/json"},
+            ) as response:
+                status = response.status_code
+                # A refusal body can quote the grant; it is never read.
+                if status == 200:
+                    for chunk in response.iter_bytes():
+                        content += chunk
+                        if (
+                            len(content) > _MAX_TOKEN_RESPONSE_BYTES
+                            or self._monotonic() - started > _RESPONSE_DEADLINE_SECONDS
+                        ):
+                            # The grant was issued; only its delivery failed.
+                            return TokenFailure(kind="unknown")
+        except httpx.ConnectError, httpx.ConnectTimeout, httpx.PoolTimeout:
+            return TokenFailure(kind="unavailable")  # nothing reached the provider
+        except httpx.HTTPError:
+            return TokenFailure(kind="unknown")
+        if status in {400, 401}:
+            return TokenFailure(kind="refused")
+        if status >= 500:
+            return TokenFailure(kind="unknown")  # may have failed after processing
+        if status != 200:
+            return TokenFailure(kind="unavailable")
+        try:
+            return TokenGrant.model_validate_json(bytes(content))
+        except ValidationError:
+            return TokenFailure(kind="unknown")
+
+
+__all__ = [
+    "HttpRevolutTokenGateway",
+    "RevolutTokenGateway",
+    "TokenFailure",
+    "TokenGrant",
+    "client_assertion",
+    "generate_client_key",
+    "public_certificate",
+]
diff --git a/app/connectors/revolut_credentials.py b/app/connectors/revolut_credentials.py
new file mode 100644
index 0000000..6138212
--- /dev/null
+++ b/app/connectors/revolut_credentials.py
@@ -0,0 +1,1445 @@
+"""Versioned Revolut token custody with one coordinated refresh per connection.
+
+A connection's ``secret_ref`` is frozen by the broker kernel after first use, so
+it always names the immutable client-key envelope. Rotating tokens live behind
+this separate pointer: each refresh writes a new candidate envelope and promotes
+the pointer only if nothing else moved it.
+
+Revolut invalidates the previous access token on refresh. Database fencing can
+stop a stale worker from *writing*, but it cannot stop that worker's request
+from reaching Revolut and invalidating a newer token. So the lifecycle records
+whether a request could have escaped:
+
+``idle``     nothing in progress.
+``claimed``  lease taken, request not yet sent. A stale claim is safe to take
+             over, because nothing reached the provider.
+``sent``     the request may be at the provider. Lease expiry NEVER authorizes
+             another refresh from this state.
+``unknown``  the outcome was lost (crash, lost response, late worker). This
+             state is BLOCKED: no refresh, lease takeover or retry may clear it
+             because time elapsed. Local deadlines bound how long this service
+             waits; they say nothing about when the provider stops processing.
+             The current token keeps serving reads while the provider accepts
+             it. Once a refresh would be needed, access is suspended.
+
+A suspension records why access stopped, never a diagnosis of the grant.
+
+Nothing in this module lifts ``unknown`` or a suspension. The PROPOSED recovery
+is to revoke this connection and enroll a new one with a new certificate and
+client id. That is a procedure requiring qualification, not a guarantee:
+
+* Revoking here is LOCAL. It destroys this service's credentials and refuses
+  further use. It does not remove the old registration at the provider; only
+  the member deleting that certificate in Revolut Business does.
+* A new certificate and client id give a distinct local binding. That does not
+  by itself prove that a late refresh of the old registration cannot affect
+  the replacement. Until that isolation is established against the provider,
+  recovery must not be described as complete.
+
+Reads served while ``unknown`` use only the existing grant and the current
+token: they never refresh implicitly, they honour revocation and suspension,
+and they fail safely when the provider rejects the token. They do not
+establish that this service and the provider agree about the token.
+
+Envelopes awaiting deletion are durable obligations in ``credential_cleanup``,
+one row each, acknowledged only after custody confirms the deletion and never
+overwritten. Promotion makes the superseded envelope owed in the same
+transaction. Revocation owes the active token and the key before deleting
+anything, then drains.
+
+A new envelope is recorded as a live ``candidate`` bound to its refresh attempt.
+A candidate is not garbage and is never deleted as one. Promotion deletes its
+row and cleanup turns it into ``abandoned``; both act on that single row inside
+their own transaction, so exactly one wins. Cleanup only tries once the attempt
+can provably never promote, and even then the row transition decides.
+
+Known residual window: custody mints the envelope handle inside ``put()``, so a
+process dying between ``put()`` returning and the obligation row committing
+leaves one unreferenced ciphertext envelope. Closing that needs a custody
+change (a caller-supplied handle, or lookup by connection), which is outside
+this module.
+
+No lock is held across the provider call.
+"""
+
+from __future__ import annotations
+
+import json
+import time
+from collections.abc import Callable
+from datetime import UTC, datetime, timedelta
+from enum import StrEnum
+from typing import Protocol
+
+from pydantic import BaseModel, ConfigDict, Field, SecretStr, field_validator
+from sqlalchemy import (
+    Column,
+    DateTime,
+    Engine,
+    Integer,
+    String,
+    Table,
+    and_,
+    delete,
+    insert,
+    or_,
+    select,
+    update,
+)
+from sqlalchemy.engine import Connection, RowMapping
+from sqlalchemy.exc import IntegrityError
+from sqlalchemy.sql import ColumnElement, Update, text
+from zeo_core.contracts.connections import SecretRef
+from zeo_core.integrations.revolut import RevolutEnvironment
+
+from app.connections.models import ConnectionStatus, Provider
+from app.connections.repository import ConnectionRepository
+from app.connections.schema import metadata
+from app.connectors.revolut_auth import RevolutTokenGateway, TokenFailure, TokenGrant
+from app.custody import CustodyScope, EnumerableCustody
+from app.custody.envelope import CustodyError
+
+TOKEN_KIND = "oauth-token"
+REFRESH_BEFORE_EXPIRY = timedelta(minutes=5)
+# How long a claim may sit unsent before another worker may take it over.
+CLAIM_LEASE = timedelta(seconds=60)
+# A request lives at most ~60 s (see the gateway's phase and read limits). Past
+# this, a worker still marked ``sent`` is presumed lost and its outcome unknown.
+SENT_GRACE = timedelta(seconds=120)
+# One rejected fresh token can be explained by an overlapping refresh. Several
+# consecutive, separately issued tokens all being rejected is grounds to stop
+# trying, though still not proof of what the provider or the member did.
+REJECTED_VERSIONS_BEFORE_SUSPENSION = 3
+_WAIT_ATTEMPTS = 5
+_WAIT_SECONDS = 0.5
+
+
+class RefreshState(StrEnum):
+    IDLE = "idle"
+    CLAIMED = "claimed"
+    SENT = "sent"
+    UNKNOWN = "unknown"
+
+
+class SuspensionReason(StrEnum):
+    """What this service observed. None of these establishes revoked consent."""
+
+    GRANT_REFUSED = "grant_refused"
+    TOKENS_REJECTED = "tokens_rejected"
+    OUTCOME_UNKNOWN = "outcome_unknown"
+
+
+credential_state = Table(
+    "connection_credential_state",
+    metadata,
+    Column("organization_id", String(200), primary_key=True),
+    Column("connection_id", String(220), primary_key=True),
+    Column("provider", String(100), nullable=False),
+    Column("key_secret_ref", String(300), nullable=False),
+    Column("active_version", Integer, nullable=False),
+    Column("active_secret_ref", String(300), nullable=False),
+    Column("access_expires_at", DateTime(timezone=True), nullable=False),
+    Column("refresh_claim_id", String(100), nullable=True),
+    Column("refresh_claimed_at", DateTime(timezone=True), nullable=True),
+    Column("suspended_at", DateTime(timezone=True), nullable=True),
+    Column("suspended_reason", String(40), nullable=True),
+    Column("updated_at", DateTime(timezone=True), nullable=False),
+    Column("refresh_state", String(20), nullable=False, default="idle"),
+    Column("refresh_sent_at", DateTime(timezone=True), nullable=True),
+    Column("rejected_versions", Integer, nullable=False, default=0),
+    Column("last_rejected_version", Integer, nullable=True),
+    Column("revoked_at", DateTime(timezone=True), nullable=True),
+)
+_c = credential_state.c
+
+# Every envelope awaiting deletion is its own durable row, acknowledged one by
+# one. Nothing here is ever overwritten, so a repeated cleanup failure cannot
+# lose track of a credential envelope.
+credential_cleanup = Table(
+    "credential_cleanup",
+    metadata,
+    Column("organization_id", String(200), primary_key=True),
+    Column("secret_ref", String(300), primary_key=True),
+    Column("connection_id", String(220), nullable=False, index=True),
+    Column("reason", String(20), nullable=False),
+    # Set only for ``candidate`` rows: the refresh attempt that may promote it.
+    Column("claim_id", String(100), nullable=True),
+    Column("created_at", DateTime(timezone=True), nullable=False),
+)
+_k = credential_cleanup.c
+
+# A ``candidate`` row is NOT garbage: its envelope may still be promoted. It is
+# never deleted while it has that reason. Promotion and cleanup contend for the
+# same row, so exactly one of them can win:
+#   promotion  DELETEs the row WHERE reason = 'candidate'
+#   cleanup    UPDATEs it to 'abandoned' WHERE reason = 'candidate'
+# Whichever commits first leaves the other matching zero rows.
+CANDIDATE = "candidate"
+ABANDONED = "abandoned"
+# Found by enumeration with no pointer and no record. NOT garbage: it may be a
+# candidate whose writer is between put() and registering it.
+UNRECORDED = "unrecorded"
+
+
+class CandidateRefused(RuntimeError):
+    """This writer is not currently entitled to register that envelope.
+
+    Raised, never returned, so a caller cannot carry on to promotion by
+    ignoring a flag. Possessing an envelope reference entitles nobody.
+    """
+
+
+class CredentialState(BaseModel):
+    """Pointers and clocks only; no credential material is ever stored here."""
+
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    organization_id: str
+    connection_id: str
+    provider: str
+    key_secret_ref: str
+    active_version: int = Field(gt=0)
+    active_secret_ref: str
+    access_expires_at: datetime
+    refresh_claim_id: str | None = None
+    refresh_claimed_at: datetime | None = None
+    suspended_at: datetime | None = None
+    suspended_reason: SuspensionReason | None = None
+    updated_at: datetime
+    refresh_state: RefreshState = RefreshState.IDLE
+    refresh_sent_at: datetime | None = None
+    # Consecutive token VERSIONS rejected, not callers: each version counts
+    # once, however many workers observe it.
+    rejected_versions: int = Field(default=0, ge=0)
+    last_rejected_version: int | None = None
+    revoked_at: datetime | None = None
+
+    @field_validator(
+        "access_expires_at",
+        "refresh_claimed_at",
+        "suspended_at",
+        "updated_at",
+        "refresh_sent_at",
+        "revoked_at",
+    )
+    @classmethod
+    def _utc(cls, value: datetime | None) -> datetime | None:
+        # SQLite returns naive values for timezone-aware columns.
+        if value is None or value.tzinfo is not None:
+            return value
+        return value.replace(tzinfo=UTC)
+
+    @property
+    def usable(self) -> bool:
+        return self.revoked_at is None and self.suspended_at is None
+
+
+class ScanReport(BaseModel):
+    """What one reconciliation pass did. Never a statement of completeness."""
+
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    finished_at: datetime
+    examined: int
+    deleted: int
+    retained: int
+
+    def summary(self) -> str:
+        outcome = (
+            "this scan found no remaining eligible references"
+            if self.retained == 0
+            else f"{self.retained} retained or pending"
+        )
+        return (
+            f"Scan finished at {self.finished_at.isoformat()}: {self.examined} "
+            f"references examined, {self.deleted} deleted; {outcome}. "
+            "A later pass may find envelopes written since."
+        )
+
+
+class CleanupObligation(BaseModel):
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    secret_ref: str
+    reason: str
+    claim_id: str | None = None
+
+
+class CredentialStateRepository(Protocol):
+    """Every transition is one compare-and-set; ``True`` means this caller won."""
+
+    def create(self, state: CredentialState) -> None: ...
+
+    def get(
+        self, *, organization_id: str, connection_id: str
+    ) -> CredentialState | None: ...
+
+    def claim(self, state: CredentialState, *, claim_id: str, now: datetime) -> bool:
+        """Take the lease from idle or from a stale claim that was never sent."""
+        ...
+
+    def mark_sent(
+        self, state: CredentialState, *, claim_id: str, now: datetime
+    ) -> bool: ...
+
+    def promote(
+        self,
+        state: CredentialState,
+        *,
+        claim_id: str,
+        secret_ref: str,
+        access_expires_at: datetime,
+        now: datetime,
+    ) -> bool:
+        """Advance the pointer for an unrevoked, unchanged version and own lease."""
+        ...
+
+    def release(self, state: CredentialState, *, claim_id: str) -> None: ...
+
+    def mark_unknown(
+        self, state: CredentialState, *, claim_id: str | None, now: datetime
+    ) -> bool:
+        """Own lost outcome (``claim_id``) or another worker's overdue ``sent``."""
+        ...
+
+    def owe_cleanup(
+        self,
+        state: CredentialState,
+        *,
+        secret_ref: str,
+        reason: str,
+        now: datetime,
+        claim_id: str | None = None,
+    ) -> None:
+        """Record an envelope's obligation. Idempotent and safe under races.
+
+        ``reason=CANDIDATE`` is a REGISTRATION and is verified: under a lock on
+        the credential row it requires the current claim id, the version the
+        writer saw, the ``sent`` state and an unrevoked, unsuspended row. It may
+        upgrade an ``unrecorded`` row for the same envelope; it can never
+        revive an ``abandoned`` one. Otherwise ``CandidateRefused`` is raised.
+        """
+        ...
+
+    def abandon_candidate(self, *, organization_id: str, secret_ref: str) -> bool:
+        """Bar a reference from publication only if no writer is entitled to it.
+
+        Entitlement and the transition are one transaction, serialized against
+        registration and promotion by the same credential-row lock, and judged
+        against the row as it is NOW, never a caller's snapshot:
+
+        * ``candidate``   refused while its own attempt is ``sent`` and usable;
+        * ``unrecorded``  refused while ANY attempt is ``sent`` and usable,
+          since that writer could still register it, and refused when the
+          credential row is missing: absent state is not evidence of garbage.
+
+        ``unknown`` does not mean the old process is gone. It means that
+        attempt has irrevocably lost permission to register or promote, which
+        both check the row for ``sent`` under its claim id. That is a local
+        fact, established by the state machine and not by elapsed time.
+        ``True`` means this call barred it.
+        """
+        ...
+
+    def relinquish(
+        self,
+        state: CredentialState,
+        *,
+        secret_ref: str,
+        claim_id: str,
+        now: datetime,
+    ) -> None:
+        """A writer gives up ITS OWN envelope after a refused registration.
+
+        Records it as abandoned whether or not enumeration had seen it. It
+        cannot touch a candidate registered under another claim id.
+        """
+        ...
+
+    def cleanup_owed(
+        self, *, organization_id: str, connection_id: str
+    ) -> tuple[CleanupObligation, ...]: ...
+
+    def cleanup_done(self, *, organization_id: str, secret_ref: str) -> None:
+        """Acknowledge ONE envelope, only after custody confirmed its deletion."""
+        ...
+
+    def note_rejected(self, state: CredentialState) -> int:
+        """Count ``state.active_version`` once; return the consecutive total.
+
+        An observation of a version no newer than one already counted changes
+        nothing, so late or duplicate observers cannot inflate the evidence.
+        """
+        ...
+
+    def note_accepted(self, state: CredentialState) -> None:
+        """Clear the evidence, unless a NEWER version has since been rejected."""
+        ...
+
+    def suspend(
+        self,
+        state: CredentialState,
+        *,
+        reason: SuspensionReason,
+        now: datetime,
+        min_rejections: int = 0,
+    ) -> None:
+        """Record the first observed reason; later ones never overwrite it.
+
+        ``min_rejections`` makes the evidence part of the update, so an
+        acceptance that lands after the count was read cancels the suspension.
+        """
+        ...
+
+    def mark_revoked(
+        self, *, organization_id: str, connection_id: str, now: datetime
+    ) -> None: ...
+
+
+class SqlCredentialStateRepository:
+    def __init__(self, engine: Engine) -> None:
+        self._engine = engine
+
+    def create(self, state: CredentialState) -> None:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, state.organization_id)
+            transaction.execute(
+                insert(credential_state).values(**state.model_dump(mode="python"))
+            )
+
+    def get(
+        self, *, organization_id: str, connection_id: str
+    ) -> CredentialState | None:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, organization_id)
+            row = (
+                transaction.execute(
+                    select(credential_state).where(_row(organization_id, connection_id))
+                )
+                .mappings()
+                .one_or_none()
+            )
+        return None if row is None else CredentialState.model_validate(dict(row))
+
+    def claim(self, state: CredentialState, *, claim_id: str, now: datetime) -> bool:
+        # ``sent`` and ``unknown`` are deliberately absent: no amount of elapsed
+        # time makes it safe to refresh over a request that may have escaped.
+        return self._changed(
+            state,
+            update(credential_state)
+            .where(
+                *_live(state),
+                or_(
+                    _c.refresh_state == RefreshState.IDLE,
+                    and_(
+                        # Unsent: nothing reached the provider, so takeover is safe.
+                        _c.refresh_state == RefreshState.CLAIMED,
+                        _c.refresh_claimed_at < now - CLAIM_LEASE,
+                    ),
+                ),
+            )
+            .values(
+                refresh_state=RefreshState.CLAIMED,
+                refresh_claim_id=claim_id,
+                refresh_claimed_at=now,
+                refresh_sent_at=None,
+            ),
+        )
+
+    def mark_sent(
+        self, state: CredentialState, *, claim_id: str, now: datetime
+    ) -> bool:
+        return self._changed(
+            state,
+            update(credential_state)
+            .where(
+                *_live(state),
+                _c.refresh_state == RefreshState.CLAIMED,
+                _c.refresh_claim_id == claim_id,
+            )
+            .values(refresh_state=RefreshState.SENT, refresh_sent_at=now),
+        )
+
+    def promote(
+        self,
+        state: CredentialState,
+        *,
+        claim_id: str,
+        secret_ref: str,
+        access_expires_at: datetime,
+        now: datetime,
+    ) -> bool:
+        statement = (
+            update(credential_state)
+            .where(
+                *_live(state),
+                _c.refresh_state == RefreshState.SENT,
+                _c.refresh_claim_id == claim_id,
+            )
+            .values(
+                active_version=state.active_version + 1,
+                active_secret_ref=secret_ref,
+                access_expires_at=access_expires_at,
+                refresh_state=RefreshState.IDLE,
+                refresh_claim_id=None,
+                refresh_claimed_at=None,
+                refresh_sent_at=None,
+                updated_at=now,
+            )
+        )
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, state.organization_id)
+            # Lock order is always credential row, then candidate row, here and
+            # in abandon_candidate, so the two can never deadlock or interleave.
+            _lock_credential_row(
+                transaction, state.organization_id, state.connection_id
+            )
+            # Win the candidate row first. If a cleanup worker already barred
+            # it, this matches nothing and the pointer is never moved onto an
+            # envelope that is being, or has been, deleted.
+            won_candidate = transaction.execute(
+                delete(credential_cleanup).where(
+                    _k.organization_id == state.organization_id,
+                    _k.secret_ref == secret_ref,
+                    _k.reason == CANDIDATE,
+                    _k.claim_id == claim_id,
+                )
+            )
+            if won_candidate.rowcount != 1:
+                return False
+            if transaction.execute(statement).rowcount != 1:
+                # Revoked, superseded or declared unknown meanwhile. Undo the
+                # delete above so the candidate stays durably findable.
+                transaction.rollback()
+                return False
+            _owe(transaction, state, state.active_secret_ref, "superseded", now)
+            return True
+
+    def release(self, state: CredentialState, *, claim_id: str) -> None:
+        self._changed(
+            state,
+            update(credential_state)
+            .where(_row_of(state), _c.refresh_claim_id == claim_id)
+            .values(
+                refresh_state=RefreshState.IDLE,
+                refresh_claim_id=None,
+                refresh_claimed_at=None,
+                refresh_sent_at=None,
+            ),
+        )
+
+    def mark_unknown(
+        self, state: CredentialState, *, claim_id: str | None, now: datetime
+    ) -> bool:
+        owner = (
+            _c.refresh_claim_id == claim_id
+            if claim_id is not None
+            else _c.refresh_sent_at < now - SENT_GRACE
+        )
+        return self._changed(
+            state,
+            update(credential_state)
+            .where(_row_of(state), _c.refresh_state == RefreshState.SENT, owner)
+            .values(
+                refresh_state=RefreshState.UNKNOWN,
+                refresh_claim_id=None,
+                refresh_claimed_at=None,
+                updated_at=now,
+            ),
+        )
+
+    def owe_cleanup(
+        self,
+        state: CredentialState,
+        *,
+        secret_ref: str,
+        reason: str,
+        now: datetime,
+        claim_id: str | None = None,
+    ) -> None:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, state.organization_id)
+            if reason != CANDIDATE:
+                _owe(transaction, state, secret_ref, reason, now)
+                return
+            owner = _lock_credential_row(
+                transaction, state.organization_id, state.connection_id
+            )
+            if (
+                claim_id is None
+                or not _attempt_is_live(owner, claim_id)
+                or owner is None
+                or owner["active_version"] != state.active_version
+            ):
+                raise CandidateRefused("this attempt may not register a candidate")
+            existing = transaction.execute(
+                select(_k.reason).where(
+                    _k.organization_id == state.organization_id,
+                    _k.secret_ref == secret_ref,
+                )
+            ).scalar_one_or_none()
+            if existing is None:
+                _owe(transaction, state, secret_ref, CANDIDATE, now, claim_id=claim_id)
+            elif existing == UNRECORDED:
+                # The rightful writer claims what enumeration had merely seen.
+                transaction.execute(
+                    update(credential_cleanup)
+                    .where(
+                        _k.organization_id == state.organization_id,
+                        _k.secret_ref == secret_ref,
+                        _k.reason == UNRECORDED,
+                    )
+                    .values(reason=CANDIDATE, claim_id=claim_id)
+                )
+            elif existing != CANDIDATE:
+                # Abandoned, or owed for deletion: it never re-enters publication.
+                raise CandidateRefused("this envelope is barred from publication")
+
+    def abandon_candidate(self, *, organization_id: str, secret_ref: str) -> bool:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, organization_id)
+            pending = (
+                transaction.execute(
+                    select(_k.connection_id, _k.claim_id, _k.reason).where(
+                        _k.organization_id == organization_id,
+                        _k.secret_ref == secret_ref,
+                        _k.reason.in_((CANDIDATE, UNRECORDED)),
+                    )
+                )
+                .mappings()
+                .one_or_none()
+            )
+            if pending is None:
+                return False
+            owner = _lock_credential_row(
+                transaction, organization_id, pending["connection_id"]
+            )
+            # Judged against the state as it is NOW, under the lock that
+            # registration and promotion also take.
+            if pending["reason"] == CANDIDATE:
+                if _attempt_is_live(owner, pending["claim_id"]):
+                    return False
+            elif owner is None or _attempt_is_live(owner, owner["refresh_claim_id"]):
+                # No state is not evidence of garbage, and any live writer could
+                # still register an envelope enumeration merely happened to see.
+                return False
+            return (
+                transaction.execute(
+                    update(credential_cleanup)
+                    .where(
+                        _k.organization_id == organization_id,
+                        _k.secret_ref == secret_ref,
+                        _k.reason == pending["reason"],
+                    )
+                    .values(reason=ABANDONED)
+                ).rowcount
+                == 1
+            )
+
+    def relinquish(
+        self,
+        state: CredentialState,
+        *,
+        secret_ref: str,
+        claim_id: str,
+        now: datetime,
+    ) -> None:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, state.organization_id)
+            _lock_credential_row(
+                transaction, state.organization_id, state.connection_id
+            )
+            transaction.execute(
+                update(credential_cleanup)
+                .where(
+                    _k.organization_id == state.organization_id,
+                    _k.secret_ref == secret_ref,
+                    or_(
+                        _k.reason == UNRECORDED,
+                        and_(_k.reason == CANDIDATE, _k.claim_id == claim_id),
+                    ),
+                )
+                .values(reason=ABANDONED)
+            )
+            _owe(transaction, state, secret_ref, ABANDONED, now)
+
+    def cleanup_owed(
+        self, *, organization_id: str, connection_id: str
+    ) -> tuple[CleanupObligation, ...]:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, organization_id)
+            rows = transaction.execute(
+                select(_k.secret_ref, _k.reason, _k.claim_id)
+                .where(
+                    _k.organization_id == organization_id,
+                    _k.connection_id == connection_id,
+                )
+                .order_by(_k.created_at, _k.secret_ref)
+            ).mappings()
+            return tuple(CleanupObligation.model_validate(dict(row)) for row in rows)
+
+    def cleanup_done(self, *, organization_id: str, secret_ref: str) -> None:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, organization_id)
+            transaction.execute(
+                delete(credential_cleanup).where(
+                    _k.organization_id == organization_id,
+                    _k.secret_ref == secret_ref,
+                )
+            )
+
+    def note_rejected(self, state: CredentialState) -> int:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, state.organization_id)
+            transaction.execute(
+                update(credential_state)
+                .where(
+                    _row_of(state),
+                    or_(
+                        _c.last_rejected_version.is_(None),
+                        _c.last_rejected_version < state.active_version,
+                    ),
+                )
+                .values(
+                    rejected_versions=_c.rejected_versions + 1,
+                    last_rejected_version=state.active_version,
+                )
+            )
+            return int(
+                transaction.execute(
+                    select(_c.rejected_versions).where(_row_of(state))
+                ).scalar_one()
+            )
+
+    def note_accepted(self, state: CredentialState) -> None:
+        self._changed(
+            state,
+            update(credential_state)
+            .where(
+                _row_of(state),
+                _c.rejected_versions > 0,
+                or_(
+                    _c.last_rejected_version.is_(None),
+                    _c.last_rejected_version <= state.active_version,
+                ),
+            )
+            .values(rejected_versions=0),
+        )
+
+    def suspend(
+        self,
+        state: CredentialState,
+        *,
+        reason: SuspensionReason,
+        now: datetime,
+        min_rejections: int = 0,
+    ) -> None:
+        self._changed(
+            state,
+            update(credential_state)
+            .where(
+                _row_of(state),
+                _c.suspended_at.is_(None),
+                _c.revoked_at.is_(None),
+                _c.rejected_versions >= min_rejections,
+            )
+            .values(suspended_at=now, suspended_reason=reason, updated_at=now),
+        )
+
+    def mark_revoked(
+        self, *, organization_id: str, connection_id: str, now: datetime
+    ) -> None:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, organization_id)
+            transaction.execute(
+                update(credential_state)
+                .where(_row(organization_id, connection_id), _c.revoked_at.is_(None))
+                .values(revoked_at=now, updated_at=now)
+            )
+
+    def _changed(self, state: CredentialState, statement: Update) -> bool:
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, state.organization_id)
+            return transaction.execute(statement).rowcount == 1
+
+
+def _lock_credential_row(
+    transaction: Connection, organization_id: str, connection_id: str
+) -> RowMapping | None:
+    """Read the credential row FOR UPDATE (a plain read on SQLite)."""
+
+    return (
+        transaction.execute(
+            select(
+                _c.refresh_state,
+                _c.refresh_claim_id,
+                _c.active_version,
+                _c.revoked_at,
+                _c.suspended_at,
+            )
+            .where(_row(organization_id, connection_id))
+            .with_for_update()
+        )
+        .mappings()
+        .one_or_none()
+    )
+
+
+def _attempt_is_live(owner: RowMapping | None, claim_id: str | None) -> bool:
+    """The one definition of "this attempt may still register or promote"."""
+
+    return (
+        owner is not None
+        and claim_id is not None
+        and owner["revoked_at"] is None
+        and owner["suspended_at"] is None
+        and owner["refresh_state"] == RefreshState.SENT
+        and owner["refresh_claim_id"] == claim_id
+    )
+
+
+def _owe(
+    transaction: Connection,
+    state: CredentialState,
+    secret_ref: str,
+    reason: str,
+    now: datetime,
+    *,
+    claim_id: str | None = None,
+) -> None:
+    # A savepoint, so a competing insert of the same envelope is absorbed
+    # without aborting the caller's transaction. An existing row is never
+    # rewritten: in particular an abandoned candidate stays abandoned.
+    try:
+        with transaction.begin_nested():
+            transaction.execute(
+                insert(credential_cleanup).values(
+                    organization_id=state.organization_id,
+                    connection_id=state.connection_id,
+                    secret_ref=secret_ref,
+                    reason=reason,
+                    claim_id=claim_id,
+                    created_at=now,
+                )
+            )
+    except IntegrityError:
+        pass
+
+
+def _row_of(state: CredentialState) -> ColumnElement[bool]:
+    return _row(state.organization_id, state.connection_id)
+
+
+def _live(state: CredentialState) -> tuple[ColumnElement[bool], ...]:
+    """The version this worker saw, still unrevoked and not failed."""
+
+    return (
+        _row_of(state),
+        _c.active_version == state.active_version,
+        _c.revoked_at.is_(None),
+        _c.suspended_at.is_(None),
+    )
+
+
+def _row(organization_id: str, connection_id: str) -> ColumnElement[bool]:
+    return and_(
+        credential_state.c.organization_id == organization_id,
+        credential_state.c.connection_id == connection_id,
+    )
+
+
+def _bind_tenant(transaction: Connection, organization_id: str) -> None:
+    if transaction.dialect.name != "postgresql":
+        return
+    transaction.execute(
+        text("select set_config('zeoconnect.organization_id', :value, true)"),
+        {"value": organization_id},
+    )
+
+
+class CredentialProblem(StrEnum):
+    """Why no provider call result exists. None of these is a diagnosis."""
+
+    # This service stopped using the credential. The recorded
+    # ``SuspensionReason`` says what it observed, not what the provider or the
+    # member did: it never establishes that consent was revoked. Time does not
+    # lift a suspension, and neither does anything in this module.
+    SUSPENDED = "suspended"
+    # The connection was revoked here; its credentials are destroyed.
+    REVOKED = "revoked"
+    # Nothing is established to be wrong; the same request may be repeated.
+    UNAVAILABLE = "unavailable"
+
+
+def _problem(state: CredentialState | None) -> CredentialProblem | None:
+    if state is None or state.revoked_at is not None:
+        return CredentialProblem.REVOKED
+    if state.suspended_at is not None:
+        return CredentialProblem.SUSPENDED
+    return None
+
+
+class _TokenDocument(BaseModel):
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    access_token: SecretStr
+    refresh_token: SecretStr
+    client_id: str
+    issuer: str
+    environment: RevolutEnvironment
+
+    def material(self) -> bytes:
+        return json.dumps(
+            {
+                "access_token": self.access_token.get_secret_value(),
+                "refresh_token": self.refresh_token.get_secret_value(),
+                "client_id": self.client_id,
+                "issuer": self.issuer,
+                "environment": self.environment.value,
+            }
+        ).encode()
+
+
+class RevolutCredentialManager:
+    def __init__(
+        self,
+        *,
+        states: CredentialStateRepository,
+        connections: ConnectionRepository,
+        vault: EnumerableCustody,
+        gateway: RevolutTokenGateway,
+        clock: Callable[[], datetime],
+        claim_id_factory: Callable[[], str],
+        sleep: Callable[[float], None] = time.sleep,
+    ) -> None:
+        self._states = states
+        self._connections = connections
+        self._vault = vault
+        self._gateway = gateway
+        self._clock = clock
+        self._claim_id = claim_id_factory
+        self._sleep = sleep
+
+    def install(
+        self,
+        *,
+        organization_id: str,
+        connection_id: str,
+        key_secret_ref: SecretRef,
+        grant: TokenGrant,
+        client_id: str,
+        issuer: str,
+        environment: RevolutEnvironment,
+    ) -> None:
+        """Record the first grant of a connection whose key is already in custody."""
+
+        if grant.refresh_token is None:
+            raise ValueError("an initial Revolut grant must carry a refresh token")
+        now = self._clock()
+        document = _TokenDocument(
+            access_token=grant.access_token,
+            refresh_token=grant.refresh_token,
+            client_id=client_id,
+            issuer=issuer,
+            environment=environment,
+        )
+        secret_ref = self._put(organization_id, connection_id, 1, document)
+        try:
+            self._states.create(
+                CredentialState(
+                    organization_id=organization_id,
+                    connection_id=connection_id,
+                    provider=Provider.REVOLUT_BUSINESS.value,
+                    key_secret_ref=key_secret_ref.handle,
+                    active_version=1,
+                    active_secret_ref=secret_ref.handle,
+                    access_expires_at=now + timedelta(seconds=grant.expires_in),
+                    updated_at=now,
+                )
+            )
+        except Exception:
+            self._discard(organization_id, secret_ref.handle)
+            raise
+
+    def with_access_token[T](
+        self,
+        *,
+        organization_id: str,
+        connection_id: str,
+        call: Callable[[SecretStr, RevolutEnvironment], T],
+        rejected: Callable[[T], bool],
+    ) -> T | CredentialProblem:
+        """Run one logical operation with at most ONE refresh and one repeat.
+
+        This is the only place the allowance is spent; callers must not wrap it
+        in a retry of their own. A proactive refresh near expiry uses the same
+        single allowance.
+
+        ``rejected`` says the provider did not accept the token. That alone
+        establishes neither expiry nor revocation, and even a *fresh* token
+        being rejected can be explained by an overlapping refresh elsewhere.
+        """
+
+        state = self._states.get(
+            organization_id=organization_id, connection_id=connection_id
+        )
+        problem = _problem(state)
+        if state is None or problem is not None:
+            return problem or CredentialProblem.REVOKED
+        refreshed = False
+        if state.access_expires_at - self._clock() < REFRESH_BEFORE_EXPIRY:
+            outcome = self._refresh(state)
+            if isinstance(outcome, CredentialProblem):
+                return outcome
+            state, refreshed = outcome, True
+        # ``used`` is the version the provider actually saw; _call may have
+        # moved to a newer one. Evidence is recorded against that version only.
+        result, used = self._call(state, call)
+        if not isinstance(result, CredentialProblem) and rejected(result):
+            if not refreshed:
+                outcome = self._refresh(used)
+                if isinstance(outcome, CredentialProblem):
+                    return outcome
+                result, used = self._call(outcome, call)
+            if not isinstance(result, CredentialProblem) and rejected(result):
+                return self._fresh_token_rejected(used)
+        if not isinstance(result, CredentialProblem):
+            # Always recorded. A count captured before the provider call cannot
+            # say whether a rejection arrived while the call was in flight; the
+            # repository applies the version-ordering rule.
+            self._states.note_accepted(used)
+        return result
+
+    def revoke(self, *, organization_id: str, connection_id: str) -> None:
+        """Tombstone first, then destroy tokens and the client key. Idempotent.
+
+        The tombstone is written before anything is read, and the row is kept,
+        so a refresh completing afterwards can neither promote its candidate
+        nor re-create credentials; it discards its own candidate instead.
+        """
+
+        self._states.mark_revoked(
+            organization_id=organization_id,
+            connection_id=connection_id,
+            now=self._clock(),
+        )
+        state = self._states.get(
+            organization_id=organization_id, connection_id=connection_id
+        )
+        if state is None:
+            return
+        # Owe first, delete second. If custody is down now, every envelope of
+        # this connection is still durably listed and a later revoke drains it.
+        now = self._clock()
+        for handle in (state.active_secret_ref, state.key_secret_ref):
+            self._states.owe_cleanup(
+                state, secret_ref=handle, reason="revoked", now=now
+            )
+        self._drain(state)
+        # The pointers name what this service knows about. Enumeration finds
+        # what it does not: a candidate whose writer died before recording it.
+        self.reconcile(organization_id=organization_id, connection_id=connection_id)
+
+    def reconcile(self, *, organization_id: str, connection_id: str) -> ScanReport:
+        """One repeatable pass over this connection's envelopes in custody.
+
+        Enumeration traverses changing data: a writer that received its grant
+        before a revocation can still store an envelope afterwards. So a pass
+        proves nothing about envelopes that appear later, and this is meant to
+        be run again. It never claims that deletion is complete.
+
+        A reference that nothing points to is NOT treated as garbage. It is
+        recorded as ``unrecorded`` and becomes deletable only through the same
+        locked entitlement check every other reference goes through. Where no
+        credential state exists yet (enrollment in progress), nothing is
+        recorded or deleted at all: missing state is not evidence of garbage.
+        """
+
+        connection = self._connections.get(
+            organization_id=organization_id, connection_id=connection_id
+        )
+        examined = deleted = 0
+        if connection is not None:
+            # Authority to enumerate comes from the loaded connection, not from
+            # the two strings this method was called with.
+            scope = CustodyScope.for_connection(connection)
+            state = self._states.get(
+                organization_id=organization_id, connection_id=connection_id
+            )
+            revoked = connection.status is ConnectionStatus.REVOKED or (
+                state is not None and state.revoked_at is not None
+            )
+            protected = set() if revoked else {connection.secret_ref.handle}
+            if state is not None and not revoked:
+                protected |= {state.active_secret_ref, state.key_secret_ref}
+            recorded = (
+                set()
+                if state is None
+                else {
+                    owed.secret_ref
+                    for owed in self._states.cleanup_owed(
+                        organization_id=organization_id, connection_id=connection_id
+                    )
+                }
+            )
+            now = self._clock()
+            continuation: str | None = None
+            while True:
+                page = self._vault.list_references(scope, after=continuation)
+                for reference in page.references:
+                    examined += 1
+                    if reference.secret_ref in protected | recorded:
+                        continue
+                    if state is not None:
+                        self._states.owe_cleanup(
+                            state,
+                            secret_ref=reference.secret_ref,
+                            reason="revoked" if revoked else UNRECORDED,
+                            now=now,
+                        )
+                    elif revoked:
+                        # Enrollment never produced credential state, so there
+                        # is nowhere durable to owe this. A later pass retries.
+                        deleted += self._discard(organization_id, reference.secret_ref)
+                continuation = page.continuation
+                if continuation is None:
+                    break
+            if state is not None:
+                deleted += self._drain(state)
+        return ScanReport(
+            finished_at=self._clock(),
+            examined=examined,
+            deleted=deleted,
+            retained=examined - deleted,
+        )
+
+    def _call[T](
+        self,
+        state: CredentialState,
+        call: Callable[[SecretStr, RevolutEnvironment], T],
+    ) -> tuple[T | CredentialProblem, CredentialState]:
+        """Return the result together with the state whose token was used."""
+
+        def provider_call(material: bytes) -> T:
+            document = _TokenDocument.model_validate_json(material)
+            return call(document.access_token, document.environment)
+
+        for attempt in range(2):
+            try:
+                return (
+                    self._vault.dispatch(
+                        organization_id=state.organization_id,
+                        secret_ref=SecretRef(handle=state.active_secret_ref),
+                        provider_call=provider_call,
+                    ),
+                    state,
+                )
+            except CustodyError:
+                # Another worker may have promoted and cleaned up this version.
+                current = self._reload(state)
+                if (
+                    attempt
+                    or current is None
+                    or not current.usable
+                    or current.active_version == state.active_version
+                ):
+                    break
+                state = current
+        return CredentialProblem.UNAVAILABLE, state
+
+    def _refresh(self, state: CredentialState) -> CredentialState | CredentialProblem:
+        claim_id = self._claim_id()
+        if not self._states.claim(state, claim_id=claim_id, now=self._clock()):
+            return self._await_other_refresh(state)
+        self._drain(state)  # retry whatever earlier refreshes could not delete
+        # From here the request may escape; record that before it can.
+        if not self._states.mark_sent(state, claim_id=claim_id, now=self._clock()):
+            return self._await_other_refresh(state)
+        outcome = self._refresh_grant(state)
+        if isinstance(outcome, TokenFailure):
+            return self._refresh_failed(state, claim_id, outcome)
+        document, grant = outcome
+        now = self._clock()
+        # put() mints a distinct handle per call, so competing or superseded
+        # attempts never share a candidate envelope.
+        candidate = self._put(
+            state.organization_id,
+            state.connection_id,
+            state.active_version + 1,
+            document,
+        )
+        # Registered as a live CANDIDATE bound to this attempt. Registration
+        # verifies, under the credential-row lock, that THIS attempt is still
+        # entitled (current claim, same version, ``sent``, unrevoked). The
+        # handle is minted inside put(), so the instant between put() returning
+        # and this row committing is NOT covered; reconciliation finds it.
+        try:
+            self._states.owe_cleanup(
+                state,
+                secret_ref=candidate.handle,
+                reason=CANDIDATE,
+                now=now,
+                claim_id=claim_id,
+            )
+        except CandidateRefused:
+            # put() succeeding entitles nobody. The provider DID refresh, so
+            # the outcome is recorded as unknown, and this envelope is given up
+            # before promotion can be attempted.
+            return self._give_up(state, claim_id, candidate.handle, now)
+        if not self._states.promote(
+            state,
+            claim_id=claim_id,
+            secret_ref=candidate.handle,
+            access_expires_at=now + timedelta(seconds=grant.expires_in),
+            now=now,
+        ):
+            # Revoked, or declared unknown while this request was in flight.
+            # Only this worker's own candidate is removed; the active pointer
+            # is never touched. The provider DID refresh, so say so.
+            return self._give_up(state, claim_id, candidate.handle, now)
+        # The promotion stands whatever happens to cleanup: the superseded
+        # envelope became owed in the same transaction.
+        self._drain(state)
+        return self._reload(state) or CredentialProblem.UNAVAILABLE
+
+    def _give_up(
+        self, state: CredentialState, claim_id: str, handle: str, now: datetime
+    ) -> CredentialState | CredentialProblem:
+        """This attempt lost its entitlement after the provider had refreshed."""
+
+        self._states.mark_unknown(state, claim_id=claim_id, now=now)
+        self._states.relinquish(state, secret_ref=handle, claim_id=claim_id, now=now)
+        self._drain(state)
+        return self._await_other_refresh(state)
+
+    def _refresh_failed(
+        self, state: CredentialState, claim_id: str, failure: TokenFailure
+    ) -> CredentialProblem:
+        if failure.kind == "refused":
+            return self._suspend(state, SuspensionReason.GRANT_REFUSED)
+        if failure.kind == "unavailable":
+            # The provider did not process the grant: safe to try again later.
+            self._states.release(state, claim_id=claim_id)
+            return CredentialProblem.UNAVAILABLE
+        self._states.mark_unknown(state, claim_id=claim_id, now=self._clock())
+        return CredentialProblem.UNAVAILABLE
+
+    def _refresh_grant(
+        self, state: CredentialState
+    ) -> tuple[_TokenDocument, TokenGrant] | TokenFailure:
+        def with_key(
+            private_key_pem: bytes,
+        ) -> tuple[_TokenDocument, TokenGrant] | TokenFailure:
+            def with_token(
+                material: bytes,
+            ) -> tuple[_TokenDocument, TokenGrant] | TokenFailure:
+                current = _TokenDocument.model_validate_json(material)
+                grant = self._gateway.refresh(
+                    environment=current.environment,
+                    client_id=current.client_id,
+                    issuer=current.issuer,
+                    private_key_pem=private_key_pem,
+                    refresh_token=current.refresh_token,
+                    now=self._clock(),
+                )
+                if isinstance(grant, TokenFailure):
+                    return grant
+                return (
+                    current.model_copy(
+                        update={
+                            "access_token": grant.access_token,
+                            "refresh_token": grant.refresh_token
+                            or current.refresh_token,
+                        }
+                    ),
+                    grant,
+                )
+
+            return self._vault.dispatch(
+                organization_id=state.organization_id,
+                secret_ref=SecretRef(handle=state.active_secret_ref),
+                provider_call=with_token,
+            )
+
+        try:
+            return self._vault.dispatch(
+                organization_id=state.organization_id,
+                secret_ref=SecretRef(handle=state.key_secret_ref),
+                provider_call=with_key,
+            )
+        except CustodyError:
+            # Custody flattens every exception, including one raised after the
+            # request left. Without proof it never left, the outcome is unknown.
+            return TokenFailure(kind="unknown")
+
+    def _await_other_refresh(
+        self, state: CredentialState
+    ) -> CredentialState | CredentialProblem:
+        for _ in range(_WAIT_ATTEMPTS):
+            current = self._reload(state)
+            problem = _problem(current)
+            if current is None or problem is not None:
+                return problem or CredentialProblem.REVOKED
+            if current.active_version > state.active_version:
+                return current
+            if current.refresh_state is RefreshState.SENT:
+                # Overdue: that worker is presumed lost. Never refresh over it.
+                self._states.mark_unknown(current, claim_id=None, now=self._clock())
+            elif current.refresh_state is RefreshState.UNKNOWN:
+                # A refresh is needed and none can safely be made. Waiting
+                # longer proves nothing about the provider, so stop here.
+                return self._suspend(current, SuspensionReason.OUTCOME_UNKNOWN)
+            self._sleep(_WAIT_SECONDS)
+        return CredentialProblem.UNAVAILABLE
+
+    def _fresh_token_rejected(self, state: CredentialState) -> CredentialProblem:
+        if self._states.note_rejected(state) >= REJECTED_VERSIONS_BEFORE_SUSPENSION:
+            return self._suspend(
+                state,
+                SuspensionReason.TOKENS_REJECTED,
+                min_rejections=REJECTED_VERSIONS_BEFORE_SUSPENSION,
+            )
+        return CredentialProblem.UNAVAILABLE
+
+    def _drain(self, state: CredentialState) -> int:
+        """Delete every envelope that is garbage, acknowledging each separately.
+
+        Returns how many were deleted and acknowledged in this call.
+
+        A live candidate is not garbage. Whether one may be barred is decided
+        by the repository in a single transaction, under a lock on the
+        credential row and against the candidate's own attempt. The snapshot
+        read below is deliberately NOT used for that: it can predate a
+        candidate that a newer attempt records while this drain is running.
+
+        An envelope whose deletion fails stays owed. The live pointer and the
+        client key are never deleted unless the connection is revoked.
+        """
+
+        current = self._reload(state)
+        protected = (
+            set()
+            if current is None or current.revoked_at is not None
+            else {current.active_secret_ref, current.key_secret_ref}
+        )
+        deleted = 0
+        for owed in self._states.cleanup_owed(
+            organization_id=state.organization_id, connection_id=state.connection_id
+        ):
+            if owed.secret_ref in protected:
+                continue
+            if owed.reason in (
+                CANDIDATE,
+                UNRECORDED,
+            ) and not self._states.abandon_candidate(
+                organization_id=state.organization_id, secret_ref=owed.secret_ref
+            ):
+                continue  # a writer is still entitled to it, or promotion won
+            try:
+                self._vault.delete(
+                    organization_id=state.organization_id,
+                    secret_ref=SecretRef(handle=owed.secret_ref),
+                )
+            except CustodyError:
+                continue  # still owed; a later refresh or revoke retries it
+            self._states.cleanup_done(
+                organization_id=state.organization_id, secret_ref=owed.secret_ref
+            )
+            deleted += 1
+        return deleted
+
+    def _discard(self, organization_id: str, handle: str) -> bool:
+        """``True`` if custody confirmed the deletion.
+
+        Unreachable ciphertext is never a reason to fail the caller.
+        """
+
+        try:
+            self._vault.delete(
+                organization_id=organization_id, secret_ref=SecretRef(handle=handle)
+            )
+        except CustodyError:
+            return False
+        return True
+
+    def _reload(self, state: CredentialState) -> CredentialState | None:
+        return self._states.get(
+            organization_id=state.organization_id, connection_id=state.connection_id
+        )
+
+    def _suspend(
+        self,
+        state: CredentialState,
+        reason: SuspensionReason,
+        *,
+        min_rejections: int = 0,
+    ) -> CredentialProblem:
+        """Stop using the credential and ask the member to act.
+
+        ``REPAIR_REQUIRED`` is the platform's existing status for "member
+        action needed"; it asserts nothing about why.
+        """
+
+        now = self._clock()
+        self._states.suspend(
+            state, reason=reason, now=now, min_rejections=min_rejections
+        )
+        # Act on the durable state that won, not the one this worker wanted:
+        # a revocation, or an acceptance that cancelled the evidence, may have.
+        problem = _problem(self._reload(state))
+        if problem is not CredentialProblem.SUSPENDED:
+            return problem or CredentialProblem.UNAVAILABLE
+        connection = self._connections.get(
+            organization_id=state.organization_id, connection_id=state.connection_id
+        )
+        if connection is not None and connection.status is ConnectionStatus.ACTIVE:
+            # Conditional on the stored status: a revocation that lands after
+            # the read above wins, and its record is left intact.
+            self._connections.replace_if_status(
+                connection.model_copy(
+                    update={
+                        "status": ConnectionStatus.REPAIR_REQUIRED,
+                        "updated_at": now,
+                    }
+                ),
+                expected=ConnectionStatus.ACTIVE,
+            )
+        return _problem(self._reload(state)) or CredentialProblem.SUSPENDED
+
+    def _put(
+        self,
+        organization_id: str,
+        connection_id: str,
+        version: int,
+        document: _TokenDocument,
+    ) -> SecretRef:
+        return self._vault.put(
+            organization_id=organization_id,
+            connection_id=connection_id,
+            provider=Provider.REVOLUT_BUSINESS.value,
+            credential_kind=TOKEN_KIND,
+            version=version,
+            material=document.material(),
+        )
+
+
+__all__ = [
+    "ABANDONED",
+    "CANDIDATE",
+    "CLAIM_LEASE",
+    "REJECTED_VERSIONS_BEFORE_SUSPENSION",
+    "SENT_GRACE",
+    "UNRECORDED",
+    "CandidateRefused",
+    "CleanupObligation",
+    "CredentialProblem",
+    "CredentialState",
+    "CredentialStateRepository",
+    "RefreshState",
+    "RevolutCredentialManager",
+    "ScanReport",
+    "SqlCredentialStateRepository",
+    "SuspensionReason",
+    "credential_cleanup",
+    "credential_state",
+]
diff --git a/app/custody/__init__.py b/app/custody/__init__.py
index 9219d37..60b15dd 100644
--- a/app/custody/__init__.py
+++ b/app/custody/__init__.py
@@ -6,6 +6,12 @@ from app.custody.envelope import (
     CredentialEnvelope,
     CredentialEnvelopeRepository,
     CredentialVault,
+    CustodyError,
+    CustodyKeyMissing,
+    CustodyScope,
+    EnumerableCustody,
+    EnvelopePage,
+    EnvelopeReference,
     InMemoryCredentialEnvelopeRepository,
     KeyWrapper,
 )
@@ -18,6 +24,12 @@ __all__ = [
     "CredentialEnvelope",
     "CredentialEnvelopeRepository",
     "CredentialVault",
+    "CustodyError",
+    "CustodyKeyMissing",
+    "CustodyScope",
+    "EnumerableCustody",
+    "EnvelopePage",
+    "EnvelopeReference",
     "InMemoryCredentialEnvelopeRepository",
     "KeyWrapper",
     "SqlCredentialEnvelopeRepository",
diff --git a/app/custody/envelope.py b/app/custody/envelope.py
index 7c34307..42f5f93 100644
--- a/app/custody/envelope.py
+++ b/app/custody/envelope.py
@@ -19,10 +19,21 @@ from zeo_core.contracts.connections import SecretRef
 T = TypeVar("T")
 
 
+MAX_REFERENCE_PAGE = 100
+
+
 class CustodyError(RuntimeError):
     """Sanitized custody failure; never chains a secret-bearing cause."""
 
 
+class CustodyKeyMissing(CustodyError):
+    """The key reference does not exist at all.
+
+    Distinct from "already revoked": a reference that was never there is not
+    evidence that a key was destroyed, so nothing is cleaned up on its strength.
+    """
+
+
 class CredentialEnvelope(BaseModel):
     """Encrypted credential version and its tenant/object bindings."""
 
@@ -42,6 +53,74 @@ class CredentialEnvelope(BaseModel):
     created_at: datetime
 
 
+class EnvelopeReference(BaseModel):
+    """What enumeration may reveal: a reference and its lifecycle metadata.
+
+    Deliberately no ciphertext, nonce, wrapped key or key version: listing a
+    connection's envelopes must never be a way to obtain key material.
+    """
+
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    secret_ref: str
+    credential_kind: str
+    version: int
+    created_at: datetime
+
+
+class EnvelopePage(BaseModel):
+    model_config = ConfigDict(frozen=True, extra="forbid")
+
+    references: tuple[EnvelopeReference, ...]
+    # Opaque, and bound to the scope it was issued for. ``None``: this
+    # traversal reached the end of what it could see.
+    continuation: str | None = None
+
+
+class ScopedConnection(Protocol):
+    """Anything already loaded under an authenticated tenant: a connection row."""
+
+    @property
+    def organization_id(self) -> str: ...
+
+    @property
+    def connection_id(self) -> str: ...
+
+
+_SCOPE_MINT = object()
+
+
+class CustodyScope:
+    """Authority to enumerate ONE connection's envelopes.
+
+    It cannot be built from two strings. It is derived from a connection the
+    caller has already loaded under its authenticated tenant, so naming an
+    organization and a connection is not, by itself, authorization. A caller
+    with no such record has no scope, and nothing is enumerated.
+    """
+
+    __slots__ = ("connection_id", "organization_id")
+
+    def __init__(self, *, organization_id: str, connection_id: str, _mint: object):
+        if _mint is not _SCOPE_MINT:
+            raise CustodyError("a custody scope is derived from a loaded connection")
+        self.organization_id = organization_id
+        self.connection_id = connection_id
+
+    @classmethod
+    def for_connection(cls, connection: ScopedConnection) -> CustodyScope:
+        return cls(
+            organization_id=connection.organization_id,
+            connection_id=connection.connection_id,
+            _mint=_SCOPE_MINT,
+        )
+
+    def digest(self) -> str:
+        return hashlib.sha256(
+            json.dumps([self.organization_id, self.connection_id]).encode()
+        ).hexdigest()
+
+
 @runtime_checkable
 class KeyWrapper(Protocol):
     """KMS boundary; plaintext provider credentials never enter this protocol."""
@@ -53,7 +132,21 @@ class KeyWrapper(Protocol):
 
     def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes: ...
 
-    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None: ...
+    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
+        """Destroy the key, idempotently. Success or an exception; no flag.
+
+        * correctly bound, live key       revoke it and return;
+        * correctly bound, already revoked  return: the effect already holds,
+          and a retry after a crash must be able to finish;
+        * wrong tenant or binding, unauthorized, or a backend failure  raise
+          ``CustodyError``;
+        * no such reference               raise ``CustodyKeyMissing``.
+
+        An implementation that keeps no per-key state (a DEK wrapped by a
+        shared KMS key is destroyed with its envelope) satisfies this trivially
+        and must say so; it must not claim a revocation it did not perform.
+        """
+        ...
 
 
 class _KmsEncryptResponse(Protocol):
@@ -82,6 +175,17 @@ class CredentialEnvelopeRepository(Protocol):
 
     def delete_envelope(self, *, organization_id: str, secret_ref: str) -> None: ...
 
+    def list_references(
+        self,
+        *,
+        organization_id: str,
+        connection_id: str,
+        after: tuple[datetime, str] | None,
+        limit: int,
+    ) -> tuple[EnvelopeReference, ...]:
+        """Ordered by ``(created_at, secret_ref)``, strictly after ``after``."""
+        ...
+
 
 @runtime_checkable
 class CredentialCustody(Protocol):
@@ -109,6 +213,27 @@ class CredentialCustody(Protocol):
     def delete(self, *, organization_id: str, secret_ref: SecretRef) -> None: ...
 
 
+@runtime_checkable
+class EnumerableCustody(CredentialCustody, Protocol):
+    """Custody that can also list one connection's envelope references.
+
+    A separate protocol so existing connectors and their fakes are untouched.
+    It carries no cleanup policy: deciding what a reference means belongs to
+    the connector, never to shared custody.
+    """
+
+    def list_references(
+        self, scope: CustodyScope, *, after: str | None = None, limit: int = 100
+    ) -> EnvelopePage:
+        """One bounded page of a traversal over CHANGING data.
+
+        Not a snapshot and not proof of completeness: envelopes written while
+        the traversal runs may or may not appear, so a caller that needs to
+        find late writes must traverse again.
+        """
+        ...
+
+
 class InMemoryCredentialEnvelopeRepository:
     """Deterministic ciphertext-only test adapter."""
 
@@ -133,6 +258,30 @@ class InMemoryCredentialEnvelopeRepository:
         with self._lock:
             self._records.pop((organization_id, secret_ref), None)
 
+    def list_references(
+        self,
+        *,
+        organization_id: str,
+        connection_id: str,
+        after: tuple[datetime, str] | None,
+        limit: int,
+    ) -> tuple[EnvelopeReference, ...]:
+        with self._lock:
+            matching = sorted(
+                (
+                    (envelope.created_at, envelope.secret_ref, envelope)
+                    for (organization, _ref), envelope in self._records.items()
+                    if organization == organization_id
+                    and envelope.connection_id == connection_id
+                ),
+                key=lambda item: item[:2],
+            )
+        return tuple(
+            _reference_of(envelope)
+            for created_at, secret_ref, envelope in matching
+            if after is None or (created_at, secret_ref) > after
+        )[:limit]
+
 
 class CredentialVault:
     """Encrypt credentials and redeem them only inside a one-shot callback."""
@@ -248,7 +397,35 @@ class CredentialVault:
             if data_key is not None:
                 _zero(data_key)
 
+    def list_references(
+        self, scope: CustodyScope, *, after: str | None = None, limit: int = 100
+    ) -> EnvelopePage:
+        if not 1 <= limit <= MAX_REFERENCE_PAGE:
+            raise CustodyError("enumeration page size is out of bounds")
+        position = None if after is None else _position(after, scope)
+        # One extra row says whether another page exists without a count.
+        found = self._repository.list_references(
+            organization_id=scope.organization_id,
+            connection_id=scope.connection_id,
+            after=position,
+            limit=limit + 1,
+        )
+        page = found[:limit]
+        return EnvelopePage(
+            references=page,
+            continuation=_continuation(page[-1], scope) if len(found) > limit else None,
+        )
+
     def delete(self, *, organization_id: str, secret_ref: SecretRef) -> None:
+        """Revoke the key, then remove the envelope. Safe to retry.
+
+        The two steps are separate transactions. If a process stops between
+        them, the retry finds the key already revoked, which the wrapper
+        reports as success, and completes the removal. A wrong binding or a
+        missing key reference raises and the envelope is left in place: neither
+        is evidence that the key is gone.
+        """
+
         envelope = self._repository.get_envelope(
             organization_id=organization_id, secret_ref=secret_ref.handle
         )
@@ -307,11 +484,51 @@ class CloudKmsKeyWrapper:
             raise CustodyError("KMS unwrap failed safely") from None
 
     def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
-        """Destroying the envelope revokes a DEK wrapped by a shared KMS key."""
+        """Nothing to revoke: no per-key state exists for a shared KMS key.
+
+        The wrapped DEK lives only inside the envelope, so deleting the
+        envelope is what destroys it. Trivially idempotent. This performs no
+        KMS operation and therefore cannot report a wrong binding or a missing
+        key; ``CredentialVault.delete`` has already re-derived the binding from
+        the tenant-scoped envelope it read.
+        """
 
         del wrapped_data_key, associated_data
 
 
+def _reference_of(envelope: CredentialEnvelope) -> EnvelopeReference:
+    return EnvelopeReference(
+        secret_ref=envelope.secret_ref,
+        credential_kind=envelope.credential_kind,
+        version=envelope.version,
+        created_at=envelope.created_at,
+    )
+
+
+def _continuation(last: EnvelopeReference, scope: CustodyScope) -> str:
+    return _b64(
+        json.dumps(
+            {
+                "scope": scope.digest(),
+                "created_at": last.created_at.isoformat(),
+                "secret_ref": last.secret_ref,
+            }
+        ).encode()
+    )
+
+
+def _position(token: str, scope: CustodyScope) -> tuple[datetime, str]:
+    """A token only ever moves a traversal forward within its own scope."""
+
+    try:
+        decoded = json.loads(_unb64(token))
+        if decoded["scope"] != scope.digest():
+            raise ValueError
+        return datetime.fromisoformat(decoded["created_at"]), str(decoded["secret_ref"])
+    except Exception:
+        raise CustodyError("enumeration continuation is not valid here") from None
+
+
 def _associated_data(
     *,
     organization_id: str,
diff --git a/app/custody/repository.py b/app/custody/repository.py
index 70f7b87..2ec3e00 100644
--- a/app/custody/repository.py
+++ b/app/custody/repository.py
@@ -2,10 +2,16 @@
 
 from __future__ import annotations
 
-from sqlalchemy import Connection, Engine, and_, delete, insert, select, text
+from datetime import datetime
+
+from sqlalchemy import Connection, Engine, and_, delete, insert, or_, select, text
 from sqlalchemy.exc import IntegrityError
 
-from app.custody.envelope import CredentialEnvelope, CustodyError
+from app.custody.envelope import (
+    CredentialEnvelope,
+    CustodyError,
+    EnvelopeReference,
+)
 from app.custody.schema import credential_envelopes
 
 
@@ -57,6 +63,40 @@ class SqlCredentialEnvelopeRepository:
             _bind_tenant(transaction, organization_id)
             transaction.execute(statement)
 
+    def list_references(
+        self,
+        *,
+        organization_id: str,
+        connection_id: str,
+        after: tuple[datetime, str] | None,
+        limit: int,
+    ) -> tuple[EnvelopeReference, ...]:
+        table = credential_envelopes.c
+        statement = (
+            select(
+                table.secret_ref, table.credential_kind, table.version, table.created_at
+            )
+            .where(
+                table.organization_id == organization_id,
+                table.connection_id == connection_id,
+            )
+            .order_by(table.created_at, table.secret_ref)
+            .limit(limit)
+        )
+        if after is not None:
+            created_at, secret_ref = after
+            # Keyset position, spelled out so every dialect orders it alike.
+            statement = statement.where(
+                or_(
+                    table.created_at > created_at,
+                    and_(table.created_at == created_at, table.secret_ref > secret_ref),
+                )
+            )
+        with self._engine.begin() as transaction:
+            _bind_tenant(transaction, organization_id)
+            rows = transaction.execute(statement).mappings().all()
+        return tuple(EnvelopeReference.model_validate(dict(row)) for row in rows)
+
 
 def _bind_tenant(transaction: Connection, organization_id: str) -> None:
     if transaction.dialect.name != "postgresql":
diff --git a/app/custody/supabase.py b/app/custody/supabase.py
index e4c733e..bb18cfa 100644
--- a/app/custody/supabase.py
+++ b/app/custody/supabase.py
@@ -7,7 +7,7 @@ import uuid
 
 from sqlalchemy import Engine, text
 
-from app.custody.envelope import CustodyError
+from app.custody.envelope import CustodyError, CustodyKeyMissing
 
 
 class SupabaseVaultKeyWrapper:
@@ -65,12 +65,20 @@ class SupabaseVaultKeyWrapper:
             raise CustodyError("custody unwrap failed safely") from None
 
     def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
+        """Idempotent for a correctly bound key; refuses everything else.
+
+        A key this caller is bound to and that is already revoked is a success:
+        the effect asked for has happened, and a retry after a crash must be
+        able to finish. A missing reference or a binding that does not match is
+        NOT evidence that the key is gone, so both refuse.
+        """
+
         reference = _reference(wrapped_data_key)
         try:
             with self._broker_engine.begin() as transaction:
-                removed = transaction.execute(
+                outcome = transaction.execute(
                     text(
-                        "select private.zeoconnect_revoke_dek("
+                        "select private.zeoconnect_revoke_dek_outcome("
                         "cast(:reference as uuid), decode(:binding, 'base64'))"
                     ),
                     {
@@ -78,12 +86,13 @@ class SupabaseVaultKeyWrapper:
                         "binding": _b64(associated_data),
                     },
                 ).scalar_one()
-            if removed is not True:
-                raise CustodyError("custody key is unavailable")
-        except CustodyError:
-            raise
         except Exception:
             raise CustodyError("custody revocation failed safely") from None
+        if outcome in {"revoked", "already_revoked"}:
+            return
+        if outcome == "not_found":
+            raise CustodyKeyMissing("custody key reference is missing")
+        raise CustodyError("custody key is unavailable")
 
 
 def _reference(value: bytes) -> uuid.UUID:
diff --git a/pyproject.toml b/pyproject.toml
index a38a3e3..cb794f5 100644
--- a/pyproject.toml
+++ b/pyproject.toml
@@ -29,7 +29,7 @@ dependencies = [
 
 # Integration candidate; replace with the reviewed PyPI release before production.
 [tool.uv.sources]
-zeocore = { git = "https://github.com/profrodai/zeocore.git", rev = "1fe8981dc308d848e08971d01897f21eae8b399a" }
+zeocore = { git = "https://github.com/profrodai/zeocore.git", rev = "355810c8a8b32c056ab6976115bb8869a316940b" }
 
 [dependency-groups]
 dev = [
diff --git a/supabase/migrations/20260920190000_connection_credential_state.sql b/supabase/migrations/20260920190000_connection_credential_state.sql
new file mode 100644
index 0000000..2925189
--- /dev/null
+++ b/supabase/migrations/20260920190000_connection_credential_state.sql
@@ -0,0 +1,38 @@
+-- Pointer to a connection's active rotating-credential envelope. It holds
+-- custody references and clocks only, never credential material. A refresh
+-- takes the lease, writes the next envelope version, then advances
+-- active_version by compare-and-set, so no lock spans the provider call.
+create table public.connection_credential_state (
+  organization_id varchar(200) not null,
+  connection_id varchar(220) not null,
+  provider varchar(100) not null,
+  key_secret_ref varchar(300) not null,
+  active_version integer not null check (active_version > 0),
+  active_secret_ref varchar(300) not null,
+  access_expires_at timestamptz not null,
+  refresh_claim_id varchar(100),
+  refresh_claimed_at timestamptz,
+  auth_failed_at timestamptz,
+  updated_at timestamptz not null,
+  primary key (organization_id, connection_id),
+  check ((refresh_claim_id is null) = (refresh_claimed_at is null))
+);
+alter table public.connection_credential_state enable row level security;
+revoke all on public.connection_credential_state
+  from public, anon, authenticated, service_role, zeoconnect_web;
+grant select, insert, update, delete on public.connection_credential_state
+  to zeoconnect_broker;
+grant all on public.connection_credential_state to zeoconnect_migrator;
+create policy connection_credential_state_broker_tenant
+  on public.connection_credential_state
+  for all
+  to zeoconnect_broker
+  using (
+    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
+  )
+  with check (
+    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
+  );
+create policy connection_credential_state_migrator
+  on public.connection_credential_state
+  for all to zeoconnect_migrator using (true) with check (true);
diff --git a/supabase/migrations/20260920203000_credential_refresh_states.sql b/supabase/migrations/20260920203000_credential_refresh_states.sql
new file mode 100644
index 0000000..cc34149
--- /dev/null
+++ b/supabase/migrations/20260920203000_credential_refresh_states.sql
@@ -0,0 +1,24 @@
+-- A refresh that may have reached the provider is not recoverable by lease
+-- expiry: database fencing cannot fence the provider's token endpoint. The
+-- lifecycle therefore records whether a request could have escaped.
+--   idle     no refresh in progress
+--   claimed  lease taken, request NOT yet sent; safe to take over when stale
+--   sent     request may be at the provider; never taken over by lease expiry
+--   unknown  the outcome was lost; one quarantined recovery, otherwise repair
+alter table public.connection_credential_state
+  add column refresh_state varchar(20) not null default 'idle'
+    check (refresh_state in ('idle', 'claimed', 'sent', 'unknown')),
+  add column refresh_sent_at timestamptz,
+  add column recovery_used boolean not null default false,
+  add column rejected_versions integer not null default 0
+    check (rejected_versions >= 0),
+  -- Set in the same statement that promotes the pointer, so a crash after
+  -- promotion leaves the superseded envelope findable for later cleanup.
+  add column superseded_secret_ref varchar(300),
+  -- Tombstone. The row is kept so a refresh completing after revocation
+  -- cannot promote or re-create credentials.
+  add column revoked_at timestamptz,
+  -- Exactly the two in-progress states are owned by a claim.
+  add constraint connection_credential_state_refresh_owner check (
+    (refresh_state in ('claimed', 'sent')) = (refresh_claim_id is not null)
+  );
diff --git a/supabase/migrations/20260921020000_credential_suspension.sql b/supabase/migrations/20260921020000_credential_suspension.sql
new file mode 100644
index 0000000..1ddb42f
--- /dev/null
+++ b/supabase/migrations/20260921020000_credential_suspension.sql
@@ -0,0 +1,15 @@
+-- ``unknown`` is blocked. Elapsed time is not evidence that the provider
+-- stopped processing a lost request, so the one-recovery allowance is removed.
+alter table public.connection_credential_state
+  drop column recovery_used;
+-- A suspension records what this service observed, never a diagnosis: none of
+-- these reasons establishes that the member revoked consent.
+alter table public.connection_credential_state
+  rename column auth_failed_at to suspended_at;
+alter table public.connection_credential_state
+  add column suspended_reason varchar(40)
+    check (suspended_reason in
+      ('grant_refused', 'tokens_rejected', 'outcome_unknown')),
+  add constraint connection_credential_state_suspension_shape check (
+    (suspended_at is null) = (suspended_reason is null)
+  );
diff --git a/supabase/migrations/20260921033000_credential_cleanup_obligations.sql b/supabase/migrations/20260921033000_credential_cleanup_obligations.sql
new file mode 100644
index 0000000..3e3fbc9
--- /dev/null
+++ b/supabase/migrations/20260921033000_credential_cleanup_obligations.sql
@@ -0,0 +1,64 @@
+-- Independent review R1: a single superseded reference was overwritten when
+-- its cleanup had failed, orphaning a credential envelope that revocation
+-- then could not find. Every envelope awaiting deletion is now its own row,
+-- acknowledged individually and never overwritten.
+create table public.credential_cleanup (
+  organization_id varchar(200) not null,
+  connection_id varchar(220) not null,
+  secret_ref varchar(300) not null,
+  -- 'candidate' is a LIVE envelope that may still be promoted: never garbage.
+  -- 'unrecorded' was found by enumeration with no pointer and no record; it
+  -- may be a candidate whose writer has not registered it yet: not garbage.
+  -- Promotion deletes that row; cleanup must first turn it into 'abandoned'.
+  -- Both act on this one row, so exactly one of them can win.
+  reason varchar(20) not null
+    check (reason in
+      ('candidate', 'unrecorded', 'abandoned', 'superseded', 'revoked')),
+  claim_id varchar(100),
+  created_at timestamptz not null,
+  primary key (organization_id, secret_ref),
+  -- A candidate is always bound to the refresh attempt that may promote it.
+  check ((reason = 'candidate') <= (claim_id is not null))
+);
+create index credential_cleanup_connection
+  on public.credential_cleanup (organization_id, connection_id);
+alter table public.credential_cleanup enable row level security;
+revoke all on public.credential_cleanup
+  from public, anon, authenticated, service_role, zeoconnect_web;
+grant select, insert, delete on public.credential_cleanup to zeoconnect_broker;
+-- Updates are limited to a reference's lifecycle: a writer claiming an
+-- unrecorded reference as its candidate, and a reference being abandoned. The
+-- envelope a row names is never rewritten, so an obligation cannot be
+-- redirected or overwritten.
+grant update (reason, claim_id) on public.credential_cleanup
+  to zeoconnect_broker;
+grant all on public.credential_cleanup to zeoconnect_migrator;
+create policy credential_cleanup_broker_tenant
+  on public.credential_cleanup
+  for all
+  to zeoconnect_broker
+  using (
+    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
+  )
+  with check (
+    organization_id = pg_catalog.current_setting('zeoconnect.organization_id', true)
+  );
+create policy credential_cleanup_migrator
+  on public.credential_cleanup
+  for all to zeoconnect_migrator using (true) with check (true);
+
+-- Carry every outstanding single-slot obligation into the new table BEFORE the
+-- column disappears, so an upgrade over populated state loses nothing.
+insert into public.credential_cleanup
+  (organization_id, connection_id, secret_ref, reason, created_at)
+select organization_id, connection_id, superseded_secret_ref, 'superseded', now()
+from public.connection_credential_state
+where superseded_secret_ref is not null
+on conflict (organization_id, secret_ref) do nothing;
+alter table public.connection_credential_state
+  drop column superseded_secret_ref;
+-- Independent review R2: evidence is bound to the token version observed, so
+-- several callers rejecting one version count once.
+alter table public.connection_credential_state
+  add column last_rejected_version integer
+    check (last_rejected_version is null or last_rejected_version > 0);
diff --git a/supabase/migrations/20260921150000_idempotent_dek_revoke.sql b/supabase/migrations/20260921150000_idempotent_dek_revoke.sql
new file mode 100644
index 0000000..7207003
--- /dev/null
+++ b/supabase/migrations/20260921150000_idempotent_dek_revoke.sql
@@ -0,0 +1,64 @@
+-- zeoconnect_revoke_dek returns false for three different situations: the
+-- reference is absent, its binding does not match, or it was ALREADY revoked.
+-- The wrapper treats false as failure, so a process that died between revoking
+-- a DEK and deleting its envelope left that envelope undeletable for ever.
+--
+-- This function names the outcome instead. Only a correctly bound reference
+-- can be reported as revoked or already revoked; nothing else is evidence that
+-- the key is gone.
+create or replace function private.zeoconnect_revoke_dek_outcome(
+  p_dek_ref uuid,
+  p_binding bytea
+) returns text
+language plpgsql
+security definer
+set search_path = ''
+as $$
+declare
+  v_binding jsonb;
+  v_digest text;
+  v_reference private.custody_dek_refs%rowtype;
+begin
+  v_binding := pg_catalog.convert_from(p_binding, 'UTF8')::pg_catalog.jsonb;
+  v_digest := pg_catalog.encode(extensions.digest(p_binding, 'sha256'), 'hex');
+  select * into v_reference
+    from private.custody_dek_refs
+   where dek_ref = p_dek_ref
+     for update;
+  if not found then
+    return 'not_found';
+  end if;
+  if v_reference.associated_data_sha256 is distinct from v_digest
+     or v_reference.organization_id is distinct from v_binding->>'organization_id'
+     or v_reference.connection_id is distinct from v_binding->>'connection_id'
+     or v_reference.provider is distinct from v_binding->>'provider'
+     or v_reference.credential_kind is distinct from v_binding->>'credential_kind'
+     or v_reference.credential_version
+        is distinct from (v_binding->>'version')::integer
+     or v_reference.custody_schema
+        is distinct from (v_binding->>'custody_schema')::integer then
+    return 'binding_mismatch';
+  end if;
+  if v_reference.revoked_at is not null then
+    return 'already_revoked';
+  end if;
+  update private.custody_dek_refs
+     set revoked_at = pg_catalog.now()
+   where dek_ref = p_dek_ref;
+  delete from vault.secrets where id = v_reference.vault_secret_id;
+  insert into private.custody_access_events (
+    dek_ref, organization_id, action, associated_data_sha256
+  ) values (p_dek_ref, v_binding->>'organization_id', 'revoke', v_digest);
+  return 'revoked';
+exception
+  when invalid_text_representation or numeric_value_out_of_range then
+    return 'binding_mismatch';
+end;
+$$;
+
+alter function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
+  owner to zeoconnect_custody_owner;
+revoke all on function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
+  from public, anon, authenticated, service_role, zeoconnect_web;
+grant execute on function private.zeoconnect_revoke_dek_outcome(uuid, bytea)
+  to zeoconnect_broker;
diff --git a/supabase/migrations/20260921151000_credential_envelope_enumeration.sql b/supabase/migrations/20260921151000_credential_envelope_enumeration.sql
new file mode 100644
index 0000000..497921f
--- /dev/null
+++ b/supabase/migrations/20260921151000_credential_envelope_enumeration.sql
@@ -0,0 +1,7 @@
+-- Tenant-and-connection-scoped enumeration of envelope references pages in
+-- (created_at, secret_ref) order. The existing broker tenant policy on
+-- credential_envelopes already confines every row this can return; no grant
+-- changes, and enumeration selects metadata columns only.
+create index credential_envelopes_connection_order
+  on public.credential_envelopes
+  (organization_id, connection_id, created_at, secret_ref);
diff --git a/tests/test_availability.py b/tests/test_availability.py
index f89e879..fa038b2 100644
--- a/tests/test_availability.py
+++ b/tests/test_availability.py
@@ -17,6 +17,7 @@ NOW = datetime(2026, 9, 11, tzinfo=UTC)
     [
         ("revoked", BlockerCode.REVOKED),
         ("repair_required", BlockerCode.REPAIR_REQUIRED),
+        ("pending", BlockerCode.CONSENT_REQUIRED),
         ("active", BlockerCode.UNSUPPORTED),
     ],
 )
@@ -65,8 +66,8 @@ def test_connection_state_and_resource_grants_are_preserved(
         assert view.primary.code == (
             expected if status == "revoked" else BlockerCode.UNSUPPORTED
         )
-        if status == "repair_required":
-            assert BlockerCode.REPAIR_REQUIRED in [item.code for item in view.blockers]
+        if status in {"repair_required", "pending"}:
+            assert expected in [item.code for item in view.blockers]
         facts = {fact.dimension.value: fact for fact in snapshot.facts}
         assert facts["resource_binding"].state == (
             "satisfied" if status == "active" and resource == "file-123" else "blocked"
diff --git a/tests/test_connections.py b/tests/test_connections.py
index ce52a83..41cbfc2 100644
--- a/tests/test_connections.py
+++ b/tests/test_connections.py
@@ -115,6 +115,11 @@ def test_grant_refuses_unselected_resource_unexposed_operation_and_revoked() ->
     assert not revoked.permits(
         operation_id="google.drive.file.download", resource_id="selected-file"
     )
+    # A pending enrollment lists its operations and resources but permits none.
+    pending = connection.model_copy(update={"status": ConnectionStatus.PENDING})
+    assert not pending.permits(
+        operation_id="google.drive.file.download", resource_id="selected-file"
+    )
 
 
 def test_revoke_is_idempotent_and_blocks_next_use(
diff --git a/tests/test_custody.py b/tests/test_custody.py
index 16acf8c..1236cb4 100644
--- a/tests/test_custody.py
+++ b/tests/test_custody.py
@@ -5,6 +5,7 @@ from __future__ import annotations
 import hashlib
 import uuid
 from collections.abc import Iterator
+from datetime import UTC, datetime, timedelta
 from types import SimpleNamespace
 
 import pytest
@@ -16,10 +17,11 @@ from app.custody import (
     CloudKmsKeyWrapper,
     CredentialEnvelope,
     CredentialVault,
+    CustodyScope,
     InMemoryCredentialEnvelopeRepository,
     SqlCredentialEnvelopeRepository,
 )
-from app.custody.envelope import CustodyError
+from app.custody.envelope import CustodyError, CustodyKeyMissing
 
 CANARY = b"CANARY-ZEOCONNECT-CREDENTIAL-DO-NOT-LEAK"
 
@@ -257,3 +259,234 @@ def test_sql_envelope_survives_restart_and_contains_no_plaintext_column(
         )
         is None
     )
+
+
+class StatefulKeyWrapper:
+    """Models the per-key state of the Supabase wrapper's revoke contract."""
+
+    key_version = "kms-stateful-test"
+
+    def __init__(self) -> None:
+        self.live: dict[bytes, bytes] = {}
+        self.revoked: dict[bytes, bytes] = {}
+        self.revocations = 0
+        self._keys: dict[bytes, bytes] = {}
+
+    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
+        reference = uuid.uuid4().bytes
+        self.live[reference] = associated_data
+        self._keys[reference] = data_key
+        return reference
+
+    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
+        if self.live.get(wrapped_data_key) != associated_data:
+            raise CustodyError("custody key is unavailable")
+        return self._keys[wrapped_data_key]
+
+    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
+        known = {**self.live, **self.revoked}
+        if wrapped_data_key not in known:
+            raise CustodyKeyMissing("custody key reference is missing")
+        if known[wrapped_data_key] != associated_data:
+            raise CustodyError("custody key is unavailable")
+        if wrapped_data_key in self.live:
+            self.revoked[wrapped_data_key] = self.live.pop(wrapped_data_key)
+            self.revocations += 1
+
+
+def _stateful_vault() -> tuple[
+    CredentialVault, InMemoryCredentialEnvelopeRepository, StatefulKeyWrapper
+]:
+    repository = InMemoryCredentialEnvelopeRepository()
+    wrapper = StatefulKeyWrapper()
+    return (
+        CredentialVault(repository=repository, key_wrapper=wrapper),
+        repository,
+        wrapper,
+    )
+
+
+def test_retried_delete_completes_after_an_earlier_successful_revoke() -> None:
+    vault, repository, wrapper = _stateful_vault()
+    secret_ref = vault.put(
+        organization_id="org-a",
+        connection_id="con_a",
+        provider="provider",
+        credential_kind="credential",
+        version=1,
+        material=b"credential",
+    )
+    delete_envelope = repository.delete_envelope
+    failures = [RuntimeError("process stopped after the key was revoked")]
+
+    def stop_once(*, organization_id: str, secret_ref: str) -> None:
+        if failures:
+            raise failures.pop()
+        delete_envelope(organization_id=organization_id, secret_ref=secret_ref)
+
+    repository.delete_envelope = stop_once  # type: ignore[method-assign]
+    with pytest.raises(RuntimeError):
+        vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    # The key is gone and the ciphertext row is still there.
+    assert wrapper.revocations == 1 and len(repository._records) == 1
+
+    vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    assert repository._records == {}
+    assert wrapper.revocations == 1  # the effect was not repeated
+    vault.delete(organization_id="org-a", secret_ref=secret_ref)  # and again
+
+
+def test_delete_refuses_a_wrong_binding_or_a_missing_key_and_keeps_the_envelope() -> (
+    None
+):
+    vault, repository, wrapper = _stateful_vault()
+    secret_ref = vault.put(
+        organization_id="org-a",
+        connection_id="con_a",
+        provider="provider",
+        credential_kind="credential",
+        version=1,
+        material=b"credential",
+    )
+    # Another tenant cannot see the envelope, so nothing is revoked for it.
+    vault.delete(organization_id="org-b", secret_ref=secret_ref)
+    assert wrapper.revocations == 0 and len(repository._records) == 1
+
+    (reference,) = wrapper.live
+    binding = wrapper.live[reference]
+    wrapper.live[reference] = b"another-binding"
+    with pytest.raises(CustodyError, match="unavailable"):
+        vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    assert len(repository._records) == 1
+
+    # A reference that was never there is not evidence the key was destroyed.
+    del wrapper.live[reference]
+    with pytest.raises(CustodyKeyMissing):
+        vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    assert len(repository._records) == 1
+    wrapper.revoked[reference] = binding
+    vault.delete(organization_id="org-a", secret_ref=secret_ref)
+    assert repository._records == {}
+
+
+START = datetime(2026, 9, 21, tzinfo=UTC)
+
+
+class _Loaded:
+    """Stands in for a connection row already loaded under its tenant."""
+
+    def __init__(self, organization_id: str, connection_id: str) -> None:
+        self.organization_id = organization_id
+        self.connection_id = connection_id
+
+
+def _populated(
+    repository: InMemoryCredentialEnvelopeRepository | SqlCredentialEnvelopeRepository,
+) -> CredentialVault:
+    ticks = iter(range(1000))
+    vault = CredentialVault(
+        repository=repository,
+        key_wrapper=TestKeyWrapper(),
+        clock=lambda: (
+            datetime(2026, 9, 21, tzinfo=UTC) + timedelta(seconds=next(ticks))
+        ),
+    )
+    for organization, connection, count in (
+        ("org-a", "con_one", 5),
+        ("org-a", "con_two", 2),
+        ("org-b", "con_one", 3),
+    ):
+        for version in range(1, count + 1):
+            vault.put(
+                organization_id=organization,
+                connection_id=connection,
+                provider="provider",
+                credential_kind="oauth-token",
+                version=version,
+                material=CANARY,
+            )
+    return vault
+
+
+@pytest.mark.parametrize("durable", [False, True])
+def test_enumeration_is_scoped_bounded_paginated_and_metadata_only(
+    durable: bool, sql_repository: SqlCredentialEnvelopeRepository
+) -> None:
+    repository = sql_repository if durable else InMemoryCredentialEnvelopeRepository()
+    vault = _populated(repository)
+    scope = CustodyScope.for_connection(_Loaded("org-a", "con_one"))
+
+    seen: list[int] = []
+    continuation: str | None = None
+    pages = 0
+    while True:
+        page = vault.list_references(scope, after=continuation, limit=2)
+        pages += 1
+        assert len(page.references) <= 2
+        seen += [reference.version for reference in page.references]
+        for reference in page.references:
+            # References and lifecycle metadata only: nothing that opens a key.
+            assert set(reference.model_dump()) == {
+                "secret_ref",
+                "credential_kind",
+                "version",
+                "created_at",
+            }
+            assert CANARY.decode() not in reference.model_dump_json()
+        continuation = page.continuation
+        if continuation is None:
+            break
+    # Only this tenant's, only this connection's, in order, none twice.
+    assert (seen, pages) == ([1, 2, 3, 4, 5], 3)
+
+    for limit in (0, 101, -1):
+        with pytest.raises(CustodyError, match="out of bounds"):
+            vault.list_references(scope, limit=limit)
+    empty = vault.list_references(
+        CustodyScope.for_connection(_Loaded("org-a", "con_none"))
+    )
+    assert empty.references == () and empty.continuation is None
+
+
+def test_scope_needs_a_loaded_connection_and_tokens_do_not_travel() -> None:
+    vault = _populated(InMemoryCredentialEnvelopeRepository())
+    # Naming an organization and a connection is not authorization.
+    with pytest.raises(CustodyError, match="derived from a loaded connection"):
+        CustodyScope(organization_id="org-a", connection_id="con_one", _mint=object())
+    with pytest.raises(TypeError):
+        CustodyScope("org-a", "con_one")  # type: ignore[call-arg]
+
+    one = CustodyScope.for_connection(_Loaded("org-a", "con_one"))
+    token = vault.list_references(one, limit=2).continuation
+    assert token is not None
+    for other in (("org-a", "con_two"), ("org-b", "con_one")):
+        with pytest.raises(CustodyError, match="not valid here"):
+            vault.list_references(
+                CustodyScope.for_connection(_Loaded(*other)), after=token
+            )
+    for forged in ("", "not-base64!", token[:-4] + "AAAA"):
+        with pytest.raises(CustodyError, match="not valid here"):
+            vault.list_references(one, after=forged)
+
+
+def test_enumeration_is_a_traversal_not_a_snapshot() -> None:
+    repository = InMemoryCredentialEnvelopeRepository()
+    vault = _populated(repository)
+    scope = CustodyScope.for_connection(_Loaded("org-a", "con_two"))
+    first = vault.list_references(scope, limit=1)
+    assert first.continuation is not None
+    # A writer lands a new envelope while the traversal is under way.
+    vault.put(
+        organization_id="org-a",
+        connection_id="con_two",
+        provider="provider",
+        credential_kind="oauth-token",
+        version=3,
+        material=CANARY,
+    )
+    rest = vault.list_references(scope, after=first.continuation)
+    # Seen here only because it sorts later; a traversal that had already
+    # finished would not have seen it. Finding late writes needs another pass.
+    assert [reference.version for reference in rest.references] == [2, 3]
+    again = vault.list_references(scope)
+    assert [reference.version for reference in again.references] == [1, 2, 3]
diff --git a/tests/test_revolut_credentials.py b/tests/test_revolut_credentials.py
new file mode 100644
index 0000000..2299dbb
--- /dev/null
+++ b/tests/test_revolut_credentials.py
@@ -0,0 +1,1442 @@
+"""Revolut token custody: one refresh per connection, no credential at rest."""
+
+from __future__ import annotations
+
+import base64
+import hashlib
+import json
+from collections.abc import Iterator
+from datetime import UTC, datetime, timedelta
+from itertools import count
+from pathlib import Path
+from urllib.parse import parse_qs
+
+import httpx
+import pytest
+from cryptography import x509
+from cryptography.hazmat.primitives import hashes, serialization
+from cryptography.hazmat.primitives.asymmetric import padding, rsa
+from pydantic import SecretStr
+from sqlalchemy import Engine, create_engine, select
+from sqlalchemy.exc import IntegrityError
+from sqlalchemy.pool import StaticPool
+from zeo_core.contracts.connections import SecretRef
+from zeo_core.integrations.revolut import RevolutEnvironment
+
+from app.connections.models import ConnectionRecord, ConnectionStatus
+from app.connections.repository import SqlConnectionRepository, revoke_connection
+from app.connections.schema import metadata
+from app.connectors.revolut_auth import (
+    HttpRevolutTokenGateway,
+    TokenFailure,
+    TokenGrant,
+    client_assertion,
+    generate_client_key,
+    public_certificate,
+)
+from app.connectors.revolut_credentials import (
+    ABANDONED,
+    CANDIDATE,
+    UNRECORDED,
+    CandidateRefused,
+    CleanupObligation,
+    CredentialProblem,
+    CredentialState,
+    RefreshState,
+    RevolutCredentialManager,
+    SqlCredentialStateRepository,
+    SuspensionReason,
+    credential_cleanup,
+    credential_state,
+)
+from app.custody import CredentialVault, InMemoryCredentialEnvelopeRepository
+from app.custody.envelope import CustodyError
+
+NOW = datetime(2026, 9, 20, 12, tzinfo=UTC)
+ORG = "org-member"
+CONNECTION = "con_revolut_12345678"
+ISSUER = "connect.example.test"
+CLIENT_ID = "client-id-from-revolut"
+CANARY = "token-canary-5d1e"
+KEY = generate_client_key()
+_ENGINES: list[Engine] = []
+
+
+@pytest.fixture(autouse=True)
+def close_engines() -> Iterator[None]:
+    yield
+    while _ENGINES:
+        _ENGINES.pop().dispose()
+
+
+class XorWrapper:
+    key_version = "kms-test"
+
+    def wrap(self, data_key: bytes, *, associated_data: bytes) -> bytes:
+        mask = hashlib.sha256(associated_data).digest()
+        return bytes(a ^ b for a, b in zip(data_key, mask, strict=True))
+
+    def unwrap(self, wrapped_data_key: bytes, *, associated_data: bytes) -> bytes:
+        return self.wrap(wrapped_data_key, associated_data=associated_data)
+
+    def revoke(self, wrapped_data_key: bytes, *, associated_data: bytes) -> None:
+        del wrapped_data_key, associated_data
+
+
+class FakeGateway:
+    """Issues numbered tokens; optionally refuses or fails."""
+
+    def __init__(self) -> None:
+        self.refreshes: list[str] = []
+        self.outcome: TokenFailure | None = None
+
+    def exchange(self, **_: object) -> TokenGrant | TokenFailure:
+        raise AssertionError("exchange is not part of credential rotation")
+
+    def refresh(
+        self,
+        *,
+        environment: RevolutEnvironment,
+        client_id: str,
+        issuer: str,
+        private_key_pem: bytes,
+        refresh_token: SecretStr,
+        now: datetime,
+    ) -> TokenGrant | TokenFailure:
+        assert (environment, client_id, issuer) == (
+            RevolutEnvironment.SANDBOX,
+            CLIENT_ID,
+            ISSUER,
+        )
+        assert private_key_pem == KEY and now.tzinfo is not None
+        self.refreshes.append(refresh_token.get_secret_value())
+        if self.outcome is not None:
+            return self.outcome
+        return TokenGrant(
+            access_token=SecretStr(f"{CANARY}-access-{len(self.refreshes) + 1}"),
+            expires_in=2400,
+        )
+
+
+class Harness:
+    def __init__(self) -> None:
+        engine = create_engine(
+            "sqlite+pysqlite:///:memory:",
+            connect_args={"check_same_thread": False},
+            poolclass=StaticPool,
+        )
+        _ENGINES.append(engine)
+        metadata.create_all(engine)
+        self.engine = engine
+        self.now = NOW
+        self.envelopes = InMemoryCredentialEnvelopeRepository()
+        self.vault = CredentialVault(
+            repository=self.envelopes, key_wrapper=XorWrapper()
+        )
+        self.states = SqlCredentialStateRepository(engine)
+        self.connections = SqlConnectionRepository(engine)
+        self.gateway = FakeGateway()
+        self.sleeps: list[float] = []
+        claims = count(1)
+        self.manager = RevolutCredentialManager(
+            states=self.states,
+            connections=self.connections,
+            vault=self.vault,
+            gateway=self.gateway,
+            clock=lambda: self.now,
+            claim_id_factory=lambda: f"claim-{next(claims)}",
+            sleep=self.sleeps.append,
+        )
+        self.key_ref = self.vault.put(
+            organization_id=ORG,
+            connection_id=CONNECTION,
+            provider="revolut_business",
+            credential_kind="client-private-key",
+            version=1,
+            material=KEY,
+        )
+        self.connections.create(
+            ConnectionRecord.model_validate(
+                {
+                    "connection_id": CONNECTION,
+                    "organization_id": ORG,
+                    "account_id": "member-one",
+                    "provider": "revolut_business",
+                    "connector_revision": "revolut-business-read@1",
+                    "external_subject": "revolut:business",
+                    "external_display": "Example Ltd",
+                    "granted_scopes": ["READ"],
+                    "exposed_operations": ["revolut.business.accounts.list"],
+                    "secret_ref": {"handle": self.key_ref.handle},
+                    "status": "active",
+                    "created_at": NOW,
+                    "updated_at": NOW,
+                }
+            )
+        )
+        self.manager.install(
+            organization_id=ORG,
+            connection_id=CONNECTION,
+            key_secret_ref=self.key_ref,
+            grant=TokenGrant(
+                access_token=SecretStr(f"{CANARY}-access-1"),
+                refresh_token=SecretStr(f"{CANARY}-refresh"),
+                expires_in=2400,
+            ),
+            client_id=CLIENT_ID,
+            issuer=ISSUER,
+            environment=RevolutEnvironment.SANDBOX,
+        )
+
+    def use(self, *, reject: set[str] | None = None) -> str | CredentialProblem:
+        def call(token: SecretStr, environment: RevolutEnvironment) -> str:
+            assert environment is RevolutEnvironment.SANDBOX
+            return token.get_secret_value()
+
+        return self.manager.with_access_token(
+            organization_id=ORG,
+            connection_id=CONNECTION,
+            call=call,
+            rejected=lambda value: value in (reject or set()),
+        )
+
+    def state_row(self) -> dict[str, object]:
+        with self.engine.begin() as transaction:
+            return dict(transaction.execute(select(credential_state)).mappings().one())
+
+    def status(self) -> ConnectionStatus:
+        record = self.connections.get(organization_id=ORG, connection_id=CONNECTION)
+        assert record is not None
+        return record.status
+
+
+def test_fresh_token_is_used_without_refresh_and_nothing_secret_is_at_rest() -> None:
+    harness = Harness()
+    assert harness.use() == f"{CANARY}-access-1"
+    assert harness.gateway.refreshes == []
+    row = harness.state_row()
+    assert (
+        row["active_version"] == 1 and row["key_secret_ref"] == harness.key_ref.handle
+    )
+    assert CANARY not in json.dumps(row, default=str)
+    for envelope in harness.envelopes._records.values():
+        assert CANARY.encode() not in envelope.model_dump_json().encode()
+
+
+def _envelope_refs(harness: Harness) -> set[str]:
+    return {ref for _org, ref in harness.envelopes._records}
+
+
+def _owed(harness: Harness) -> set[str]:
+    with harness.engine.begin() as transaction:
+        return set(
+            transaction.execute(select(credential_cleanup.c.secret_ref)).scalars()
+        )
+
+
+def test_near_expiry_refresh_promotes_the_pointer_and_cleans_the_old_version() -> None:
+    harness = Harness()
+    before = str(harness.state_row()["active_secret_ref"])
+    harness.now = NOW + timedelta(minutes=36)
+    assert harness.use() == f"{CANARY}-access-2"
+    assert harness.gateway.refreshes == [f"{CANARY}-refresh"]
+    row = harness.state_row()
+    assert (row["active_version"], row["refresh_state"]) == (2, "idle")
+    assert row["refresh_claim_id"] is None and _owed(harness) == set()
+    assert _envelope_refs(harness) == {
+        harness.key_ref.handle,
+        str(row["active_secret_ref"]),
+    }
+    assert before not in _envelope_refs(harness)
+    # Revolut kept the refresh token; the next refresh still presents it.
+    harness.now += timedelta(minutes=36)
+    assert harness.use() == f"{CANARY}-access-3"
+    assert harness.gateway.refreshes == [f"{CANARY}-refresh"] * 2
+
+
+def test_overlapping_caller_never_refreshes_while_a_request_is_in_flight() -> None:
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    overlapped: list[str | CredentialProblem] = []
+    refresh = harness.gateway.refresh
+
+    def refresh_with_overlap(**kwargs: object) -> TokenGrant | TokenFailure:
+        if not overlapped:
+            assert harness.state_row()["refresh_state"] == "sent"
+            overlapped.append(harness.use())
+        return refresh(**kwargs)  # type: ignore[arg-type]
+
+    harness.gateway.refresh = refresh_with_overlap  # type: ignore[method-assign]
+    assert harness.use() == f"{CANARY}-access-2"
+    assert overlapped == [CredentialProblem.UNAVAILABLE]
+    assert len(harness.sleeps) == 5 and len(harness.gateway.refreshes) == 1
+
+
+def test_expired_lease_never_authorizes_a_refresh_over_a_sent_request() -> None:
+    """The ordering the elders described: A is slow, B must never take over."""
+
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    before = harness.state_row()["active_secret_ref"]
+    during: list[object] = []
+    refresh = harness.gateway.refresh
+
+    def slow_refresh(**kwargs: object) -> TokenGrant | TokenFailure:
+        assert not during, "a second refresh reached the provider"
+        # Far past any lease. A's request may still be processed by Revolut, and
+        # no amount of waiting here can prove otherwise.
+        for minutes in (3, 60, 24 * 60):
+            harness.now += timedelta(minutes=minutes)
+            during.append(harness.use())
+        during.append(harness.state_row()["refresh_state"])
+        return refresh(**kwargs)  # type: ignore[arg-type]
+
+    harness.gateway.refresh = slow_refresh  # type: ignore[method-assign]
+    late = harness.use()  # A's request finally completes here
+
+    assert during == [CredentialProblem.SUSPENDED] * 3 + ["unknown"]
+    assert len(harness.gateway.refreshes) == 1  # only A ever reached Revolut
+    # A lost: it removed only its own candidate and left the pointer alone.
+    row = harness.state_row()
+    assert (row["active_secret_ref"], row["active_version"]) == (before, 1)
+    assert _envelope_refs(harness) == {harness.key_ref.handle, str(before)}
+    assert late is CredentialProblem.SUSPENDED
+    assert row["suspended_reason"] == "outcome_unknown"
+    assert harness.status() is ConnectionStatus.REPAIR_REQUIRED
+
+
+def test_unknown_outcome_stays_blocked_but_an_accepted_token_keeps_serving() -> None:
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    harness.gateway.outcome = TokenFailure(kind="unknown")
+    assert harness.use() is CredentialProblem.UNAVAILABLE
+    row = harness.state_row()
+    assert (row["refresh_state"], row["suspended_at"]) == ("unknown", None)
+    assert harness.status() == "active"
+
+    # The provider may still accept the current token; reading changes nothing.
+    harness.now = NOW + timedelta(minutes=30)
+    assert harness.use() == f"{CANARY}-access-1"
+
+    # The moment a refresh would be needed, access is suspended. Neither time
+    # nor repeated requests clear it, and nothing more is sent to the provider.
+    harness.gateway.outcome = None
+    for minutes in (36, 60 * 24 * 30):
+        harness.now = NOW + timedelta(minutes=minutes)
+        assert harness.use() is CredentialProblem.SUSPENDED
+    assert len(harness.gateway.refreshes) == 1
+    row = harness.state_row()
+    assert row["refresh_state"] == "unknown"
+    assert row["suspended_reason"] == "outcome_unknown"
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert not harness.states.claim(state, claim_id="later", now=harness.now)
+
+
+def test_suspension_records_the_first_observation_not_a_diagnosis() -> None:
+    harness = Harness()
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    harness.states.suspend(state, reason=SuspensionReason.TOKENS_REJECTED, now=NOW)
+    harness.states.suspend(state, reason=SuspensionReason.GRANT_REFUSED, now=NOW)
+    assert harness.state_row()["suspended_reason"] == "tokens_rejected"
+    assert {reason.value for reason in SuspensionReason} == {
+        "grant_refused",
+        "tokens_rejected",
+        "outcome_unknown",
+    }
+    assert not any("revok" in reason.value for reason in SuspensionReason)
+
+
+def test_unsent_stale_claim_is_safe_to_take_over() -> None:
+    harness = Harness()
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert harness.states.claim(state, claim_id="crashed-before-send", now=NOW)
+    assert not harness.states.claim(state, claim_id="second", now=NOW)
+    harness.states.release(state, claim_id="someone-else")  # only the holder may
+    assert harness.state_row()["refresh_claim_id"] == "crashed-before-send"
+
+    harness.now = NOW + timedelta(minutes=36)
+    assert harness.use() == f"{CANARY}-access-2"  # nothing had reached Revolut
+    assert len(harness.gateway.refreshes) == 1
+    assert not harness.states.mark_sent(state, claim_id="crashed-before-send", now=NOW)
+
+
+def test_refresh_completing_after_revocation_cannot_reactivate_credentials() -> None:
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    refresh = harness.gateway.refresh
+
+    def revoked_meanwhile(**kwargs: object) -> TokenGrant | TokenFailure:
+        harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+        return refresh(**kwargs)  # type: ignore[arg-type]
+
+    harness.gateway.refresh = revoked_meanwhile  # type: ignore[method-assign]
+    assert harness.use() is CredentialProblem.REVOKED
+    assert _envelope_refs(harness) == set()  # key, tokens and the candidate
+    row = harness.state_row()
+    assert row["revoked_at"] is not None and row["active_version"] == 1
+    assert harness.use() is CredentialProblem.REVOKED
+    assert len(harness.gateway.refreshes) == 1
+    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+
+
+def test_crash_after_promotion_keeps_the_promotion_and_cleans_up_later() -> None:
+    harness = Harness()
+    old = str(harness.state_row()["active_secret_ref"])
+    harness.now = NOW + timedelta(minutes=36)
+    delete = harness.vault.delete
+    failures = [CustodyError("custody unavailable")]
+
+    def flaky_delete(*, organization_id: str, secret_ref: SecretRef) -> None:
+        if failures:
+            raise failures.pop()
+        delete(organization_id=organization_id, secret_ref=secret_ref)
+
+    harness.vault.delete = flaky_delete  # type: ignore[method-assign]
+    assert harness.use() == f"{CANARY}-access-2"  # not reported as a failure
+    row = harness.state_row()
+    assert row["active_version"] == 2 and _owed(harness) == {old}
+    assert old in _envelope_refs(harness)  # inaccessible, awaiting cleanup
+
+    harness.now += timedelta(minutes=36)
+    assert harness.use() == f"{CANARY}-access-3"
+    assert old not in _envelope_refs(harness)
+    assert _owed(harness) == set()
+    assert len(_envelope_refs(harness)) == 2
+
+
+def test_one_refresh_per_operation_and_repair_only_on_repeated_evidence() -> None:
+    harness = Harness()
+    everything = {f"{CANARY}-access-{n}" for n in range(1, 12)}
+
+    # The proactive refresh spends the operation's single allowance.
+    harness.now = NOW + timedelta(minutes=36)
+    assert harness.use(reject=everything) is CredentialProblem.UNAVAILABLE
+    assert len(harness.gateway.refreshes) == 1
+    assert harness.state_row()["rejected_versions"] == 1
+    assert harness.status() == "active"
+
+    # An accepted read clears the evidence.
+    assert harness.use() == f"{CANARY}-access-2"
+    assert harness.state_row()["rejected_versions"] == 0
+
+    # Separately issued tokens, each rejected, with nothing accepted between.
+    for expected in (1, 2):
+        assert harness.use(reject=everything) is CredentialProblem.UNAVAILABLE
+        assert harness.state_row()["rejected_versions"] == expected
+        assert harness.status() == "active"
+    assert harness.use(reject=everything) is CredentialProblem.SUSPENDED
+    assert len(harness.gateway.refreshes) == 4  # one per operation, never more
+    assert harness.state_row()["suspended_reason"] == "tokens_rejected"
+    assert harness.status() is ConnectionStatus.REPAIR_REQUIRED
+    assert harness.use() is CredentialProblem.SUSPENDED
+    assert len(harness.gateway.refreshes) == 4
+
+
+def test_evidence_is_per_version_and_stale_observations_change_nothing() -> None:
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    assert harness.use() == f"{CANARY}-access-2"
+    v1 = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert v1 is not None and v1.active_version == 2
+    older = v1.model_copy(update={"active_version": 1})
+    newer = v1.model_copy(update={"active_version": 3})
+
+    assert harness.states.note_rejected(v1) == 1
+    assert harness.states.note_rejected(v1) == 1  # same version, counted once
+    assert harness.states.note_rejected(older) == 1  # late observation of v1
+    assert harness.states.note_rejected(newer) == 2
+    # Accepting an OLDER version says nothing about the newer rejected one.
+    harness.states.note_accepted(v1)
+    assert harness.state_row()["rejected_versions"] == 2
+    harness.states.note_accepted(newer)
+    assert harness.state_row()["rejected_versions"] == 0
+    # A version already counted is never counted again, even after a reset.
+    assert harness.states.note_rejected(newer) == 0
+
+
+def test_candidate_is_owed_until_promoted_and_a_loser_removes_only_its_own() -> None:
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    active = str(harness.state_row()["active_secret_ref"])
+    seen: list[set[str]] = []
+    promote = harness.states.promote
+
+    def observing_promote(*args: object, **kwargs: object) -> bool:
+        seen.append(_owed(harness))  # the candidate is already durably owed
+        with harness.engine.begin() as transaction:  # lease declared unknown
+            transaction.execute(
+                credential_state.update().values(
+                    refresh_state="unknown", refresh_claim_id=None
+                )
+            )
+        return promote(*args, **kwargs)  # type: ignore[arg-type]
+
+    harness.states.promote = observing_promote  # type: ignore[method-assign]
+    harness.use()
+    assert len(seen) == 1 and len(seen[0]) == 1 and active not in seen[0]
+    assert _owed(harness) == set()
+    assert _envelope_refs(harness) == {harness.key_ref.handle, active}
+
+
+def test_revocation_during_a_custody_outage_loses_nothing() -> None:
+    harness = Harness()
+    delete = harness.vault.delete
+
+    def outage(*, organization_id: str, secret_ref: SecretRef) -> None:
+        raise CustodyError("custody unavailable")
+
+    harness.vault.delete = outage  # type: ignore[method-assign]
+    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+    assert harness.use() is CredentialProblem.REVOKED  # refused immediately
+    assert _owed(harness) == _envelope_refs(harness) != set()
+
+    harness.vault.delete = delete  # type: ignore[method-assign]
+    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+    assert _envelope_refs(harness) == set() and _owed(harness) == set()
+
+
+def test_drain_never_deletes_the_live_pointer_or_key_of_an_unrevoked_connection() -> (
+    None
+):
+    harness = Harness()
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    for handle in (state.active_secret_ref, state.key_secret_ref):
+        harness.states.owe_cleanup(state, secret_ref=handle, reason="revoked", now=NOW)
+        harness.states.owe_cleanup(state, secret_ref=handle, reason="revoked", now=NOW)
+    harness.manager._drain(state)
+    assert harness.use() == f"{CANARY}-access-1"
+    assert len(_envelope_refs(harness)) == 2
+
+
+def test_refused_grant_requires_repair_but_an_unprocessed_request_changes_nothing() -> (
+    None
+):
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    harness.gateway.outcome = TokenFailure(kind="unavailable")
+    assert harness.use() is CredentialProblem.UNAVAILABLE
+    row = harness.state_row()
+    assert (row["active_version"], row["refresh_state"]) == (1, "idle")
+    assert row["suspended_at"] is None and harness.status() == "active"
+    harness.gateway.outcome = None
+    assert harness.use() == f"{CANARY}-access-3"  # immediately retryable
+
+    harness.now += timedelta(minutes=36)
+    harness.gateway.outcome = TokenFailure(kind="refused")
+    assert harness.use() is CredentialProblem.SUSPENDED
+    assert harness.state_row()["suspended_reason"] == "grant_refused"
+    assert harness.status() is ConnectionStatus.REPAIR_REQUIRED
+
+
+def test_reader_retries_once_when_its_version_was_promoted_away() -> None:
+    harness = Harness()
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    harness.now = NOW + timedelta(minutes=36)
+    assert harness.use() == f"{CANARY}-access-2"
+    result, used = harness.manager._call(
+        state, lambda token, _: token.get_secret_value()
+    )
+    # The caller is told which version the provider actually saw.
+    assert (result, used.active_version) == (f"{CANARY}-access-2", 2)
+    harness.vault.delete(
+        organization_id=ORG,
+        secret_ref=SecretRef(handle=str(harness.state_row()["active_secret_ref"])),
+    )
+    harness.now = NOW
+    assert harness.use() is CredentialProblem.UNAVAILABLE
+
+
+def test_revoke_destroys_tokens_and_key_keeps_a_tombstone_and_is_idempotent() -> None:
+    harness = Harness()
+    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+    assert _envelope_refs(harness) == set()
+    assert harness.state_row()["revoked_at"] is not None
+    assert harness.use() is CredentialProblem.REVOKED
+    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+    harness.manager.revoke(organization_id=ORG, connection_id="con_never_existed")
+    assert harness.gateway.refreshes == []
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert not harness.states.claim(state, claim_id="after-revoke", now=NOW)
+
+
+def test_other_tenant_cannot_see_use_or_revoke_the_credential() -> None:
+    harness = Harness()
+    assert (
+        harness.states.get(organization_id="org-other", connection_id=CONNECTION)
+        is None
+    )
+    assert (
+        harness.manager.with_access_token(
+            organization_id="org-other",
+            connection_id=CONNECTION,
+            call=lambda token, _: token.get_secret_value(),
+            rejected=lambda _: False,
+        )
+        is CredentialProblem.REVOKED
+    )
+    harness.manager.revoke(organization_id="org-other", connection_id=CONNECTION)
+    assert harness.use() == f"{CANARY}-access-1"
+
+
+def test_install_requires_a_refresh_token_and_cleans_up_on_failure() -> None:
+    harness = Harness()
+    with pytest.raises(ValueError, match="refresh token"):
+        harness.manager.install(
+            organization_id=ORG,
+            connection_id="con_other",
+            key_secret_ref=harness.key_ref,
+            grant=TokenGrant(access_token=SecretStr("a"), expires_in=60),
+            client_id=CLIENT_ID,
+            issuer=ISSUER,
+            environment=RevolutEnvironment.SANDBOX,
+        )
+    before = _envelope_refs(harness)
+    with pytest.raises(IntegrityError):
+        harness.manager.install(
+            organization_id=ORG,
+            connection_id=CONNECTION,
+            key_secret_ref=harness.key_ref,
+            grant=TokenGrant(
+                access_token=SecretStr("a"),
+                refresh_token=SecretStr("r"),
+                expires_in=60,
+            ),
+            client_id=CLIENT_ID,
+            issuer=ISSUER,
+            environment=RevolutEnvironment.SANDBOX,
+        )
+    assert _envelope_refs(harness) == before
+
+
+# ---------------------------------------------------------------------------
+# Counterexamples from the independent review of PR 11 (findings R1-R3).
+#
+# Source: rodriveracom/org-zeroemployeeorg issue 722, review dated 2026-09-21
+# against head 1686d0e5. Each asserts the desired invariant and FAILED at that
+# head. The scheduling, failure injection and final assertions are the
+# reviewer's. Differences from the reviewer's text, all mechanical except one:
+#
+# * they live in this module, with type annotations and formatting, because
+#   ``tests`` is not a package and this repository's gate type-checks tests;
+# * R1 only: the intermediate assertion read ``superseded_secret_ref``. That
+#   single overwritable column WAS the defect and no longer exists, so the line
+#   reads the durable obligations table instead. The final assertion, that the
+#   old envelope does not survive a healthy revocation, is unchanged.
+# ---------------------------------------------------------------------------
+
+
+def test_repeated_cleanup_failure_must_not_orphan_superseded_credential() -> None:
+    h = Harness()
+    old = str(h.state_row()["active_secret_ref"])
+    delete = h.vault.delete
+
+    def fail_old(*, organization_id: str, secret_ref: SecretRef) -> None:
+        if secret_ref.handle == old:
+            raise CustodyError("synthetic cleanup outage")
+        delete(organization_id=organization_id, secret_ref=secret_ref)
+
+    h.vault.delete = fail_old  # type: ignore[method-assign]
+    h.now = NOW + timedelta(minutes=36)
+    h.use()  # v2 promoted; old v1 recorded for cleanup
+    assert _owed(h) == {old}  # was: state_row()["superseded_secret_ref"] == old
+    h.now += timedelta(minutes=36)
+    h.use()  # v1 cleanup still fails; v3 must not lose the v1 obligation
+    assert old in _owed(h)
+    h.vault.delete = delete  # type: ignore[method-assign]  # outage has ended
+    h.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+    assert old not in _envelope_refs(h), (
+        "old token envelope survives healthy revocation"
+    )
+    assert _envelope_refs(h) == set() and _owed(h) == set()
+
+
+def test_three_callers_rejecting_one_new_token_must_not_count_three_versions() -> None:
+    h = Harness()
+    before = h.states.get(organization_id=ORG, connection_id=CONNECTION)
+    h.now = NOW + timedelta(minutes=36)
+    rejected = {f"{CANARY}-access-{i}" for i in range(1, 10)}
+    assert h.use(reject=rejected) == CredentialProblem.UNAVAILABLE
+    assert len(h.gateway.refreshes) == 1
+    real_get = h.states.get
+    # These callers read v1 before the first caller refreshed. Their pending
+    # manager calls now resume; subsequent reloads see the real committed v2.
+    outcomes = []
+    for _ in range(2):
+        first = True
+
+        def pending_read(
+            *, organization_id: str, connection_id: str
+        ) -> CredentialState | None:
+            nonlocal first
+            if first:
+                first = False
+                return before
+            return real_get(
+                organization_id=organization_id, connection_id=connection_id
+            )
+
+        h.states.get = pending_read  # type: ignore[method-assign]
+        outcomes.append(h.use(reject=rejected))
+        h.states.get = real_get  # type: ignore[method-assign]
+    assert len(h.gateway.refreshes) == 1
+    assert h.state_row()["rejected_versions"] == 1, (
+        outcomes,
+        h.state_row()["rejected_versions"],
+    )
+
+
+def test_suspend_must_not_overwrite_a_concurrent_revocation() -> None:
+    h = Harness()
+    h.gateway.outcome = TokenFailure(kind="refused")
+    h.now = NOW + timedelta(minutes=36)
+    get = h.connections.get
+    injected = False
+
+    def read_then_revoke(
+        *, organization_id: str, connection_id: str
+    ) -> ConnectionRecord | None:
+        nonlocal injected
+        value = get(organization_id=organization_id, connection_id=connection_id)
+        if not injected:
+            injected = True
+            h.connections.get = get  # type: ignore[method-assign]
+            h.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+            revoke_connection(
+                h.connections,
+                organization_id=ORG,
+                connection_id=CONNECTION,
+                revoked_at=h.now,
+            )
+        return value
+
+    h.connections.get = read_then_revoke  # type: ignore[method-assign]
+    assert h.use() is CredentialProblem.REVOKED  # the state that won is reported
+    assert h.state_row()["revoked_at"] is not None
+    final = h.connections.get(organization_id=ORG, connection_id=CONNECTION)
+    assert final is not None and final.status == ConnectionStatus.REVOKED
+    assert final.revoked_at is not None
+
+
+# ---------------------------------------------------------------------------
+# Counterexamples from the independent FOLLOW-UP review at 855805ae (R1b, R2b).
+# Transplanted into this module as the reviewer allowed, with type annotations;
+# scheduling and assertions are the reviewer's. Both FAILED at that head.
+# ---------------------------------------------------------------------------
+
+
+def test_older_drainer_must_not_delete_a_candidate_still_being_promoted() -> None:
+    h = Harness()
+    h.now = NOW + timedelta(minutes=36)
+    h.use()  # v2 committed; an older worker can still be in post-promotion drain
+    older = h.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert older is not None and older.active_version == 2
+    owe = h.states.owe_cleanup
+
+    def owe_then_resume_older_drainer(state: CredentialState, **kwargs: object) -> None:
+        owe(state, **kwargs)  # type: ignore[arg-type]
+        if kwargs["reason"] == "candidate":
+            h.manager._drain(older)
+
+    h.states.owe_cleanup = owe_then_resume_older_drainer  # type: ignore[method-assign]
+    h.now += timedelta(minutes=36)
+    h.use()  # v3 is owed, must survive the older drainer, then be promoted
+    row = h.state_row()
+    assert row["active_version"] == 3
+    assert row["active_secret_ref"] in _envelope_refs(h), (
+        "active pointer names a deleted envelope"
+    )
+
+
+def test_success_must_clear_a_rejection_recorded_while_the_call_was_in_flight() -> None:
+    h = Harness()
+    h.now = NOW + timedelta(minutes=36)
+    h.use()
+    state = h.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert state.active_version == 2 and state.rejected_versions == 0
+
+    def accepted_after_other_rejection(
+        token: SecretStr, environment: RevolutEnvironment
+    ) -> str:
+        # Another caller reports rejection of the same v2 before this success.
+        assert h.states.note_rejected(state) == 1
+        return "accepted"
+
+    assert (
+        h.manager.with_access_token(
+            organization_id=ORG,
+            connection_id=CONNECTION,
+            call=accepted_after_other_rejection,
+            rejected=lambda _: False,
+        )
+        == "accepted"
+    )
+    assert h.state_row()["rejected_versions"] == 0, (
+        "successful read left stale rejection evidence"
+    )
+
+
+# ---------------------------------------------------------------------------
+# Counterexample from the independent revision-4 review at 544be492 (R1c).
+# Transplanted with type annotations; scheduling and assertions are the
+# reviewer's. FAILED at that head.
+# ---------------------------------------------------------------------------
+
+
+def test_drain_snapshot_must_not_precede_the_candidate_it_classifies() -> None:
+    h = Harness()
+    h.now = NOW + timedelta(minutes=36)
+    h.use()  # v2 active; an earlier successful worker may still be draining
+    state = h.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert state.active_version == 2 and state.refresh_state == "idle"
+    owed = h.states.cleanup_owed
+    candidates: list[str] = []
+
+    def start_new_attempt_between_snapshot_and_listing(
+        *, organization_id: str, connection_id: str
+    ) -> tuple[CleanupObligation, ...]:
+        # _drain has already read the idle v2 snapshot. Another worker now
+        # claims, sends, receives a new grant, stores it and records its
+        # candidate.
+        assert h.states.claim(state, claim_id="new-attempt", now=h.now)
+        assert h.states.mark_sent(state, claim_id="new-attempt", now=h.now)
+        candidate = h.vault.put(
+            organization_id=ORG,
+            connection_id=CONNECTION,
+            provider="revolut_business",
+            credential_kind="oauth-token",
+            version=3,
+            material=b"synthetic-new-grant",
+        )
+        candidates.append(candidate.handle)
+        h.states.owe_cleanup(
+            state,
+            secret_ref=candidate.handle,
+            reason=CANDIDATE,
+            now=h.now,
+            claim_id="new-attempt",
+        )
+        return owed(organization_id=organization_id, connection_id=connection_id)
+
+    h.states.cleanup_owed = start_new_attempt_between_snapshot_and_listing  # type: ignore[method-assign]
+    h.manager._drain(state)
+    current = h.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert current is not None
+    assert current.refresh_state == "sent"
+    assert current.refresh_claim_id == "new-attempt"
+    candidate = candidates[0]
+    won = h.states.promote(
+        state,
+        claim_id="new-attempt",
+        secret_ref=candidate,
+        access_expires_at=h.now + timedelta(minutes=40),
+        now=h.now,
+    )
+    assert candidate in _envelope_refs(h) and won, (
+        "live candidate deleted and its valid promotion barred"
+    )
+
+
+def test_cleanup_wins_only_after_the_candidate_is_barred_from_promotion() -> None:
+    """The other ordering: the owner is lost, so cleanup may take its candidate."""
+
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    active = str(harness.state_row()["active_secret_ref"])
+    promote = harness.states.promote
+    outcomes: list[object] = []
+
+    def lost_owner_then_late_promote(*args: object, **kwargs: object) -> bool:
+        candidate = str(kwargs["secret_ref"])
+        before = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+        assert before is not None
+        # While the attempt is live, no drainer may touch its candidate.
+        harness.manager._drain(before)
+        outcomes.append(candidate in _envelope_refs(harness))
+        # The owner is now presumed lost: its outcome is declared unknown.
+        harness.now += timedelta(minutes=10)
+        assert harness.states.mark_unknown(before, claim_id=None, now=harness.now)
+        harness.manager._drain(before)  # bars the candidate, then deletes it
+        outcomes.append(candidate in _envelope_refs(harness))
+        # The owner wakes up and tries to promote what is already gone.
+        won = promote(*args, **kwargs)  # type: ignore[arg-type]
+        outcomes.append(won)
+        return won
+
+    harness.states.promote = lost_owner_then_late_promote  # type: ignore[method-assign]
+    harness.use()
+    assert outcomes == [True, False, False]
+    row = harness.state_row()
+    # The pointer never moved onto the deleted envelope.
+    assert (row["active_version"], row["active_secret_ref"]) == (1, active)
+    assert active in _envelope_refs(harness) and _owed(harness) == set()
+
+
+def _sent_attempt(harness: Harness, claim: str = "attempt") -> CredentialState:
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert harness.states.claim(state, claim_id=claim, now=NOW)
+    assert harness.states.mark_sent(state, claim_id=claim, now=NOW)
+    return state
+
+
+def _promote(harness: Harness, state: CredentialState, ref: str, claim: str) -> bool:
+    return harness.states.promote(
+        state,
+        claim_id=claim,
+        secret_ref=ref,
+        access_expires_at=NOW + timedelta(minutes=40),
+        now=NOW,
+    )
+
+
+def test_nobody_may_compete_for_a_candidate_while_its_attempt_is_live() -> None:
+    harness = Harness()
+    state = _sent_attempt(harness)
+    harness.states.owe_cleanup(
+        state, secret_ref="ref-a", reason=CANDIDATE, now=NOW, claim_id="attempt"
+    )
+    # Entitlement is judged against the candidate's own attempt, as it is now.
+    for _ in range(3):
+        assert not harness.states.abandon_candidate(
+            organization_id=ORG, secret_ref="ref-a"
+        )
+    # A candidate never recorded, or owned by another attempt, cannot promote.
+    assert not _promote(harness, state, "ref-never-owed", "attempt")
+    assert not _promote(harness, state, "ref-a", "someone-else")
+    # Promotion wins, and cleanup can no longer claim that envelope.
+    assert _promote(harness, state, "ref-a", "attempt")
+    assert not harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
+    assert harness.state_row()["active_secret_ref"] == "ref-a"
+
+
+@pytest.mark.parametrize("ending", ["unknown", "revoked", "suspended", "released"])
+def test_cleanup_may_bar_a_candidate_only_once_its_attempt_has_ended(
+    ending: str,
+) -> None:
+    harness = Harness()
+    state = _sent_attempt(harness)
+    harness.states.owe_cleanup(
+        state, secret_ref="ref-a", reason=CANDIDATE, now=NOW, claim_id="attempt"
+    )
+    assert not harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
+    if ending == "unknown":
+        assert harness.states.mark_unknown(state, claim_id="attempt", now=NOW)
+    elif ending == "revoked":
+        harness.states.mark_revoked(
+            organization_id=ORG, connection_id=CONNECTION, now=NOW
+        )
+    elif ending == "suspended":
+        harness.states.suspend(state, reason=SuspensionReason.GRANT_REFUSED, now=NOW)
+    else:
+        harness.states.release(state, claim_id="attempt")
+
+    assert harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
+    assert not harness.states.abandon_candidate(organization_id=ORG, secret_ref="ref-a")
+    # Barred for good. Its owner cannot promote it, and nobody can register it
+    # again: an abandoned reference never re-enters publication.
+    assert not _promote(harness, state, "ref-a", "attempt")
+    with pytest.raises(CandidateRefused):
+        harness.states.owe_cleanup(
+            state, secret_ref="ref-a", reason=CANDIDATE, now=NOW, claim_id="attempt"
+        )
+    assert not _promote(harness, state, "ref-a", "attempt")
+    assert harness.state_row()["active_version"] == 1
+
+
+def test_a_later_attempt_does_not_make_an_earlier_live_candidate_garbage() -> None:
+    """A newer claim id on the row is not evidence that THIS attempt ended."""
+
+    harness = Harness()
+    state = _sent_attempt(harness, "first")
+    harness.states.owe_cleanup(
+        state, secret_ref="ref-first", reason=CANDIDATE, now=NOW, claim_id="first"
+    )
+    assert _promote(harness, state, "ref-first", "first")
+    second = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert second is not None
+    assert harness.states.claim(second, claim_id="second", now=NOW)
+    assert harness.states.mark_sent(second, claim_id="second", now=NOW)
+    harness.states.owe_cleanup(
+        second, secret_ref="ref-second", reason=CANDIDATE, now=NOW, claim_id="second"
+    )
+    # A drainer holding the pre-"second" snapshot must leave ref-second alone.
+    harness.manager._drain(state)
+    assert "ref-second" in _owed(harness)
+    assert _promote(harness, second, "ref-second", "second")
+
+
+def test_failed_pointer_move_keeps_the_candidate_durably_recorded() -> None:
+    harness = Harness()
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert harness.states.claim(state, claim_id="attempt", now=NOW)
+    assert harness.states.mark_sent(state, claim_id="attempt", now=NOW)
+    harness.states.owe_cleanup(
+        state, secret_ref="ref-c", reason=CANDIDATE, now=NOW, claim_id="attempt"
+    )
+    harness.states.mark_revoked(organization_id=ORG, connection_id=CONNECTION, now=NOW)
+    assert not harness.states.promote(
+        state,
+        claim_id="attempt",
+        secret_ref="ref-c",
+        access_expires_at=NOW,
+        now=NOW,
+    )
+    # The candidate delete was rolled back with the refused pointer move.
+    assert "ref-c" in _owed(harness)
+
+
+def test_acceptance_landing_before_suspension_commits_cancels_it() -> None:
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    everything = {f"{CANARY}-access-{n}" for n in range(1, 12)}
+    for _ in range(2):
+        assert harness.use(reject=everything) is CredentialProblem.UNAVAILABLE
+    assert harness.state_row()["rejected_versions"] == 2
+    suspend = harness.states.suspend
+
+    def accepted_meanwhile(state: CredentialState, **kwargs: object) -> None:
+        # Another caller's read is accepted between the count and the write.
+        harness.states.note_accepted(state)
+        suspend(state, **kwargs)  # type: ignore[arg-type]
+
+    harness.states.suspend = accepted_meanwhile  # type: ignore[method-assign]
+    assert harness.use(reject=everything) is CredentialProblem.UNAVAILABLE
+    row = harness.state_row()
+    assert (row["rejected_versions"], row["suspended_at"]) == (0, None)
+    assert harness.status() == "active"
+
+
+# ---------------------------------------------------------------------------
+# Acceptance cases from the elders' custody design ruling (2026-09-21).
+# ---------------------------------------------------------------------------
+
+
+def _stray(harness: Harness, version: int = 9) -> str:
+    """An envelope in custody that no pointer names and nothing recorded."""
+
+    return harness.vault.put(
+        organization_id=ORG,
+        connection_id=CONNECTION,
+        provider="revolut_business",
+        credential_kind="oauth-token",
+        version=version,
+        material=b"synthetic-grant",
+    ).handle
+
+
+def test_writer_upgrades_a_reference_enumeration_saw_first_and_promotes_it() -> None:
+    """Cleanup overlaps registration, ordering one: the scan gets there first."""
+
+    harness = Harness()
+    state = _sent_attempt(harness)
+    candidate = _stray(harness, version=2)  # put() done, not yet registered
+
+    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    assert (report.examined, report.deleted, report.retained) == (3, 0, 3)
+    owed = {
+        item.secret_ref: item.reason
+        for item in harness.states.cleanup_owed(
+            organization_id=ORG, connection_id=CONNECTION
+        )
+    }
+    assert owed == {candidate: UNRECORDED}
+    assert candidate in _envelope_refs(harness)  # a live writer could own it
+
+    # The rightful writer claims it, atomically verifying its entitlement.
+    harness.states.owe_cleanup(
+        state, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="attempt"
+    )
+    assert _promote(harness, state, candidate, "attempt")
+    assert harness.state_row()["active_secret_ref"] == candidate
+    assert candidate in _envelope_refs(harness)
+
+
+def test_cleanup_that_wins_first_stops_the_writer_before_promotion() -> None:
+    """Ordering two: the attempt ended, cleanup barred it, the writer is late."""
+
+    harness = Harness()
+    state = _sent_attempt(harness)
+    candidate = _stray(harness, version=2)
+    harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    assert candidate in _envelope_refs(harness)
+
+    assert harness.states.mark_unknown(state, claim_id="attempt", now=NOW)
+    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    assert report.deleted == 1 and candidate not in _envelope_refs(harness)
+
+    with pytest.raises(CandidateRefused):
+        harness.states.owe_cleanup(
+            state, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="attempt"
+        )
+    assert not _promote(harness, state, candidate, "attempt")
+    assert harness.state_row()["active_version"] == 1
+
+
+@pytest.mark.parametrize(
+    "stale", ["unknown", "other_claim", "older_version", "revoked", "never_sent"]
+)
+def test_a_stale_or_unknown_attempt_can_neither_register_nor_promote(
+    stale: str,
+) -> None:
+    harness = Harness()
+    state = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    assert harness.states.claim(state, claim_id="attempt", now=NOW)
+    if stale != "never_sent":
+        assert harness.states.mark_sent(state, claim_id="attempt", now=NOW)
+    claim, seen = "attempt", state
+    if stale == "unknown":
+        assert harness.states.mark_unknown(state, claim_id="attempt", now=NOW)
+    elif stale == "other_claim":
+        claim = "someone-else"
+    elif stale == "older_version":
+        seen = state.model_copy(update={"active_version": 7})
+    elif stale == "revoked":
+        harness.states.mark_revoked(
+            organization_id=ORG, connection_id=CONNECTION, now=NOW
+        )
+    candidate = _stray(harness, version=2)
+    with pytest.raises(CandidateRefused):
+        harness.states.owe_cleanup(
+            seen, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id=claim
+        )
+    assert not _promote(harness, seen, candidate, claim)
+    assert harness.state_row()["active_version"] == 1
+
+
+def test_refused_registration_makes_the_manager_give_up_before_promoting() -> None:
+    harness = Harness()
+    harness.now = NOW + timedelta(minutes=36)
+    refresh = harness.gateway.refresh
+    promoted: list[object] = []
+    promote = harness.states.promote
+
+    def declared_unknown_meanwhile(**kwargs: object) -> TokenGrant | TokenFailure:
+        grant = refresh(**kwargs)  # type: ignore[arg-type]
+        current = harness.states.get(organization_id=ORG, connection_id=CONNECTION)
+        assert current is not None
+        harness.now += timedelta(minutes=10)
+        assert harness.states.mark_unknown(current, claim_id=None, now=harness.now)
+        return grant
+
+    def watched(*args: object, **kwargs: object) -> bool:
+        promoted.append(kwargs["secret_ref"])
+        return promote(*args, **kwargs)  # type: ignore[arg-type]
+
+    harness.gateway.refresh = declared_unknown_meanwhile  # type: ignore[method-assign]
+    harness.states.promote = watched  # type: ignore[method-assign]
+    assert harness.use() is CredentialProblem.SUSPENDED
+    # put() succeeded, registration was refused, promotion was never tried.
+    assert promoted == []
+    assert len(_envelope_refs(harness)) == 2 and _owed(harness) == set()
+    assert harness.state_row()["active_version"] == 1
+
+
+def test_enrollment_client_key_survives_reconciliation_without_any_state() -> None:
+    """Missing credential state must not imply garbage."""
+
+    harness = Harness()
+    pending = "con_revolut_pending"
+    key_ref = harness.vault.put(
+        organization_id=ORG,
+        connection_id=pending,
+        provider="revolut_business",
+        credential_kind="client-private-key",
+        version=1,
+        material=KEY,
+    )
+    # Before the connection row exists there is no scope, so nothing is listed.
+    nothing = harness.manager.reconcile(organization_id=ORG, connection_id=pending)
+    assert (nothing.examined, nothing.deleted) == (0, 0)
+
+    harness.connections.create(
+        ConnectionRecord.model_validate(
+            {
+                "connection_id": pending,
+                "organization_id": ORG,
+                "account_id": "member-one",
+                "provider": "revolut_business",
+                "connector_revision": "revolut-business-read@1",
+                "external_subject": f"pending:{pending}",
+                "external_display": "Revolut Business (pending)",
+                "granted_scopes": [],
+                "exposed_operations": ["revolut.business.accounts.list"],
+                "secret_ref": {"handle": key_ref.handle},
+                "status": "pending",
+                "created_at": NOW,
+                "updated_at": NOW,
+            }
+        )
+    )
+    # The first token envelope is written before its credential state row.
+    token_ref = harness.vault.put(
+        organization_id=ORG,
+        connection_id=pending,
+        provider="revolut_business",
+        credential_kind="oauth-token",
+        version=1,
+        material=b"synthetic-first-grant",
+    )
+    for _ in range(2):
+        report = harness.manager.reconcile(organization_id=ORG, connection_id=pending)
+        assert (report.examined, report.deleted, report.retained) == (2, 0, 2)
+    assert {key_ref.handle, token_ref.handle} <= _envelope_refs(harness)
+    assert _owed(harness) == set()  # nothing was even recorded against it
+
+
+def test_a_late_write_after_revocation_is_found_by_a_later_pass() -> None:
+    harness = Harness()
+    revoke_connection(
+        harness.connections,
+        organization_id=ORG,
+        connection_id=CONNECTION,
+        revoked_at=NOW,
+    )
+    harness.manager.revoke(organization_id=ORG, connection_id=CONNECTION)
+    assert _envelope_refs(harness) == set()
+
+    # A writer that got its grant before the tombstone stores it afterwards,
+    # then dies before recording or discarding it.
+    late = _stray(harness, version=2)
+    assert late in _envelope_refs(harness)  # the earlier pass could not see it
+
+    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    assert (report.examined, report.deleted, report.retained) == (1, 1, 0)
+    assert _envelope_refs(harness) == set() and _owed(harness) == set()
+    assert "no remaining eligible references" in report.summary()
+    assert "A later pass may find" in report.summary()
+    assert "complete" not in report.summary().lower()
+
+
+def test_reconciliation_never_crosses_tenants_or_connections() -> None:
+    harness = Harness()
+    before = _envelope_refs(harness)
+    for organization, connection in (
+        ("org-other", CONNECTION),
+        (ORG, "con_someone_elses"),
+    ):
+        report = harness.manager.reconcile(
+            organization_id=organization, connection_id=connection
+        )
+        assert (report.examined, report.deleted) == (0, 0)
+    assert _envelope_refs(harness) == before and _owed(harness) == set()
+
+
+def test_active_connection_keeps_its_pointer_and_key_and_loses_only_strays() -> None:
+    harness = Harness()
+    stray = _stray(harness)
+    live = _envelope_refs(harness) - {stray}
+    report = harness.manager.reconcile(organization_id=ORG, connection_id=CONNECTION)
+    # Idle: no writer is entitled to it, so the locked check lets it go.
+    assert (report.examined, report.deleted, report.retained) == (3, 1, 2)
+    assert _envelope_refs(harness) == live
+    assert harness.use() == f"{CANARY}-access-1"
+
+
+def _decode(segment: str) -> dict[str, object]:
+    padded = segment + "=" * (-len(segment) % 4)
+    decoded: dict[str, object] = json.loads(base64.urlsafe_b64decode(padded))
+    return decoded
+
+
+def test_certificate_and_assertion_verify_against_each_other() -> None:
+    certificate = x509.load_pem_x509_certificate(
+        public_certificate(KEY, common_name=ISSUER, now=NOW).encode()
+    )
+    assert certificate.subject == certificate.issuer
+    assert certificate.not_valid_after_utc > NOW + timedelta(days=365)
+    assertion = client_assertion(KEY, client_id=CLIENT_ID, issuer=ISSUER, now=NOW)
+    header, claims, signature = assertion.split(".")
+    assert _decode(header) == {"alg": "RS256", "typ": "JWT"}
+    assert _decode(claims) == {
+        "iss": ISSUER,
+        "sub": CLIENT_ID,
+        "aud": "https://revolut.com",
+        "exp": int((NOW + timedelta(seconds=120)).timestamp()),
+    }
+    public_key = certificate.public_key()
+    assert isinstance(public_key, rsa.RSAPublicKey)
+    public_key.verify(
+        base64.urlsafe_b64decode(signature + "=" * (-len(signature) % 4)),
+        f"{header}.{claims}".encode(),
+        padding.PKCS1v15(),
+        hashes.SHA256(),
+    )
+    assert b"PRIVATE" not in certificate.public_bytes(serialization.Encoding.PEM)
+    with pytest.raises(ValueError):
+        client_assertion(b"not a key", client_id=CLIENT_ID, issuer=ISSUER, now=NOW)
+
+
+def test_http_gateway_uses_fixed_origins_and_reports_failures_as_values() -> None:
+    seen: list[httpx.Request] = []
+    responses: list[httpx.Response] = []
+
+    def handler(request: httpx.Request) -> httpx.Response:
+        seen.append(request)
+        return responses.pop(0)
+
+    gateway = HttpRevolutTokenGateway(transport=httpx.MockTransport(handler))
+
+    def refresh(
+        target: HttpRevolutTokenGateway, environment: RevolutEnvironment
+    ) -> TokenGrant | TokenFailure:
+        return target.refresh(
+            environment=environment,
+            client_id=CLIENT_ID,
+            issuer=ISSUER,
+            private_key_pem=KEY,
+            refresh_token=SecretStr("refresh"),
+            now=NOW,
+        )
+
+    responses.append(
+        httpx.Response(
+            200,
+            json={
+                "access_token": CANARY,
+                "refresh_token": "refresh",
+                "expires_in": 2399,
+                "token_type": "bearer",
+            },
+        )
+    )
+    grant = gateway.exchange(
+        environment=RevolutEnvironment.SANDBOX,
+        client_id=CLIENT_ID,
+        issuer=ISSUER,
+        private_key_pem=KEY,
+        code=SecretStr("auth-code"),
+        now=NOW,
+    )
+    assert isinstance(grant, TokenGrant) and grant.expires_in == 2399
+    assert CANARY not in repr(grant)
+    assert str(seen[0].url) == "https://sandbox-b2b.revolut.com/api/1.0/auth/token"
+    form = parse_qs(seen[0].content.decode())
+    assert form["grant_type"] == ["authorization_code"] and form["code"] == [
+        "auth-code"
+    ]
+    assert form["client_assertion_type"] == [
+        "urn:ietf:params:oauth:client-assertion-type:jwt-bearer"
+    ]
+    assert form["client_assertion"][0].count(".") == 2 and "code_verifier" not in form
+
+    def refuse_to_read() -> Iterator[bytes]:
+        raise AssertionError("a refusal body was read")
+        yield b""
+
+    def endless() -> Iterator[bytes]:
+        while True:
+            yield b" " * 4096
+
+    def unreachable(request: httpx.Request) -> httpx.Response:
+        raise httpx.ConnectError("refused", request=request)
+
+    for response, kind in (
+        (httpx.Response(400, content=refuse_to_read()), "refused"),
+        (httpx.Response(401, json={"error": "invalid_grant"}), "refused"),
+        (httpx.Response(503), "unknown"),
+        (
+            httpx.Response(302, headers={"Location": "https://evil.invalid"}),
+            "unavailable",
+        ),
+        (httpx.Response(200, content=b"not json"), "unknown"),
+        (httpx.Response(200, content=endless()), "unknown"),
+    ):
+        responses.append(response)
+        outcome = refresh(gateway, RevolutEnvironment.PRODUCTION)
+        assert isinstance(outcome, TokenFailure) and outcome.kind == kind
+    assert str(seen[-1].url) == "https://b2b.revolut.com/api/1.0/auth/token"
+    assert parse_qs(seen[-1].content.decode())["grant_type"] == ["refresh_token"]
+    gateway.close()
+
+    def answer_lost(request: httpx.Request) -> httpx.Response:
+        raise httpx.ReadTimeout("no answer", request=request)
+
+    # The request left; whether the provider refreshed cannot be established.
+    lost = HttpRevolutTokenGateway(transport=httpx.MockTransport(answer_lost))
+    assert refresh(lost, RevolutEnvironment.SANDBOX) == TokenFailure(kind="unknown")
+
+    ticks = iter([0.0, 31.0])
+    slow = HttpRevolutTokenGateway(
+        transport=httpx.MockTransport(
+            lambda request: httpx.Response(200, content=b'{"access_token":')
+        ),
+        monotonic=lambda: next(ticks),
+    )
+    assert refresh(slow, RevolutEnvironment.SANDBOX) == TokenFailure(kind="unknown")
+
+    offline = HttpRevolutTokenGateway(transport=httpx.MockTransport(unreachable))
+    assert refresh(offline, RevolutEnvironment.SANDBOX) == TokenFailure(
+        kind="unavailable"
+    )
+
+
+def test_migrations_are_broker_only_tenant_scoped_and_hold_no_credential() -> None:
+    migrations = Path(__file__).resolve().parents[1] / "supabase/migrations"
+    created = (
+        migrations / "20260920190000_connection_credential_state.sql"
+    ).read_text()
+    altered = (migrations / "20260920203000_credential_refresh_states.sql").read_text()
+    suspension = (migrations / "20260921020000_credential_suspension.sql").read_text()
+    cleanup = (
+        migrations / "20260921033000_credential_cleanup_obligations.sql"
+    ).read_text()
+    assert "enable row level security" in created
+    assert "service_role, zeoconnect_web" in created
+    assert "to zeoconnect_broker" in created
+    assert created.count("current_setting('zeoconnect.organization_id', true)") == 2
+    declared = {
+        line.split()[0]
+        for line in created.split("(", 1)[1].split("primary key")[0].splitlines()
+        if line.strip() and not line.strip().startswith("--")
+    } | {
+        line.split()[2]
+        for line in altered.splitlines()
+        if line.strip().startswith("add column")
+    }
+    declared -= {"recovery_used", "auth_failed_at"}
+    assert "drop column recovery_used" in suspension
+    assert "rename column auth_failed_at to suspended_at" in suspension
+    declared |= {"suspended_at", "suspended_reason"}
+    assert "drop column superseded_secret_ref" in cleanup
+    declared -= {"superseded_secret_ref"}
+    declared |= {"last_rejected_version"}
+    # The obligations table is broker-only, tenant-scoped and holds references.
+    assert "create table public.credential_cleanup" in cleanup
+    assert "service_role, zeoconnect_web" in cleanup
+    assert cleanup.count("current_setting('zeoconnect.organization_id', true)") == 2
+    # Nothing may be rewritten except the candidate-to-abandoned transition.
+    assert "update" not in cleanup.split("grant select", 1)[1].split(";", 1)[0]
+    assert "grant update (reason, claim_id) on public.credential_cleanup" in cleanup
+    assert {column.name for column in credential_cleanup.columns} == {
+        "organization_id",
+        "connection_id",
+        "secret_ref",
+        "reason",
+        "claim_id",
+        "created_at",
+    }
+    for reason in (CANDIDATE, UNRECORDED, ABANDONED, "superseded", "revoked"):
+        assert f"'{reason}'" in cleanup
+    # Outstanding single-slot obligations are carried over before the drop.
+    assert cleanup.index("insert into public.credential_cleanup") < cleanup.index(
+        "drop column superseded_secret_ref"
+    )
+    assert "where superseded_secret_ref is not null" in cleanup
+    assert declared == {column.name for column in credential_state.columns}
+    for reason in SuspensionReason:
+        assert f"'{reason.value}'" in suspension
+    assert "grant" not in suspension.lower().replace("grant_refused", "")
+    assert not {name for name in declared if "token" in name or "private" in name}
+    for state in RefreshState:
+        assert f"'{state.value}'" in altered
+    assert "grant" not in altered.lower()  # no privilege is widened
diff --git a/tests/test_revolut_credentials_postgres.py b/tests/test_revolut_credentials_postgres.py
new file mode 100644
index 0000000..360d658
--- /dev/null
+++ b/tests/test_revolut_credentials_postgres.py
@@ -0,0 +1,424 @@
+"""Competing workers on independent PostgreSQL connections.
+
+STATUS: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE. These tests have never
+been executed. No container, VM or database venue is authorized for this work,
+so they are skipped unless ZEOCONNECT_TEST_DATABASE_URL names a LOCAL database.
+They may need adjustment on first contact with a real server.
+
+SQLite and deterministic re-entry never run two transactions at once, so the
+unit suite cannot establish these guarantees, and nothing here is inferred
+from mocks. Each worker below uses its own pooled connection.
+
+This module would qualify the repository's compare-and-set transitions only.
+Migrations, role grants and row-level security belong to
+`make verify-custody-live`, which is deferred for the same reason. Neither
+says anything about the provider's behaviour.
+"""
+
+from __future__ import annotations
+
+import os
+import threading
+from collections.abc import Callable, Iterator
+from datetime import UTC, datetime, timedelta
+
+import pytest
+from sqlalchemy import Engine, create_engine, delete
+from sqlalchemy.engine import make_url
+
+from app.connections.models import ConnectionRecord, ConnectionStatus
+from app.connections.repository import SqlConnectionRepository, revoke_connection
+from app.connections.schema import connections as connections_table
+from app.connectors.revolut_credentials import (
+    ABANDONED,
+    CANDIDATE,
+    SENT_GRACE,
+    CredentialState,
+    RefreshState,
+    SqlCredentialStateRepository,
+    SuspensionReason,
+    credential_cleanup,
+    credential_state,
+)
+
+NOW = datetime(2026, 9, 20, 12, tzinfo=UTC)
+ORG = "org-postgres-qualification"
+CONNECTION = "con_revolut_postgres"
+WORKERS = 8
+_URL = os.environ.get("ZEOCONNECT_TEST_DATABASE_URL")
+pytestmark = pytest.mark.skipif(
+    not _URL,
+    reason="DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)",
+)
+
+
+@pytest.fixture
+def repository() -> Iterator[SqlCredentialStateRepository]:
+    assert _URL is not None
+    if make_url(_URL).host not in {"127.0.0.1", "localhost"}:
+        raise RuntimeError("credential-state test database must be local")
+    engine: Engine = create_engine(_URL, pool_size=WORKERS, max_overflow=0)
+    for table in (credential_state, credential_cleanup):
+        table.create(engine, checkfirst=True)
+    with engine.begin() as transaction:
+        for table in (credential_cleanup, credential_state):
+            transaction.execute(delete(table).where(table.c.organization_id == ORG))
+    repo = SqlCredentialStateRepository(engine)
+    repo.create(
+        CredentialState(
+            organization_id=ORG,
+            connection_id=CONNECTION,
+            provider="revolut_business",
+            key_secret_ref="zeoconnect:v1:key",
+            active_version=1,
+            active_secret_ref="zeoconnect:v1:token-1",
+            access_expires_at=NOW,
+            updated_at=NOW,
+        )
+    )
+    yield repo
+    engine.dispose()
+
+
+def _race(attempt: Callable[[int], bool]) -> list[bool]:
+    barrier = threading.Barrier(WORKERS)
+    results: list[bool] = []
+    lock = threading.Lock()
+
+    def worker(index: int) -> None:
+        barrier.wait(10)
+        won = attempt(index)
+        with lock:
+            results.append(won)
+
+    threads = [threading.Thread(target=worker, args=(i,)) for i in range(WORKERS)]
+    for thread in threads:
+        thread.start()
+    for thread in threads:
+        thread.join(30)
+    assert len(results) == WORKERS
+    return results
+
+
+def _state(repository: SqlCredentialStateRepository) -> CredentialState:
+    state = repository.get(organization_id=ORG, connection_id=CONNECTION)
+    assert state is not None
+    return state
+
+
+def test_exactly_one_competing_worker_wins_the_claim(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    seen = _state(repository)
+    wins = _race(lambda i: repository.claim(seen, claim_id=f"worker-{i}", now=NOW))
+    assert wins.count(True) == 1
+
+
+def test_a_sent_or_unknown_request_is_never_claimed_however_old(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    seen = _state(repository)
+    assert repository.claim(seen, claim_id="a", now=NOW)
+    assert repository.mark_sent(seen, claim_id="a", now=NOW)
+    much_later = NOW + timedelta(days=30)
+    assert not any(
+        _race(lambda i: repository.claim(seen, claim_id=f"b-{i}", now=much_later))
+    )
+    # Overdue: exactly one observer declares the outcome unknown.
+    overdue = NOW + SENT_GRACE + timedelta(seconds=1)
+    declared = _race(
+        lambda i: repository.mark_unknown(seen, claim_id=None, now=overdue)
+    )
+    assert declared.count(True) == 1
+    # Unknown is blocked: elapsed time never makes it claimable again.
+    assert not any(
+        _race(lambda i: repository.claim(seen, claim_id=f"c-{i}", now=much_later))
+    )
+    assert _state(repository).refresh_state is RefreshState.UNKNOWN
+
+
+def test_competing_suspensions_keep_the_first_observed_reason(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    seen = _state(repository)
+    reasons = list(SuspensionReason)
+
+    def attempt(index: int) -> bool:
+        repository.suspend(seen, reason=reasons[index % len(reasons)], now=NOW)
+        return True
+
+    _race(attempt)
+    final = _state(repository)
+    assert final.suspended_reason in reasons and not final.usable
+    assert not repository.claim(final, claim_id="after-suspension", now=NOW)
+
+
+def test_stale_completion_cannot_promote_over_a_declared_unknown(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    seen = _state(repository)
+    assert repository.claim(seen, claim_id="a", now=NOW)
+    assert repository.mark_sent(seen, claim_id="a", now=NOW)
+    assert repository.mark_unknown(
+        seen, claim_id=None, now=NOW + SENT_GRACE + timedelta(seconds=1)
+    )
+    assert not repository.promote(
+        seen,
+        claim_id="a",
+        secret_ref="zeoconnect:v1:stale-candidate",
+        access_expires_at=NOW,
+        now=NOW,
+    )
+    assert _state(repository).active_secret_ref == "zeoconnect:v1:token-1"
+
+
+def test_promotion_racing_revocation_never_reactivates(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    seen = _state(repository)
+    assert repository.claim(seen, claim_id="a", now=NOW)
+    assert repository.mark_sent(seen, claim_id="a", now=NOW)
+
+    def attempt(index: int) -> bool:
+        if index % 2:
+            repository.mark_revoked(
+                organization_id=ORG, connection_id=CONNECTION, now=NOW
+            )
+            return False
+        return repository.promote(
+            seen,
+            claim_id="a",
+            secret_ref="zeoconnect:v1:candidate",
+            access_expires_at=NOW,
+            now=NOW,
+        )
+
+    promoted = _race(attempt).count(True)
+    final = _state(repository)
+    assert final.revoked_at is not None and promoted <= 1
+    # Whichever order the database chose, a revoked row is never usable, and a
+    # promotion after the tombstone is refused.
+    assert not final.usable
+    assert not repository.promote(
+        final,
+        claim_id="a",
+        secret_ref="zeoconnect:v1:after-revoke",
+        access_expires_at=NOW,
+        now=NOW,
+    )
+
+
+def test_only_one_of_two_candidates_is_promoted_for_a_version(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    seen = _state(repository)
+    assert repository.claim(seen, claim_id="a", now=NOW)
+    assert repository.mark_sent(seen, claim_id="a", now=NOW)
+    for i in range(WORKERS):
+        repository.owe_cleanup(
+            seen,
+            secret_ref=f"zeoconnect:v1:candidate-{i}",
+            reason=CANDIDATE,
+            now=NOW,
+            claim_id="a",
+        )
+    wins = _race(
+        lambda i: repository.promote(
+            seen,
+            claim_id="a",
+            secret_ref=f"zeoconnect:v1:candidate-{i}",
+            access_expires_at=NOW,
+            now=NOW,
+        )
+    )
+    assert wins.count(True) == 1
+    final = _state(repository)
+    assert final.active_version == 2
+    # The superseded envelope became owed in the promoting transaction, once.
+    owed = repository.cleanup_owed(organization_id=ORG, connection_id=CONNECTION)
+    assert [(item.secret_ref, item.reason) for item in owed] == [
+        ("zeoconnect:v1:token-1", "superseded")
+    ]
+
+
+def test_suspension_racing_revocation_never_overwrites_the_revoked_record(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    """Review finding R3, on independent connections."""
+
+    connections = SqlConnectionRepository(repository._engine)
+    with repository._engine.begin() as transaction:
+        transaction.execute(
+            delete(connections_table).where(connections_table.c.organization_id == ORG)
+        )
+    active = ConnectionRecord.model_validate(
+        {
+            "connection_id": CONNECTION,
+            "organization_id": ORG,
+            "account_id": "member-one",
+            "provider": "revolut_business",
+            "connector_revision": "revolut-business-read@1",
+            "external_subject": "revolut:business",
+            "external_display": "Example Ltd",
+            "granted_scopes": ["READ"],
+            "exposed_operations": ["revolut.business.accounts.list"],
+            "secret_ref": {"handle": "zeoconnect:v1:key"},
+            "status": "active",
+            "created_at": NOW,
+            "updated_at": NOW,
+        }
+    )
+    connections.create(active)
+    suspended = active.model_copy(update={"status": ConnectionStatus.REPAIR_REQUIRED})
+
+    def attempt(index: int) -> bool:
+        if index == 0:
+            revoke_connection(
+                connections,
+                organization_id=ORG,
+                connection_id=CONNECTION,
+                revoked_at=NOW,
+            )
+            return False
+        return connections.replace_if_status(
+            suspended, expected=ConnectionStatus.ACTIVE
+        )
+
+    _race(attempt)
+    # A stale suspender holding the ACTIVE read tries again after revocation.
+    assert not connections.replace_if_status(
+        suspended, expected=ConnectionStatus.ACTIVE
+    )
+    final = connections.get(organization_id=ORG, connection_id=CONNECTION)
+    assert final is not None
+    # revoke_connection itself is read-then-replace in existing platform code,
+    # so it may overwrite a suspension that landed first. What must never
+    # happen is the reverse: a suspension erasing a completed revocation.
+    assert final.status is ConnectionStatus.REVOKED and final.revoked_at is not None
+
+
+def test_promotion_racing_abandonment_of_one_candidate_has_exactly_one_winner(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    """Review findings R1b and R1c, on independent connections.
+
+    Abandonment is only entitled to compete once the owning attempt has ended,
+    so the racing workers end it (declare it unknown) and then try to bar the
+    candidate, while the owner tries to promote. Both lock the credential row
+    first, then the candidate row.
+    """
+
+    seen = _state(repository)
+    assert repository.claim(seen, claim_id="a", now=NOW)
+    assert repository.mark_sent(seen, claim_id="a", now=NOW)
+    candidate = "zeoconnect:v1:contended"
+    repository.owe_cleanup(
+        seen, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="a"
+    )
+    overdue = NOW + SENT_GRACE + timedelta(seconds=1)
+
+    def attempt(index: int) -> bool:
+        if index % 2:
+            repository.mark_unknown(seen, claim_id=None, now=overdue)
+            return repository.abandon_candidate(
+                organization_id=ORG, secret_ref=candidate
+            )
+        return repository.promote(
+            seen,
+            claim_id="a",
+            secret_ref=candidate,
+            access_expires_at=NOW,
+            now=NOW,
+        )
+
+    assert _race(attempt).count(True) == 1
+    final = _state(repository)
+    owed = {
+        item.secret_ref: item.reason
+        for item in repository.cleanup_owed(
+            organization_id=ORG, connection_id=CONNECTION
+        )
+    }
+    if final.active_secret_ref == candidate:
+        # Promotion won: the envelope is live and no longer anyone's garbage.
+        assert candidate not in owed and final.active_version == 2
+    else:
+        # The attempt ended first: the pointer never moved onto the barred one.
+        assert owed[candidate] == ABANDONED and final.active_version == 1
+
+
+def test_a_live_candidate_is_never_barred_by_competing_drainers(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    """Review finding R1c: entitlement is judged under the row lock."""
+
+    seen = _state(repository)
+    assert repository.claim(seen, claim_id="a", now=NOW)
+    assert repository.mark_sent(seen, claim_id="a", now=NOW)
+    candidate = "zeoconnect:v1:live"
+    repository.owe_cleanup(
+        seen, secret_ref=candidate, reason=CANDIDATE, now=NOW, claim_id="a"
+    )
+    assert not any(
+        _race(
+            lambda i: repository.abandon_candidate(
+                organization_id=ORG, secret_ref=candidate
+            )
+        )
+    )
+    assert repository.promote(
+        seen, claim_id="a", secret_ref=candidate, access_expires_at=NOW, now=NOW
+    )
+
+
+def test_competing_obligation_inserts_and_acknowledgements_do_not_error(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    seen = _state(repository)
+
+    def owe(index: int) -> bool:
+        repository.owe_cleanup(
+            seen, secret_ref="zeoconnect:v1:same", reason="superseded", now=NOW
+        )
+        return True
+
+    assert all(_race(owe))
+    owed = repository.cleanup_owed(organization_id=ORG, connection_id=CONNECTION)
+    assert [item.secret_ref for item in owed] == ["zeoconnect:v1:same"]
+
+    def acknowledge(index: int) -> bool:
+        repository.cleanup_done(organization_id=ORG, secret_ref="zeoconnect:v1:same")
+        return True
+
+    assert all(_race(acknowledge))
+    assert repository.cleanup_owed(organization_id=ORG, connection_id=CONNECTION) == ()
+
+
+def test_acceptance_racing_a_rejection_threshold_suspension(
+    repository: SqlCredentialStateRepository,
+) -> None:
+    """Follow-up review R2b: the evidence is part of the suspending update."""
+
+    seen = _state(repository)
+    for version in (1, 2, 3):
+        repository.note_rejected(seen.model_copy(update={"active_version": version}))
+    newest = seen.model_copy(update={"active_version": 3})
+
+    def attempt(index: int) -> bool:
+        if index % 2:
+            repository.note_accepted(newest)
+        else:
+            repository.suspend(
+                newest,
+                reason=SuspensionReason.TOKENS_REJECTED,
+                now=NOW,
+                min_rejections=3,
+            )
+        return True
+
+    _race(attempt)
+    final = _state(repository)
+    # Either order is legitimate; what must never happen is a suspension that
+    # committed although the evidence had already been cleared.
+    if final.suspended_at is None:
+        assert final.rejected_versions == 0
diff --git a/tests/test_supabase_custody.py b/tests/test_supabase_custody.py
index 4e1ea86..831bad7 100644
--- a/tests/test_supabase_custody.py
+++ b/tests/test_supabase_custody.py
@@ -16,7 +16,7 @@ from app.custody import (
     InMemoryCredentialEnvelopeRepository,
     SupabaseVaultKeyWrapper,
 )
-from app.custody.envelope import CustodyError
+from app.custody.envelope import CustodyError, CustodyKeyMissing
 
 CANARY = b"CANARY-PROVIDER-CREDENTIAL-MUST-NOT-ENTER-VAULT"
 DEK = b"d" * 32
@@ -63,9 +63,11 @@ def test_unwrap_and_revoke_use_only_the_opaque_dek_reference() -> None:
     assert parameters["reference"] == str(DEK_REF)
     assert base64.b64decode(parameters["binding"]) == binding
 
-    transaction.execute.return_value = ScalarResult(True)
+    transaction.execute.return_value = ScalarResult("revoked")
     wrapper.revoke(DEK_REF.bytes, associated_data=binding)
-    assert "private.zeoconnect_revoke_dek" in str(transaction.execute.call_args.args[0])
+    assert "private.zeoconnect_revoke_dek_outcome" in str(
+        transaction.execute.call_args.args[0]
+    )
 
 
 def test_provider_credential_is_encrypted_before_supabase_wrap() -> None:
@@ -126,10 +128,51 @@ def test_unwrap_and_revoke_sql_failures_are_sanitized() -> None:
     assert CANARY.decode() not in str(revoke_error.value)
 
 
-def test_revoke_refuses_an_unknown_reference() -> None:
-    wrapper, _transaction = _wrapper(False)
-    with pytest.raises(CustodyError, match="unavailable"):
+@pytest.mark.parametrize("outcome", ["revoked", "already_revoked"])
+def test_revoke_is_idempotent_for_a_correctly_bound_key(outcome: str) -> None:
+    wrapper, transaction = _wrapper(outcome)
+    wrapper.revoke(DEK_REF.bytes, associated_data=b"binding")
+    statement = str(transaction.execute.call_args.args[0])
+    assert "private.zeoconnect_revoke_dek_outcome" in statement
+
+
+@pytest.mark.parametrize(
+    ("outcome", "error", "message"),
+    [
+        ("not_found", CustodyKeyMissing, "missing"),
+        ("binding_mismatch", CustodyError, "unavailable"),
+        ("something_new", CustodyError, "unavailable"),
+        (False, CustodyError, "unavailable"),
+        (None, CustodyError, "unavailable"),
+    ],
+)
+def test_revoke_refuses_everything_that_is_not_evidence_the_key_is_gone(
+    outcome: object, error: type[CustodyError], message: str
+) -> None:
+    wrapper, _transaction = _wrapper(outcome)
+    with pytest.raises(error, match=message) as refused:
         wrapper.revoke(DEK_REF.bytes, associated_data=b"binding")
+    # A missing reference is its own outcome, never "already revoked".
+    assert isinstance(refused.value, CustodyKeyMissing) == (outcome == "not_found")
+
+
+def test_revoke_outcome_function_is_broker_only_and_names_each_outcome() -> None:
+    sql = (
+        Path(__file__).parents[1]
+        / "supabase/migrations/20260921150000_idempotent_dek_revoke.sql"
+    ).read_text()
+    for outcome in ("revoked", "already_revoked", "not_found", "binding_mismatch"):
+        assert f"return '{outcome}'" in sql
+    # The binding is checked BEFORE an existing revocation is reported, so a
+    # wrong-scope caller never learns that a key was revoked.
+    assert sql.index("return 'binding_mismatch'") < sql.index(
+        "return 'already_revoked'"
+    )
+    assert "security definer" in sql and "set search_path = ''" in sql
+    assert "for update" in sql
+    assert "service_role, zeoconnect_web" in sql
+    assert "grant execute" in sql and "to zeoconnect_broker" in sql
+    assert "owner to zeoconnect_custody_owner" in sql
 
 
 def test_only_restricted_sql_functions_touch_the_decrypted_vault_view() -> None:
````

## `uv.lock` change

````diff
diff --git a/uv.lock b/uv.lock
index 00387cf..7da0be9 100644
--- a/uv.lock
+++ b/uv.lock
@@ -1560,7 +1560,7 @@ requires-dist = [
     { name = "python-multipart", specifier = ">=0.0.20" },
     { name = "sqlalchemy", specifier = ">=2.0" },
     { name = "uvicorn", extras = ["standard"], specifier = ">=0.35" },
-    { name = "zeocore", extras = ["bluesky", "google"], git = "https://github.com/profrodai/zeocore.git?rev=1fe8981dc308d848e08971d01897f21eae8b399a" },
+    { name = "zeocore", extras = ["bluesky", "google"], git = "https://github.com/profrodai/zeocore.git?rev=355810c8a8b32c056ab6976115bb8869a316940b" },
 ]
 
 [package.metadata.requires-dev]
@@ -1574,7 +1574,7 @@ dev = [
 [[package]]
 name = "zeocore"
 version = "0.11.0"
-source = { git = "https://github.com/profrodai/zeocore.git?rev=1fe8981dc308d848e08971d01897f21eae8b399a#1fe8981dc308d848e08971d01897f21eae8b399a" }
+source = { git = "https://github.com/profrodai/zeocore.git?rev=355810c8a8b32c056ab6976115bb8869a316940b#355810c8a8b32c056ab6976115bb8869a316940b" }
 dependencies = [
     { name = "httpx" },
     { name = "jinja2" },
````


# H. Verification log at `6a3c194a3ff6`

Unedited except that ANSI colour codes are stripped.

````text
$ git rev-parse HEAD
6a3c194a3ff69da572ed0b3a309f226e5bcdc5dc
$ git status --short  (empty = clean)
$ uv run python --version
Python 3.14.3
$ uv --version
uv 0.10.8 (c021be36a 2026-03-03)

$ make verify
uv run ruff format --check app tests scripts
75 files already formatted
uv run ruff check app tests scripts
All checks passed!
uv run mypy
Success: no issues found in 75 source files
uv run pytest --cov=app --cov-report=term-missing --cov-fail-under=90
============================= test session starts ==============================
platform darwin -- Python 3.14.3, pytest-9.1.1, pluggy-1.6.0
rootdir: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920
configfile: pyproject.toml
testpaths: tests
plugins: anyio-4.15.1, cov-7.1.0
collected 276 items

tests/test_api.py .....                                                  [  1%]
tests/test_artifacts.py ...                                              [  2%]
tests/test_availability.py ....                                          [  4%]
tests/test_broker_execution_store.py ......                              [  6%]
tests/test_browser_auth.py ....................................          [ 19%]
tests/test_config.py ........                                            [ 22%]
tests/test_connections.py ......                                         [ 24%]
tests/test_connectors.py ..............                                  [ 29%]
tests/test_custody.py .............                                      [ 34%]
tests/test_deployment.py .........                                       [ 37%]
tests/test_devices.py .......                                            [ 40%]
tests/test_draft_recovery.py .....                                       [ 42%]
tests/test_enrollment.py ..................                              [ 48%]
tests/test_human_identity.py .............................               [ 59%]
tests/test_member_broker.py .........                                    [ 62%]
tests/test_native_api.py ..                                              [ 63%]
tests/test_newsroom_connectors.py ....                                   [ 64%]
tests/test_revolut_credentials.py ...................................... [ 78%]
...........                                                              [ 82%]
tests/test_revolut_credentials_postgres.py sssssssssss                   [ 86%]
tests/test_setup_pages.py .......................                        [ 94%]
tests/test_supabase_custody.py .............../Users/rodbot/.local/share/uv/python/cpython-3.14.3-macos-aarch64-none/lib/python3.14/collections/__init__.py:453: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x11214af20>
  @classmethod
ResourceWarning: Enable tracemalloc to get the object allocation traceback
                           [100%]

=============================== warnings summary ===============================
.venv/lib/python3.14/site-packages/fastapi/testclient.py:1
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/fastapi/testclient.py:1: StarletteDeprecationWarning: Using `httpx` with `starlette.testclient` is deprecated; install `httpx2` instead.
    from starlette.testclient import TestClient as TestClient  # noqa

.venv/lib/python3.14/site-packages/starlette/testclient.py:53
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/starlette/testclient.py:53: DeprecationWarning: The anyio.abc.BlockingPortal alias is deprecated, use anyio.from_thread.BlockingPortal instead.
    _PortalFactoryType = Callable[[], AbstractContextManager[anyio.abc.BlockingPortal]]

tests/test_draft_recovery.py::test_provider_edits_are_new_evidence_and_never_inherit_publication_authority
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/sqlalchemy/sql/cache_key.py:289: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x1120cf5b0>
    result += (attrname, obj)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/test_draft_recovery.py::test_provider_edits_are_new_evidence_and_never_inherit_publication_authority
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/sqlalchemy/sql/cache_key.py:289: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x1121489a0>
    result += (attrname, obj)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/test_draft_recovery.py::test_provider_edits_are_new_evidence_and_never_inherit_publication_authority
  /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect-worktrees/principal-revolut-hosted-read-20260920/.venv/lib/python3.14/site-packages/sqlalchemy/sql/cache_key.py:289: ResourceWarning: unclosed database in <sqlite3.Connection object at 0x112149c60>
    result += (attrname, obj)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform darwin, python 3.14.3-final-0 _______________

Name                                    Stmts   Miss Branch BrPart   Cover   Missing
------------------------------------------------------------------------------------
app/__init__.py                             1      0      0      0 100.00%
app/api/__init__.py                         2      0      0      0 100.00%
app/api/application.py                    134      2     10      1  97.92%   130, 145
app/api/protocol.py                        43      2     14      3  91.23%   54, 63->51, 70
app/broker/__init__.py                      5      0      0      0 100.00%
app/broker/approvals.py                    58      9     12      4  78.57%   30-41, 62, 87, 105, 114
app/broker/artifacts.py                    64      2     10      0  97.30%   129-130
app/broker/execution_store.py             302     28     82     20  86.46%   83->exit, 91-97, 139-143, 573, 596, 619, 622, 624, 640-641, 672, 675, 677, 715, 771, 773, 775, 782, 784, 799, 801, 803, 805, 807
app/broker/kernel_schema.py                17      0      0      0 100.00%
app/broker/member.py                      219     16     62     18  87.90%   146, 167, 172, 218, 232, 315, 428, 438, 445, 485, 497, 543, 583, 600, 604, 680
app/broker/schema.py                        4      0      0      0 100.00%
app/config.py                              73      0     34      0 100.00%
app/connections/__init__.py                 4      0      0      0 100.00%
app/connections/availability.py            30      0     14      0 100.00%
app/connections/models.py                  57      1     12      1  97.10%   68
app/connections/repository.py              53      1      6      1  96.61%   155
app/connections/schema.py                   3      0      0      0 100.00%
app/connectors/__init__.py                  3      0      0      0 100.00%
app/connectors/bluesky.py                 116      7     10      2  92.86%   62, 171-173, 204-205, 207
app/connectors/gmail.py                    98     13     32     13  80.00%   42, 44, 61, 69, 94, 99, 103, 111, 118, 130, 172, 184, 187
app/connectors/google_workspace.py        101     13     16      7  82.91%   76, 79, 106, 110-113, 116, 184, 189, 201-202, 204
app/connectors/kit_observation.py          56      3     10      3  90.91%   47, 90, 119
app/connectors/newsletter.py               85      8     18      5  85.44%   66, 73, 99-101, 139, 142-144, 230->250
app/connectors/newsroom_registry.py        25      3      4      0  89.66%   60-64
app/connectors/revolut_auth.py             87      1     14      1  98.02%   102
app/connectors/revolut_credentials.py     428     10    108     10  95.90%   594-596, 854, 1002, 1004->1006, 1103, 1105->1087, 1127->1148, 1157, 1270-1273, 1288->1292, 1361-1362, 1395->1407
app/custody/__init__.py                     4      0      0      0 100.00%
app/custody/envelope.py                   191      8     18      3  94.74%   248, 313, 346-347, 391, 395->397, 458, 483-484
app/custody/repository.py                  43      7      4      1  82.98%   34-35, 56-64, 104
app/custody/schema.py                       4      0      0      0 100.00%
app/custody/supabase.py                    50      0      8      0 100.00%
app/database.py                            18      0      4      0 100.00%
app/editorial_gateway.py                   29      4     12      2  85.37%   23, 49-50, 54
app/enrollment/__init__.py                  3      0      0      0 100.00%
app/enrollment/oauth.py                   178      9     30      6  92.79%   109, 142, 149, 154, 262, 268, 342-346
app/enrollment/repository.py               70      7     22      2  85.87%   61-63, 102-105
app/enrollment/schema.py                    4      0      0      0 100.00%
app/identity/__init__.py                    3      0      0      0 100.00%
app/identity/browser_auth.py               69      1     14      0  98.80%   167
app/identity/browser_store.py             104      3     24      1  95.31%   89-98
app/identity/devices.py                   183      5     28      5  95.26%   123, 136, 250, 289, 297
app/identity/human.py                      85      0     32      0 100.00%
app/identity/memberships.py                39      2     12      2  92.16%   70, 87
app/identity/repository.py                 81      8     16      4  87.63%   59, 69, 89, 96-97, 125, 127-128
app/identity/schema.py                      5      0      0      0 100.00%
app/main.py                                59      3     18      2  93.51%   56, 96-99
app/web/__init__.py                         0      0      0      0 100.00%
app/web/browser.py                        217     14     38      2  93.73%   44, 136, 178-179, 195-196, 279-280, 299-300, 359-360, 368-369
app/web/identity.py                        32      0      4      0 100.00%
app/web/logging.py                         16      2      6      2  81.82%   11->17, 13->17, 15-16
app/web/setup.py                           18      0      2      0 100.00%
------------------------------------------------------------------------------------
TOTAL                                    3573    192    760    121  92.41%
Required test coverage of 90% reached. Total coverage: 92.41%
=========================== short test summary info ============================
SKIPPED [1] tests/test_revolut_credentials_postgres.py:109: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:117: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:140: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:156: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:175: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:211: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:244: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:300: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:350: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:374: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
SKIPPED [1] tests/test_revolut_credentials_postgres.py:397: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE (needs a local PostgreSQL)
================= 265 passed, 11 skipped, 5 warnings in 2.98s ==================
uv run python scripts/deploy_release_v2.py --self-test
deploy release v2 instrument self-test passed
exit status: 0

$ pytest -v  (the ruling's acceptance cases and all six earlier reviewer counterexamples, by name)
tests/test_custody.py::test_retried_delete_completes_after_an_earlier_successful_revoke PASSED [  3%]
tests/test_custody.py::test_delete_refuses_a_wrong_binding_or_a_missing_key_and_keeps_the_envelope PASSED [  6%]
tests/test_custody.py::test_enumeration_is_scoped_bounded_paginated_and_metadata_only[False] PASSED [ 10%]
tests/test_custody.py::test_enumeration_is_scoped_bounded_paginated_and_metadata_only[True] PASSED [ 13%]
tests/test_custody.py::test_scope_needs_a_loaded_connection_and_tokens_do_not_travel PASSED [ 16%]
tests/test_custody.py::test_enumeration_is_a_traversal_not_a_snapshot PASSED [ 20%]
tests/test_supabase_custody.py::test_revoke_is_idempotent_for_a_correctly_bound_key[revoked] PASSED [ 23%]
tests/test_supabase_custody.py::test_revoke_is_idempotent_for_a_correctly_bound_key[already_revoked] PASSED [ 26%]
tests/test_supabase_custody.py::test_revoke_refuses_everything_that_is_not_evidence_the_key_is_gone[not_found-CustodyKeyMissing-missing] PASSED [ 30%]
tests/test_supabase_custody.py::test_revoke_refuses_everything_that_is_not_evidence_the_key_is_gone[binding_mismatch-CustodyError-unavailable] PASSED [ 33%]
tests/test_supabase_custody.py::test_revoke_refuses_everything_that_is_not_evidence_the_key_is_gone[something_new-CustodyError-unavailable] PASSED [ 36%]
tests/test_supabase_custody.py::test_revoke_refuses_everything_that_is_not_evidence_the_key_is_gone[False-CustodyError-unavailable] PASSED [ 40%]
tests/test_supabase_custody.py::test_revoke_refuses_everything_that_is_not_evidence_the_key_is_gone[None-CustodyError-unavailable] PASSED [ 43%]
tests/test_revolut_credentials.py::test_repeated_cleanup_failure_must_not_orphan_superseded_credential PASSED [ 46%]
tests/test_revolut_credentials.py::test_three_callers_rejecting_one_new_token_must_not_count_three_versions PASSED [ 50%]
tests/test_revolut_credentials.py::test_suspend_must_not_overwrite_a_concurrent_revocation PASSED [ 53%]
tests/test_revolut_credentials.py::test_older_drainer_must_not_delete_a_candidate_still_being_promoted PASSED [ 56%]
tests/test_revolut_credentials.py::test_success_must_clear_a_rejection_recorded_while_the_call_was_in_flight PASSED [ 60%]
tests/test_revolut_credentials.py::test_drain_snapshot_must_not_precede_the_candidate_it_classifies PASSED [ 63%]
tests/test_revolut_credentials.py::test_writer_upgrades_a_reference_enumeration_saw_first_and_promotes_it PASSED [ 66%]
tests/test_revolut_credentials.py::test_cleanup_that_wins_first_stops_the_writer_before_promotion PASSED [ 70%]
tests/test_revolut_credentials.py::test_a_stale_or_unknown_attempt_can_neither_register_nor_promote[unknown] PASSED [ 73%]
tests/test_revolut_credentials.py::test_a_stale_or_unknown_attempt_can_neither_register_nor_promote[other_claim] PASSED [ 76%]
tests/test_revolut_credentials.py::test_a_stale_or_unknown_attempt_can_neither_register_nor_promote[older_version] PASSED [ 80%]
tests/test_revolut_credentials.py::test_a_stale_or_unknown_attempt_can_neither_register_nor_promote[revoked] PASSED [ 83%]
tests/test_revolut_credentials.py::test_a_stale_or_unknown_attempt_can_neither_register_nor_promote[never_sent] PASSED [ 86%]
tests/test_revolut_credentials.py::test_refused_registration_makes_the_manager_give_up_before_promoting PASSED [ 90%]
tests/test_revolut_credentials.py::test_enrollment_client_key_survives_reconciliation_without_any_state PASSED [ 93%]
tests/test_revolut_credentials.py::test_a_late_write_after_revocation_is_found_by_a_later_pass PASSED [ 96%]
tests/test_revolut_credentials.py::test_reconciliation_never_crosses_tenants_or_connections PASSED [100%]
====================== 30 passed, 47 deselected in 0.43s =======================
````
