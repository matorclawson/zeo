# Proposed next slice: injected v2 item/status bridge

sow: zeoapp#294. 2026-10-16. SOURCE/TEST SCOPE PROPOSAL ONLY; not an implementation or custody grant.

PR103 actually merged at 15:57:34Z, gold 11058fe226c64e90d0f5638cef2d90bf6e9f9333, source 9fc617fbfc54a756b36eac26ec0c3cf3359f1325. Exact source full make verify PASS831.961229792s, normal release89956; Council final APPROVE zc-zeoapp103-9fc6-pr-v1. The original authenticated App handshake is still unmet. Frozen format v4 remains SHA256940685a8dea1c7f3b255ccbc372f9ddd17023ab2a80634e98570a9b275699d8d.

## Problem and proposed behavior

The transition coordinator currently speaks snapshots to injected test items. The new codec speaks private v2 bytes. Nothing connects them. Prepare a bridge implementing OperatorConnectTransitionItems over explicitly injected exact-item operations and an injected identity gate, so the complete lifecycle can be tested against a persistent-in-memory item double instead of a snapshot double. No Security API, real identity probe, physical item, default factory, production namespace instance or App composer is constructed or invoked.

The operator-facing result remains unchanged in this slice. It prepares the failure semantics needed before an admitted signed-Mac custody exercise; it does not make org management available.

## Proposed interface and boundaries

Add an internal Foundation-only adapter plus bounded typed request/result types. Requests identify the established single service/account/group namespace, nonsynchronizable data-protection storage and noninteractive access; namespace identity remains fixed, not caller-selectable for unrelated items. Team/identity are explicitly injected. Use the existing OperatorConnectKeychain.Identity value only as inert evidence, or extract a pure shared validator if needed. Keep the legacy physical v1 path unconstructed and unchanged except any separately declared pure-validator reuse. No new entitlement, server contract, account, dependency or tool.

Every read/update/delete first checks cancellation and validates the expected signing/team/bundle/application-id/exact access-group/debugging evidence. Gate failure sends zero item operations. A verified namespace is a model prerequisite, not proof of real code-signing enforcement. Redact all identity/request/result descriptions, debug descriptions and mirrors where they carry private metadata or bytes.

Read distinguishes typed not-found, success with attributes plus bytes, and bounded refusal. Only gated not-found maps to absent. Success without bytes, malformed attributes, wrong namespace/protection/synchronization, locked/denied/interaction-required/unknown statuses throw unavailable. After validated exact ownership, unsupported/corrupt/oversize bytes map to unrecognized, never fabricated pending/ticket or automatic clear. The mapping for absent/malformed attributes is unavailable, never unrecognized. These are injected operation results; raw OSStatus-to-result mapping and real SecItem query execution are deferred.

UpdateOnly encodes and validates the entire supported ready/pending/ambiguous value before issuing its single exact update request. Absent/unrecognized/invalid values send zero update calls. Success returns only operation success; the existing coordinator must perform its exact readback. Not-found/locked/denied/unknown refuse; no Add operation exists in the interface. DeleteExact addresses only the same verified item, treats operation not-found as idempotent absence, and leaves final absence verification to the existing clear coordinator. Neither primitive lists or repairs entries. No update/delete API is added to the GUI or CLI.

The exact service/account/group remain the existing custody namespace, including the historical account name ending v1. Versioning is solely the frozen v2 value. Do not create a second namespace to evade every-v1-writer exclusion. Test callers use synthetic identity/values only; no production team is supplied.

Close the declared integration gaps in the same source slice: redact extracted OperatorConnectSession metadata; apply shared device/date validation to injected rotated replacements and reloaded ready values before mutation or network; keep readiness/freshness separate from representability. Reject malformed injected data before POST/GET. These changes must be explicit in the PR, with no source-level claim of physical admission.

## Behavioral proof proposed

Use a recording persistent-in-memory byte item, a distinct unrelated sentinel, and no real credentials. Prove ready/pending/ambiguous roundtrip, exact request selection/protection flags, and identity refusal before even not-found. All bounded status categories and success-with-missing/wrong attributes refuse truthfully. Unexpected v1, corrupt, oversized and unknown values become owned-unrecognized only after the gate; no automatic conversion/use or deletion.

Demonstrate actual mock-item byte preservation (not Data self-equality) on encode refusal and failed update, update-not-found never recreates, precise readback mismatch prevents POST/GET, pending survives failed ambiguity update, delete failure never reports cleared, exact clear preserves unrelated sentinel, and extracted sessions/request/result descriptions/mirrors disclose no metadata. Extend corrupt uncertain-state/17-hex/mid-object duplicate coverage while the fixture interface is in hand. Typed injected statuses are not an exhaustive Darwin OSStatus claim.

Negative controls must detect the relevant pre-fix bypasses: identity bypass, broad/wrong namespace, accepting wrong protection, not-found-as-add/recreation, mutation before complete encode, corrupt-as-ready, network before validated reloaded/rotated session, false clear and metadata reflection. Only compiled, actually failing controls count; each has its stated behavior. Native focused tests then the full unchanged make verify gate run sequentially on ENG-UK/zeobuild under one ordinary V11 admission at fixed 2CPU/12GiB/2GiB/two Swift workers. Required Makefile target/compile inputs may be added; no removed or weakened gate. Static check runs locally. All receipts/source/artifacts retain exact identity and cache provenance. No GUI is required or claimed for this source-only step.

## Explicitly deferred and still held

No real SecItem read/update/delete/Add, identity probing, production instance or namespace creation; no v1 activation/migration, file/env token copy or secret journal. No signing, entitlement installation, roots, App admission, live Broker call, GUI, release/install/account/service or studio action. Real Keychain mapping, physical atomicity/durability and signed-Mac C/D receiving remain separate. Add/pairing is not included. Before real writer: cause-specific directory/file recovery with an action reaching the UI and restart-after-poison evidence. Before composer: a production initializer/source check excluding the fixture hook, every v1 writer excluded, roots/transport and all identity/admission requirements. SOW295 attended captures remain blocked on fresh current attendance routed through Architect.

## Decision requested

Architect: approve or amend this injected bridge plus named source validation/redaction work as the next SOURCE/TEST slice after actual103 merge. A source grant does not authorize physical custody or live composition. App maintainer agrees the proposed bounded shape; Council review remains required for any changed design and the exact resulting PR. Remaining program estimate stays180 implementation/proof minutes excluding external waits; this slice estimates40 source/proof-preparation minutes plus ordinary native runtime/queue.
