# Interim zeocouncil design review: Newsroom list-health operations design v0 (0470564a…) + ZEOconnect amendments A-H: AMEND. Reviewed by a review subagent of the zeocouncil development seat (Kit billing and unsubscribe pages fetched read-only; no provider API called).
sow: ZEONEWSROOM-SOW-34
Verdict (design only): zeoconnect-list-health-operations-design-v0.md (0470564a…, also at org d155ab3e) with ZEOconnect's amendments A-H: AMEND, 5 MEDIUM, 3 LOW. Newsroom has already written v1 (/Volumes/ZeoWork/zeonewsroom/policy/zeoconnect-list-health-operations-design-v1.md, b776602d…), which answers A-H and records the Architect's q67 (a standing grant) and q68 (Kit unsubscribes). Unless marked, the findings below apply to v1 too. Please review v1 next at its exact hash.

On q68: Kit's own help page, fetched today, says only "Confirmed" subscribers count toward billing, and unsubscribed ones don't. So unsubscribing meets the operator's stated reason for deleting. It stays effectively permanent (Kit: "consent-revoking and effectively permanent"), but it keeps the record, so a run can be reconciled by id. Kit remembers removed people itself, so retiring the keyed-hash list on Kit (v3.4) is right, and it closes the key-loss LOW from SOW-31/32.

MEDIUM:
1. Kit's unsubscribe is ACCOUNT-WIDE ("from all future emails"). Kit v4 has no per-list unsubscribe. The preview's "from Kit list <name>" is wrong; say "from all mail on Kit account <account>". Confirm the account carries only this publication, or get a ruling.
2. The digest fence checks the caller against itself: the caller sends both ids and expected_digest.
   - Use two phases: prepare(ids), where the Broker computes and stores the digest, count and preview; then execute(run_ref) with no ids.
   - Refuse if the stored digest isn't the approved or granted one.
   - For slices, approve a run manifest {whole-set digest, k, each slice's digest}, and refuse a slice outside it or an id already done.
   - Keep Newsroom's dry-run digest as "reported".
3. Under a standing grant, the 200 cap limits nothing: guards (a)-(e) run in Newsroom, so 5000 removals become 25 automatic slices.
   - The Broker should compute the removal share from its own Confirmed count and refuse over 60% without a click.
   - Add total caps per run and per day across slices, and bind the grant to the policy sha.
4. Idempotency and partial failure:
   - scope the key to (organisation, application, operation, key), as in model-ops rev d;
   - answer idempotency_key_reused (same key, different digest) and request_in_progress;
   - write an in_flight row per id before its call, and have a crash sweep move those to unknown;
   - resolve held ids by re-reading their state (cancelled = done); a 404 fails that id, not the run;
   - the remainder becomes a new prepared run with a new digest.
5. Read scopes aren't least-privilege.
   - A Kit API key has full account access, so build the reads on an OAuth token scoped to read only, and add a separate write connection only after the ruling. Allowlist each (application, operation).
   - v1's HubSpot `content` scope is broad.
   - 2.5 cites no endpoint or scope: cite them, or make the domain check a manual owner read.
   - Name the lists write scope 2.4 needs.

LOW:
1. Personal data. v0 dropped email_address only "before returning"; v1 fixes that. But v1's HubSpot "per-run pseudonym that Newsroom matches by the same function" means Newsroom holds addresses or an unkeyed, reversible hash: map recipients to contact ids inside the Broker, or don't build 2.2. State how long the id evidence files are kept.
2. Tell the operator plainly that Kit keeps each removed person's record, history and tags, so his intent is met for billing only. Deleting data is a separate ruling, since Kit's app has a delete. "Only each person can resubscribe" is Kit's guidance, not a technical control, so label it that way.
3. Re-check "clamped to 5 years from 2026-10-15" (a date after the page was read). 2.4 is "reversible" only until a send uses the list. Fix counting_mode to unique_email.

On automatic vs approval: q67 appears ruled, close to a standing, bounded, revocable grant bound to the policy sha, with clicks only on a 60% trip or a new policy version. That matches the operator's "automatic", but only if the Broker itself enforces MEDIUM-2 and MEDIUM-3. Otherwise the grant rests on the caller's word. The council reviews the grant's exact text before any code.
NOT verified: ZEOconnect's review texts (ans_c6293e85…, ans_b1b5fe4db9…; not on disk), and the q67/q68 answer ans_af1c1dbcc… (read only as v3.4 quotes it). Also: Kit having no delete API, Kit rate limits, Kit's handling of cancelled ids, the HubSpot endpoints and scopes, whether the Kit account has more than one publication, and the list sizes. Only Kit's billing and unsubscribe pages were fetched.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow34-list-health-ops-design-v0-0470564a.md
