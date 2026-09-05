---
sow: meeting-to-department-dogfood
n: 2
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: PR 63 is integrated at its accepted exact head and downstream ZeoCore plus
  ZEO App packets consume meeting-v1 without duplicating authority or provider state.
restaufwand: 4
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator
supersedes: 1
---

# SOW-02: Zeo runtime meeting kernel remote preserved

## Problem

SOW-01 established the cross-product contract, but zeo-runtime had no durable meeting
artifact, grounded interpretation, deliberate action-decision, capability-invocation,
or app reconstruction path. The Operator explicitly directed the Principal to implement
the runtime portion because no zeo-runtime Sparring was available. This revision records
the delivered bytes and the remaining integration boundary; it does not claim independent
review or provider effects that have not happened.

## Desired invariant

An explicitly supplied, organization-scoped transcript can cross the existing local Unix
socket into immutable private runtime state; model interpretations remain source-span
grounded; a current Operator binding deliberately confirms or refuses each candidate;
only a confirmed candidate can become an existing organization WorkPacket; and ZeoCore
operations run only from exact capability leases with replay and ambiguity states that
prevent an uncertain effect from being repeated.

## Approach

- Add `internal/meetings` as the runtime-owned ledger for artifacts, interpretations,
  action decisions, releases, invocation authorizations, receipts, and reconciliations.
- Extend the existing version-1 Unix-socket coordinator rather than introducing another
  daemon, scheduler, actor kind, or authority plane.
- Publish `protocol/meeting-v1.schema.json` and sanitized fixtures as the contract consumed
  by ZEO App and ZeoCore. No real transcript, participant row, credential, or provider
  response enters Git.
- Reuse the existing organization binding and WorkPacket mechanisms. Operator confirmation
  stores the exact binding receipt; WorkPacket release separately revalidates the current
  owner-seat capsule and provider subject.
- Reuse the existing capability lease store. The closed MEET-0 operations are Notion page
  upsert, Sheets values read, Calendar events read, and Gmail draft create/get/reconcile.
  Gmail send and Calendar mutation are absent.
- Persist records with exclusive creates, file and parent-directory sync, immutable identity
  checks, and repairable primary/index pairs. An unreceipted or ambiguous replay returns
  `RECONCILE`, never `EXECUTE`.

## Delivery state

- Work repository commit: `d61affa1912abce6a25a9bd0fc35088006e19303`
- Base: `d7e232db35831a6954937f7d674497e294e0ce3e`
- Branch: `principal/zep4/meeting-runtime-m0-20260905`
- Pull request: `https://github.com/rodriveracom/zero-employee/pull/63`
- State: `REMOTE_PRESERVED`, `INTEGRATION_PENDING`
- The branch is one commit ahead and zero behind the recorded base at publication.

The pull request is the complete runtime candidate. It does not contain ZEO App
transcription/UI work or live ZeoCore Notion/Google adapters, and it makes no claim that a
provider object was created.

## Verification

- `make meeting-runtime-test` passed the protocol, ledger, authority, crash-repair, replay,
  and real Unix-socket round-trip tests.
- `make verify` passed locally against the exact candidate: 1,087 Python tests passed, one
  documented structural test skipped, and every Go package passed its race-enabled suite.
- The service-level fixture proves transcript admission → interpretation → current-Operator
  decision → WorkPacket release to the current Master → capability authorization → provider
  receipt → snapshot reconstruction.
- Negative controls prove provider-session source kinds, unsafe filenames, oversized input,
  absent consent, out-of-range source spans, cross-organization snapshots, confirmation of
  a clarification-state action, stale Operator capsules, Gmail send, capability replay, and
  duplicate execution are refused.
- The staged secret-pattern scan was clean; fixture addresses use `example.invalid`.
- The implementation found and fixed a release-gate blind spot: the prior detector ignored
  staged and untracked public protocol paths. Its new known-bad test first constructs both
  states, and `make verify` now reports `minor covers 10 public path(s)` before commit.
- The pre-push hook independently reran 1,087 tests with the same one documented skip before
  preserving the branch remotely.

## Remaining work and ownership

1. Integrate PR #63 at its accepted exact head; no provider review field substitutes for an
   exact-head verdict or explicit Operator disposition.
2. ZeoCore implements the closed capability runner and the Notion, Sheets, Calendar-read,
   and Gmail-draft adapters against `meeting-v1`; it must return runtime-admissible receipts.
3. ZEO App implements local transcription/import, source-cited review, clarification, action
   confirmation, and snapshot/outcome surfaces over the socket. It receives no provider
   credential and invents no organizational state.
4. Run the sanitized three-repository fixture, then the private Rasa canary with explicit
   destinations, retention, calendar constraints, and recipient scope.

## Honest boundary

No independent zeo-runtime Sparring verdict exists for this implementation because the
Operator explicitly directed the Principal to execute in the absent-reviewer condition.
Local and hosted instruments can establish compilation and behavior, but they do not invent
independence. Until PR #63 is deliberately integrated, these bytes are remote-preserved and
reviewable, not fleet-visible runtime law.

## Done when

PR #63 is integrated at its accepted exact head and downstream ZeoCore plus ZEO App packets
consume `meeting-v1` without duplicating authority or provider state.
