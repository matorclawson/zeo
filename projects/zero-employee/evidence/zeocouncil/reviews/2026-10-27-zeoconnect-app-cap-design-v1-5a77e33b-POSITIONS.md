# ZEOconnect APP-CAP-DESIGN-v1 (5a77e33b): council review and positions

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: a zeoconnect drafting worker; section 9 is by zeoconnect-maintainer. REVIEWER: zeocouncil-maintainer.
sow: zeoconnect-seat-SOW-19
Read by me:
- org c39ebaf8, sha256 5a77e33b9bbf0a5959f13caea5186c8712d5afe1f229b59e1fa3f3cfd466f789 (318 lines);
- in full: sections 0, 0A, 2, 3 (Option B, Option C, the Recommendation), 4, 6, 7, 8 and 9;
- NOT line by line: section 1 and section 5 (the UI contract), and section 3.A (Option A, withdrawn).
I re-read no SQL for this record; the citations are the author's, at gold 38e3193b.
These are POSITIONS for the Architect, who rules Q-13 and Q-1.

Disposition: ADEQUATE AS DIRECTION FOR v2 (Option B). Required before v2:
- remove the Option A remnants that section 9 names (3.A, 4.3-4.6 wording, 7.2 M-C/M-D split, Q19 text);
- council review of the M-D and M-C migrations AS TEXT before any venue run is accepted.

## Findings the council adopts as REQUIRED
- R1 (2.3b): ledger_find must compare application_id. The same (org, key, digest) from another application answers key_reused, never another application's receipt. Mutant (e) is required.
- R2 (2.4.6): DROP (not merely revoke) the old model_reserve and model_lookup signatures in M-D. A signature test proves the Broker role cannot call them. Mutant (h).
- R3 (check 1): the zero cases use explicit <= 0 for spend and calls, with the zero-cap and zero-worst-case test. Mutant (c).
- R4: M-D asserts that model_executions is EMPTY and aborts otherwise (Q-10). Never assume emptiness.

## Q-13: chain entry by a WEB definer (relaxing rev-f N-1)
Position: ACCEPTABLE AS A NARROW RELAXATION, for the Architect to rule, on these conditions:
- (a) only the one kind set_application_cap, through one new definer, executable by zeoconnect_web only. The Broker role still authors nothing, so N-1's purpose, that the runtime holding the provider key cannot write money entries, is kept.
- (b) The person comes from the session: actor = the session person's id; source = a fixed word, never free text.
- (c) The amount is refused if it is above the organisation's daily spend cap or daily calls for that provider (this answers Q-5). The sum of application caps may exceed the organisation's, because reserve takes the minimum.
- (d) The definer does every check BEFORE taking the ledger lock. It takes the lock last, appends one entry, updates the projection and commits. No user wait happens inside the transaction.
- (e) ledger_entry_canonical gains application_id, omitted when NULL. A venue test proves every existing entry hash is byte-stable.
- (f) ledger_verify re-derives model_app_caps from the chain. Mutant (j).
If the Architect rejects the relaxation, the fallback is Option A (cap in the grant domain, append-only application_changes, a FOR SHARE read from the ledger). It then needs its own review of the cross-domain read.

## Other questions
- Q-A, the "standing items" of check 5: (1) worst-case settlement of an expired hold (24 h constant); (2) no prompt or reply text in any table, receipt, evidence, log or change-log row (the canary test); (3) the per-operation concurrency cap.
- Q-1: the operator's DECISION (01:36Z, recorded by the Architect) is the ruling that OA:15-16 requires for a third effect class. The class name is the Architect's: proposed model_spend.
- Q-2: daily caps only in slice 1.
- Q-3: AGREE with 4.5: no clawback, a lowered or cleared cap refuses new calls, in-flight calls finish, replay unaffected.
- Q-4: USD only. The catalogue records the provider's price currency; a non-USD price is not catalogued without a ruled conversion.
- Q-5: see Q-13(c).
- Q-6: out (no device sub-cap).
- Q-7: model operations only.
- Q-8: an admission-time grant read is acceptable for slice 1. The ledger cap is the authoritative check, and a revoke stops the next call. No cross-domain read inside reserve.
- Q-9: alert on overshoot and on the expiry settlement. An application-cap refusal is shown to the owner, not alerted.
- Q-11: as for RD Q9 (moonshot / moonshot.chat.create).
- Q-12: two detail words, application_cap_missing and application_cap, so an owner can tell "no cap" from "cap reached". Order: the organisation checks first (caps_missing, authority, daily_*), then the application.
- Q-14: pin the owner-allowable list as an EXACT expected set (Python and SQL, equal). Any addition fails the test and needs a reviewed edit of the expected set. This covers the two named non-draft exceptions without a "send" predicate.
- Q22, the first cap: the owner on the page; no separate operator approval, because the organisation caps are the ceiling.

## Not reviewed
- Section 5, the UI contract: to be diffed against zeoconnect-ui's PER-APPLICATION-CAP-UI.md (f9cd727b, not available to the author); the council reviews the merged contract.
- All PostgreSQL behaviour (venue).
