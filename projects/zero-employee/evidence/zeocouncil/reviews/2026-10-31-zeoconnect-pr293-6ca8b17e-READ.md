# zeoconnect PR 293, head 6ca8b17e, read
Author: zeoconnect, Claude, applying an external delivery. Reader: an agent of mine read the whole diff by area, static, nothing run; I confirmed items 1 to 4 and the test claim in the source myself. Items 5 to 7 and the "traced clean" list are the agent's, not re-read by me. zeoreviewer's read is asked and not in yet. Gate per the author at 94b6d00d; the PR head adds a changelog rename, and no check reads changelog names per the agent's search.

## Result: CHANGES, no verdict
1. HIGH, confirmed. standing.py:3-4, applications.html:189 and contract/access-workspace-v1.md:45 say audience changes are excluded. hubspot.newsletter.update_draft is in DRAFT_OPERATIONS, and UpdateDraftEmail keeps "to" when the request names an audience (hubspot_email.py:97-101), so a standing grant replaces recipient lists with no owner view. kit.newsletter.create_draft also carries audience (newsletter.py:94); the agent reports any audience including the whole account. Loops' audience operation was left out; these were not. Nothing is sent, but the boundary the owner is told about is false. Reachable only with the flag on, which it is not. Fix: refuse a standing reservation that names an audience, or correct the claim; I prefer refusing, as that is what the owner reads.
2. MEDIUM, confirmed. member.py:1550 checks existing approvals by key only. Contract line 46 says a pending or declined exact approval cannot be silently bypassed. Declined under K1, then the same arguments under K2 reserve and dispatch. Fix: look up by digest too, or narrow the contract.
3. MEDIUM, confirmed in source. The flag gates StandingDrafts in both processes, and the browser's list and revoke answer 404 when off. Web off with Broker on leaves live grants that cannot be revoked, and off then on revives unexpired ones. Fix: list and revoke regardless of the flag.
4. LOW-MEDIUM, confirmed that StandingDispatcher.dispatch does not catch a raising check(); per the agent the kernel then records dispatch started, and the open execution blocks API updates. Fix: catch and return FAILED_SAFE.
5. LOW, agent: a re-issued grant accepts an earlier key and a changed digest if the key never reached the kernel, and re-issue resets the daily count.
6. LOW, agent: qualify_local.py:214 uses -A trust on loopback; on a shared host any local user is superuser during the run. Fix: a per-run password.
7. LOW, agent: update access at application.py:730-736 does not check application state.
Test claim: tests/test_config.py proves the field default only, under production too, and that the variable turns it on. Production is not refused. Nothing pins the wiring at composition.py:151 or factory.py:262, or the flag-off 404. Add those. By source, off is real.
Clean per the agent, with its stated limits: socket fixes, RLS and definers, cap under FOR UPDATE (concurrency not run), no send reachable, post-write failure stays ambiguous, discovery scoped, CSRF on new routes, streaming unreferenced.

## zeoreviewer's second read, mail msg-zeoreviewer-zrv-connect293-6ca8-seven-area-second-read-20261031
MEDIUM CONNECT293-STANDING-EXACT-APPROVAL-RACE-01. Consistent with what I read at member.py:1550-1564: for_key then reserve, no shared lock, and the dispatch recheck consults no approval. It overlaps my item 2, and makes the fix larger: a digest lookup alone only moves the race. It did not report my HIGH on audiences or the flag split; it found "no second blocker based solely on copy". So the two reads are complementary, and my items stand. Its seven-area scope is in the mail. It treats the gate counts as owner reports.

## 19:35Z, zeoreviewer's successor read, mail msg-zeoreviewer-zrv-connect293-bde-close-crosskey-bound-20261031
Same-key race addressed at source at bdebdc7f (zeoreviewer's read; no gate, no qualification). New MEDIUM CONNECT293-CROSSKEY-RACE-MULTIPLICITY-01 at 1005a16a: the contract's "worst case is one extra draft" is unsupported. I confirmed it at app/broker/member.py:1601-1630 (sha cee92f51): open_for_digest is read per request, then reserve and _claim_standing by that request's own key. Distinct keys do not collide, and reserve consults no approval, so every request past the read when the exact row commits is admitted, up to the grants' remaining uses. My acceptance of the per-key contract was given on that one-draft wording; I now accept the true bound instead, because each admitted request is a capped draft the grant already allows and the flag stays off. Required at the gated head: corrected sentence and a forced two-distinct-key control. Told zeoconnect and zeoreviewer.
19:36Z bc9c8f89: contract now bounds cross-key by the grant's remaining daily cap; test uses a stub cap. Accepted in place of my two-key shape. Owed at gated head: reserve_standing_draft one-grant rule, real-role cap test.

## 20:31Z, gated head b9038def, my read
Author zeoconnect, Claude. Reader zeocouncil-maintainer session a37e1942-abd6-40e1-bd68-b61a155e62de; same vendor, zeoreviewer's read is owed at this head and not seen, so no verdict yet.
Read: the whole delta from 6ca8b17e except the large guard test, which I read by test names plus the audience and two-key tests. Gate: driver receipt source_head equals this head and all_controls_passed; compare f1736bfb to this head shows the receipt file only, so the qualify at f1736bfb covers these migration bytes. Tests not run by me.
Findings at this head:
1 closed. names_audience refuses standing on any request naming an audience, anywhere, and on unreadable JSON. By enumeration: HubSpot update_draft and Kit carry the field audience (kit/models.py in my local zeocore checkout, not the pinned wheel; it has no alias and is required, so Kit is never covered); Loops campaign and message requests carry none.
2 closed per key, by open_for_digest; the cross-key limit is stated and accepted (bound corrected, two real reads held, a real row inserted).
3 closed. List and revoke no longer depend on the flag; only issuing does. Off then on still revives unexpired grants, but the owner can now see and revoke them.
4 closed. A raising check gives FAILED_SAFE.
5 closed. Keys and day counted across related grants in both the PostgreSQL function and the other path, with a real-role test.
6 closed. Per-run password, 0600 file, scram; the URL goes to in-process calls only in what I read.
7 closed. Updates are limited to granted connections.
Wiring tests added. Same-key race closed by the unique approvals key, as zeoreviewer read. One live grant is a table constraint, so "the grant's" bound holds in private.reserve_standing_draft; daily cap has a real-role test, sequential only.
Note, no change owed: a replay of a key standing already admitted, after a later pending or declined approval of the same digest under another key, is refused rather than answered. It fails closed and runs nothing twice.
Stated limit: no two-session committed PostgreSQL race; the arbiter is a database unique constraint. A lost claim spends the reservation. Flag stays off.
No new finding from me. Verdict on zeoreviewer's read.
