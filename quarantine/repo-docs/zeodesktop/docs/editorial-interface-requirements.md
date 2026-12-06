# Editorial interface requirements — provisional, 2026-09-18

This records app integration needs. It does not define a competing API. Rod confirmed the shared brief and cross-service contract are not yet confirmed artifacts. Backend source discovered locally is provisional, not Runtime owner agreement. No editorial endpoint is enabled by default and no real proposal, durable server save, decision or provider link has been accepted here.

## Existing supported app interface

`OperatorGateway` uses length-prefixed JSON wire version1, verifies enrolled server/operator identity through hello, and uses an enrolled executable or pinned forced-command SSH. `OperatorConnection`/`OperatorScope`/`OperatorDecision`/`OperatorPlan`/`OperatorSlot` in OperatorModels.swift and `OperatorStore` own existing presentation. Today joins current unresolved decisions to plan slots by decision identity, revision and evidence digest. `change.get` retrieves today's existing code artifact; it is not a newsletter retrieval contract. No guessed method is added to it.

## Required owner agreement

| Owner | Required input and semantics |
| --- | --- |
| Runtime | Canonical work/decision identity, purpose, organization/project/publication binding, plan placement and current revision/evidence identity; semantic projection of newsletter review and attention items. |
| Newsroom | Versioned immutable content revision with title/body, evidence access, prior revisions and rendering rules; scoped read/write enrollment, expected revision checks, durable request replay after lost save, conflict retrieval. |
| Runtime | Current allowed action/destination snapshot and submission-time authority/revision revalidation; exact reviewed destination binding (Kit connection/audience/configuration); durable decision response separate from provider execution. |
| Runtime | Lookup by persisted action request ID after a lost response; correlated decision_ref and operation_ref, monotonic receipts, failure/uncertainty attention item identity. |
| ZEOconnect | Idempotent draft creation only after Runtime decision, verified provider draft identity/link, provider-observed content/version, reconciliation without duplicate effects. No editorial approval ledger. |
| Joint | Agreed version/schema/fixtures, compatibility policy and immutable source revisions; real proposal/destination enrollment; isolated connected/native acceptance venue. |

Runtime remains responsible for semantic projection; the app owns native layout and local editing. Existing Architect/project-team semantics are retained. History/search and calendar remain existing app surfaces. The review leaves Today on Runtime's durable decision, while operation/receipt remain recoverable. A provider draft is never labelled sent.

## Separate provisional implementation scope

Provisional code remains on separate local branch `codex/extraction-editorial-20260918` and is not part of this extraction-only review. Its Newsletter review example is explicitly selected with `ZEO_OPERATOR_REVIEW_SCENARIO=Newsletter` in an approved native venue. It is never a live fallback. Local fixture revision/journal recovery, text editing, source references and conflict comparison are implemented; provider draft control stays disabled. It does not verify real sources or Newsroom revision durability. The existing Rod/David examples and navigation remain available.

Local state models distinguish editing, acknowledged revisions, save intent, action intent, decision and outcome. Candidate HTTPS Newsroom1.0 adapter preserves complete wire metadata, checks expected base, bounds responses and refuses redirects. It is not hooked into Today or enrollment, has not run, and must be reconciled against the final owners' contract. HTML-backed body editing currently refuses until rendering consistency is agreed. Source references are displayed as inert references pending scoped retrieval. Full revision browsing/outcome history and Runtime adapter remain unimplemented.

## Connected acceptance record

All eight connected steps are **pending**: real Today proposal; source/preview inspection and edit; durable Newsroom revision across restart; real concurrent conflict; explicit Runtime draft request; durable decision removes review and preserves retrieval; verified Kit draft link; lost-response reconciliation and linked attention. Fixture source review is not evidence for any of these steps.

2026-09-19 update: the Operator supplied the confirmed shared brief and immutable content package. Current content/editing implementation and remaining Runtime boundaries are recorded in [the development handoff](newsroom-development-handoff-20260919.md) and [development evidence](evidence/newsroom-content-development-20260919.md). Earlier provisional discovery describes the prior checkpoint; it is not the current content contract.
