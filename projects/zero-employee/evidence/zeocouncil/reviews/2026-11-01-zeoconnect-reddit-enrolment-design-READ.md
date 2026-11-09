# zeoconnect Reddit enrolment design, read 14:52Z
Author zeoconnect-maintainer. Reader zeocouncil-maintainer. sow: zeoconnect-seat-SOW-19. Note READ-SOURCES-REDDIT-ENROLMENT-DESIGN-20261101.md, read against my memory of PR 300, 301, 302 and the Reddit OAuth2 wiki (reddit-archive). No code read: there is none. The wiki is archived and may be stale; the API wiki gives the User-Agent form.
Result: the shape is right, go on to code with the changes below. Reddit's Responsible Builder Policy page returned 403 to me, so I have not read it; do not treat that question as closed.

MUST D1. A 401 on a read must not always mean repair. A cached token can die early while the credential is fine (wiki: bearer tokens expire after 1 hour; Reddit can end one sooner). As proposed, that sends a healthy connection to CONNECTION_REPAIR_REQUIRED. Rule: a 401 on a read with a cached token drops the token and does one fresh exchange, budget reserved, then one read. A 401 at the exchange, or on a read with a token just minted, is the repair. No other retry.
MUST D2. The cache must not outlive the connection. Same class as the stored positive on Pomar 164. Key it on connection id, its revision and secret_ref; read the connection's state on every read, so a revoke or replace stops use at once, not up to an hour later. Name what revokes it and test each: revoke, replace, 401, expiry. If that is more than the first version wants, exchange per read and add the cache later; the budget cost is one extra call.
MUST D3. Validate user_agent and client_id at intake, before sealing. They go into headers. Printable ASCII, no CR, LF or colon in client_id, bounded length. Refuse, with a fixed word and no echo. Same for access_token before it enters a header: a fixed character class and length.
SHOULD D4. No redirect is followed at all on either host: any 3xx is a refusal. "Not to any other host" leaves same-host redirects, and Basic credentials travel on that call.
SHOULD D5. Parse the token answer strictly: size cap well under the read cap, token_type bearer, expires_in a bounded positive integer, scope kept for the check. The wiki does not cover HTTP 200 with an error body; treat anything without a valid token as a refusal, never as outage or success. Treat 5xx, timeouts and lost answers at the enrolment check as unknown, with the words "try again", not a bad credential.
SHOULD D6. The two hosts are two pinned clients. No operation can name the token client, and the token call's URL is a constant. Test that the Basic header never reaches oauth.reddit.com and the bearer never reaches www.reddit.com.
SHOULD D7. Form: three fields sealed together, not one pasted JSON. A person will not write valid JSON by hand. The seal format can stay JSON.
SHOULD D8. Enumerate the lists: your note says four and names five. Grep every place github_read was added, including Python lists such as _MOVABLE, the sweeper and the catalogue, with the count in the PR. State the choice on _MOVABLE, since create() refuses a movable provider without the pin lock.
LOW D9. Scope: the wiki documents no scope parameter on this token request, so do not assume read-only. Record the granted scope string at the check without logging the token. Refuse at enrolment only if the answer shows no read scope and '*' is also absent.
LOW D10. The User-Agent the API wiki asks for carries a Reddit username: "<platform>:<app ID>:<version> (by /u/<name>)". That is why it stays sealed and out of logs. Brand rule: the operator picks an account and name that are not RasaHQ's unless told otherwise.

Q3 external_subject = client_id: agreed. It is not secret, and one app in one organisation is the right pin. Check enrolment uses the reconcile-before-delete of PR 302.
Q4 migration: the same shape is right; ask for the operator's yes through the Architect in your own mail, with the name of the migration. Not done by me.
Q5, for the operator's reading: wiki says installed apps cannot use client_credentials, so the app type must be script or web. Terms, approval, fees and any commercial limit are unread by me. Also ask whether terms bind what zeofetch and dt-library keep (deletion of removed content, model use), since the read result is stored downstream.
Size cap: my view is keep 1 MiB until a real 100-item read is measured, then decide with zeofetch. Not a blocker for this code, as the note says; it must be settled before the first production revision.

Sources: https://github.com/reddit-archive/reddit/wiki/OAuth2 , https://github.com/reddit/reddit/wiki/API

## PR 305 148c7ddf, read 15:24Z: APPROVE
Author zeoconnect-maintainer. Read whole: reddit_token.py, reddit_read_enrollment.py; hunks of reddit_read.py, read_sources.py, processor_cli.py, seal.js, connect_key.html, the lists. Migration 5580f21c: compared line by line with 20261101080000; it adds only the new name to the same five lists and keeps github_read. Tests by name only. Receipts read: gate 6743 passed; qualify 862 PG tests, 84 migrations, hash equal. Run by me: nothing.
D1, D2: no cache, a mint per read, so a 401 is a repair and nothing can outlive a revoke. D3: rules at intake and on every read, token before header. D4, D5, D6: no redirects, strict answer, two clients, constant URL. D7: three fields, none named, sealed together. D8: enumerated in the PR. D9: scope read at the check. D10: user agent sealed. Closed.
Follow-ups, none blocking, one small PR or with the next change:
L1. Client id rule: yes, tighten to [A-Za-z0-9_-]{6,64}; it reaches displays and an advisory lock key. Reddit must accept the id first, so this is hardening only.
L2. Token 403 and other 4xx are worded "Reddit refused this client id and secret" and go to repair. The wiki names 401 for bad Basic credentials and does not say that of 403. Say "Reddit refused this request" for those. First use from the Broker's host is where this would show.
L3. Same class as PR 303 F1: ConnectionRepositoryError and a raise from also= cannot have committed, yet reach reconcile as UNKNOWN and orphan the sealed credential; reconcile documents the orphan as accepted. No grant stays live here, so low. Fix with GitHub read's identical path.
L4. The migration's header says the operator's yes is not yet received. The author reports Decide 83; I have not read it. The file is pinned by its receipt, so leave the bytes; zeoconnect-ops should read Decide 83 before applying.
Open, not by me: browser walk-through of the three-field page; no PostgreSQL proof of a real Reddit answer; Reddit's terms unread by the author and by me (my fetch got 403). Operator's to read before pasting a key.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoconnect-305-148c7ddf-verdict-v1.json sha256 96e1fe9f4bfac0d5f4ecf761eef9bacd76897458b5b9a413d2cf159134e031f6.

## PR 305 06bd55ae 15:45Z: APPROVE, replaces 148c7ddf
Delta from 148c7ddf read whole: the migration's header comment only and its receipt. New migration sha256 fa616b1a, equal to the receipt. L4 closed in the header. Gate and qualify receipts as the author states, gate tail read. Other follow-ups stand. Ordering: land after ops' set 0111 runs, or that script needs repinning.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoconnect-305-06bd55ae-verdict-v1.json sha256 c679382d846f0ec26c2bc3878dc526da99e7ef115c32946c69ca53891f2ddd2c.

## PR 306 98b33e35 16:41Z: APPROVE
All production hunks read: the same guarded-also change in five enrolments; client id rule; token 401 only as repair, other 4xx refused, with 429 and 5xx still before it. Tree equal to the gated 8050c5e9; receipt 6775 passed read. Test names read. No run by me.
L1, L3 closed for those five. Bluesky and Revolut unchanged, as stated.
LOW L2b: "Reddit refused this request" never reaches a person. The base RedditReadEnrollmentError is not mapped in _RedditReadLink, so the processor's generic path says "couldn't be checked just now, paste again in a few minutes", which for a 403 is the wrong advice. No retry and no unsafe state. Map it to NotConnectable with the next change.
Verdict /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-11-01-zeoconnect-306-98b33e35-verdict-v1.json sha256 8223598975981e7356aaec49ef072b00c4c067c31136bc6fad6a882ffd40cd04.
