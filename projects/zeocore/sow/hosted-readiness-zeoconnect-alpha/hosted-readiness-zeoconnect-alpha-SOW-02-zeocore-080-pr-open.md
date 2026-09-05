---
sow: hosted-readiness-zeoconnect-alpha
n: 2
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
incarnation: a154f77a
supersedes: hosted-readiness-zeoconnect-alpha-SOW-01-zeocore-hosted-readiness-and-zeoconnect.md
done_when: 'ZeoCore 0.8.0 is reviewed, merged, published, and installed by exact version before ZEOconnect accepts credentials; then the private alpha and connection-bearing resource examples satisfy SOW-01 evidence.'
restaufwand: 2
issue_first: true
resume_cost: 2
requested_by: 'operator commission on 2026-09-05 to fix every ZeoCore readiness finding, add notion.page.upsert dispatch and reconciliation, then build ZEOconnect under Principal-only ownership'
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcp1-zeocore-zeoconnect-commission-20260905
work_repo: profrodai/zeocore
work_worktree: /private/tmp/zeocore-zcp1-hosted-readiness-20260905
branch: principal/zcp1/hosted-readiness-20260905
last_host: rodbot
last_head_sow_repo: c6fc93cc5df9459feb70286b1d65d28fe93270a4
last_head_work_repo: 1140eee4924b2037fa1d4c27decff63f6e482b70
next_three_acts: ['obtain independent exact-head review and merge of profrodai/zeocore PR 50', 'publish and smoke zeocore 0.8.0 from the merged tag', 'build private ZEOconnect against the exact accepted ZeoCore contract while credential onboarding remains held for operator prerequisites']
ledger:
  - claim: zeocore-readiness-defects-repaired
    state: VERIFIED
    commit: zeocore@efa5c8aa
    check: 'Coverage is now evaluated at precision 2 with a meta-test proving 89.99 fails and 90.00 passes; Notion unit construction ignores ambient proxies by default and uses injected SDK fakes; Google extras, README count, tutorial evidence, async callback mock, and notebook cell IDs were corrected. Full make verify passed after the tranche.'
    gate: 'make verify; tests/test_coverage_gate.py positive and negative boundary controls'
  - claim: effect-store-is-adapter-neutral
    state: VERIFIED
    commit: zeocore@bde371d2
    check: 'EffectOrchestrator accepts BrokerExecutionStore; ConfirmationEvidence is adapter-neutral; SQLite and an in-memory conformance fake execute the orchestration suite without importing or subclassing SQLite at the protocol boundary.'
    gate: 'make verify; strict mypy; orchestration conformance tests'
  - claim: notion-page-upsert-is-admitted-dispatched-and-reconciled
    state: VERIFIED
    commit: zeocore@d023ec31
    check: 'The immutable notion.page.upsert revision has a closed schema and deterministic marker. Behavioral proofs cover create, exact replay without write, replace, duplicate/title refusal, provider retries disabled, lost create response becoming AMBIGUOUS, and read-only reconciliation to SUCCEEDED without redispatch. Credential canary is absent from receipts and database bytes.'
    gate: 'tests/test_integrations/notion/test_upsert.py; make verify'
  - claim: observations-have-a-separate-durable-path
    state: VERIFIED
    commit: zeocore@4283232a
    check: 'ObservationOrchestrator durably claims before read, binds selected resources and exact arguments, returns bounded sanitized inline or artifact receipts, replays identical idempotency without a second read, refuses conflicting reuse, and maps provider timeout to FAILED_SAFE rather than mutation ambiguity. SQLite schema v1 upgrades to v2 without losing connection records.'
    gate: 'tests/connections/test_observation_orchestration.py; schema migration test; make verify'
  - claim: google-and-notion-hosted-custody-seams-exist-without-public-reveal
    state: VERIFIED
    commit: zeocore@8e4236b1
    check: 'Drive and Docs accept injected credential sources and API-client factories; hosted construction requires explicit scopes and the selected-file profile is exactly drive.file. Notion refresh, introspection and revocation accept organization-bound SecretRef objects through a high-level custody dispatcher; no raw token callback was added to public SecretStore.'
    gate: '805 Google tests; 142 Notion tests; strict mypy; make verify'
  - claim: hosted-service-profile-is-credential-free-and-protocol-substitutable
    state: VERIFIED
    commit: zeocore@b34b2c05
    check: 'The hosted request contract admits named operations, arguments, immutable revision binding and idempotency only. Secret-shaped response fields and unsafe artifact filenames reject. Drive sends no local path remotely and verifies size plus SHA-256 before local write; Docs and Bluesky satisfy narrow runtime protocols; Bluesky reuses one key across browser approval.'
    gate: 'tests/test_integrations/hosted/test_hosted_profile.py; make verify'
  - claim: observation-tests-close-owned-databases
    state: VERIFIED
    commit: zeocore@1140eee4
    check: 'The focused observation suite passes 11 tests with ResourceWarning and PytestUnraisableExceptionWarning promoted to errors. This removed 11 warnings from the full run rather than accepting garbage-collection cleanup as teardown.'
    gate: 'pytest tests/connections/test_observation_orchestration.py with warning classes promoted to errors'
  - claim: zeocore-080-release-candidate-is-remotely-preserved
    state: HELD
    commit: zeocore@1140eee4
    check: 'PR https://github.com/profrodai/zeocore/pull/50 is open at exact head 1140eee4. Local pre-push make verify passed with 3402 passed, 4 skipped, 90.03 percent and 16 pre-existing SQLite teardown warnings. make release-check passed all five probes: identity agreement, Python-floor agreement, CHANGELOG entry, and 0.8.0 free on real PyPI and TestPyPI. Wheel and sdist built. CI and independent review remain pending.'
    gate: 'PR 50 exact-head CI and different-subject approval, then merge; no admin bypass'
  - claim: first-sow-placeholder-repository-identities-corrected-forward
    state: FINDING
    commit: org@c6fc93cc
    check: 'SOW-01 was filed with generated placeholder sow_repo and work_repo values. Append-only doctrine prohibits rewriting the consumed record; this revision corrects the live identities to zeroemployeeorg/org and profrodai/zeocore. PyPI project metadata itself was independently checked and already points only to profrodai/zeocore.'
    gate: 'sow-lint on this revision; rg zeroemployeeorg or profrodai in pyproject project URLs'
---

# SOW-02: ZeoCore 0.8.0 release candidate remotely preserved

## Outcome

All findings in the downstream readiness commission that belong in public ZeoCore are implemented at `1140eee4924b2037fa1d4c27decff63f6e482b70`. The implementation also closes the independently supplied correction: ZeoCore already had the durable effect orchestrator and Keychain custody, but lacked the admitted `notion.page.upsert` dispatcher and reconciler. Those now exist and are exercised through the durable effect path.

The release candidate is not merged or published. PR 50 requires independent exact-head approval and green remote checks. No credential acceptance is authorized by this record.

## Boundary preserved

Public ZeoCore contains only reusable contracts, orchestration, provider construction ports, and thin credential-free remote service proxies. It does not contain hosted PostgreSQL/KMS implementations, web OAuth sessions, member entitlement, tenant identity, browser UI, device tokens, or raw credential redemption APIs. Those remain private ZEOconnect product concerns.

## Verification note

The full gate is green at 3,402 passed, 4 skipped, and 90.03 percent coverage. The run still reports 16 SQLite `ResourceWarning` instances from older test fixtures outside this tranche. The 11 warnings introduced by the new observation suite were removed and are separately guarded as errors. This record does not launder the remaining warnings into a warning-free claim.

## Next boundary

ZEOconnect may be developed against this exact Git head while PR 50 is reviewed, because the architecture explicitly permits an exact SHA during the seam patch. It must replace that development reference with the exact PyPI 0.8.0 release before any member onboarding or real credential acceptance.
