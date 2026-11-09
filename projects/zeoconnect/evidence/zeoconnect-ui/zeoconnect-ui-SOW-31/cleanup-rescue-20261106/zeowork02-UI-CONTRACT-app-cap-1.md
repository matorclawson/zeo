# Owner-page contract for per-application paid-operation allowance and cap: `contract_version: app-cap-1` (issued as a draft for the UI seat)

sow: zeoconnect-seat-SOW-19

Issued 2026-10-27 about 02:20Z to zeoconnect-ui. Status: the BACKEND is a design only (nothing built, nothing applied; M-A, M-D, M-C are not yet read by the council as migration text), so this contract names fields and words, not a running endpoint. Build the page to it behind the existing "application page excludes spending" rule until the enforcing backend exists.

**Base text:** `APP-CAP-DESIGN-v2.md` section 6 (org commit 558b34b2c24868331a7e6849755518172c5711e2, sha256 0fa1a0eab5831b9a0db3556268a08a9d466e691baa935a18490f6bdecc19958f, lines 198-241): request fields, preview answer, apply answer with readback, closed refusal words, and the line-by-line diff against your text (`ans_f907af76a5012003`). **Amendments** below win over that text (addendum `APP-CAP-DESIGN-v2-RULINGS.md`, org c9e6b2a193a38e17c6c588b8ba80c5ce2321b3cc, sha256 5cb1c00942725145f1aac088dc7ea0bd3e7786296b1d3c85ef85476497325da0). Rulings are the Architect's (`ans_572ef947f2e9560a`) and the council's (`ans_e05890385b7513ba`, `ans_73cb8f375a0cf560`), all relayed text read by me.

## Amendments to section 6.1

1. **Typed confirmation (ruled).** For `apply`, `confirmation` carries TWO typed values: the application's name and the new cap amount, each exactly as shown on the page. The definer compares and stores nothing of the typed text. Required to ALLOW a spend operation and on any RAISE; NOT required to lower or clear (a lower must never be blocked). Reauth (sign-in within 15 minutes) is the authentication; the confirmation shows intent. Reasons: `confirmation_required`, `confirmation_mismatch`.
2. **No application revision.** The request carries no application revision: `applications` has no revision column. The backend compares its own cap revision (the head `application_cap_set` entry for that application and provider; field `expected_revision`, absent on a first save) and the grant revisions (`expected_grant_revisions`) at save, and runs the in-transaction revoked/expired/given checks. A mismatch answers `stale`. A replayed apply answers `stale`.
3. **Class and entry names.** The paid operations are the third owner-allowable class `model_spend`; the cap change is the chain entry kind `application_cap_set`. Neither name needs to appear on the page; the audit label is a fixed word.
4. **Actor.** Recorded as `web:<issuer>|<subject-uuid>` from the session, source `owner_page` (council to confirm the per-kind pattern, Q-15). The page never sends an actor.
5. **Cap numbers.** Two numbers per (application, provider): `cap.amount` (USD, decimal string, at most 6 places, never a float, never null) and `cap.calls` (integer per UTC day); `cap.period` is `utc_day`, `cap.scope` is `application`; no device sub-cap; USD only. A cap of 0 (or no row) denies; the two cases answer different words on a call (`application_cap_missing`, `application_cap`).
6. **Refused above the organisation.** The save is REFUSED when the amount or calls exceed the organisation's daily spend or calls for that provider (`above_organisation_daily_spend`, `above_organisation_daily_calls`); the sum over applications may exceed it; the organisation's caps remain the ceiling at reserve time.
7. **Exposure.** `exposure.day_spend` and `day_calls` are always available; the split `settled/held/reserved` appears only when the ledger verifies `ok`, else the status word is `unavailable` and no figures are shown. The council has the `unavailable` word still to read (Architect: goes to the council).
8. **Lower, clear, revoke.** Raising applies from the next reservation. Lowering or clearing applies from the next reservation; existing reservations and holds are not cancelled or released and still count; new calls are refused until the UTC day rolls if the new cap is below current exposure. Revoking the allowance stops the next call at admission; a call already past reserve is not cut. No promise of cancellation, refund, recall, or a measured delay.
9. **Not available yet.** The versioned JSON schema is unissued (field names above are the proposal); the organisation-figures read definer is UNKNOWN until the venue; no sums of reservations are reported unless verified.

## What the UI seat's text lacks (from the diff, to add on your side)
Typed confirmation (two values, rules above); the `reauth` state; the calls-per-day number; `change` classification (`sets_first | raises | lowers | clears | unchanged`); `warnings` (`no_organisation_cap`, `below_current_exposure`, `clears_allowance`); `held_earlier`; per-provider caps.

## Not verified by me
All backend behaviour is unverified until an ENG-UK venue run; the council has not yet read M-D and M-C as text; I did not read the council's own record files, only the relayed mail text.
