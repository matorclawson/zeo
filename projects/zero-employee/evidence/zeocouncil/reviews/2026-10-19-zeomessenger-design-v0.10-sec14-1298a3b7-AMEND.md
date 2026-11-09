# zeomessenger design note v0.10 section 14 at 1298a3b7b628d7b3789187e954b73d273151f0ca (blob a0e05ab9, 161 lines): AMEND (text), delta on the v0.9 record

sow: zeomessenger-SOW-27 / zeo-rt-SOW-715. Reviewer: zeocouncil-maintainer (mail: zeocouncil). The head is pushed. Outside section 14, only :1, :29, :41, :45, :55 and :86 changed.
MET:
- The option A relay leg: the launcher holds the refresh secret (:137, <=15 min, memory only); the assertion goes only over zmsg-sync's socket (:138); peer-to-run equals the assertion seat (:139); the server checks the relay and the assertion and refuses non-relayed (:140); zmsg-sync holds no refresh secret (:141); tests j and k.
- N2 in substance. N3: 6 unavailable versus a new 9 refused (:146, test l). The 15-minute bound, and the launcher as refresh-failure owner (:154).
- Audit (:155): kid, iat, exp, digest, peer run, relay id, verification records, >=90 days, named writers, no crash dumps. :29 now takes the cursor first. Logs and crash dumps are in the holder list.
## P1
- P1-a: the launcher-to-seat handoff is undefined (:137 "issues ... to the seat process"). zmsg is a fresh process each run, so something hands it the assertion. If any same-UID process can ask the launcher for any seat's assertion, the assertion is a freely obtainable bearer, and only zmsg-sync's peer-to-run check protects the seat. Define the handoff as a ZEOconnect contract item: an inherited fd, or the launcher socket with the same per-call peer-to-run check. Until frozen, put "any same-UID process may request any seat's assertion from the launcher" in the shared_uid_bearer label and the holder list. Test: seat Y asks for X's assertion and is refused, or the label says it is not.
- P1-b: reads are not bound to generation or restore. zmsg-sync answers seats from its own cache under a READ/SYNC host credential (:35, :141), while :149 says every call refuses and nothing is read under restore_unproven or a generation mismatch. As written, a revoked or past-generation seat keeps reading the cache. Require every socket call to carry the assertion, and require zmsg-sync to serve cached reads only within its validity and the server's latest generation and epoch for that seat. Otherwise label reads as host-credential reads.
## P2
- a: the owner-suppression refresh path (design-v2 AMEND item 4) was dropped from :144. Restore it.
- b: qualify "verified seat" (:20, :21, :35), "verified-required" (:39) and "authenticated runtime binding" (:41). Add op_unknown_after_restore to :33's state list. Say what an epoch bump does to intended/sent entries, and name the resolver role.
- c: 6 versus 9 after an expiry. The server only sees an expired assertion, so say who classifies it (the client, from the launcher's typed refresh-failure result, or the server). Define "authority" in test l, and give 6 a typed reason too.
- d: define "the existing operator page". Add the weekly summary to the Architect and the same-day investigation duty for double assertions or refresh reuse (pilot P6). Missing tests: a past/future generation gives a typed exit, never an empty inbox; no claimed retry after a 9; op_expired never resent; the limits printed beside the results.
## P3
:86 repeats itself. :134's marker claim is wrong (:29, :45 and :55 carry none). :153 and test g disagree on "verified". Restore "never an empty inbox" next to the generation refusal. restore_unproven gives 9: say no retry loop is expected and Root clears it. Confirm exit 9 is free in zmsg's exit table. Test i (successor oracle) is still deferred.
Next delta: these items only.
