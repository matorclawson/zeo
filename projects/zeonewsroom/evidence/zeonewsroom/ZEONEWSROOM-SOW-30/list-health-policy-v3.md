# List-health policy v3: the three-newsletter rule, with its guards

**Status:** PROPOSED. Governs over v1 (sha256 `02bd3bfdeb699073...`) and v2 (sha256 `db6891603cafd3e2...`), both unchanged. Built on the operator's ruling of 2026-10-14 (`RULING-newsletter-list-health-v1`, sha256 `bd0dd82c2150c7e3...`) and zeocouncil's AMEND on v2 (`ans_4377042cbd1ddb2d`).
**Nothing was changed, removed, sent or paid.** No subscriber data is in this repository. **The announcement is not sent before the operator answers the consent question (section 8).**

## 1. The ruling (unchanged from v2)

One announcement, then three newsletters per list. Whoever opened or clicked none of the three is removed automatically; the counts are reported to the operator through the Architect. **Kit:** the removed contacts are deleted. **HubSpot:** nothing is deleted; each send goes to a new pruned list. Address checking comes before the announcement, with two quotes and the operator's yes. Every send gets his preview. The standing rule (six months without an open or click: one "still want this?" email, then stop mailing; quarterly review) is agreed. Stop rules: complaints 0.3% stop, 0.1% hold; hard bounces 2% stop that group. **HubSpot (accepted by the Architect):** hold at 0.05% and stop at 0.1% spam reports, since HubSpot itself suspends at 0.1%.

## 2. The cohort (changed: council LOW-1)

- **The cohort of a run is the list as it stood when the announcement was sent**, minus anyone who unsubscribed, bounced or complained at any time before the run. Contacts who joined later get their own announcement and their own cohort.
- A cohort contact who **did not receive one of the sends** (the platform records it as not delivered or suppressed) is **not eligible in this run**. It is neither removed nor counted as unengaged; it stays for a later run.
- **Eligible** = cohort contacts with a delivery record for the announcement and for each of the three newsletters.
- A run happens no sooner than **14 days** after the third newsletter. The announcement itself does not count as an open or click.
- **Engaged** = one open **or** click on **any newsletter sent up to the moment of execution** (the announcement excluded), not only the first three. So someone who reads the fourth is not removed.

## 3. The guards on an automatic removal (changed: council MEDIUM-1 and MEDIUM-2)

A run is a **dry run, then an execution**. The execution is **refused and reported, not run,** if any of these holds:

| # | Refusal | Why |
|---|---|---|
| a | Delivery data is missing for any send for any cohort contact (no record at all, as opposed to "not delivered") | a gap in the data cannot be told from "did not read" |
| b | Engagement data is missing for any of the sends | same |
| c | The **digest of the sorted id list** of the removal set at execution differs from the dry run's digest, after engagement is **re-read at execution** | someone engaged between the dry run and the run; a count can match while the people differ |
| d | **Tracking looks broken:** any send's open-or-click rate over the eligible group is **under 2%, or under a quarter of the median of the other sends** | if tracking failed on one send, the data is present but all zeros, and real readers would be deleted |
| e | The removal set is **more than 60%** of the eligible group | a tripwire: over it, refuse and report |

- **Refusals (d) and (e) are tripwires, not verdicts.** An event-collected list may truly have under 40% readers, so a correct run can trip (e). Then the operator decides in writing, naming the list and the digest of the id list; only then does that exact run proceed. No other override exists.
- The id lists are **platform contact ids**, not addresses. The digest is SHA-256 of the sorted ids joined by newlines. The manual interim path (the operator or an admin removes in the app) matches the **same digest and count** before it acts.
- Known cost, said plainly: readers whose mail client blocks images and who never click are removed as unengaged. This is the unsafe direction and (d) does not catch it. It is a cost of the ruling, accepted by it.

## 4. Removal per platform (unchanged from v2, one change)

- **Kit:** delete the removed contacts (Kit bills by contacts stored). Before deleting, their **keyed hash** goes on the do-not-re-add list (section 5).
- **HubSpot:** nothing is deleted and nothing is set to non-marketing by this rule. Each send targets a **new static list** (changed: the audience is fixed when the list is created, so a later change in engagement cannot alter that send's audience). The history stays in HubSpot.

## 5. The do-not-re-add list (changed: council LOW-2)

- It holds **HMAC-SHA256 of the normalised address, with a key held by Newsroom** (not an unsalted hash: an unsalted hash of an address is pseudonymous and can be reversed by guessing). The key is never in the repository or in a record; the Architect names where it is kept.
- **Where:** a private file on ZeoWork outside every checkout (`/Volumes/ZeoWork/zeonewsroom/private/do-not-readd/<list>.hmac`), readable only by the Newsroom seat. **Who can read the key:** the Newsroom seat and whoever the Architect names for custody.
- **How long:** while the list exists, then destroyed with it; the operator confirms or changes this.
- **What it does:** it blocks **imports** of a removed address. It does **not** block someone who signs up again themselves with double opt-in, and it must not.

## 6. The evidence (changed: council LOW-3)

For each run, under `/Volumes/ZeoWork/zeo-evidence/zeonewsroom/list-health/<list>/<run-id>/` (private; ids and counts, never addresses):

- `dry-run.json`: cohort size, eligible, engaged, to remove, the digest of the id list, the readings for refusals (a) to (e), the time;
- `execution.json`: the same readings re-read at execution, the digest, the outcome (executed, refused with the reason), the number removed or left out, the time;
- `report.md`: what goes to the operator through the Architect.

The records repository carries only the counts, the digests and the outcome, never ids or addresses.

## 7. Address checking (unchanged from v2) and what does not exist yet

See v2 section 3 and `platform-checks-v1.md`: neither platform documents a check before the first send; two quotes follow once the counts are known; the service sees every address, so Rasa's privacy owner clears it first; ask Kit support before the announcement about a never-mailed event list. The rule cannot run until ZEOconnect has read operations for per-contact opens, clicks and delivery, a Kit delete and a HubSpot static-list create; until then the operator or an admin removes in the app from the digest-matched list.

## 8. For the operator (not decided here)

1. **Consent basis.** The consent basis for the event-collected Prof Rod addresses is not recorded. A **confirm-to-subscribe announcement** (only people who click to confirm stay) would settle consent and deliverability together, at the cost of a smaller list. The three-newsletter rule and a confirm step can be combined. His call; the announcement waits for his answer.
2. **The ceiling.** Is a 60% tripwire right for an event list? If he expects most of a list to go, he can approve that run in writing when it trips.

## 9. Not approved by this document

Any send, any removal, any import, any payment. The council's re-review and the operator's answers come first.
