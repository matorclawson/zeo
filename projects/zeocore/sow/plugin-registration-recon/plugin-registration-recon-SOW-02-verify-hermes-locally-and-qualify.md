---
sow: plugin-registration-recon
n: 2
schema_rev: 17
project: zeocore
status: FINDING
lifecycle: DESIGN-MEMO
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Prior Hermes claims are verified or qualified against local source and
  supported-runtime behavioral evidence is filed
restaufwand: 0
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-09 to verify the supplied local Hermes checkout
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

# Local Hermes verification and qualified guarantees

The operator supplied /Users/rodbot/code/rodriveracom/hermes-agent and requested verification of prior assumptions. The checkout was clean on main at 95cfcba353a1f8955dee38e5005f51981e8ff05f before and after the audit. The previously cited discovery, loading, ownership and grant code matches the earlier online pin. This is deeper evidence, not a source-version reversal.

Report: projects/zeocore/recon/plugin-registration-20260909-v2-hermes-local-audit.md. Evidence: projects/zeocore/evidence/hermes-local-audit-20260909/. This addendum qualifies the Hermes portion of SOW-01 and retains the earlier historical and peer comparison.

**Disposition:** retain self-describing contributions and the typed Zeocore capability foundation with Runtime-owned admission. Hermes ownership handles are a useful cleanup precedent. They do not establish atomic publication of an entire plugin or a universal authority check across every dispatch route.

**Two observed boundaries:** the owned tools/stream-instruments/test_hermes_registration_boundaries_v1.py demonstrates that direct ctx.dispatch_tool executes a tool hidden by check_fn without the agent pre-tool hook, and that a registered tool is callable before its registration callback later raises. These tests assert observed Hermes behavior; they are not conformance passes against ZEO's desired invariant. They use harmless synthetic handlers and temporary profiles.

**Previously under-covered mechanisms:** curated commit-pinned plugin catalogue and install removal controls; a bounded in-process event bus with deliberate pressure drops; session-scoped progressive tool search/describe/call; frozen-plugin compatibility testing; and advisory manifest/dependency/schema behavior. The report distinguishes their benefits from durable delivery, runtime revocation and mandatory admission requirements.

**Verification:** 184 existing tests plus two owned counterexamples passed through scripts/run_tests.sh on supported Python3.13.7, nine files, two workers, zero failures and no retries. This exercised consent, reload/unload and ownership, profile separation, frozen compatibility, catalogue, registry, search and event delivery. The selected environment uses 47 exact/hash-verified packages from Hermes uv.lock in an external venv. No Hermes source or existing Core environment was changed.

**Nonzero history retained:** a preliminary Python3.14 run failed 44 tests with 38 direct missing-snowballstemmer errors and six downstream failures; another preliminary run passed 67. Those unsupported-interpreter results are superseded by the supported 186-test run, and their complete logs remain in the evidence directory. No product fix was inferred from an incomplete test environment.

**Owned next work:** add atomic candidate publication and direct-dispatch admission cases to the joint host conformance contract. Keep observer events separate from mandatory work; specify catalogue freshness and revocation; preserve session schema stability while checking invocation authority. These are additions to the Runtime contract discussion under issue668. Existing code migrations, live effects and shared contract ratification remain implementation work.

This FINDING completes the local verification request. The earlier research record remains intact. No full Hermes suite, production deployment or malicious-plugin sandbox certification is claimed.
