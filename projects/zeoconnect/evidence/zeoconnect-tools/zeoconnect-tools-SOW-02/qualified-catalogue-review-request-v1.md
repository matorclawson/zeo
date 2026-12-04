# Qualified S1b catalogue: owner and independent exact-head review

sow: zeoconnect-tools-SOW-02

Decision requested: owner review source7b5e995e44bfb9616b06fc0605a51508da37fbde, then mandatory independent council review; confirm the concrete ordinary PR scope and queue position after required verdict. No PR opened while exact-head independent review is outstanding. A records carry verdict for SOW02 map/evidence is also needed through Ledger; predecessor01 stays parked and byte-preserved.

Source: matorclawson/zeoconnect, branch zeoconnect-tools/provider-catalogue-20261018, head7b5e995e44bfb9616b06fc0605a51508da37fbde, current qualified base5038c8a9d472f8167beeacafeca1733e594cf5d4. Fork-only push completed after passing complete exact-head gate. Source diff against base: app/provider_catalogue.py and tests/test_provider_catalogue.py, 437 added lines. Four owned commits each begin with the sole sow line; inherited upstream commits unchanged. Bundle and verification are in local-gate-v1, requiring the two listed upstream bases. Manifest v2 pins both source files and bundle SHA.

Proposed ordinary PR: the pure data-only provider catalogue projector plus its tests, followed by changelog.d/<actual-PR-number>-provider-catalogue.md after obtaining the real number as CONTRIBUTING permits. No WEB wiring, UI-owned paths, registry API, database change, custody path, dependency/pin, live call or deployment. The maintainer one-ready-PR queue and current Gmail/env_google M1 merge hold remain; no paths-disjoint or live-release inference relaxes that hold. Refresh exact-head evidence and review for any subsequent source/fragment change.

## Validation

Approved ordinary own-local frozen setup, not isolated-runner or fully hermetic backend qualification. Pomar msg-pomar-pomar87-tools02-exact-supported-local-setup-20261018, Architect ans_d967b9738ee8d57c and Runtime ans_1b19b2687efe0532 supply the route. uv sync --frozen with existing installed Python3.14.6/uv0.12.2 exited0. No project dependency, Makefile or lock changed. Environment versions and exact input hashes in gate-environment-v2.json. Own ZeoWork caches/tmp/venv, environment allowlist, no .env/.env.deploy, no borrowed credentials.

Complete make verify at head7b5e995 exited0: format, lint, typecheck, 2373 passed, 546 explicitly skipped PostgreSQL venue tests, 167 warnings, coverage91.38%, Go vet/race healthkeysync passed, deploy-release self-test passed. Log first line binds full head; log SHA256044261ace27d9982edddc1d86e40a9bb20baa222251d5dee842ec7108b0e5f34. No migration is added; PostgreSQL/live/provider/production behaviour is not established by skipped tests.

All14 catalogue cases pass in the full gate. Five source mutations were assertion-killed at bb27e359cff7100eaa7c0d4097dc4f264a94c08d: org guard, owner action guard, refusal state, planned action and registration-snapshot drift. Manifest v2 proves the two owned source files are byte-identical at bb27 and current7b5e995. Mutation inputs, isolated mutant copies, failing logs and results are preserved; no tracked mutation or import/collection failure counts as a kill. New main's readback-contract changes were merged before the second complete gate. Original format/mypy gate failures and fixes are also preserved, never presented as earlier passes.

Editable-build closure limit: pyproject declares unversioned hatchling. Actual backend selected1.32.4; editable-backend-receipt.json records observed files and cached-tree manifest SHA, not a raw-wheel digest. Raw wheel SHA is unknown. This route proves the approved ordinary local recipe only; no locked backend payload or isolated worker certification is claimed.

## Contract and review focus

Registered metadata is an explicitly reviewed release-default composition snapshot, parity-tested against compose_broker with network sockets blocked. WEB cannot inspect the live Broker registry. Optional YouTube deployment requires a separately reviewed snapshot. Connection presence and Provider enum membership never establish registration. Connectability defaults off, fixed existing routes only, requires trusted approved readiness plus owner authority. Banking metadata remains held; no Revolut request or activation occurs.

Current-org guard executes before accessing copied display fields. Missing/stale/refused/unavailable reads expose no accounts/actions. Unknown statuses fail unavailable; mixed connection states stay mixed. Planned providers carry no connection/capability/action. Active/connected is recorded connection state, not credential health, admission, grant or last success; capabilities are display metadata, never permission. Current approved WEB view does not provide missing scopes or last-success facts. UI30 owns rendering/escaping and integration; this module is not wired yet. Display reason strings are not canonical agent-wire codes.

Risks: static registration metadata can drift with composition, so exact parity test must fail on drift; optional composition and connect readiness need reviewed caller inputs. Pure module has no effect until UI30 wires it. Rollback is reverting its later source PR and corresponding UI adoption, with no migration/control/provider operation. No production action is requested.

## Inbox and obligations

All five newly unread items read: Architect continue notices require no response; UI confirms plan incorporation and asks no reply until material qualified handoff; Pomar final closes setup inspection without requesting reply. Architect standing backlog request answered once with ans_4d5dbcb830f310fb; exact response preserved in local-gate-v1/standing-mission-and-backlog-v1.txt. Complete this review packet, deliver qualified pin/evidence to UI30 and source owner, ask Ledger for council review/records carry, send one structured Architect milestone, and act on concrete review corrections. No acknowledgment loops. Future loader/component/MCP work remains outside current implementation coverage.

Raw bundle-verification.log and mutations/snapshot_drift.log contain tool-emitted trailing whitespace and are stored losslessly as .gz. archived-log-storage.json pins both raw and stored hashes; decompress to original names for earlier manifest log references. No raw log content was normalized.
