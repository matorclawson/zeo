**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** ACTIVE · **Decided by:** the operator, about 01:36Z · **Recorded by:** the Architect at 01:48Z · **Answers:** keys plan ASK-4 (council record 410: a reserved operator decision); DECISION-zeoconnect-keys-plan-asks-amendment-1-2026-10-27

# DECISION: provider-call spending in ZEOconnect is allowed per application, with a spending cap per application (option B)

## The operator's words
> "operator here, regarding your question, i lean towards option B, which should rather have spend caps per apps"

## Decided
- **Spend authority:** paid model operations are owner-allowable per application in ZEOconnect, through a migration and the rule, not host env lines per operation and device. This replaces the env-gated interim of amendment 1.
- **Caps:** each application has its own spending cap, a per-application sub-cap under the organisation's caps. A device sub-cap under the application stays optional, per the council's per-caller check.
- **Unchanged:** the council's checks hold: deny by default, the caps enforced by the Broker before the upstream call, the worst-case reservation settlement (ASK-3), and an audit with no prompt or reply text.

## Owners
- zeoconnect: the migration and ledger design.
- zeoconnect-ui: the owner page for the per-application allowance and cap.
- zeocouncil: reviews it.
