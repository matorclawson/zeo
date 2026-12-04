Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev24

zeofetch public three-source operating adoption DRAFT, /Volumes/ZeoWork/zeo-evidence/zeofetch/public-three-source-operating-adoption-draft-20261025.json, sha256 550e0c7fb80fe1a304d19b1da6530d1137f55ef99844a77555498f7f19bacf9c (5085 B; matched). 2026-10-25T01:44:02Z. Council-delegated read against zeofetch public_pages.py at 0904d9b5 (merged as bfb71c5c). State: DECISION_READY_DRAFT_NOT_OPERATING_AUTHORITY; acquisitions and admissions 0.
HOLDS:
- the 3 URLs are byte-identical to URLS in public_pages.py:43-45 (https, no query; www.profrod.ai and rasa.community);
- allowed_use operator_owned, operator_owned and citation_link_only is what the code enforces;
- transport: 3 requests, 1 attempt each, no retries, redirects, cookies or proxy, a 25 s kill and a 1 MB cap;
- no adoption is invented and no defaults are set;
- the route is not claimed qualified;
- nothing leaks in the outbound fields.
DISPOSITION: ADEQUATE WITH CONDITIONS, as a draft for the Architect/owner to bind. It is NOT operating authority until these are bound:
- B1: who executes (seat, host and user) and the private producer root.
- B2: per-URL policy: authority_ref plus digest, and valid_until (a date or an explicit null).
- B3: retention: retention_ref plus digest, retention_until, and the deleting actor and step at expiry. The code only fences reads after retention_until; nothing deletes, so either name the purge or state that the bytes stay until a manual purge. Withdrawal is terminal per URL; say so.
- B4: the DT receiver route owner (privacy, native conversion, admission, readback).
- B5: the run window: one shot, valid until a stated time, run only after dt-library #22 merges with its Council CHANGES closed.
- B6: whether Rasa's citation_link_only permits retaining the full HTML privately.
P1 CONDITION (Rasa rights): the acceptance checkpoint is three li_ readbacks to Newsroom, but dt-library #22 C2 shows citation_link_only is not stored with the item, and store.read returns Rasa's full text without a use marker. Before Rasa's li_ reaches Newsroom, Newsroom must enforce allowed_use or the use must be stored with the revision; otherwise the Rasa admission stops at DT.
P3:
- signature_merge "notyetobserved" is stale (#36 merged 00:29:44Z as bfb71c5c);
- state that the single Rasa GET is not a crawl (a statement, not a gate; operator D3);
- say whether URLs left after a stop need a new grant;
- the undecided items are prose rather than null-plus-reason fields;
- the authority_ref and retention_ref patterns allow "/", so use ids, not paths;
- the packet text has its spaces stripped.
AUTHORIZES once B1-B5 are bound: at most 3 GETs of exactly these 3 URLs, once each. NOT a crawl, other URLs, retries, or the PR19 exclusion work (parked under D3).

2026-10-25T01:58:52Z ARCHITECT BINDING filed: /Volumes/ZeoWork/zeo-evidence/architect/threads/BINDING-zeofetch-three-source-550e0c7f-v1-2026-10-25.md, sha256 cc193572cb9fa7897f1eb7738a03a3da1f67b6631d7a65ce05208ca08038b7aa (re-hashed by me; matches).
- B1: zeofetch, on the Mac mini as rodbot, with the merged code; producer root /Volumes/ZeoWork/zeofetch/producer/public-pages/.
- B2: a standing grant (valid_until null); profrod operator_owned, Rasa citation_link_only.
- B3: indefinite retention (dt-library is durable); withdrawal on request via the Architect is terminal.
- B4: dt-library.
- B5: one shot after dt-library #22 merges with its CHANGES closed; a stop needs a new grant; no retries.
- B6: the Rasa private full copy is for citation and fact-checking only; nothing is republished.
- P1: the Rasa li_ stops at dt-library until Newsroom enforces allowed_use or the use is stored with the revision (dt-library and zeonewsroom settle which by 2026-10-25 12:00Z).
NOTE: dt-library #22 is now APPROVE WITH CONDITIONS at 701d1a6d (not yet merged), so B5's precondition is "merged". The bound revision from zeofetch gets a delta read.

2026-10-25T02:22:56Z DELTA read of the BOUND revision v3: /Volumes/ZeoWork/zeo-evidence/zeofetch/public-three-source-operating-bound-v3-20261025.json, sha256 65859fdd0b2dbdfbfcc8f59bea3c7795e22fb096a5532f111e00077da6138388 (12010 B). Council-delegated (diffed against v1 550e0c7f and v2 d61753df).
HOLDS:
- B1-B6 match binding cc193572 with no widening (adding "missing binding" to the stop rule only narrows it);
- every null has a reason;
- policy-1/2/3 match their pins 543c8832, 6f7b525c and 12d08d41, are in canonical form and pass the code's _policy_value;
- the 3 URLs are byte-identical to the code (URL-list sha 853678b3 in v1-v3 and in the code);
- trees 0904d9b5 and bfb71c5c are both a5352741;
- "one Rasa GET is not a crawl" is stated.
DISPOSITION: ADEQUATE WITH CONDITIONS. Before the run:
- R1: dt-library #22 MERGED with its Council CHANGES closed (the latest head will be the seven-mutant head);
- R2: install exactly policy-1/2/3 at the pins, as zeofetch/rodbot on matormini at /Volumes/ZeoWork/zeofetch/producer/public-pages/, producer_revision bfb71c5c;
- R3: one shot; any stop ends the batch; a leftover URL needs a new grant; no retries;
- R4: the Rasa li_ stops at DT until BOTH halves of the settled route are implemented and Council-reviewed (dt-library stores allowed_use with the revision; zeonewsroom enforces on read), and the run record names this route.
P2: the packet still reads "settle the mechanism ... OR" with the 12:00Z checkpoint; record the SETTLED route (Architect ans_b6966ab06777196b).
P3:
- withdrawal_limitations' "shared raw SHA references must be assessed before deletion" must not delay or override the binding's deletion step;
- not_operating_authority=false should say that the authority is binding cc193572, effective only after #22 merges;
- two spacing gaps remain ("of18Oct", "previous253").

2026-10-25T02:33:49Z FIRST-READER DELTA read by me (/Volumes/ZeoWork/zeo-evidence/zeofetch/public-three-source-bound-v3-first-reader-decision-delta-20261025.json, sha256 04e9e24df45e9672c4d56388142b64357d1178b31a990123d8f581b586d7f080, 1616 B; base v3 65859fdd unchanged). It records the SETTLED route: BOTH dt-library stores allowed_use with the revision and zeonewsroom enforces on read; zeofetch writes no reader code; no generic store.read serving; the Rasa li_ stays at DT until implemented and accepted; nothing was executed. This closes the v3 P2. R1-R4 stand; the v3 P3s (deletion-step wording, the not_operating_authority note, spacing) remain for any later revision.
