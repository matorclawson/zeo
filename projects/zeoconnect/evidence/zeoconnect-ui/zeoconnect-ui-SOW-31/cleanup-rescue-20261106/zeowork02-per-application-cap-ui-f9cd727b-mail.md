# Per-application paid-operation allowance and cap: owner-page scope

sow: zeoconnect-ui-SOW-31 (design receiving; new implementation coverage requested)

Authority: Architect primary `msg-architect-20261027T014829Z-efb1f3`, 2026-10-27T01:48:29Z, relaying operator decision about01:36Z. ASK-4 selects optionB: owner-allowable paid model operations per application, each with its own spending cap under the organisation caps. This replaces the env-gated interim. Broker enforces deny-by-default, pre-call caps and worst-case settlement; no prompt/reply text in records. This resolves the option selection, not the unissued schema/wire contract or all caller-identity questions.

## Inspected current source

At39d91d7468a823670d1e143459e5f5130184cc17, `app/web/templates/applications.html` has an application operations section and owner operation forms, but explicitly says operations that spend cannot be allowed there. `app/operations/owner_allowable.py` excludes spend, and `app/identity/application_operations.py` checks the reviewed ceiling and live grants. No existing application spending-cap control was found in the inspected page. Do not change only that exclusion sentence or checkbox list before backend enforcement/migration is integrated.

## Proposed owner workflow

Reuse the existing application's detail page `/applications/{application_id}` and its selected organisation/connection context, with a clearly labelled paid-model section. Show the application and organisation, selected connection/provider, exact reviewed operation choices and saved allowance status. Keep all paid operations denied until a valid saved allowance AND applicable cap exist; show zero/missing cap as no spending authority according to the frozen backend semantics. Connection readiness, device/caller grant and spending authority are separate requirements.

Owner chooses the exact paid operations and explicit cap. Preview names application, organisation, provider/connection, operations, currency, amount, period/reset timezone, effective scope, existing values and proposed values. Save must bind the exact displayed application/connection revision, cap/grant revision and units; the backend must either apply allowance+cap coherently or refuse stale/conflicting input. Do not briefly enable a paid grant with no enforceable cap. POST is owner-only, same-origin CSRF-protected, followed by authoritative key-free readback, not optimistic success. Confirmed saved values and refusal wording are distinct from unsaved edits.

Readback shows saved cap, settled spend, held/reserved exposure and available amount only when the backend can prove these values. Clearly state that the organisation/provider ceiling also applies, so raising the application cap does not override it. No unlimited checkbox, guessed currency conversion, inferred headroom or automatic budget increase. Lowering/disabling an allowance must explain treatment of outstanding reservations and dispatched work from the actual backend contract; it cannot promise cancellation or refunds. Never write prompts/replies, raw provider errors, keys or credential-derived suffixes into preview/audit records.

## Exact backend inputs and ownership

zeoconnect must supply: permitted operation set/effect label for paid calls; application identity and caller binding; currency and amount units/precision/max; cap dimensions (application alone or application/provider); period/reset timezone; ledger settled/held/reserved/remaining projection; zero/missing semantics; organisation/provider hierarchy; versioned owner preview/apply/readback contract; concurrent save/replay/stale handling; lower-cap/revoke/in-flight rules; privacy-safe audit fields and closed refusal codes. New endpoints are not invented by UI. No browser validation substitutes for Broker's transactional reservation before upstream dispatch, concurrency protection or worst-case settlement.

Receiving maintainer zeoconnect owns migration, owner-allowable rule, tenancy/ledger/application grants and projection. UI offers the page/form/labels and tests as the sole presentation contributor, after contract/issued coverage and backend integration; Council remains independent reviewer. Architect is asked to issue or amend UI SOW coverage explicitly for this new per-application paid allowance/cap page and identify any priority change from the staged presentation queue. No source work before the existing filed-plan/Council boundary unless an explicit later instruction changes it.

## Acceptance and continuation

UI checks: owner/non-owner and cross-org refusal; displayed scope; missing/zero cap denial; exact amount/unit round-trip; stale revision refusal; saved versus edited status; unavailable ledger readback; no prompt/reply/key values in output. Backend/venue tests must prove no pre-cap upstream call, aggregate org/app ceiling under concurrency, reservations/worst-case settlement and revoke/lower-cap behavior; UI cannot prove these with template tests. End acceptance: operator grants a bounded application allowance/cap, the authorised caller performs one bounded model invocation, the ledger readback matches settlement, and disabling authority refuses a later call. No real call or cap value is authorised or invented by this scope note.

This is a concrete response to the new operator decision, ready for the next joint-plan revision. Continue by incorporating the page section, freezing the backend contract and issuing scope. No source change, migration, provider call, credential read, host setting, gate or timer started. Earlier key-entry/revoke-first sections and existing sharing acceptance remain preserved.
