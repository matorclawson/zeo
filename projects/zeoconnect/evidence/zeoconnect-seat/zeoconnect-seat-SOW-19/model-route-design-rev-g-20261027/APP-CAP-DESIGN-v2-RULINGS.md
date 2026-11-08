# APP-CAP-DESIGN v2: rulings folded in (addendum, add-only)

sow: zeoconnect-seat-SOW-19

Base: `APP-CAP-DESIGN-v2.md` (org 558b34b2c24868331a7e6849755518172c5711e2, sha256 0fa1a0eab5831b9a0db3556268a08a9d466e691baa935a18490f6bdecc19958f). This file does not edit it; where they differ this file wins. Written 2026-10-27 about 02:15Z. Sources, each read in full by me: the council's reading of v2 (`ans_e05890385b7513ba`, record 39ed7e12, relayed text only; I did not read the record file) and the Architect's rulings (`ans_572ef947f2e9560a`).

| Item | Ruling | Source |
|---|---|---|
| Q-16 lock | L1. A chained entry holds the organisation's ledger row; the purpose is met when every check and the grant writes come BEFORE the lock, the head lock is taken last and held only for the short append, then commit, never across human time. `model_reserve` reads the application's cap row WITHOUT a lock (correct because a cap change applies to new reservations only); this removes the deadlock. "Org cap, app cap, day" is a CHECK order, not a lock order. L2 not needed. | Architect; council |
| A1 org `0 + 0 > 0` trap | Fixed in the SAME migration (M-D): explicit `<= 0` refusals for the organisation's daily spend and calls (`20261016050000_model_ledger_part2.sql:186-193`), with a test and a mutant that must die. A correctness bug, not a policy change. | Architect; council (REQUIRED) |
| Q-15 actor | `web:<issuer>\|<subject-uuid>` from the session, a per-kind pattern check, source `owner_page`. Goes to the council. | council (Architect: to the council) |
| Q-17 typed confirmation | **Differs:** the Architect says the owner types the application's NAME AND the new cap amount to confirm; the council said the new daily spend amount exactly as shown, never compared against the application name, required to allow a spend operation and on any raise, not on lower or clear. The Architect's later ruling is what I issue to the UI, and I have asked both to confirm the name check (this seat's rule: no one-click destruction, named confirmation). Whether the name is required on a lower or clear is open. | Architect; council |
| Q-18 revision binding | **Differs in wording:** the Architect says drop the revision binding from the UI request because `applications` has no revision column, and say so in the UI contract; the council said bind on the cap and grant revisions plus in-transaction revoked/expired/given checks. Reading both: no application revision is offered; the backend's own cap revision (the head `application_cap_set` entry) is still compared at save (compare-and-set `expected_cap_revision`) and the in-transaction checks stay; the UI request carries no application revision. To be confirmed by the council. | Architect; council |
| Exposure word | The `unavailable` exposure status word goes to the council. | Architect |
| Section 6 (UI contract) | Accepted by the council; issued versioned to zeoconnect-ui after Q-16 (now ruled) with these amendments: typed confirmation per Q-17 above; no application revision (Q-18); `unavailable` exposure word pending the council. | council; Architect |
| P3 venue | Measure the `ledger_verify` cost per reserve; one shared SQL expression for "remaining"; a venue test that no reserve sees a grant without its cap. | council |
| Order | M-D and M-C are read by the council as TEXT before any venue run is accepted; then the venue run; the operator's migration yes for each; M-A first in the sequence. | Architect; council |

Class name `model_spend`, entry kind `application_cap_set`, refusal words `application_cap_missing` and `application_cap`, the 24 h expiry constant and the R1 to R4 requirements are as in v2.
