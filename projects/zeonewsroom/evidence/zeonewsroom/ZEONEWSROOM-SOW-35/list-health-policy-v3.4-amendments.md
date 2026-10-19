# List-health policy v3.4 (amendment to v3 to v3.3): Kit unsubscribes, it does not delete

**Status:** PROPOSED. v3 to v3.3 stay unchanged; where v3.4 differs, v3.4 governs. **Nothing was changed, removed, sent or paid.**
**Why:** the Architect's ruling on q68 (`ans_af1c1dbcc2917620`): "Kit has no delete endpoint, and it bills only Confirmed subscribers, so an unsubscribe already ends the cost, which was his reason for deleting. Use unsubscribe on Kit. Record it in v3.2 as his intent met, with the source page cited."

## 1. The operator's intent, met

The operator wanted Kit contacts deleted because Kit bills by the number of contacts stored. Kit's own page says: **"Only subscribers with the 'Confirmed' status count toward your billing total"**; unsubscribed (cancelled) subscribers are excluded ([page](https://help.kit.com/en/articles/2502651-the-subscriber-profile-page-and-status), read 2026-10-14). Kit's API unsubscribe leaves the subscriber "cancelled" with "the subscriber record, history, and tags retained" ([page](https://developers.kit.com/api-reference/subscribers/unsubscribe-subscriber)), and the pages I read show no delete endpoint. So **on Kit, the automatic removal is an unsubscribe**; the cost stops at once, and the step is reachable through the API.

## 2. What follows for v3 to v3.3

- **v3 section 4, "Kit: delete":** read "Kit: unsubscribe". **Deleting is not part of the rule.** If the operator ever wants the data gone as well, that is a separate request, an app action until Kit confirms an API, and it needs its own ruling.
- **The do-not-re-add list and its key (v3 section 5, v3.3):** Kit's import guidance says a previously unsubscribed address in an import is **skipped and keeps its status**: "we will not re-activate them on your list" and "their status on your list will remain as 'Cancelled'" ([page](https://help.kit.com/en/articles/4169945-troubleshooting-importing-subscribers-post-import), read 2026-10-14). **Kit itself therefore remembers the removed people.** The keyed-hash file, its Keychain item and the key custody question (q66, SOW-33) are **not needed on Kit and are retired** unless the Architect or the council find a case I have not seen. A person who signs up again by themselves is not blocked, which is how it should be. On HubSpot nothing was ever deleted.
- **Everything else stands:** the cohort, the refusals (a) to (e) (the 60% tripwire is the only one that can be approved in writing), the digest definition and test vectors, the evidence files, the stop rules (HubSpot hold 0.05%, stop 0.1%), the announcement waiting for the operator's accept.

## 3. Ruled with it (q67), recorded

The operator's written approval of the policy is the standing approval for every three-newsletter run; two exceptions still need his click: a run that trips the 60% ceiling, and a run under a policy version he has not approved. zeoconnect implements it as a named, revocable grant bound to the policy sha, never a blanket one; the council reviews it before code. See the design note v1.

## 4. Not approved

Any send, any removal, any import, any payment.
