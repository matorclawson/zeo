---
sow: execution-resilience
n: 3
rev: 1
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
supersedes: execution-resilience-SOW-02-hard-provider-boundary-pr-open.md
done_when: PR 42 and PR 43 merge at their exact reviewed heads, a release is cut from verified trunk, and the Sovereign Agent demo proves the released effect path without exposing credentials or blindly redispatching an uncertain effect
restaufwand: 2
issue_first: true
requested_by: operator direction to proceed under Principal-only ownership while Master and Sparring workflows remain paused
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-execution-resilience-effects-20260905
work_repo: zeocore
work_worktree: /private/tmp/zeocore-zcp1-execution-resilience-effects-20260905
branch: principal/zcp1/execution-resilience-effects-20260905
last_host: rodbot
last_head_sow_repo: fd0afd2629ff347b1f529fc978b86fbab1944f63
last_head_work_repo: 7b924a94a88ce3599d8cf4a8ec7b769bae6a74c8
ledger:
  - claim: durable-effect-orchestration-is-remotely-preserved
    state: VERIFIED
    commit: zeocore@7b924a94
    check: "PR 43 is stacked on PR 42 and carries one exact commit implementing SQLite custody, admission, authorization, dispatch, reconciliation, Keychain resolution, tests and docs. The branch on origin resolves to 7b924a94a88ce3599d8cf4a8ec7b769bae6a74c8."
    gate: "git ls-remote; gh pr create; git status"
  - claim: uncertain-effects-are-never-blindly-redispatched
    state: VERIFIED
    commit: zeocore@7b924a94
    check: "The orchestrator commits DISPATCH_STARTED before provider entry, calls dispatch once, records AMBIGUOUS after any post-dispatch exception, then reconciles without a second dispatch. Direct and reconciled success require positive SHA-256 confirmation evidence. Concurrent duplicate idempotency claims converge on one durable winner and one provider call."
    gate: "tests/connections/test_effect_orchestration.py; paid-failure mutations; make verify-full twice"
  - claim: authorization-and-admission-fail-closed-before-provider-entry
    state: VERIFIED
    commit: zeocore@7b924a94
    check: "Trusted organization, connection, revision, operation and request digest are independent inputs. Audience, issuer, expiry, replay and an injected cryptographic signature verdict are required. The verifier has no permissive constructor. Invalid authorization, connector metadata, origins, paths, methods, schemas, secret bindings and oversized requests make zero provider calls."
    gate: "tests/connections/test_authorization_verifier.py; tests/connections/test_admission.py; signature-bypass mutation"
  - claim: credential-material-crosses-only-the-provider-callback-boundary
    state: VERIFIED
    commit: zeocore@7b924a94
    check: "KeychainSecretStore retains the ruled five-method public surface. A private one-use lease is consumed before a KeychainEffectDispatcher re-fetches material and passes it only as a callback local. A synthetic vertical proves the callback receives the canary while SQLite, public results, object state and sanitized exception chains do not."
    gate: "tests/connections/adapters/test_macos_keychain.py; tests/connections/test_effect_orchestration.py; make hygiene-secrets"
  - claim: release-and-live-provider-proof-remain-unclaimed
    state: BLOCKED
    commit: "none -- deliberately unclaimed"
    check: "PR 42 and PR 43 are not merged. No concrete issuer-specific signature implementation, PyPI release, catalog migration, credential provisioning, real provider effect or Bluesky post was performed. The injected signature-verifier boundary is implemented; its issuer-specific cryptography belongs to the authority issuer and must be supplied before use."
    gate: "GitHub PR state; no credentials loaded; no live-effect invocation"
open_questions: []
---

# SOW-03: durable effect orchestration, PR open

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0 — Outcome

ZeoCore PR [#43](https://github.com/profrodai/zeocore/pull/43) is remotely
preserved at exact head `7b924a94a88ce3599d8cf4a8ec7b769bae6a74c8`.
It implements the durable effect path that SOW-02 deliberately left refused.
The PR is stacked on [#42](https://github.com/profrodai/zeocore/pull/42) so the
already-published #42 head remains unchanged and independently reviewable.

This is Principal-owned implementation during the operator's workflow pause.
It is fully self-verified but remains held at the merge boundary. No absent
Master or Sparring review is represented as assent, and no self-merge is
authorized.

## 1 — Durable state and one-dispatch execution

`SQLiteConnectionStore` is the organization-scoped persistence implementation
for connections, immutable connector revisions, executions, append-only state
history, receipts, confirmation evidence and authorization nonces. It creates a
mode-0600 database, declares schema version 1, refuses a future schema, and
wraps final state, receipt and evidence in one transaction. A deliberately
injected late conflict proves the transaction rolls back instead of leaving a
success state without its evidence.

`EffectOrchestrator` receives trusted connection identity separately from the
authorization. After validation it atomically consumes the nonce and claims the
composite idempotency key, then persists `CREATED`,
`AUTHORIZATION_VERIFIED`, `PREPARED` and `DISPATCH_STARTED` before entering the
provider. A concurrent duplicate returns the durable winner and does not call
the provider.

A direct `CONFIRMED` result must carry a lowercase SHA-256 confirmation digest.
A result that proves no external effect occurred becomes `FAILED_SAFE`. Any
exception after provider entry becomes `AMBIGUOUS` first; only then does one
reconciliation run. Reconciliation may append confirmed success, proved-safe
failure, or another unresolved ambiguity, but it never redispatches the effect
and never overwrites the earlier receipt.

## 2 — Authorization, admission and credential custody

The final pre-filing review caught a security defect in the first implementation:
`ExactAuthorizationVerifier` compared exact fields but accepted any non-empty
signature and was constructed by default inside the orchestrator. That was an
allow-shaped default. The final API instead requires an injected
`AuthorizationSignatureVerifier`, expected audience and non-empty trusted issuer
set. Wrong audience, untrusted issuer or unverifiable signature has an explicit
refusal reason and makes zero provider calls. ZeoCore defines and enforces this
boundary; an authority issuer must supply the concrete cryptographic verifier
and trust roots.

Connector admission rejects non-HTTPS, private or non-global origins; redirects;
unbounded paths; unsafe methods; open request schemas; caller-controlled
transport fields; missing secret and redaction declarations; oversized runtime
requests; and effectful operations without reconciliation. Provider URLs,
headers, cookies, authorization and callback targets cannot come from request
JSON.

`KeychainSecretStore` still exposes exactly the ruled five public methods. Its
resolution now creates a short-lived one-use lease. `KeychainEffectDispatcher`
consumes that lease before re-fetching material from Keychain and supplies the
material only as the provider callback's local argument. Callback failures are
converted outside the exception handler, leaving neither Python exception
chaining nor retained object state that can carry the credential.

## 3 — Hard verification and paid failures

On final commit `7b924a94`:

- focused connection suite: 336 passed;
- `make verify-full`, final run one: 3,347 passed, 4 skipped, 90.08% coverage;
- `make verify-full`, final run two: 3,347 passed, 4 skipped, 90.08% coverage;
- pre-push `make verify`: 3,347 passed, 4 skipped, 90.08% coverage;
- strict mypy: 628 source files, no issues;
- import architecture: 5 contracts kept, 0 broken; and
- format, Ruff, hygiene, secret/path scan and plugin boundary: clean.

Three mutations establish that the main proofs can fail:

1. Removing the durable `DISPATCH_STARTED` write made the provider-entry marker
   proof fail.
2. Suppressing the reconciliation call made the timeout path remain
   `AMBIGUOUS` instead of reaching the positively confirmed result.
3. Bypassing signature verification made both the direct verifier proof and the
   end-to-end zero-provider-call proof fail; the invalid authorization entered
   dispatch and finished ambiguous.

All mutations were removed before both final full gates.

## 4 — Corrections made while implementing

The first confirmation fixture used a prefixed digest while the contract
requires exactly 64 lowercase hexadecimal characters. The behavioral test
caught it before any gate claim.

The first verifier call compared authorization fields to values taken from the
same authorization, making the exact-match test circular. The orchestrator now
requires independently supplied trusted identities, and a different-connection
test proves the provider is never entered.

The first Keychain design added a sixth public method to `SecretStore`. The
existing exact-method test rejected it. Resolution was moved behind a private
custody helper and a separate provider dispatcher, preserving the five-method
surface. During that refactor, immediate file inspection also caught a class
insertion that had temporarily nested `rotate`, `delete` and `health` under the
wrong class; it was corrected before tests were run.

The fresh-install command updates `uv.lock` with the local tool version even
though dependencies did not change. That generated drift was removed after
each gate and is not part of the commit.

## 5 — Boundary that remains

PR #42 must merge before #43 can be retargeted to `main` without changing the
implementation commit. After both exact heads merge, the next tranche is a
release from verified trunk and migration of the Sovereign Agent catalog demo
to that release.

That integration must provide a concrete issuer-specific signature verifier,
provision credentials through the approved custody path, and exercise a real
provider under operator authority. No credentials were loaded, no hosted model
was called, no external effect was attempted, and no post has reached Bluesky.
