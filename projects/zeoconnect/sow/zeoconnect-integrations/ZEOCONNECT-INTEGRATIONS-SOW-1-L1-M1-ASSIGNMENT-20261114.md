---
sow_id: ZEOCONNECT-INTEGRATIONS-SOW-1
seat: zeoconnect-integrations
record_kind: assignment-amendment
updated: 2026-11-14
---

# L1 and M1 assignment under the existing Integrations charter

sow: ZEOCONNECT-INTEGRATIONS-SOW-1 / Ledger05

This records the Architect's actual November 14, 2026, 6:45 AM UTC ruling in the ACTIVE shared direction `DIRECTION-operator-itam-zeoerp-whatsapp-mantle-sheets-2026-11-14.md`. It amends the existing charter, with no new SOW ordinal, replacement identity, provider allowance, or operating permission. Existing newsletter, Worker68, and PR325 obligations remain separate; none are restarted or accepted here. The current source assignment is direct from Architect, not inferred from historical generic Broker coverage.

## Assigned outcome

The operator needs ZEOconnect license custody and the Mantle model route before Sunday, November 15, at 12:00 PM UTC, in parallel with the maintainer's Z1–Z3 work. The existing worker and consumer remain owned by rasa; deployment and host settings remain with zeoconnect-ops and the relevant host owner.

| Slice | Assigned to Integrations | Owning boundary and acceptance |
|---|---|---|
| L1 | Rasa license custody kind, CLI intake, and an audited in-memory lease to one paired Mantle worker | Credential is sealed in ZEOconnect; no license value in files, logs, receipts, or repository. Worker remains rasa-owned. Exact lease/authentication/lifecycle contract must agree with rasa and zeoconnect before implementation at shared seams. |
| M1 | Mantle's LLM-turn route through the Broker, OpenAI credential in custody, spend cap, and ledger | No provider key reaches the worker. Exact caller/device contract, count/size/time/spend caps, original-operation outcomes, and failure behavior remain explicit acceptance inputs; no invented numeric cap or new model allowance. |

zeoconnect retains migration numbering and order for all slices, plus Z1 Twilio custody, Z2 Twilio operations, and Z3 Sheets operations. Integrations must receive the maintainer's exact migration reservation and shared-file partition before writing a migration or overlapping source. This record does not reserve a number, claim another actor's work, allocate unknown literal file paths, or grant Z1–Z3 implementation. Source inspection, design, and proposed finite paths proceed now. Exact source paths/hunks and the current composed head must be recorded before editing shared implementation seams. That is coordination within this actual assignment, not a request to repeat its source-authority decision.

## Governing contracts retained

The November 14 CLI-intake direction controls this slice over the October 27 earlier web-UI design. The remaining October 27 managed-worker restrictions are retained: one paired worker, allowlisted lease operation, memory-only license, audit without the value, no borrowed environment, no shared-UID credential shortcut, and no caller credential exposure. Actual license intake, key reads, provider calls, installation, and live worker start require their own operating path and are not performed by this assignment record.

The October 27 model-route decision retains transient replies: do not store prompt or model reply text in model evidence, and do not replay or resend an executed call. Preserve hashes, sizes, model, timings, usage, and outcome receipts. Partial/cut results remain unknown_outcome with no automatic retry, fixed caller error, cancellation, and usage-frame settlement or an explicitly labeled estimate. Native Mantle compatibility requires its actual run contract, including tool calls/results and lifecycle; an api_base plus token alone is not acceptance. This urgent assignment does not silently authorize all streaming features, alter timeout/size contracts, or declare the old staged route accepted. Any material interface conflict goes to Architect as one precise question while unaffected work continues.

## Delivery and next input

Design is due November 14 at 9:00 AM UTC; L1 reader target is November 14 at 2:00 PM UTC; M1 target is November 15 at 6:00 AM UTC, as reported in the addressed assignment intake. The controlling Architect combined build deadline is November 15 at 12:00 PM UTC. Targets are not admitted jobs or acceptance evidence. The maintainer's cost-control design is due November 14 at 12:00 PM UTC, with that separate feature built after Monday.

Next: Integrations returns the finite path/hunk proposal, pinned current head, and actual rasa consumer contract; zeoconnect returns migration number/order and overlapping-actor disposition. Keep the original PR325 successor qualification and terminal receipts unchanged; do not duplicate its run. Normal owning full qualification, both readers, Architect signature, and merger integration remain required. Release/install, credential intake, a live class run, and consumer acceptance are later independent stages.

Issuer inspected canonical root charter and later tracking records, including historical SOW65's explicit declined Broker-conformance allocation and SOW70's Worker68 scope; none were reused as L1/M1 source authority. Actual November 14 ruling is the amendment's authority. This is prepared issuer input pending the normal filer schema/route check and committed readback, not a claim of canonical publication. No source checkout, migration, credential, provider, or host state was changed.


## Finite source allocation, November 14, 2026

Owner supplied PROPOSED-SOURCE-ALLOCATION.md and full primary record. Issuer independently inspected the complete, untruncated tree at rodriveracom/zeoconnect commit39a6729fe1ee994b450e0975453e3b77448fe9ef. New modules below are absent there; shared files are present and their blob pins are saved in PROPOSED-PATH-PREIMAGES.json. This establishes inspected preimages, not a fresh main, absence of another actor, architectural acceptance, or source qualification. Refresh the actual base and claim before edits.

This amendment maps the actual L1/M1 assignment to the following finite source paths and hunks. It does not transfer maintainer ownership. Existing applicable proposal, worker, fork, full-gate, and review controls remain in force. Source design and nonoverlapping authoring within this partition are covered by the actual assignment; no general source-authority re-vote is needed. Shared hunks and migrations remain conditional on the named owner inputs below.

### L1

New: app/connectors/rasa_license_enrollment.py; app/license_ops/__init__.py; app/license_ops/service.py; app/license_ops/models.py; contract/rasa-license-lease-v1.md; tests/test_rasa_license_enrollment.py; tests/test_rasa_license_lease.py; tests/test_rasa_license_api.py; tests/test_rasa_license_postgres.py. These cover typed no-network sealing, closed one-worker leases, metadata-only audit, and meaningful enrollment/lease/authentication/refusal/PostgreSQL controls. No real license or customer payload is used in tests.

Existing shared hunks: app/intake/api_key_cli.py for one license dispatch seam, coordinated with the Z1 writer; app/connections/models.py for the license provider enum; app/config.py for nonsecret closed worker-grant policy; app/api/application.py and app/composition.py for isolated authenticated service and lease-route composition. app/broker/transient_results.py is included only if reuse of that existing kernel is selected and the implementation prevents every persistence of the leased value; no generic transient-kernel rewrite. scripts/venue_qualify.py and tests/test_venue_qualify.py may register only this exact PostgreSQL test and count.

One L1 migration is covered by purpose only, pending the maintainer's exact reserved number/name and matching venue receipt: supabase/migrations/<OWNER-RESERVED-NUMBER>_rasa_license.sql. The placeholder is not a literal allocated path or migration reservation. Do not create it until the maintainer supplies the reservation, predecessor order, and required receipt location. Applied migrations are excluded. One PR-numbered changelog.d fragment is covered once its actual PR number and normal filename are known.

### M1

New: app/model_ops/receiver.py, app/model_ops/openai_chat.py, app/model_ops/api.py, contract/model-mantle-v1.md, tests/test_mantle_model_receiver.py, tests/test_mantle_model_api.py, and tests/test_mantle_model_postgres.py. These cover the closed transient OpenAI-compatible adapter, reservation/settlement, and targeted mocked/API/security/concurrency and mutation controls. Exact endpoint, tool, usage, and cancellation behavior must follow rasa's actual code/docs contract; do not invent that interface while it is pending.

Reuse existing app/model_ops/catalogue.py, store.py, pg_store.py, memory_store.py, usage.py, and worst_case.py. Existing app/api/application.py, app/composition.py, and app/config.py are limited to the agreed model mount and nonsecret policy hunks. Do not duplicate the maintainer's unmerged model-ledger-app-dimension implementation. app/model_ops/app_budget.py and additional narrow store-interface changes remain CONDITIONAL, not an active second-writer allocation: they require the maintainer's actual no-overlap/reuse disposition. Any app-cap migration requires a separate exact maintainer reservation and receipt; it is not silently combined with L1 or Z1–Z3. One PR-numbered changelog fragment is covered on the same actual-number basis.

### Boundaries and remaining coordination

No worker implementation, arbitrary proxy, tool execution, provider SDK install, live key/license read, production activation, paid call, host file, applied migration, or unrelated slice is covered. New package metadata/dependency/lock changes are not allocated here. Narrow to existing reviewed components when possible. Before shared-file changes, Integrations and zeoconnect record one writer per hunk, current source head/preimages, migration order, and the existing app-dimension disposition; rasa supplies the actual consumer contract. Any further path, migration, or material contract expansion returns as a finite same-case amendment. No speculative implementation or duplicate PR325 run is requested.
