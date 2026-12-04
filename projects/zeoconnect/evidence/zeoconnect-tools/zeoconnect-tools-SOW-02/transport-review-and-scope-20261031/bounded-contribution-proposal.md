# Bounded shared-admission contribution proposal

**Created:** 2026-10-31 · **Status:** PROPOSED SCOPE, NOT ASSIGNED. This is an input to the existing issuer/maintainer process, not an issued amendment, implementation claim or new SOW.

sow: zeoconnect-tools-SOW-02

The consumer needs one durable emission authority for an opaque connection across request handles and workers. The owner design now states the necessary fail-closed predicates, but no source/migration/qualified emitter exists. This proposed source contribution would implement that internal prerequisite; it would not itself make Substack or another provider usable. The later credential-injecting provider integration and actual consumer acceptance remain owning-project work.

## Contribution and receiving owner

Repository: rodriveracom/zeoconnect. Receiving maintainer/design owner: zeoconnect. Proposed implementer: Tools only if the issuer explicitly assigns it after fresh no-overlap confirmation; no source claim or branch is registered by this proposal. Independent custody/design reviewer: Council through the normal gateway, not Tools. Current open PRs were read (282,286,289,292 at this observation); their presence is not proof of private no-overlap or a receiving slot. The maintainer must confirm its sequencing and exact path allocation.

Smallest coherent increment: a Broker-internal admission store plus emission wrapper, including durable state transitions and conservative recovery behavior, demonstrated with injected observers and real SQL conditional/race qualification. A pure fake predicate alone would not complete it. It must be integrated with a trusted internal test driver to prove that confirm precedes the one effect and release/cooldown follows completion; that test driver is not a production operation or public route.

Proposed path envelope for issuer/maintainer agreement (names are proposals, not authority to edit): new `app/connectors/transport_admission.py`, new `app/connectors/transport_emitter.py`, dedicated `tests/test_transport_admission.py`, `tests/test_transport_emitter.py` and `tests/test_transport_admission_postgres.py`, one new numbered migration under `supabase/migrations/`, its actual passing `supabase/receipts/` qualification artifacts, and one numbered changelog fragment. A needed existing runtime/schema/contract change must be named in the actual amendment rather than silently added; existing runtime-identity tests may not be weakened. New DB grants/RLS/definers require the owner's specific receiving and independent review. Never edit an applied migration.

No provider connection type, cookie intake, credential handling, provider HTTP client, operation registry, approval/control/allowlist/pin, browser route, package/Core API, deployment, standing grant, native workspace or public recovery/admin command is included. If the owner requires one of those for a coherent first slice, amend the envelope before code. No new dependency is proposed. All DB access must use current `app/tenancy.py` scoped/tenant transactions with verified organization binding and recorded actor; a setting is not authentication.

## Required state and observable behavior

Persist connection/organization identity, generation/holder, closed lifecycle, conservative not-before and emitter identity/scope. Exact owner schema/role mapping must be fixed before issuance. A pre-confirm reservation may expire; after durable confirm, emitting never transfers by expiry. Normal completion sets cooldown from release. Unknown/delegated holder capability cannot use parent-death automatic recovery. Only verified sole-process authority with matching trusted host/namespace or exact all-holder fencing evidence may permit conditional recovery, with cooldown. A reason or actor field supplies audit, never authority. No caller may assert sole-process or supply arbitrary host/fence evidence as trusted data. Refuse unavailable/incomplete evidence.

Use the existing owner design's bounded deadline/error surface; distinguish no-effect refusal from unknown effects. All phases consume the same budget. A timed-out/stopped holder cannot release a newer generation, reset the budget or cause catch-up sends. Do not count slot timestamps as physical starts. Do not claim remote work stopped because a local process died.

## Acceptance and qualification

- Actual shared-state two-worker after-confirm pause: B cannot obtain authority while A can emit; after A releases, next actual start is at least the interval after release. Pre-confirm expired A cannot confirm or affect B.
- Foreign host/namespace, unreadable identity, stopped/live process and reason-only clear all refuse. Prove same-host death path against the actual owned emitter contract, not only a fake process table.
- Parent dead with capable child/inherited holder remains blocked. Unknown/delegated scope blocks automatic recovery. Sole-process label without verified invariant is rejected. Descendant-detection uncertainty blocks recovery.
- Conditional release/renew/not-before/recovery and stale-receipt races leave newer generations untouched. Exercise PostgreSQL transactions/rowcounts and tenant isolation; SQLite/fake assertions cannot prove RLS or locking.
- Trusted internal emitter invokes its effect at most once; ambiguous write result remains unknown with no replay. Spacing is checked from recorded actual effect calls, not reserved slots. A malicious callback or a public route is not supplied by the package.
- Exact final-head normal full author gate on admitted ENG-UK path, plus real migration venue receipt and custody review before ordinary fork PR/signature/integration. Native Linux host/process checks need an explicitly supported owned qualification venue if the implementation uses Linux machine-id/namespace facilities; ENG fake/macOS tests cannot stand in for it. No such native venue/admission is claimed here. Do not run an unapproved helper, read other seats' processes/private transcripts or substitute a different host/account after a refusal.

The owner supplies actual role/identity model, final design/Council disposition, exact amendment and named builder; Root/Pomar/receiving authority supplies supported venue/profile where necessary, Scheduler owns actual admission. Existing operating rules remain. No gate/job starts from this records proposal. On source delivery, acceptance stops at the qualified internal prerequisite until the owning provider path consumes it; no release or live provider capability inferred from tests or merged code.

## Specific decision needed

Issuer/maintainer: select or reject this finite contribution, confirm the unclaimed path envelope and named builder, record existing design/Council coverage and name the supported SQL/native qualification path. If current priorities park it, record that explicitly while preserving ownership. A general permission to work or another estimate is not requested. Tools remains available to contribute under the actual amended scope; no second writer or self-approval.
