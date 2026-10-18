# List-health policy v2: the three-newsletter rule

**Status:** PROPOSED for the council, on the operator's ruling of 2026-10-14 (`RULING-newsletter-list-health-v1-2026-10-14`, sha256 `bd0dd82c2150c7e3...`). v1 (sha256 `02bd3bfdeb699073...`) stays unchanged; where v2 differs, v2 governs.
**Nothing was changed, removed, sent or paid.** No subscriber data is in this repository.

## 1. What the operator decided

- **No click tiers yet.** The lists were not mailed for a long time, and Prof Rod's addresses were collected at events and never mailed, so past engagement cannot sort anyone.
- **The three-newsletter rule.** Each list gets **one announcement, then three newsletters**. Anyone who **opened or clicked none of the three** is removed **automatically**. Zeonewsroom reports the counts to the operator, through the Architect, after each removal run.
- **Per platform.** **Kit: delete** the removed contacts (Kit bills by contacts stored). **HubSpot: never delete**; create a **new pruned list for each send**, and the history stays in HubSpot (it belongs to the Rasa license).
- **Address checking before the first send:** yes in principle. First cite what Kit and HubSpot already check; recommend a service only for the gap, with two quotes; nothing is paid without his yes.
- **Rasa's sending setup:** HubSpot is already configured to send. Check read-only whether it is a dedicated subdomain; if not, tell the Architect, and nothing changes without a further ruling.
- **The standing rule (agreed):** after the first three newsletters, six months without an open or click means one "still want this?" email, then stop mailing; reviewed every quarter.
- **The safety limits stay.** Every send still gets his preview first (the human final touch).

## 2. The rule, made exact (details proposed here; the operator may change them)

1. **Who is in a run.** A contact is **eligible** only after it was sent the announcement and all three newsletters (delivery recorded by the platform) and at least **14 days** have passed since the third. A contact who joined later gets its own announcement and its own three; a contact who bounced or complained is already handled by the platform; an unsubscribed contact is already out.
2. **What counts as engaged.** One open **or** one click on any of the three newsletters (the announcement does not count). Apple Mail opens messages by itself, so opens over-count: the rule keeps a few people too many rather than removing real readers.
3. **The count before the removal.** Each run first writes the **dry-run count** (eligible, engaged, to remove) and the digest of the id list. The run is **refused and reported instead of executed** if (a) any of the three sends did not reach the whole eligible group, (b) engagement data is missing for any of them, or (c) the removal count differs from the dry-run count. There is no per-batch approval; these refusals are the guard.
4. **Kit.** Removal is a **delete**, which cannot be undone. Before it, the SHA-256 of each normalised address goes on the **do-not-re-add list** held outside Kit (v1 rule 6), so an old import cannot bring a deleted person back.
5. **HubSpot.** Nothing is deleted and no contact is set to non-marketing by this rule. A **new pruned list** (the engaged contacts plus those not yet eligible) is created for each send, and the send targets that list only.
6. **The report.** After each run: list, eligible, engaged, removed (Kit) or left out (HubSpot), the digest of the id list, and the stop-rule readings. It goes to the operator through the Architect.

## 3. Address checking before the announcement

- Neither platform documents a check of an address before the first send; both react only after a hard bounce (`platform-checks-v1.md`). For lists never or long unmailed, that is the gap.
- A verification service is recommended for the gap. Two written quotes come after the list sizes are known. Nothing is paid without the operator's yes on a quote.
- The service receives every address, so Rasa's privacy owner clears the processing before any upload of the Rasa list; the same care applies to the Prof Rod list.
- On Kit, ask Kit support before the announcement whether a never-mailed event list can be sent to (Kit's import guidance expects subscribers "engaged in the last 12 months").

## 4. Stop rules

Complaints at 0.3%: stop all sending. At 0.1%: hold the volume. Hard bounces at 2%: stop that group. **Flag for the operator:** HubSpot itself can suspend sending at a 0.1% spam rate (and 5% hard bounces, 3% unsubscribes). For the Rasa list the recommendation is to hold at 0.05% and stop at 0.1%. The ruling keeps the limits as proposed; this is a recommendation only.

## 5. What does not exist yet (the rule cannot run until it does)

| Needed | State |
|---|---|
| Per-contact opens and clicks for the three sends, on Kit and on HubSpot | no operation; zeocore's Kit client covers broadcasts, segments and sequences, and the HubSpot client has no contact or list management |
| Kit: delete a subscriber | no operation (Kit's API has an unsubscribe; a delete endpoint was not found) |
| HubSpot: create a list of contacts | no operation |
| A read-only check of Rasa's sending domain | no operation (a HubSpot admin can read it in a minute) |

Under the requester-implements ruling, Newsroom proposes these operations to ZEOconnect and ZEO Runtime, which own provider writes and reconciliation; Newsroom does not write to a provider. Until they are admitted, the operator or a platform admin runs the removal in each app from Newsroom's counted id lists, and the "automatic" part is a Newsroom-computed list, not a Newsroom action.

## 6. Not approved by this document

Any send, any removal, any import, any payment. The operator's ruling and the council's review of this text come first; each send still has his preview.
