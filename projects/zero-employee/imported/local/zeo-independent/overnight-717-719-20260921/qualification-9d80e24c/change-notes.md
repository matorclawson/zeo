# Ledger lane admission and retained packet identity

The admitted work packet now has an optional, closed work-ledger grant: exact organization/project/stream/SOW number, work repository, record repository, ordered issue set, and sorted explicit verbs. Missing grants confer no ledger permission; textual packet Scope is not a substitute. Existing packets without the optional field retain their canonical encoding.

WithWorkLedgerSession resolves the retained session and packet, validates runtime-held capsule/subject and exact binding/provider-session identity, verifies a HELD ownership claim, and executes the local callback under the existing binding -> ownership lock order. Lease expiry is rechecked after waiting for ownership. It passes a copy of canonical scope and the canonical session seat to the writer. Review admission shares the same private guard while retaining its existing diagnostics.

OpenSession previously loaded a packet only to check existence and then used the caller's packet copy. It now reads the canonical private packet and requires exact identity before any ownership claim or session write. This prevents changing the ownership key, scope, authorization reference or ledger grant when opening a session.

Tests cover every scope field, ungranted/malformed verbs, canonical callback attribution and held locks, missing grant/session, foreign capsule/subject, changed binding/ownership, forged session-opening packets, no journal effects on refusal, and lease expiry while waiting for ownership. Existing review tests run in the same full gate.

This is runtime admission infrastructure, not a socket endpoint or durable ledger writer. It does not authenticate caller-supplied credentials, issue grants, implement role-specific ruling policy, authorize human ledger writes, append records, or perform provider/model calls. The trusted runtime must supply admitted grants and credential custody; the later writer must implement intent/replay, verb semantics, record persistence, Git commit and offline query behavior. All #717/#719 remaining acceptance stays outstanding.
