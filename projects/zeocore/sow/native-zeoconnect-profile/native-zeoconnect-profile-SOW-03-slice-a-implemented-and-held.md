---
sow: native-zeoconnect-profile
n: 3
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
sow_repo: zeroemployeeorg/org
work_repo: profrodai/zeocore
requested_by: native-zeoconnect-profile#2
supersedes: 2
---

# SOW-03: Slice A implemented and held for exact-head review

## Outcome

Zeocore Slice A is implemented at `profrodai/zeocore@efbeb941e75db1a8f40b05c2a9d3c0bcbad5c69b` and filed as PR #52. The review surface is remotely preserved. This is a code-complete implementation verdict, not a live ZEOconnect acceptance claim and not authority to merge without the repository review gate.

## Shipped review surface

- `ServiceRequirement` uses the existing `google.drive.file.download` operation identity.
- Service resolution has exactly seven lifecycle states; operation disposition remains a separate contract.
- Fake, local, hosted, and governed profiles are explicit placements. Resolution is local and performs no network call.
- Pairing, polling, refresh, connection discovery, and revocation are explicit lifecycle actions.
- Multiple eligible connections and missing selected resources produce distinct structured states.
- Reusable device authority is stored in macOS Keychain or an injected secure adapter. Unsupported production environments refuse with `SECURE_STORE_REQUIRED`; there is no file or environment fallback.
- The built-in HTTP transport talks only to the fixed ZEOconnect member origin or an explicitly enabled loopback development origin. It has no Supabase configuration surface.
- Protocol version, redirects, request and response sizes, artifact size, response schema, and credential-shaped results fail closed.
- A Drive observation may retry once with byte-identical request and idempotency key. Effects make one transport attempt and do not auto-resume after pairing or ambiguity.
- Governed resolution requires an injected `GovernedExecutionPort` and is proved not to touch hosted client construction or paired-device storage.
- `httpx` is promoted to the base installation so normal Zeocore installations are ZEOconnect-ready while import and resolution remain inert.

## Verification

At the exact review head:

- `uv run pytest tests/test_integrations/hosted -q --cov=zeo_core.integrations.hosted --cov-report=term-missing` passed 26 tests with 91.25% package coverage.
- `make verify` passed Ruff formatting and lint, strict mypy over 670 source files, all five import contracts, hygiene, secret and plugin gates, then 3,470 tests with 4 skips and 90.11% total coverage.
- The pre-push hook independently re-ran the full gate before remote preservation.
- `git diff --check` passed and the worktree is clean at the review head.

## Paid failure

The first full gate produced nine Notion and Bluesky credential-file failures although their suites passed alone. The cause was not those integrations: a new hosted pairing test changed CWD before first use of the process-cached filesystem singleton, permanently anchoring later relative credential paths to a temporary directory. The test now injects its write boundary without changing global CWD. The combined hosted, Notion-auth, and Bluesky-auth suite then passed 65/65, and the complete gate passed. This is retained as evidence that an isolated green test can conceal process-global state pollution.

## Wire contract and compatibility boundary

The client preserves the seven routes already present at ZEOconnect `fc82b60c` and requires `ZEOconnect-Protocol-Version: 1`. Existing Zeocore 0.9 callers may still provide `connector_revision`; new managed-profile requests omit it. ZEOconnect Slice B must derive revision from the authenticated connection and add the matching response header before live interoperability is claimed.

## Remaining work

1. Exact-head review and merge disposition for Zeocore PR #52.
2. ZEOconnect Slice B: align the private member API with the frozen schemas, protocol header, session rotation, connection selection, artifact, invocation, and revocation behavior.
3. Sovereign Agent Resources Slice C: run one unchanged Drive-read business function under fake, local, and hosted composition.
4. Organizational Slice D: preserve the live pair, select, read, digest-verify, revoke, and refused-next-read receipt.

Credential admission and live hosted acceptance remain prohibited until the private-server and cross-repository gates are independently discharged.

## Resume pointer

Review `profrodai/zeocore` PR #52 at exactly `efbeb941`. If it moves, dismiss the verdict. Once accepted and merged, start ZEOconnect Slice B from the existing routes in `app/api/application.py`; do not invent a parallel API and do not expose Supabase to the public client.
